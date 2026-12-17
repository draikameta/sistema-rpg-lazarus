unit Ucore;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Contnrs, Graphics, fpjson, jsonparser, jsonscanner;

type
  TResistencias = class
    public
      CON, PER, COR, FIS, CRB: Integer;
  end;

  TCognicao = class
    public
    Inteligencia, Poder, Psicologia, Medicina, PrimeirosSocorros, TesteCognicao: Integer;
  end;

  TFisico = class
  public
    Acrobacia, Arremesso, Atletismo, Constituicao, Destreza, Forca, TesteFisico: Integer;
  end;

  TDiligencia = class
    public
    Avaliacao, Escutar, Encontrar, Furtividade, AvaliarAlvo, TesteDiligencia: Integer;
  end;

  TInterpessoal = class
  public
    Aparencia, Intimidar, Labia, TesteInterpessoal: Integer;
  end;

  TBatalha = class
    public
    AtirarLeves, AtirarPesadas, Bloqueio, Esquiva, Luta, ModoRajada, TesteBatalha: Integer;
  end;

  TGeral = class
  public
    Curiosidades, Mecanica, Sobrevivencia, Sorte, Linguagem, TesteGeral: Integer;
  end;

  ECobaiaLoadError = class(Exception);

  TDocumento = class
  public
    Titulo: string;
    CaminhoArquivo: string;
  end;

  TItem = class
  public
   Nome: string;
   Largura: Integer;
   Altura: Integer;
   SlotX, SlotY: Integer;
   Cor: TColor;
   ImagemArquivo: string;
  end;

  TTipoTrauma = (trFisico, trPsicologico, trSobrenatural);

  TCobaia = class
    public
      const SCHEMA_VERSION_ATUAL = 2;
    private
      FNome: string;
      FVidaAtual, FVidaMax: Integer;
      FSanidadeAtual, FSanidadeMax: Integer;

      FArmadura: TResistencias;
      FSkillCognicao: TCognicao;
      FSkillFisico: TFisico;
      FSkillDiligencia: TDiligencia;
      FSkillInterpessoal: TInterpessoal;
      FSkillBatalha: TBatalha;
      FSkillGeral: TGeral;

      FInventario: TList;
      FDocumentos: TList;

      public
        function EncontrarVaga(Larg, Alt: Integer; out VagaX, VagaY: Integer): Boolean;

        procedure RemoverItem(ItemParaRemover: TItem);
        function QuantidadeItens: Integer;
        function ObterItemPorIndice(Index: Integer): TItem;

        procedure AddDocumento(Titulo, CaminhoArquivo: string);
        procedure LimparDocumentos;
        function QuantidadeDocumentos: Integer;
        function ObterDocumento(Index: Integer): TDocumento;

        procedure SalvarEmArquivo(CaminhoArquivo: string);
        procedure CarregarDeArquivo(CaminhoArquivo: string);

        constructor Create(NomeInicial: string; VdMax, SanMax: Integer);
        destructor Destroy; override;

        procedure ReceberDano(Qtd: Integer);
        procedure Curar(Qtd: Integer);
        procedure PerderSanidade(Qtd: Integer; Tipo: TTipoTrauma);

        procedure AddItem(Nome: string; Larg, Alt, X, Y: Integer; CorItem: TColor; Img: string = '');
        function ObterItemNaPosicao(X, Y: Integer): TItem;
        function EspacoLivre(Larg, Alt, X, Y: INteger; ItemIgnorado: TItem): Boolean;

        function CalcBom(ValorBase: Integer): Integer;
        function CalcExtremo(ValorBase: Integer): Integer;

        property Nome: string read FNome write FNome;

        property VidaAtual: Integer read FVidaAtual write FVidaAtual;
        property VidaMax: Integer read FVidaMax write FVidaMax;
        property SanidadeAtual: Integer read FSanidadeAtual write FSanidadeAtual;
        property SanidadeMax: Integer read FSanidadeMax write FSanidadeMax;

        property Armadura: TResistencias read FArmadura;
        property Cog: TCognicao read FSkillCognicao;
        property Fis: TFisico read FSkillFisico;
        property Dil: TDiligencia read FSkillDiligencia;
        property Int: TInterpessoal read FSkillInterpessoal;
        property Bat: TBatalha read FSkillBatalha;
        property Ger: TGeral read FSkillGeral;
  end;

  implementation

  { TCobaia }

  constructor TCobaia.Create(NomeInicial: string; VdMax, SanMax: Integer);
  begin
    FNome := NomeInicial;
    FVidaMax := VdMax;
    FVidaAtual := VdMax;
    FSanidadeMax := SanMax;
    FSanidadeAtual := SanMax;

    FArmadura := TResistencias.Create;
    FSkillCognicao := TCognicao.Create;
    FSkillFisico := TFisico.Create;
    FSkillDiligencia := TDiligencia.Create;
    FSkillInterpessoal := TInterpessoal.Create;
    FSkillBatalha := TBatalha.Create;
    FSkillGeral := TGeral.Create;

    FInventario := TList.Create;
    FDocumentos := TList.Create;

    FArmadura.CON := 0;
    FArmadura.PER := 0;
    FArmadura.COR := 0;
    FArmadura.FIS := 0;
    FArmadura.CRB := 0;
  end;

  destructor TCobaia.Destroy;
  var i: Integer;
  begin
    if Assigned(FArmadura) then FArmadura.free;
    if Assigned(FSkillCognicao) then FSkillCognicao.free;
    if Assigned(FSkillFisico) then FSkillFisico.free;
    if Assigned(FSkillDiligencia) then FSkillDiligencia.free;
    if Assigned(FSkillInterpessoal) then FSkillInterpessoal.free;
    if Assigned(FSkillBatalha) then FSkillBatalha.free;
    if Assigned(FSkillGeral) then FSkillGeral.free;

    if Assigned(FInventario) then
    begin
    for i := 0 to FInventario.Count - 1 do
      TItem(FInventario[i]).Free;
    FInventario.Free;
    end;

    if Assigned(FDocumentos) then
    begin
      for i := 0 to FDocumentos.Count - 1 do
        TDocumento(FDocumentos[i]).Free;
      FDocumentos.Free;
    end;

    inherited Destroy;
  end;

  procedure TCObaia.RemoverItem(ItemParaRemover: TItem);
  begin
    if ItemParaRemover <> nil then
    begin
      FInventario.Remove(ItemParaRemover);
      ItemParaRemover.Free;
    end;
  end;

  function TCobaia.QuantidadeItens: Integer;
  begin
    Result := FInventario.Count;
  end;

  function TCobaia.ObterItemPorIndice(Index: Integer): TItem;
  begin
    if (Index >= 0) and (Index < FInventario.Count) then
      Result := TItem(FInventario[Index])
    else
      Result := nil;
  end;

  procedure TCobaia.AddDocumento(Titulo, CaminhoArquivo: string);
  var
    Doc: TDocumento;
  begin
    Doc := TDocumento.Create;
    Doc.Titulo := Titulo;
    Doc.CaminhoArquivo := CaminhoArquivo;
    FDocumentos.Add(Doc);
  end;

  procedure TCobaia.LimparDocumentos;
  var
    i: Integer;
  begin
    for i := 0 to FDocumentos.Count - 1 do
      TDocumento(FDocumentos[i]).Free;
    FDocumentos.Clear;
  end;

  function TCobaia.QuantidadeDocumentos: Integer;
  begin
    Result := FDocumentos.Count;
  end;

  function TCobaia.ObterDocumento(Index: Integer): TDocumento;
  begin
    if (Index >= 0) and (Index < FDocumentos.Count) then
      Result := TDocumento(FDocumentos[Index])
    else
      Result := nil;
  end;

  procedure TCobaia.SalvarEmArquivo(CaminhoArquivo: string);
  var
    JRaiz, JAtributos, JItem, JDoc: TJSONObject;
    JArrayItens, JArrayDocs: TJSONArray;
    i: Integer;
    ItemAtual: TItem;
    DocAtual: TDocumento;
    Arquivo: TStringList;
  begin
    JRaiz := TJSONObject.Create;

    try
      JRaiz.Add('schemaVersion', SCHEMA_VERSION_ATUAL);
      JRaiz.Add('Nome', FNome);
      JRaiz.Add('VidaAtual', FVidaAtual);
      JRaiz.Add('VidaMax', FVidaMax);
      JRaiz.Add('SanAtual', FSanidadeAtual);
      JRaiz.Add('SanMax', FSanidadeMax);

      JAtributos := TJSONObject.Create;

      JAtributos.Add('Arm_CON', Armadura.CON);
      JAtributos.Add('Arm_PER', Armadura.PER);
      JAtributos.Add('Arm_COR', Armadura.COR);
      JAtributos.Add('Arm_FIS', Armadura.FIS);
      JAtributos.Add('Arm_CRB', Armadura.CRB);

      JAtributos.Add('Cog_Inteligencia', Cog.Inteligencia);
      JAtributos.Add('Cog_Poder', Cog.Poder);
      JAtributos.Add('Cog_Psicologia', Cog.Psicologia);
      JAtributos.Add('Cog_Medicina', Cog.Medicina);
      JAtributos.Add('Cog_PrimeirosSocorros', Cog.PrimeirosSocorros);
      JAtributos.Add('Cog_TesteCognicao', Cog.TesteCognicao);

      JAtributos.Add('Fis_Acrobacia', Fis.Acrobacia);
      JAtributos.Add('Fis_Arremesso', Fis.Arremesso);
      JAtributos.Add('Fis_Atletismo', Fis.Atletismo);
      JAtributos.Add('Fis_Constituicao', Fis.Constituicao);
      JAtributos.Add('Fis_Destreza', Fis.Destreza);
      JAtributos.Add('Fis_Forca', Fis.Forca);
      JAtributos.Add('Fis_TesteFisico', Fis.TesteFisico);

      JAtributos.Add('Dil_Avaliacao', Dil.Avaliacao);
      JAtributos.Add('Dil_Escutar', Dil.Escutar);
      JAtributos.Add('Dil_Encontrar', Dil.Encontrar);
      JAtributos.Add('Dil_Furtividade', Dil.Furtividade);
      JAtributos.Add('Dil_AvaliarAlvo', Dil.AvaliarAlvo);
      JAtributos.Add('Dil_TesteDiligencia', Dil.TesteDiligencia);

      JAtributos.Add('Int_Aparencia', Int.Aparencia);
      JAtributos.Add('Int_Intimidar', Int.Intimidar);
      JAtributos.Add('Int_Labia', Int.Labia);
      JAtributos.Add('Int_TesteInterpessoal', Int.TesteInterpessoal);

      JAtributos.Add('Bat_AtirarLeves', Bat.AtirarLeves);
      JAtributos.Add('Bat_AtirarPesadas', bat.AtirarPesadas);
      JAtributos.Add('Bat_Bloqueio', Bat.Bloqueio);
      JAtributos.Add('Bat_Esquiva', Bat.Esquiva);
      JAtributos.Add('Bat_Luta', Bat.Luta);
      JAtributos.Add('Bat_ModoRajada', Bat.ModoRajada);
      JAtributos.Add('Bat_TesteBatalha', Bat.TesteBatalha);

      JAtributos.Add('Ger_Mecanica', Ger.Mecanica);
      JAtributos.Add('Ger_Curiosidades', Ger.Curiosidades);
      JAtributos.Add('Ger_Sobrevivencia', Ger.Sobrevivencia);
      JAtributos.Add('Ger_Sorte', Ger.Sorte);
      JAtributos.Add('Ger_Linguagem', Ger.Linguagem);
      JAtributos.Add('Ger_TesteGeral', Ger.TesteGeral);

      JRaiz.Add('Atributos', JAtributos);

      JArrayItens := TJSONArray.Create;
      for i := 0 to FInventario.Count - 1 do
        begin
          ItemAtual := TItem(FInventario[i]);
          JItem := TJSONObject.Create;
          JItem.Add('Nome', ItemAtual.Nome);
          JItem.Add('Largura', ItemAtual.Largura);
          JItem.Add('Altura', ItemAtual.Altura);
          JItem.Add('X', ItemAtual.SlotX);
          JItem.Add('Y', ItemAtual.SlotY);
          JItem.Add('Cor', Integer(ItemAtual.Cor));
          JItem.Add('ImagemArquivo', ItemAtual.ImagemArquivo);
          JArrayItens.Add(JItem);
        end;
        JRaiz.Add('Inventario', JArrayItens);

      JArrayDocs := TJSONArray.Create;
      for i := 0 to FDocumentos.Count - 1 do
      begin
        DocAtual := TDocumento(FDocumentos[i]);
        JDoc := TJSONObject.Create;
        JDoc.Add('Titulo', DocAtual.Titulo);
        JDoc.Add('Arquivo', DocAtual.CaminhoArquivo);
        JArrayDocs.Add(JDoc);
      end;
      JRaiz.Add('Documentos', JArrayDocs);

        Arquivo := TStringList.Create;
        try
          Arquivo.Text := JRaiz.AsJSON;
          Arquivo.SaveToFile(CaminhoArquivo);
        finally
          Arquivo.Free;
        end;

    finally
      JRaiz.Free;
    end;
  end;

  procedure TCobaia.CarregarDeArquivo(CaminhoArquivo: string);
  var
    Arquivo: TStringList;
    Parser: TJSONParser;
    JData: TJSONData;
    JRaiz, JAtributos: TJSONObject;
    JArrayItens, JArrayDocs: TJSONArray;
    JItem, JDoc: TJSONObject;
    Temp: TCobaia;
    SchemaVersao: Integer;
    i: Integer;
    NomeItem, ImgItem, TituloDoc, ArqDoc: string;
    Larg, Alt, PosX, PosY, CorInt: Integer;
  begin
    if not FileExists(CaminhoArquivo) then
      raise ECobaiaLoadError.Create('Arquivo não encontrado: ' + CaminhoArquivo);

    Arquivo := TStringList.Create;
    Temp := TCobaia.Create('Temp', 1, 1);
    JData := nil;
    try
      Arquivo.LoadFromFile(CaminhoArquivo);
      try
        Parser := TJSONParser.Create(Arquivo.Text, [joUTF8]);
        try
          JData := Parser.Parse;
        finally
          Parser.Free;
        end;
      except
        on E: Exception do
          raise ECobaiaLoadError.Create('JSON inválido ao carregar ficha: ' + E.Message);
      end;

      if (JData = nil) or not (JData is TJSONObject) then
        raise ECobaiaLoadError.Create('Formato de ficha inválido: objeto JSON esperado na raiz.');

      JRaiz := TJSONObject(JData);

      SchemaVersao := JRaiz.Get('schemaVersion', 1);
      if SchemaVersao < 1 then
        raise ECobaiaLoadError.Create('schemaVersion inválido na ficha.');

      Temp.FNome := JRaiz.Get('Nome', 'Sem Nome');
      Temp.FVidaMax := JRaiz.Get('VidaMax', 1);
      if Temp.FVidaMax < 1 then Temp.FVidaMax := 1;
      Temp.FVidaAtual := JRaiz.Get('VidaAtual', 1);
      if Temp.FVidaAtual < 0 then Temp.FVidaAtual := 0;
      if Temp.FVidaAtual > Temp.FVidaMax then Temp.FVidaAtual := Temp.FVidaMax;

      Temp.FSanidadeMax := JRaiz.Get('SanMax', 1);
      if Temp.FSanidadeMax < 1 then Temp.FSanidadeMax := 1;
      Temp.FSanidadeAtual := JRaiz.Get('SanAtual', 1);
      if Temp.FSanidadeAtual < 0 then Temp.FSanidadeAtual := 0;
      if Temp.FSanidadeAtual > Temp.FSanidadeMax then Temp.FSanidadeAtual := Temp.FSanidadeMax;

      if JRaiz.Find('Atributos', JAtributos) then
      begin
        Temp.Armadura.CON := JAtributos.Get('Arm_CON', 0);
        Temp.Armadura.PER := JAtributos.Get('Arm_PER', 0);
        Temp.Armadura.COR := JAtributos.Get('Arm_COR', 0);
        Temp.Armadura.FIS := JAtributos.Get('Arm_FIS', 0);
        Temp.Armadura.CRB := JAtributos.Get('Arm_CRB', 0);

        Temp.Cog.Inteligencia := JAtributos.Get('Cog_Inteligencia', 0);
        Temp.Cog.Poder := JAtributos.Get('Cog_Poder', 0);
        Temp.Cog.Psicologia := JAtributos.Get('Cog_Psicologia', 0);
        Temp.Cog.Medicina := JAtributos.Get('Cog_Medicina', 0);
        Temp.Cog.PrimeirosSocorros := JAtributos.Get('Cog_PrimeirosSocorros', 0);
        if JAtributos.IndexOfName('Cog_TesteCognicao') >= 0 then
          Temp.Cog.TesteCognicao := JAtributos.Get('Cog_TesteCognicao', 0)
        else
          Temp.Cog.TesteCognicao := JAtributos.Get('Cog.TesteCognicao', 0);

        Temp.Fis.Acrobacia := JAtributos.Get('Fis_Acrobacia', 0);
        Temp.Fis.Arremesso := JAtributos.Get('Fis_Arremesso', 0);
        Temp.Fis.Atletismo := JAtributos.Get('Fis_Atletismo', 0);
        Temp.Fis.Constituicao := JAtributos.Get('Fis_Constituicao', 0);
        Temp.Fis.Destreza := JAtributos.Get('Fis_Destreza', 0);
        Temp.Fis.Forca := JAtributos.Get('Fis_Forca', 0);
        Temp.Fis.TesteFisico := JAtributos.Get('Fis_TesteFisico', 0);

        Temp.Dil.Avaliacao := JAtributos.Get('Dil_Avaliacao', 0);
        Temp.Dil.Escutar := JAtributos.Get('Dil_Escutar', 0);
        Temp.Dil.Encontrar := JAtributos.Get('Dil_Encontrar', 0);
        Temp.Dil.Furtividade := JAtributos.Get('Dil_Furtividade', 0);
        Temp.Dil.AvaliarAlvo := JAtributos.Get('Dil_AvaliarAlvo', 0);
        Temp.Dil.TesteDiligencia := JAtributos.Get('Dil_TesteDiligencia', 0);

        Temp.Int.Aparencia := JAtributos.Get('Int_Aparencia', 0);
        Temp.Int.Intimidar := JAtributos.Get('Int_Intimidar', 0);
        Temp.Int.Labia := JAtributos.Get('Int_Labia', 0);
        Temp.Int.TesteInterpessoal := JAtributos.Get('Int_TesteInterpessoal', 0);

        Temp.Bat.AtirarLeves := JAtributos.Get('Bat_AtirarLeves', 0);
        Temp.Bat.AtirarPesadas := JAtributos.Get('Bat_AtirarPesadas', 0);
        Temp.Bat.Bloqueio := JAtributos.Get('Bat_Bloqueio', 0);
        Temp.Bat.Esquiva := JAtributos.Get('Bat_Esquiva', 0);
        Temp.Bat.Luta := JAtributos.Get('Bat_Luta', 0);
        Temp.Bat.ModoRajada := JAtributos.Get('Bat_ModoRajada', 0);
        Temp.Bat.TesteBatalha := JAtributos.Get('Bat_TesteBatalha', 0);

        Temp.Ger.Mecanica := JAtributos.Get('Ger_Mecanica', 0);
        Temp.Ger.Curiosidades := JAtributos.Get('Ger_Curiosidades', 0);
        Temp.Ger.Sobrevivencia := JAtributos.Get('Ger_Sobrevivencia', 0);
        Temp.Ger.Sorte := JAtributos.Get('Ger_Sorte', 0);
        Temp.Ger.Linguagem := JAtributos.Get('Ger_Linguagem', 0);
        Temp.Ger.TesteGeral := JAtributos.Get('Ger_TesteGeral', 0);
      end;

      if JRaiz.Find('Inventario', JArrayItens) then
      begin
        for i := 0 to JArrayItens.Count - 1 do
        begin
          if not (JArrayItens.Items[i] is TJSONObject) then
            raise ECobaiaLoadError.Create('Item inválido no inventário (objeto esperado).');
          JItem := JArrayItens.Objects[i];

          NomeItem := JItem.Get('Nome', 'Item');
          Larg := JItem.Get('Largura', 1);
          Alt := JItem.Get('Altura', 1);
          PosX := JItem.Get('X', 0);
          PosY := JItem.Get('Y', 0);
          CorInt := JItem.Get('Cor', 0);
          ImgItem := JItem.Get('ImagemArquivo', '');

          if (Larg < 1) or (Alt < 1) then
            raise ECobaiaLoadError.Create('Item "' + NomeItem + '" possui dimensões inválidas.');

          if not Temp.EspacoLivre(Larg, Alt, PosX, PosY, nil) then
            raise ECobaiaLoadError.Create('Item "' + NomeItem + '" está fora dos limites da grade ou sobreposto.');

          Temp.AddItem(NomeItem, Larg, Alt, PosX, PosY, TColor(CorInt), ImgItem);
        end;
      end;

      if JRaiz.Find('Documentos', JArrayDocs) then
      begin
        for i := 0 to JArrayDocs.Count - 1 do
        begin
          if not (JArrayDocs.Items[i] is TJSONObject) then
            raise ECobaiaLoadError.Create('Documento inválido na ficha (objeto esperado).');
          JDoc := JArrayDocs.Objects[i];
          TituloDoc := JDoc.Get('Titulo', 'Documento');
          ArqDoc := JDoc.Get('Arquivo', '');
          Temp.AddDocumento(TituloDoc, ArqDoc);
        end;
      end;

      // Commit atômico: só substitui Self depois que tudo foi validado
      FNome := Temp.FNome;
      FVidaAtual := Temp.FVidaAtual;
      FVidaMax := Temp.FVidaMax;
      FSanidadeAtual := Temp.FSanidadeAtual;
      FSanidadeMax := Temp.FSanidadeMax;

      Armadura.CON := Temp.Armadura.CON;
      Armadura.PER := Temp.Armadura.PER;
      Armadura.COR := Temp.Armadura.COR;
      Armadura.FIS := Temp.Armadura.FIS;
      Armadura.CRB := Temp.Armadura.CRB;

      Cog.Inteligencia := Temp.Cog.Inteligencia;
      Cog.Poder := Temp.Cog.Poder;
      Cog.Psicologia := Temp.Cog.Psicologia;
      Cog.Medicina := Temp.Cog.Medicina;
      Cog.PrimeirosSocorros := Temp.Cog.PrimeirosSocorros;
      Cog.TesteCognicao := Temp.Cog.TesteCognicao;

      Fis.Acrobacia := Temp.Fis.Acrobacia;
      Fis.Arremesso := Temp.Fis.Arremesso;
      Fis.Atletismo := Temp.Fis.Atletismo;
      Fis.Constituicao := Temp.Fis.Constituicao;
      Fis.Destreza := Temp.Fis.Destreza;
      Fis.Forca := Temp.Fis.Forca;
      Fis.TesteFisico := Temp.Fis.TesteFisico;

      Dil.Avaliacao := Temp.Dil.Avaliacao;
      Dil.Escutar := Temp.Dil.Escutar;
      Dil.Encontrar := Temp.Dil.Encontrar;
      Dil.Furtividade := Temp.Dil.Furtividade;
      Dil.AvaliarAlvo := Temp.Dil.AvaliarAlvo;
      Dil.TesteDiligencia := Temp.Dil.TesteDiligencia;

      Int.Aparencia := Temp.Int.Aparencia;
      Int.Intimidar := Temp.Int.Intimidar;
      Int.Labia := Temp.Int.Labia;
      Int.TesteInterpessoal := Temp.Int.TesteInterpessoal;

      Bat.AtirarLeves := Temp.Bat.AtirarLeves;
      Bat.AtirarPesadas := Temp.Bat.AtirarPesadas;
      Bat.Bloqueio := Temp.Bat.Bloqueio;
      Bat.Esquiva := Temp.Bat.Esquiva;
      Bat.Luta := Temp.Bat.Luta;
      Bat.ModoRajada := Temp.Bat.ModoRajada;
      Bat.TesteBatalha := Temp.Bat.TesteBatalha;

      Ger.Mecanica := Temp.Ger.Mecanica;
      Ger.Curiosidades := Temp.Ger.Curiosidades;
      Ger.Sobrevivencia := Temp.Ger.Sobrevivencia;
      Ger.Sorte := Temp.Ger.Sorte;
      Ger.Linguagem := Temp.Ger.Linguagem;
      Ger.TesteGeral := Temp.Ger.TesteGeral;

      for i := 0 to FInventario.Count - 1 do TItem(FInventario[i]).Free;
      FInventario.Clear;
      for i := 0 to Temp.FInventario.Count - 1 do
        FInventario.Add(Temp.FInventario[i]);
      Temp.FInventario.Clear;

      LimparDocumentos;
      for i := 0 to Temp.FDocumentos.Count - 1 do
        FDocumentos.Add(Temp.FDocumentos[i]);
      Temp.FDocumentos.Clear;
    finally
      if Assigned(JData) then JData.Free;
      Temp.Free;
      Arquivo.Free;
    end;
  end;

  function TCobaia.EncontrarVaga(Larg, Alt: Integer; out VagaX, VagaY: Integer): Boolean;
  var
    x, y: Integer;
  begin
    Result := False;

    for y := 0 to 9 do
    begin
      for x := 0 to 4 do
      begin
        if EspacoLivre(Larg, Alt, x, y, nil) then
         begin
           VagaX := x;
           VagaY := y;
           Result := True;
           Exit;
         end;
        end;
      end;
    end;

  procedure TCobaia.AddItem(Nome: string; Larg, Alt, X, Y: Integer; CorItem: TColor; Img: string = '');
  var
    Novo: TItem;
  begin
    Novo := TItem.Create;
    Novo.Nome := Nome;
    Novo.Largura := Larg;
    Novo.Altura := Alt;
    Novo.SlotX := X;
    Novo.SlotY := Y;
    Novo.Cor := CorItem;
    Novo.ImagemArquivo := Img;
    FInventario.Add(Novo);
  end;

    function TCobaia.ObterItemNaPosicao(X, Y: Integer): TItem;
    var
      i: Integer;
      Item: TItem;
      begin
        Result := nil;

        for i := 0 to FInventario.Count - 1 do
          begin
            Item := TItem(FInventario[i]);

            if (X >= Item.SlotX) and (X < Item.SlotX + Item.Largura) and
               (Y >= Item.SlotY) and (Y < Item.SlotY + Item.Altura) then
            begin
              Result := Item;
              Exit;
            end;
          end;
      end;

  procedure TCobaia.ReceberDano(Qtd: Integer);
  begin
    FVidaAtual := FVidaAtual - Qtd;
    if FVidaAtual < 0 then FVidaAtual := 0;
  end;

  procedure TCobaia.Curar(Qtd: Integer);
  begin
    FVidaAtual := FVidaAtual + Qtd;
    if FVidaAtual > FVidaMax then FVidaAtual := FVidaMax;
  end;

  procedure TCobaia.PerderSanidade(Qtd: Integer; Tipo: TTipoTrauma);
  begin
    FSanidadeAtual := FSanidadeAtual - Qtd;
    if FSanidadeAtual < 0 then FSanidadeAtual := 0;
  end;

  function TCobaia.CalcBom(ValorBase: Integer): Integer;
  begin
    Result := ValorBase div 2;
  end;

  function TCobaia.CalcExtremo(ValorBase: Integer): Integer;
  begin
    Result := ValorBase div 5;
  end;

  function TCobaia.EspacoLivre(Larg, Alt, X, Y: Integer; ItemIgnorado: TItem): Boolean;
  var
    cx, cy: Integer;
    ItemNoCaminho: TItem;
  begin
    Result := False;

    if (X < 0) or (X + Larg > 5) or (Y < 0) or (Y + Alt > 10) then Exit;

    for cx := X to X + Larg - 1 do
    begin
        for cy := Y to Y + Alt - 1 do
        begin
          ItemNoCaminho := ObterItemNaPosicao(cx, cy);

          if (ItemNoCaminho <> nil) and (ItemNoCaminho <> ItemIgnorado) then Exit;
        end;
    end;

    Result := True;
  end;





  end.

