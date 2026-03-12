unit Ucore;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Contnrs, Graphics, fpjson, jsonparser;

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

      public
        function EncontrarVaga(Larg, Alt: Integer; out VagaX, VagaY: Integer): Boolean;

        procedure RemoverItem(ItemParaRemover: TItem);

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

  procedure TCobaia.SalvarEmArquivo(CaminhoArquivo: string);
  var
    JRaiz, JAtributos, JInventario, JItem: TJSONObject;
    JArrayItens: TJSONArray;
    i: Integer;
    ItemAtual: TItem;
    Arquivo: TStringList;
  begin
    JRaiz := TJSONObject.Create;

    try

      JRaiz.Add('Nome', FNome);
      JRaiz.Add('VidaAtual', FVidaAtual);
      JRaiz.Add('VidaMax', FVidaMax);
      JRaiz.Add('SanAtual', FSanidadeMax);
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
      JAtributos.Add('Cog.TesteCognicao', Cog.TesteCognicao);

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
          JArrayItens.Add(JItem);
        end;
        JRaiz.Add('Inventario', JArrayItens);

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
    JRaiz, JAtributos: TJSONObject;
    JArrayItens: TJSONArray;
    JItem: TJSONObject;
    i: Integer;
  begin
    if not FileExists(CaminhoArquivo) then Exit;

    Arquivo := TStringList.Create;
    try
      Arquivo.LoadFromFile(CaminhoArquivo);
      Parser := TJSONParser.Create(Arquivo.Text);
      try
        JRaiz := Parser.Parse as TJSONObject;

        FNome := JRaiz.Get('Nome', 'Sem Nome');
        FVidaAtual := JRaiz.Get('VidaAtual', 1);
        FVidaMax := JRaiz.Get('VidaMax', 1);
        FSanidadeAtual := JRaiz.Get('SanAtual', 1);
        FSanidadeMax := JRaiz.Get('SanMax', 1);

        if JRaiz.Find('Atributos', JAtributos) then
        begin

        Armadura.CON := JAtributos.Get('Arm_CON', 0);
        Armadura.PER := JAtributos.Get('Arm_PER', 0);
        Armadura.COR := JAtributos.Get('Arm_COR', 0);
        Armadura.FIS := JAtributos.Get('Arm_FIS', 0);
        Armadura.CRB := JAtributos.Get('Arm_CRB', 0);

        Cog.Inteligencia := JAtributos.Get('Cog_Inteligencia', 0);
        Cog.Poder := JAtributos.Get('Cog_Poder', 0);
        Cog.Psicologia := JAtributos.Get('Cog_Psicologia', 0);
        Cog.Medicina := JAtributos.Get('Cog_Medicina', 0);
        Cog.PrimeirosSocorros := JAtributos.Get('Cog_PrimeirosSocorros', 0);
        Cog.TesteCognicao := JAtributos.Get('Cog_TesteCognicao', 0);

        Fis.Acrobacia := JAtributos.Get('Fis_Acrobacia', 0);
        Fis.Arremesso := JAtributos.Get('Fis_Arremesso', 0);
        Fis.Atletismo := JAtributos.Get('Fis_Atletismo', 0);
        Fis.Constituicao := JAtributos.Get('Fis_Constituicao', 0);
        Fis.Destreza := JAtributos.Get('Fis_Destreza', 0);
        Fis.Forca := JAtributos.Get('Fis_Forca', 0);
        Fis.TesteFisico := JAtributos.Get('Fis_TesteFisico', 0);

        Dil.Avaliacao := JAtributos.Get('Dil_Avaliacao', 0);
        Dil.Escutar := JAtributos.Get('Dil_Escutar', 0);
        Dil.Encontrar := JAtributos.Get('Dil_Encontrar', 0);
        Dil.Furtividade := JAtributos.Get('Dil_Furtividade', 0);
        Dil.AvaliarAlvo := JAtributos.Get('Dil_AvaliarAlvo', 0);
        Dil.TesteDiligencia := JAtributos.Get('Dil_TesteDiligencia', 0);

        Bat.AtirarLeves := JAtributos.Get('Bat_AtirarLeves', 0);
        Bat.AtirarPesadas := JAtributos.Get('Bat_AtirarPesadas', 0);
        Bat.Bloqueio := JAtributos.Get('Bat_Bloqueio', 0);
        Bat.Esquiva := JAtributos.Get('Bat_Esquiva', 0);
        Bat.Luta := JAtributos.Get('Bat_Luta', 0);
        Bat.ModoRajada := JAtributos.Get('Bat_ModoRajada', 0);
        Bat.TesteBatalha := JAtributos.Get('Bat_TesteBatalha', 0);

        Ger.Mecanica := JAtributos.Get('Ger_Mecanica', 0);
        Ger.Curiosidades := JAtributos.Get('Ger_Curiosidades', 0);
        Ger.Sobrevivencia := JAtributos.Get('Ger_Sobrevivencia', 0);
        Ger.Sorte := JAtributos.Get('Ger_Sorte', 0);
        Ger.Linguagem := JAtributos.Get('Ger_Linguagem', 0);
        Ger.TesteGeral := JAtributos.Get('Ger_TesteGeral', 0);

        end;

        for i := 0 to FInventario.Count - 1 do TItem(FInventario[i]).Free;
        FInventario.Clear;

        JArrayItens := JRaiz.Arrays['Inventario'];
        if JArrayItens <> nil then
         begin
          for i := 0 to JArrayItens.Count - 1 do
            begin
              JItem := JArrayItens.Objects[i];

              AddItem(
                JItem.Get('Nome', 'Item'),
                JItem.Get('Largura', 1),
                JItem.Get('Altura', 1),
                JItem.Get('X', 0),
                JItem.Get('Y', 0),
                TColor(JItem.Get('Cor', 0))
              );
            end;
         end;


      finally
        Parser.Free;
      end;
    finally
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

