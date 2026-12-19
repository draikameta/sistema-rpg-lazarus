unit ubalanceamento;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Math, fpjson, jsonparser,
  Ucore, upersonagens_catalogo;

function CaminhoArquivoBalanceamento(const BaseDir: string = ''): string;

procedure AtualizarTemplateComCobaia(Tpl: TPersonagemTemplate; Cobaia: TCobaia);
function SalvarBalanceamentoPersonagem(const ArqPath: string; Tpl: TPersonagemTemplate;
  out MsgErro: string): Boolean;
function RemoverBalanceamentoPersonagem(const ArqPath, PersonagemId: string;
  out MsgErro: string): Boolean;
function CarregarBalanceamentoCatalogo(const ArqPath: string;
  Catalogo: TGerenciadorCatalogoMesa; out QtdAplicados: Integer;
  out MsgErro: string): Boolean;

implementation

function NormKeyBal(const S: string): string;
begin
  Result := LowerCase(Trim(S));
  Result := StringReplace(Result, 'á', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'à', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'ã', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'â', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'é', 'e', [rfReplaceAll]);
  Result := StringReplace(Result, 'ê', 'e', [rfReplaceAll]);
  Result := StringReplace(Result, 'í', 'i', [rfReplaceAll]);
  Result := StringReplace(Result, 'ó', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'ô', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'õ', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'ú', 'u', [rfReplaceAll]);
  Result := StringReplace(Result, 'ç', 'c', [rfReplaceAll]);
  Result := StringReplace(Result, '(', ' ', [rfReplaceAll]);
  Result := StringReplace(Result, ')', ' ', [rfReplaceAll]);
  Result := StringReplace(Result, '  ', ' ', [rfReplaceAll]);
  Result := Trim(Result);
end;

function CaminhoArquivoBalanceamento(const BaseDir: string = ''): string;
var
  DirBase: string;
begin
  if Trim(BaseDir) <> '' then
    DirBase := IncludeTrailingPathDelimiter(Trim(BaseDir))
  else
  begin
    DirBase := ExtractFilePath(ParamStr(0));
    if (DirBase = '') or (not DirectoryExists(DirBase)) then
      DirBase := IncludeTrailingPathDelimiter(GetCurrentDir);
  end;
  Result := DirBase + 'dados' + PathDelim + 'balanceamento.json';
end;

procedure DefinirPericiaTemplate(Tpl: TPersonagemTemplate; const Nome, Categoria: string;
  ValorBase: Integer);
var
  i: Integer;
  KAlvo, KAtual: string;
  Achou: Boolean;
begin
  if Tpl = nil then Exit;
  ValorBase := EnsureRange(ValorBase, 0, 999);
  KAlvo := NormKeyBal(Nome);
  Achou := False;

  for i := 0 to High(Tpl.Pericias) do
  begin
    KAtual := NormKeyBal(Tpl.Pericias[i].Nome);
    if (KAtual = KAlvo) or
       ((KAlvo = 'cognicao') and ((KAtual = 'teste de cognicao') or (KAtual = 'teste cognicao'))) or
       ((KAlvo = 'fisico') and ((KAtual = 'teste de fisico') or (KAtual = 'teste fisico'))) or
       ((KAlvo = 'diligencia') and ((KAtual = 'teste de diligencia') or (KAtual = 'teste diligencia'))) or
       ((KAlvo = 'interpessoal') and ((KAtual = 'teste interpessoal') or (KAtual = 'teste de interpessoal'))) or
       ((KAlvo = 'batalha') and ((KAtual = 'teste de batalha') or (KAtual = 'teste batalha'))) or
       ((KAlvo = 'geral') and ((KAtual = 'teste de geral') or (KAtual = 'teste geral'))) or
       ((KAlvo = 'encontrar') and (KAtual = 'investigacao')) or
       ((KAlvo = 'intimidar') and (KAtual = 'intimidacao')) or
       ((KAlvo = 'atirar leves') and ((KAtual = 'atirar pistolas') or (KAtual = 'atirar'))) or
       ((KAlvo = 'modo rajada') and (KAtual = 'rajada')) then
    begin
      Tpl.Pericias[i].ValorBase := ValorBase;
      // Limpa overrides antigos para refletir o novo balanceamento base no catálogo
      if Tpl.Pericias[i].Tipo = tpNormal then
      begin
        Tpl.Pericias[i].BomOverride := -1;
        Tpl.Pericias[i].ExtremoOverride := -1;
      end;
      Achou := True;
      Break;
    end;
  end;

  if not Achou then
    Tpl.AdicionarPericia(Nome, Categoria, ValorBase);
end;

procedure AtualizarTemplateComCobaia(Tpl: TPersonagemTemplate; Cobaia: TCobaia);
var
  i: Integer;
begin
  if (Tpl = nil) or (Cobaia = nil) then Exit;

  Tpl.VidaMax := Max(1, Cobaia.VidaMax);
  Tpl.UsaSanidade := Cobaia.UsaSanidade;
  if Cobaia.UsaSanidade then
    Tpl.SanidadeMax := Max(0, Cobaia.SanidadeMax)
  else
    Tpl.SanidadeMax := 0;

  Tpl.Corpo := Cobaia.Corpo;
  Tpl.Movimento := Cobaia.Movimento;
  Tpl.RublosIniciais := Max(0, Cobaia.Rublos);
  Tpl.MaletaColunas := EnsureRange(Cobaia.MaletaColunas, 3, 12);
  Tpl.MaletaLinhas := EnsureRange(Cobaia.MaletaLinhas, 4, 12);

  if Trim(Cobaia.CaminhoEscolhido) <> '' then
  begin
    for i := 0 to High(Tpl.Caminhos) do
      if SameText(Tpl.Caminhos[i].Nome, Trim(Cobaia.CaminhoEscolhido)) then
      begin
        Tpl.Caminhos[i].ArmCON := Max(0, Cobaia.Armadura.CON);
        Tpl.Caminhos[i].ArmPER := Max(0, Cobaia.Armadura.PER);
        Tpl.Caminhos[i].ArmCOR := Max(0, Cobaia.Armadura.COR);
        Tpl.Caminhos[i].ArmFIS := Max(0, Cobaia.Armadura.FIS);
        Tpl.Caminhos[i].ArmCRB := Max(0, Cobaia.Armadura.CRB);
        Break;
      end;
  end;

  Tpl.ArmCON := Max(0, Cobaia.Armadura.CON);
  Tpl.ArmPER := Max(0, Cobaia.Armadura.PER);
  Tpl.ArmCOR := Max(0, Cobaia.Armadura.COR);
  Tpl.ArmFIS := Max(0, Cobaia.Armadura.FIS);
  Tpl.ArmCRB := Max(0, Cobaia.Armadura.CRB);

  // Cognição
  DefinirPericiaTemplate(Tpl, 'Inteligência', 'Cognição', Cobaia.Cog.Inteligencia);
  DefinirPericiaTemplate(Tpl, 'Poder', 'Cognição', Cobaia.Cog.Poder);
  DefinirPericiaTemplate(Tpl, 'Psicologia', 'Cognição', Cobaia.Cog.Psicologia);
  DefinirPericiaTemplate(Tpl, 'Medicina', 'Cognição', Cobaia.Cog.Medicina);
  DefinirPericiaTemplate(Tpl, 'Primeiros Socorros', 'Cognição', Cobaia.Cog.PrimeirosSocorros);
  DefinirPericiaTemplate(Tpl, 'Cognição', 'Cognição', Cobaia.Cog.TesteCognicao);

  // Físico
  DefinirPericiaTemplate(Tpl, 'Acrobacia', 'Físico', Cobaia.Fis.Acrobacia);
  DefinirPericiaTemplate(Tpl, 'Arremesso', 'Físico', Cobaia.Fis.Arremesso);
  DefinirPericiaTemplate(Tpl, 'Atletismo', 'Físico', Cobaia.Fis.Atletismo);
  DefinirPericiaTemplate(Tpl, 'Constituição', 'Físico', Cobaia.Fis.Constituicao);
  DefinirPericiaTemplate(Tpl, 'Destreza', 'Físico', Cobaia.Fis.Destreza);
  DefinirPericiaTemplate(Tpl, 'Força', 'Físico', Cobaia.Fis.Forca);
  DefinirPericiaTemplate(Tpl, 'Físico', 'Físico', Cobaia.Fis.TesteFisico);

  // Diligência
  DefinirPericiaTemplate(Tpl, 'Avaliação', 'Diligência', Cobaia.Dil.Avaliacao);
  DefinirPericiaTemplate(Tpl, 'Escutar', 'Diligência', Cobaia.Dil.Escutar);
  DefinirPericiaTemplate(Tpl, 'Encontrar', 'Diligência', Cobaia.Dil.Encontrar);
  DefinirPericiaTemplate(Tpl, 'Furtividade', 'Diligência', Cobaia.Dil.Furtividade);
  DefinirPericiaTemplate(Tpl, 'Avaliar Alvo', 'Diligência', Cobaia.Dil.AvaliarAlvo);
  DefinirPericiaTemplate(Tpl, 'Diligência', 'Diligência', Cobaia.Dil.TesteDiligencia);

  // Interpessoal
  DefinirPericiaTemplate(Tpl, 'Aparência', 'Interpessoal', Cobaia.Int.Aparencia);
  DefinirPericiaTemplate(Tpl, 'Intimidar', 'Interpessoal', Cobaia.Int.Intimidar);
  DefinirPericiaTemplate(Tpl, 'Lábia', 'Interpessoal', Cobaia.Int.Labia);
  DefinirPericiaTemplate(Tpl, 'Interpessoal', 'Interpessoal', Cobaia.Int.TesteInterpessoal);

  // Batalha
  DefinirPericiaTemplate(Tpl, 'Atirar (Leves)', 'Batalha', Cobaia.Bat.AtirarLeves);
  DefinirPericiaTemplate(Tpl, 'Atirar (Pesadas)', 'Batalha', Cobaia.Bat.AtirarPesadas);
  DefinirPericiaTemplate(Tpl, 'Bloqueio', 'Batalha', Cobaia.Bat.Bloqueio);
  DefinirPericiaTemplate(Tpl, 'Esquiva', 'Batalha', Cobaia.Bat.Esquiva);
  DefinirPericiaTemplate(Tpl, 'Luta', 'Batalha', Cobaia.Bat.Luta);
  DefinirPericiaTemplate(Tpl, 'Modo Rajada', 'Batalha', Cobaia.Bat.ModoRajada);
  DefinirPericiaTemplate(Tpl, 'Batalha', 'Batalha', Cobaia.Bat.TesteBatalha);

  // Geral
  DefinirPericiaTemplate(Tpl, 'Curiosidades', 'Geral', Cobaia.Ger.Curiosidades);
  DefinirPericiaTemplate(Tpl, 'Mecânica', 'Geral', Cobaia.Ger.Mecanica);
  DefinirPericiaTemplate(Tpl, 'Sobrevivência', 'Geral', Cobaia.Ger.Sobrevivencia);
  DefinirPericiaTemplate(Tpl, 'Sorte', 'Geral', Cobaia.Ger.Sorte);
  DefinirPericiaTemplate(Tpl, 'Linguagem', 'Geral', Cobaia.Ger.Linguagem);
  DefinirPericiaTemplate(Tpl, 'Geral', 'Geral', Cobaia.Ger.TesteGeral);
end;

function TemplateParaJSON(Tpl: TPersonagemTemplate): TJSONObject;
var
  PerObj: TJSONObject;
  i: Integer;
begin
  Result := TJSONObject.Create;
  Result.Add('vidaMax', Tpl.VidaMax);
  Result.Add('sanidadeMax', Tpl.SanidadeMax);
  Result.Add('usaSanidade', Tpl.UsaSanidade);
  Result.Add('armCON', Tpl.ArmCON);
  Result.Add('armPER', Tpl.ArmPER);
  Result.Add('armCOR', Tpl.ArmCOR);
  Result.Add('armFIS', Tpl.ArmFIS);
  Result.Add('armCRB', Tpl.ArmCRB);
  Result.Add('corpo', Tpl.Corpo);
  Result.Add('movimento', Tpl.Movimento);
  Result.Add('rublosIniciais', Tpl.RublosIniciais);
  Result.Add('maletaColunas', Tpl.MaletaColunas);
  Result.Add('maletaLinhas', Tpl.MaletaLinhas);

  PerObj := TJSONObject.Create;
  for i := 0 to High(Tpl.Pericias) do
    PerObj.Add(Tpl.Pericias[i].Nome, Tpl.Pericias[i].ValorBase);
  Result.Add('pericias', PerObj);
end;

procedure AplicarJSONEmTemplate(Tpl: TPersonagemTemplate; Obj: TJSONObject);
var
  PerObj: TJSONObject;
  i: Integer;
  NomeP: string;
begin
  if (Tpl = nil) or (Obj = nil) then Exit;

  if Obj.IndexOfName('vidaMax') >= 0 then Tpl.VidaMax := Max(1, Obj.Get('vidaMax', Tpl.VidaMax));
  if Obj.IndexOfName('usaSanidade') >= 0 then Tpl.UsaSanidade := Obj.Get('usaSanidade', Tpl.UsaSanidade);
  if Obj.IndexOfName('sanidadeMax') >= 0 then Tpl.SanidadeMax := Max(0, Obj.Get('sanidadeMax', Tpl.SanidadeMax));
  if Obj.IndexOfName('armCON') >= 0 then Tpl.ArmCON := Max(0, Obj.Get('armCON', Tpl.ArmCON));
  if Obj.IndexOfName('armPER') >= 0 then Tpl.ArmPER := Max(0, Obj.Get('armPER', Tpl.ArmPER));
  if Obj.IndexOfName('armCOR') >= 0 then Tpl.ArmCOR := Max(0, Obj.Get('armCOR', Tpl.ArmCOR));
  if Obj.IndexOfName('armFIS') >= 0 then Tpl.ArmFIS := Max(0, Obj.Get('armFIS', Tpl.ArmFIS));
  if Obj.IndexOfName('armCRB') >= 0 then Tpl.ArmCRB := Max(0, Obj.Get('armCRB', Tpl.ArmCRB));
  if Obj.IndexOfName('corpo') >= 0 then Tpl.Corpo := Obj.Get('corpo', Tpl.Corpo);
  if Obj.IndexOfName('movimento') >= 0 then Tpl.Movimento := Obj.Get('movimento', Tpl.Movimento);
  if Obj.IndexOfName('rublosIniciais') >= 0 then Tpl.RublosIniciais := Max(0, Obj.Get('rublosIniciais', Tpl.RublosIniciais));
  if Obj.IndexOfName('maletaColunas') >= 0 then Tpl.MaletaColunas := EnsureRange(Obj.Get('maletaColunas', Tpl.MaletaColunas), 3, 12);
  if Obj.IndexOfName('maletaLinhas') >= 0 then Tpl.MaletaLinhas := EnsureRange(Obj.Get('maletaLinhas', Tpl.MaletaLinhas), 4, 12);

  if Obj.Find('pericias', PerObj) then
  begin
    for i := 0 to PerObj.Count - 1 do
    begin
      NomeP := PerObj.Names[i];
      if PerObj.Items[i].JSONType in [jtNumber] then
        DefinirPericiaTemplate(Tpl, NomeP, 'Geral', PerObj.Items[i].AsInteger);
    end;
  end;
end;

function LerOuCriarRaiz(const ArqFinal: string): TJSONObject;
var
  SL: TStringList;
  JData: TJSONData;
begin
  Result := nil;
  if FileExists(ArqFinal) then
  begin
    SL := TStringList.Create;
    JData := nil;
    try
      SL.LoadFromFile(ArqFinal);
      JData := GetJSON(SL.Text);
      if (JData <> nil) and (JData is TJSONObject) then
      begin
        Result := TJSONObject(JData);
        JData := nil;
      end;
    except
      FreeAndNil(JData);
      Result := nil;
    end;
    SL.Free;
  end;

  if Result = nil then
  begin
    Result := TJSONObject.Create;
    Result.Add('version', 1);
    Result.Add('personagens', TJSONObject.Create);
  end
  else if Result.Find('personagens') = nil then
    Result.Add('personagens', TJSONObject.Create);
end;

function GravarRaizAtomico(const ArqFinal: string; RootObj: TJSONObject; out MsgErro: string): Boolean;
var
  Pasta, ArqTmp: string;
  SL: TStringList;
begin
  Result := False;
  MsgErro := '';
  try
    Pasta := ExtractFilePath(ArqFinal);
    if (Pasta <> '') and (not DirectoryExists(Pasta)) then
      ForceDirectories(Pasta);

    ArqTmp := ArqFinal + '.tmp';
    SL := TStringList.Create;
    try
      SL.Text := RootObj.FormatJSON;
      SL.SaveToFile(ArqTmp);
    finally
      SL.Free;
    end;

    if FileExists(ArqFinal) then
      DeleteFile(ArqFinal);
    if not RenameFile(ArqTmp, ArqFinal) then
    begin
      MsgErro := 'Não foi possível substituir o arquivo: ' + ArqFinal;
      Exit;
    end;
    Result := True;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

function SalvarBalanceamentoPersonagem(const ArqPath: string; Tpl: TPersonagemTemplate;
  out MsgErro: string): Boolean;
var
  ArqFinal: string;
  RootObj, PersMap, NovoObj: TJSONObject;
  Idx: Integer;
begin
  Result := False;
  MsgErro := '';
  if (Tpl = nil) or (Trim(Tpl.Id) = '') then
  begin
    MsgErro := 'Personagem inválido para salvar balanceamento.';
    Exit;
  end;

  if Trim(ArqPath) <> '' then
    ArqFinal := Trim(ArqPath)
  else
    ArqFinal := CaminhoArquivoBalanceamento;

  RootObj := LerOuCriarRaiz(ArqFinal);
  try
    if not RootObj.Find('personagens', PersMap) then
    begin
      PersMap := TJSONObject.Create;
      RootObj.Add('personagens', PersMap);
    end;

    Idx := PersMap.IndexOfName(Tpl.Id);
    if Idx >= 0 then
      PersMap.Delete(Idx);

    NovoObj := TemplateParaJSON(Tpl);
    PersMap.Add(Tpl.Id, NovoObj);
    Result := GravarRaizAtomico(ArqFinal, RootObj, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function RemoverBalanceamentoPersonagem(const ArqPath, PersonagemId: string;
  out MsgErro: string): Boolean;
var
  ArqFinal: string;
  RootObj, PersMap: TJSONObject;
  Idx: Integer;
begin
  Result := True;
  MsgErro := '';
  if Trim(ArqPath) <> '' then
    ArqFinal := Trim(ArqPath)
  else
    ArqFinal := CaminhoArquivoBalanceamento;

  if not FileExists(ArqFinal) then Exit;

  RootObj := LerOuCriarRaiz(ArqFinal);
  try
    if RootObj.Find('personagens', PersMap) then
    begin
      Idx := PersMap.IndexOfName(Trim(PersonagemId));
      if Idx >= 0 then
      begin
        PersMap.Delete(Idx);
        Result := GravarRaizAtomico(ArqFinal, RootObj, MsgErro);
      end;
    end;
  finally
    RootObj.Free;
  end;
end;

function CarregarBalanceamentoCatalogo(const ArqPath: string;
  Catalogo: TGerenciadorCatalogoMesa; out QtdAplicados: Integer;
  out MsgErro: string): Boolean;
var
  ArqFinal, Pid: string;
  SL: TStringList;
  JData: TJSONData;
  RootObj, PersMap, PersObj: TJSONObject;
  Tpl: TPersonagemTemplate;
  i: Integer;
begin
  Result := True;
  QtdAplicados := 0;
  MsgErro := '';
  if Catalogo = nil then Exit;

  if Trim(ArqPath) <> '' then
    ArqFinal := Trim(ArqPath)
  else
    ArqFinal := CaminhoArquivoBalanceamento;

  if not FileExists(ArqFinal) then Exit;

  SL := TStringList.Create;
  JData := nil;
  try
    try
      SL.LoadFromFile(ArqFinal);
      JData := GetJSON(SL.Text);
      if (JData = nil) or not (JData is TJSONObject) then
      begin
        MsgErro := 'Arquivo de balanceamento inválido.';
        Exit(False);
      end;

      RootObj := TJSONObject(JData);
      if RootObj.Find('personagens', PersMap) then
      begin
        for i := 0 to PersMap.Count - 1 do
        begin
          Pid := PersMap.Names[i];
          if PersMap.Items[i] is TJSONObject then
          begin
            Tpl := Catalogo.BuscarTemplate(Pid);
            if Tpl <> nil then
            begin
              PersObj := TJSONObject(PersMap.Items[i]);
              AplicarJSONEmTemplate(Tpl, PersObj);
              Inc(QtdAplicados);
            end;
          end;
        end;
      end;
    except
      on E: Exception do
      begin
        MsgErro := 'Erro ao ler balanceamento.json: ' + E.Message;
        Result := False;
      end;
    end;
  finally
    if Assigned(JData) then JData.Free;
    SL.Free;
  end;
end;

end.
