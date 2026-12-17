program test_ucore;

{$mode objfpc}{$H+}

uses
  Classes, SysUtils, Interfaces, Graphics, fpjson, jsonparser, jsonscanner, Ucore;

var
  Passos, Falhas: Integer;

procedure AssertTrue(Cond: Boolean; const Msg: string);
begin
  Inc(Passos);
  if not Cond then
  begin
    Inc(Falhas);
    WriteLn('FAIL: ', Msg);
  end;
end;

procedure AssertEqInt(Esperado, Atual: Integer; const Msg: string);
begin
  Inc(Passos);
  if Esperado <> Atual then
  begin
    Inc(Falhas);
    WriteLn('FAIL: ', Msg, ' (esperado=', Esperado, ', atual=', Atual, ')');
  end;
end;

procedure AssertEqStr(const Esperado, Atual, Msg: string);
begin
  Inc(Passos);
  if Esperado <> Atual then
  begin
    Inc(Falhas);
    WriteLn('FAIL: ', Msg, ' (esperado="', Esperado, '", atual="', Atual, '")');
  end;
end;

procedure TestRoundtripV2;
var
  Orig, Carregada: TCobaia;
  TempFile: string;
  SL: TStringList;
  Parser: TJSONParser;
  JData: TJSONData;
  JObj: TJSONObject;
begin
  WriteLn('Running TestRoundtripV2...');
  TempFile := GetTempDir + 'test_ovs_roundtrip.rpg';
  Orig := TCobaia.Create('Cobaia Alpha', 20, 30);
  Carregada := TCobaia.Create('Vazia', 1, 1);
  try
    Orig.VidaAtual := 13;
    Orig.SanidadeAtual := 19;

    Orig.Armadura.CON := 2;
    Orig.Armadura.PER := 3;
    Orig.Armadura.COR := 4;
    Orig.Armadura.FIS := 5;
    Orig.Armadura.CRB := 6;

    Orig.Cog.Inteligencia := 65;
    Orig.Cog.Poder := 55;
    Orig.Cog.Psicologia := 45;
    Orig.Cog.Medicina := 35;
    Orig.Cog.PrimeirosSocorros := 25;
    Orig.Cog.TesteCognicao := 49;

    Orig.Fis.Acrobacia := 31;
    Orig.Fis.Arremesso := 32;
    Orig.Fis.Atletismo := 33;
    Orig.Fis.Constituicao := 34;
    Orig.Fis.Destreza := 35;
    Orig.Fis.Forca := 36;
    Orig.Fis.TesteFisico := 37;

    Orig.Dil.Avaliacao := 41;
    Orig.Dil.Escutar := 42;
    Orig.Dil.Encontrar := 43;
    Orig.Dil.Furtividade := 44;
    Orig.Dil.AvaliarAlvo := 45;
    Orig.Dil.TesteDiligencia := 46;

    Orig.Int.Aparencia := 51;
    Orig.Int.Intimidar := 52;
    Orig.Int.Labia := 53;
    Orig.Int.TesteInterpessoal := 54;

    Orig.Bat.AtirarLeves := 61;
    Orig.Bat.AtirarPesadas := 62;
    Orig.Bat.Bloqueio := 63;
    Orig.Bat.Esquiva := 64;
    Orig.Bat.Luta := 65;
    Orig.Bat.ModoRajada := 66;
    Orig.Bat.TesteBatalha := 67;

    Orig.Ger.Mecanica := 71;
    Orig.Ger.Curiosidades := 72;
    Orig.Ger.Sobrevivencia := 73;
    Orig.Ger.Sorte := 74;
    Orig.Ger.Linguagem := 75;
    Orig.Ger.TesteGeral := 76;

    Orig.AddItem('Pistola', 2, 1, 0, 0, clRed, 'assets/itens/pistola.png');
    Orig.AddItem('Kit Medico', 1, 1, 2, 1, clBlue, 'assets/itens/kit.png');
    Orig.AddDocumento('Carta do Efugio', 'assets/documentos/carta.png');
    Orig.AddDocumento('Manuscrito de Alan', 'assets/documentos/alan.png');

    Orig.SalvarEmArquivo(TempFile);

    // Check schemaVersion in JSON
    SL := TStringList.Create;
    try
      SL.LoadFromFile(TempFile);
      Parser := TJSONParser.Create(SL.Text, [joUTF8]);
      try
        JData := Parser.Parse;
        try
          AssertTrue(JData is TJSONObject, 'JSON raiz deve ser objeto');
          JObj := TJSONObject(JData);
          AssertEqInt(TCobaia.SCHEMA_VERSION_ATUAL, JObj.Get('schemaVersion', -1), 'schemaVersion');
        finally
          JData.Free;
        end;
      finally
        Parser.Free;
      end;
    finally
      SL.Free;
    end;

    Carregada.CarregarDeArquivo(TempFile);

    AssertEqStr('Cobaia Alpha', Carregada.Nome, 'Nome');
    AssertEqInt(13, Carregada.VidaAtual, 'VidaAtual');
    AssertEqInt(20, Carregada.VidaMax, 'VidaMax');
    AssertEqInt(19, Carregada.SanidadeAtual, 'SanidadeAtual (nao pode virar SanMax)');
    AssertEqInt(30, Carregada.SanidadeMax, 'SanidadeMax');

    AssertEqInt(2, Carregada.Armadura.CON, 'Arm_CON');
    AssertEqInt(3, Carregada.Armadura.PER, 'Arm_PER');
    AssertEqInt(4, Carregada.Armadura.COR, 'Arm_COR');
    AssertEqInt(5, Carregada.Armadura.FIS, 'Arm_FIS');
    AssertEqInt(6, Carregada.Armadura.CRB, 'Arm_CRB');

    AssertEqInt(65, Carregada.Cog.Inteligencia, 'Cog.Inteligencia');
    AssertEqInt(49, Carregada.Cog.TesteCognicao, 'Cog.TesteCognicao');

    AssertEqInt(31, Carregada.Fis.Acrobacia, 'Fis.Acrobacia');
    AssertEqInt(37, Carregada.Fis.TesteFisico, 'Fis.TesteFisico');

    AssertEqInt(41, Carregada.Dil.Avaliacao, 'Dil.Avaliacao');
    AssertEqInt(46, Carregada.Dil.TesteDiligencia, 'Dil.TesteDiligencia');

    AssertEqInt(51, Carregada.Int.Aparencia, 'Int.Aparencia');
    AssertEqInt(52, Carregada.Int.Intimidar, 'Int.Intimidar');
    AssertEqInt(53, Carregada.Int.Labia, 'Int.Labia');
    AssertEqInt(54, Carregada.Int.TesteInterpessoal, 'Int.TesteInterpessoal');

    AssertEqInt(61, Carregada.Bat.AtirarLeves, 'Bat.AtirarLeves');
    AssertEqInt(67, Carregada.Bat.TesteBatalha, 'Bat.TesteBatalha');

    AssertEqInt(71, Carregada.Ger.Mecanica, 'Ger.Mecanica');
    AssertEqInt(76, Carregada.Ger.TesteGeral, 'Ger.TesteGeral');

    AssertEqInt(2, Carregada.QuantidadeItens, 'QuantidadeItens');
    AssertEqStr('Pistola', Carregada.ObterItemPorIndice(0).Nome, 'Item 0 Nome');
    AssertEqStr('assets/itens/pistola.png', Carregada.ObterItemPorIndice(0).ImagemArquivo, 'Item 0 ImagemArquivo');
    AssertEqStr('assets/itens/kit.png', Carregada.ObterItemPorIndice(1).ImagemArquivo, 'Item 1 ImagemArquivo');

    AssertEqInt(2, Carregada.QuantidadeDocumentos, 'QuantidadeDocumentos');
    AssertEqStr('Carta do Efugio', Carregada.ObterDocumento(0).Titulo, 'Doc 0 Titulo');
    AssertEqStr('assets/documentos/carta.png', Carregada.ObterDocumento(0).CaminhoArquivo, 'Doc 0 Arquivo');
    AssertEqStr('Manuscrito de Alan', Carregada.ObterDocumento(1).Titulo, 'Doc 1 Titulo');
  finally
    if FileExists(TempFile) then DeleteFile(TempFile);
    Orig.Free;
    Carregada.Free;
  end;
end;

procedure TestLegacyV1;
var
  Carregada: TCobaia;
  FixturePath: string;
begin
  WriteLn('Running TestLegacyV1...');
  FixturePath := 'tests/fixtures/referencia_v1.rpg';
  Carregada := TCobaia.Create('Inicial', 1, 1);
  try
    Carregada.CarregarDeArquivo(FixturePath);
    AssertEqStr('Cobaia Teste V1', Carregada.Nome, 'V1 Nome');
    AssertEqInt(8, Carregada.VidaAtual, 'V1 VidaAtual');
    AssertEqInt(12, Carregada.VidaMax, 'V1 VidaMax');
    AssertEqInt(15, Carregada.SanidadeAtual, 'V1 SanidadeAtual');
    AssertEqInt(48, Carregada.Cog.TesteCognicao, 'V1 Cog.TesteCognicao (compat ponto)');
    AssertEqInt(30, Carregada.Int.Aparencia, 'V1 Int.Aparencia');
    AssertEqInt(45, Carregada.Int.Intimidar, 'V1 Int.Intimidar');
    AssertEqInt(50, Carregada.Int.Labia, 'V1 Int.Labia');
    AssertEqInt(42, Carregada.Int.TesteInterpessoal, 'V1 Int.TesteInterpessoal');
    AssertEqInt(2, Carregada.QuantidadeItens, 'V1 QuantidadeItens');
    AssertEqStr('', Carregada.ObterItemPorIndice(0).ImagemArquivo, 'V1 Item 0 ImagemArquivo vazio');
    AssertEqInt(0, Carregada.QuantidadeDocumentos, 'V1 sem documentos');
  finally
    Carregada.Free;
  end;
end;

procedure TestTransactionalErrors;
var
  C: TCobaia;
  BadFile: string;
  SL: TStringList;
  Levantou: Boolean;
begin
  WriteLn('Running TestTransactionalErrors...');
  BadFile := GetTempDir + 'test_ovs_bad.rpg';
  C := TCobaia.Create('Intacta', 10, 10);
  C.VidaAtual := 7;
  C.AddItem('Faca', 1, 1, 0, 0, clGray, 'faca.png');
  C.AddDocumento('Doc Original', 'orig.png');

  SL := TStringList.Create;
  try
    // 1. JSON corrompido
    SL.Text := '{ "Nome": "Quebrada", ';
    SL.SaveToFile(BadFile);
    Levantou := False;
    try
      C.CarregarDeArquivo(BadFile);
    except
      on E: ECobaiaLoadError do Levantou := True;
    end;
    AssertTrue(Levantou, 'JSON invalido deve levantar ECobaiaLoadError');
    AssertEqStr('Intacta', C.Nome, 'Nome preservado apos JSON invalido');
    AssertEqInt(7, C.VidaAtual, 'VidaAtual preservada apos JSON invalido');
    AssertEqInt(1, C.QuantidadeItens, 'Inventario preservado apos JSON invalido');
    AssertEqInt(1, C.QuantidadeDocumentos, 'Documentos preservados apos JSON invalido');

    // 2. Item fora dos limites da grade 5x10
    SL.Text := '{"Nome":"Outro","VidaAtual":5,"VidaMax":10,"SanAtual":5,"SanMax":10,"Inventario":[{"Nome":"Gigante","Largura":2,"Altura":1,"X":4,"Y":0,"Cor":255}]}';
    SL.SaveToFile(BadFile);
    Levantou := False;
    try
      C.CarregarDeArquivo(BadFile);
    except
      on E: ECobaiaLoadError do Levantou := True;
    end;
    AssertTrue(Levantou, 'Item fora da grade deve levantar ECobaiaLoadError');
    AssertEqStr('Intacta', C.Nome, 'Nome preservado apos item fora da grade');
    AssertEqInt(1, C.QuantidadeItens, 'Inventario preservado apos item fora da grade');

    // 3. Itens sobrepostos
    SL.Text := '{"Nome":"Outro","VidaAtual":5,"VidaMax":10,"SanAtual":5,"SanMax":10,"Inventario":[{"Nome":"A","Largura":2,"Altura":1,"X":0,"Y":0,"Cor":255},{"Nome":"B","Largura":1,"Altura":1,"X":1,"Y":0,"Cor":255}]}';
    SL.SaveToFile(BadFile);
    Levantou := False;
    try
      C.CarregarDeArquivo(BadFile);
    except
      on E: ECobaiaLoadError do Levantou := True;
    end;
    AssertTrue(Levantou, 'Itens sobrepostos devem levantar ECobaiaLoadError');
    AssertEqStr('Intacta', C.Nome, 'Nome preservado apos sobreposicao');
  finally
    if FileExists(BadFile) then DeleteFile(BadFile);
    SL.Free;
    C.Free;
  end;
end;

begin
  Passos := 0;
  Falhas := 0;

  TestRoundtripV2;
  TestLegacyV1;
  TestTransactionalErrors;

  WriteLn('Total assertions: ', Passos, ' | Failures: ', Falhas);
  if Falhas > 0 then
    Halt(1);
end.
