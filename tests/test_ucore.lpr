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

    Orig.Jogador := 'Renan';
    Orig.Tendencia := 'Caótico';
    Orig.Potencial := 'Ocultista';
    Orig.Corpo := 2;
    Orig.Movimento := 12;
    Orig.DefinirCondicao(condSangrando, True);
    Orig.DefinirCondicao(condAflito, True);
    Orig.Aflicoes := 'Paranoico';
    Orig.ContadorEnlouquecendoSessao := 2;

    Orig.AddItem('Pistola', 2, 1, 0, 0, clRed, 'assets/itens/pistola.png');
    Orig.AddItem('Kit Medico', 1, 1, 2, 1, clBlue, 'assets/itens/kit.png');
    Orig.AddDocumento('Carta do Efugio', 'assets/documentos/carta.png');
    Orig.AddDocumento('Manuscrito de Alan', 'assets/documentos/alan.png');
    Orig.RegistrarHistorico('Evento de teste');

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
    AssertEqStr('Renan', Carregada.Jogador, 'Jogador');
    AssertEqStr('Caótico', Carregada.Tendencia, 'Tendencia');
    AssertEqStr('Ocultista', Carregada.Potencial, 'Potencial');
    AssertEqInt(2, Carregada.Corpo, 'Corpo');
    AssertEqInt(12, Carregada.Movimento, 'Movimento');
    AssertTrue(Carregada.TemCondicao(condSangrando), 'Condicao Sangrando');
    AssertTrue(Carregada.TemCondicao(condAflito), 'Condicao Aflito');
    AssertEqStr('Paranoico', Carregada.Aflicoes, 'Aflicoes');
    AssertEqInt(2, Carregada.ContadorEnlouquecendoSessao, 'ContadorEnlouquecendoSessao');
    AssertEqInt(1, Carregada.Historico.Count, 'Historico preservado');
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

procedure TestFatias2a4;
var
  C: TCobaia;
  Reg: TRolagemRegistro;
  DanoAplicado: Integer;
begin
  WriteLn('Running TestFatias2a4...');
  Randomize;
  C := TCobaia.Create('Cobaia Combate', 10, 10);
  try
    // Clamps
    C.Corpo := 99;
    AssertEqInt(3, C.Corpo, 'Corpo clamp max 3');
    C.Corpo := -99;
    AssertEqInt(-1, C.Corpo, 'Corpo clamp min -1');
    C.VidaAtual := 50;
    AssertEqInt(10, C.VidaAtual, 'VidaAtual clamp VidaMax');

    // Classificacao 1d100 (50 / 25 / 10)
    AssertTrue(C.ClassificarTeste(50, 10) = rtExtremo, '10 em 50 = Extremo');
    AssertTrue(C.ClassificarTeste(50, 25) = rtBom, '25 em 50 = Bom');
    AssertTrue(C.ClassificarTeste(50, 50) = rtNormal, '50 em 50 = Normal');
    AssertTrue(C.ClassificarTeste(50, 51) = rtFracasso, '51 em 50 = Fracasso');

    // Rolagem com 2x Desvantagem (3d100)
    Reg := C.RolarPericia('Luta', 50, -2);
    AssertEqInt(3, Length(Reg.DadosRolados), '2x Desvantagem rola 3 dados');
    AssertEqInt(1, C.Historico.Count, 'Rolagem registrada no historico');

    // Dano com armadura e ignorando armadura
    C.Armadura.PER := 3;
    DanoAplicado := C.AplicarDano(5, tdPerfurante, 'Tiro');
    AssertEqInt(2, DanoAplicado, 'Dano 5 PER com armadura 3 = 2');
    AssertEqInt(8, C.VidaAtual, 'Vida apos dano = 8');

    DanoAplicado := C.AplicarDano(2, tdIgnoraArmadura, 'Manobra');
    AssertEqInt(2, DanoAplicado, 'Dano ignora armadura = 2');
    AssertEqInt(6, C.VidaAtual, 'Vida apos dano direto = 6');

    C.AplicarCura(3, 'Curativo');
    AssertEqInt(9, C.VidaAtual, 'Vida apos cura = 9');

    // Sanidade e regra 3x Enlouquecendo = Enlouquecido automatico
    C.PerderSanidade(10, trPsicologico, '1a vez');
    AssertTrue(C.TemCondicao(condEnlouquecendo), '1a vez a 0 PS = Enlouquecendo');
    AssertEqInt(1, C.ContadorEnlouquecendoSessao, 'Contador = 1');

    C.RecuperarSanidade(2, 'Salvo por aliado');
    AssertTrue(not C.TemCondicao(condEnlouquecendo), 'Recuperar PS remove Enlouquecendo');

    C.PerderSanidade(5, trSobrenatural, '2a vez');
    AssertEqInt(2, C.ContadorEnlouquecendoSessao, 'Contador = 2');
    C.RecuperarSanidade(1, 'Salvo');

    C.PerderSanidade(5, trSobrenatural, '3a vez');
    AssertEqInt(3, C.ContadorEnlouquecendoSessao, 'Contador = 3');
    AssertTrue(C.TemCondicao(condEnlouquecido), '3a vez na sessao = Enlouquecido automatico');

    // Enlouquecido a 0 PV morre instantaneamente (pula Morrendo)
    C.AplicarDano(20, tdIgnoraArmadura, 'Golpe fatal');
    AssertEqInt(0, C.VidaAtual, 'Vida = 0');
    AssertTrue(C.TemCondicao(condMorto), 'Enlouquecido a 0 PV = Morto');
    AssertTrue(not C.TemCondicao(condMorrendo), 'Enlouquecido a 0 PV pula Morrendo');

    // LimparFicha
    C.LimparFicha('Limpa');
    AssertEqStr('Limpa', C.Nome, 'LimparFicha nome');
    AssertEqInt(0, C.QuantidadeItens, 'LimparFicha sem itens');
    AssertEqInt(0, C.Historico.Count, 'LimparFicha sem historico');
  finally
    C.Free;
  end;
end;

procedure TestFatias5a6;
var
  C, Carregada: TCobaia;
  TempDir, TempFile, AssetRel, AssetFull, Msg: string;
  SL: TStringList;
  ItemArma, ItemKit: TItem;
begin
  WriteLn('Running TestFatias5a6...');
  TempDir := GetTempDir + 'ovs_test_assets' + DirectorySeparator;
  ForceDirectories(TempDir + 'assets' + DirectorySeparator + 'itens');
  TempFile := TempDir + 'ficha_v4.rpg';
  AssetRel := 'assets/itens/pistola_teste.png';
  AssetFull := TempDir + 'assets' + DirectorySeparator + 'itens' + DirectorySeparator + 'pistola_teste.png';

  SL := TStringList.Create;
  C := TCobaia.Create('Cobaia Assets', 12, 12);
  Carregada := TCobaia.Create('Vazia', 1, 1);
  try
    SL.Text := 'dummy';
    SL.SaveToFile(AssetFull);

    C.Anotacoes := 'Pista da catedral quebrada';
    C.Diario := 'Dia 1: acordei no escuro';
    C.AddItem('Pistola', 2, 1, 0, 0, clRed, AssetRel);
    ItemArma := C.ObterItemPorIndice(0);
    ItemArma.Descricao := 'Calibre 9mm';
    ItemArma.MunicaoMax := 8;
    ItemArma.MunicaoAtual := 5;
    ItemArma.Equipado := True;

    C.AddItem('Bandagem', 1, 1, 2, 0, clBlue, '');
    ItemKit := C.ObterItemPorIndice(1);
    ItemKit.Quantidade := 3;

    // Uso de item com municao e com quantidade
    AssertTrue(C.UsarItem(ItemArma, Msg), 'Usar arma com municao');
    AssertEqInt(4, ItemArma.MunicaoAtual, 'Municao reduzida para 4');
    AssertTrue(C.UsarItem(ItemKit, Msg), 'Usar bandagem');
    AssertEqInt(2, ItemKit.Quantidade, 'Quantidade reduzida para 2');

    // Torniquete improvisado
    C.DefinirCondicao(condSangrando, True);
    C.Armadura.COR := 1;
    AssertTrue(C.AplicarTorniqueteImprovisado, 'Torniquete com COR 1 deve funcionar');
    AssertEqInt(0, C.Armadura.COR, 'Torniquete reduz COR para 0');
    AssertTrue(not C.TemCondicao(condSangrando), 'Torniquete remove Sangrando');
    AssertTrue(not C.AplicarTorniqueteImprovisado, 'Torniquete com COR 0 deve falhar');

    // Roundtrip v4 + resolucao de asset relativo pela pasta da ficha
    C.SalvarEmArquivo(TempFile);
    Carregada.CarregarDeArquivo(TempFile);

    AssertEqStr('Pista da catedral quebrada', Carregada.Anotacoes, 'Anotacoes preservadas');
    AssertEqStr('Dia 1: acordei no escuro', Carregada.Diario, 'Diario preservado');
    AssertEqStr('Calibre 9mm', Carregada.ObterItemPorIndice(0).Descricao, 'Item Descricao');
    AssertEqInt(4, Carregada.ObterItemPorIndice(0).MunicaoAtual, 'Item MunicaoAtual');
    AssertEqInt(8, Carregada.ObterItemPorIndice(0).MunicaoMax, 'Item MunicaoMax');
    AssertTrue(Carregada.ObterItemPorIndice(0).Equipado, 'Item Equipado');
    AssertEqInt(2, Carregada.ObterItemPorIndice(1).Quantidade, 'Item Quantidade');
    AssertEqStr(AssetFull, Carregada.ResolverCaminhoAsset(AssetRel), 'ResolverCaminhoAsset pela pasta do .rpg');
  finally
    if FileExists(AssetFull) then DeleteFile(AssetFull);
    if FileExists(TempFile) then DeleteFile(TempFile);
    SL.Free;
    C.Free;
    Carregada.Free;
  end;
end;

begin
  Passos := 0;
  Falhas := 0;

  TestRoundtripV2;
  TestLegacyV1;
  TestTransactionalErrors;
  TestFatias2a4;
  TestFatias5a6;

  WriteLn('Total assertions: ', Passos, ' | Failures: ', Falhas);
  if Falhas > 0 then
    Halt(1);
end.
