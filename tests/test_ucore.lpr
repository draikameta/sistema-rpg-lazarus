program test_ucore;

{$mode objfpc}{$H+}

uses
  Classes, SysUtils, Interfaces, Graphics, IntfGraphics, FPImage, GraphType, fpjson, jsonparser, jsonscanner,
  Ucore, upersonagens_catalogo, upersonagens_data, utemas_personagem, ucloud, ubalanceamento, uitens_data, utokens_visual, umesa_fluxo;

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

procedure TestEtapa1CatalogoEMaleta;
var
  C, Carregada, V1Legada, FichaCol, FichaDai: TCobaia;
  TempFile, Motivo: string;
  G: TGerenciadorCatalogoMesa;
  TBrit, TCol, TDai, TKat: TPersonagemTemplate;
  CamIra, CamRed: TCaminhoVariante;
  Pts: Integer;
begin
  WriteLn('Running TestEtapa1CatalogoEMaleta...');
  TempFile := GetTempDir + 'test_ovs_etapa1.rpg';
  C := TCobaia.Create('Cobaia Maleta', 12, 20);
  Carregada := TCobaia.Create('Temp', 1, 1);
  V1Legada := TCobaia.Create('TempV1', 1, 1);
  G := TGerenciadorCatalogoMesa.Create;
  FichaCol := nil;
  FichaDai := nil;
  try
    // 1. Maleta dinamica, rublos, CodigoOrigem e CodigosResgatados (roundtrip v5)
    AssertEqInt(5, C.MaletaColunas, 'Maleta padrao 5 colunas');
    AssertEqInt(10, C.MaletaLinhas, 'Maleta padrao 10 linhas');
    AssertTrue(C.RedimensionarMaleta(8, 8), 'Redimensionar maleta para 8x8');
    AssertEqInt(8, C.MaletaColunas, 'MaletaColunas = 8');
    AssertEqInt(8, C.MaletaLinhas, 'MaletaLinhas = 8');
    AssertTrue(C.EspacoLivre(2, 2, 6, 6, nil), 'EspacoLivre em (6,6) na grade 8x8');
    C.AddItem('Mochila Tatica', 2, 2, 6, 6, clOlive, '');
    C.ObterItemPorIndice(0).CodigoOrigem := 'OVS-TEST-9999';
    AssertTrue(not C.RedimensionarMaleta(5, 10), 'Nao pode encolher para 5x10 com item em (6,6)');
    AssertEqInt(8, C.MaletaColunas, 'Mantem 8 colunas apos falha');
    AssertEqInt(8, C.MaletaLinhas, 'Mantem 8 linhas apos falha');

    C.Rublos := 750;
    C.PersonagemId := 'joshua-prado';
    C.RetratoArquivo := 'assets/retratos/joshua-prado.png';
    C.CaminhoEscolhido := 'Padrão';
    C.FobiaEscolhida := 'Escuro';

    // 2. Controle anti-duplicacao de codigos (case-insensitive)
    AssertTrue(C.RegistrarCodigoResgatado('ovs-test-9999'), 'Registrar primeiro codigo');
    AssertTrue(C.JaResgatouCodigo('OVS-TEST-9999'), 'JaResgatouCodigo case-insensitive');
    AssertTrue(not C.RegistrarCodigoResgatado('  OVS-TEST-9999  '), 'Bloquear reuso do mesmo codigo');
    AssertTrue(not C.RegistrarCodigoResgatado(''), 'Bloquear codigo vazio');

    // 5. Novos estados + roundtrip JSON
    C.DefinirCondicao(condEnvenenado, True);
    C.DefinirCondicao(condQueimando, True);
    C.DefinirCondicao(condExausto, True);

    C.SalvarEmArquivo(TempFile);
    Carregada.CarregarDeArquivo(TempFile);
    AssertEqInt(8, Carregada.MaletaColunas, 'Roundtrip v5 MaletaColunas = 8');
    AssertEqInt(8, Carregada.MaletaLinhas, 'Roundtrip v5 MaletaLinhas = 8');
    AssertEqInt(750, Carregada.Rublos, 'Roundtrip v5 Rublos = 750');
    AssertEqStr('joshua-prado', Carregada.PersonagemId, 'Roundtrip v5 PersonagemId');
    AssertEqStr('assets/retratos/joshua-prado.png', Carregada.RetratoArquivo, 'Roundtrip v5 RetratoArquivo');
    AssertEqStr('Escuro', Carregada.FobiaEscolhida, 'Roundtrip v5 FobiaEscolhida');
    AssertEqStr('OVS-TEST-9999', Carregada.ObterItemPorIndice(0).CodigoOrigem, 'Roundtrip v5 CodigoOrigem');
    AssertTrue(Carregada.JaResgatouCodigo('ovs-test-9999'), 'Roundtrip v5 CodigosResgatados');
    AssertTrue(Carregada.TemCondicao(condEnvenenado), 'Roundtrip v5 condEnvenenado');
    AssertTrue(Carregada.TemCondicao(condQueimando), 'Roundtrip v5 condQueimando');
    AssertTrue(Carregada.TemCondicao(condExausto), 'Roundtrip v5 condExausto');

    // 3. UsaSanidade = False (Colombiano) e compatibilidade com v1 legado
    C.LimparFicha('Colombiano');
    C.UsaSanidade := False;
    AssertEqInt(0, C.SanidadeMax, 'UsaSanidade=False zera SanidadeMax');
    AssertEqInt(0, C.SanidadeAtual, 'UsaSanidade=False zera SanidadeAtual');
    C.PerderSanidade(5, trSobrenatural, 'Teste sem sanidade');
    AssertTrue(not C.TemCondicao(condEnlouquecendo), 'Sem sanidade nao ativa Enlouquecendo');
    C.SalvarEmArquivo(TempFile);
    Carregada.CarregarDeArquivo(TempFile);
    AssertTrue(not Carregada.UsaSanidade, 'Roundtrip preserva UsaSanidade = False');
    AssertEqInt(0, Carregada.SanidadeMax, 'Roundtrip UsaSanidade=False SanidadeMax = 0');

    V1Legada.CarregarDeArquivo('tests/fixtures/referencia_v1.rpg');
    AssertTrue(V1Legada.UsaSanidade, 'Fixture v1 continua com UsaSanidade = True');
    AssertEqInt(5, V1Legada.MaletaColunas, 'Fixture v1 continua com MaletaColunas = 5');
    AssertEqInt(10, V1Legada.MaletaLinhas, 'Fixture v1 continua com MaletaLinhas = 10');

    // 4. TTipoPericia (Normal / Reduzida / Aumentada)
    AssertEqInt(30, C.CalcBomTipo(60, tpNormal), 'tpNormal Bom(60)=30');
    AssertEqInt(12, C.CalcExtremoTipo(60, tpNormal), 'tpNormal Extremo(60)=12');
    AssertEqInt(0, C.CalcBomTipo(60, tpReduzida), 'tpReduzida Bom(60)=0');
    AssertEqInt(0, C.CalcExtremoTipo(60, tpReduzida), 'tpReduzida Extremo(60)=0');
    AssertEqInt(Ord(rtNormal), Ord(C.ClassificarTesteTipo(60, 10, tpReduzida)), 'tpReduzida rolagem 10 = Normal');
    AssertEqInt(Ord(rtFracasso), Ord(C.ClassificarTesteTipo(60, 65, tpReduzida)), 'tpReduzida rolagem 65 = Fracasso');
    AssertEqInt(30, C.CalcBomTipo(60, tpAumentada), 'tpAumentada Bom(60)=30');
    AssertEqInt(20, C.CalcExtremoTipo(60, tpAumentada), 'tpAumentada Extremo(60)=20');
    AssertEqInt(16, C.CalcExtremoTipo(50, tpAumentada), 'tpAumentada Extremo(50)=16');
    AssertEqInt(15, C.CalcExtremoTipo(45, tpAumentada), 'tpAumentada Extremo(45)=15');
    AssertEqInt(26, C.CalcExtremoTipo(80, tpAumentada), 'tpAumentada Extremo(80)=26');
    AssertEqInt(Ord(rtExtremo), Ord(C.ClassificarTesteTipo(60, 19, tpAumentada)), 'tpAumentada rolagem 19 = Extremo');

    // 6. Potencial Existente
    C.LimparFicha('Potencial');
    C.VidaMax := 10;
    C.SanidadeMax := 10;
    C.Corpo := 1;
    C.Armadura.CON := 2;
    C.Cog.Inteligencia := 50;
    Pts := C.CalcularPotencialPontos(1); // 50 + 20 + 10 + 10 + 20 + 20 = 130
    AssertEqInt(130, Pts, 'CalcularPotencialPontos = 130');
    AssertEqStr('D - Médio Baixo', C.ClassificarPotencial(Pts), 'ClassificarPotencial 130 = D - Medio Baixo');

    // 7. TGerenciadorCatalogoMesa (trava bonus, sem repeticao, morte, ???, spoilers, instanciacao)
    TBrit := TPersonagemTemplate.Create;
    TBrit.Id := 'o-britanico';
    TBrit.NomeExibicao := 'O Britânico';
    TBrit.NomeDefinivelPeloJogador := True;
    TBrit.NomeSecretoMestre := 'Erik';
    TBrit.Categoria := catNormal;
    TBrit.Dificuldade := difIntermediario;
    TBrit.RetratoArquivo := 'assets/retratos/o-britanico.png';
    TBrit.ArmaduraOcultaNoCatalogo := True;
    TBrit.ArmCON := 1; TBrit.ArmPER := 2; TBrit.ArmCOR := 1; TBrit.ArmFIS := 1; TBrit.ArmCRB := 2;
    TBrit.VidaMax := 10; TBrit.SanidadeMax := 30;
    G.AdicionarTemplate(TBrit);

    TCol := TPersonagemTemplate.Create;
    TCol.Id := 'colombiano';
    TCol.NomeExibicao := 'Colombiano';
    TCol.NomeDefinivelPeloJogador := True;
    TCol.Categoria := catBonus;
    TCol.Dificuldade := difDificil;
    TCol.RetratoArquivo := 'assets/retratos/colombiano.png';
    TCol.UsaSanidade := False;
    TCol.VidaMax := 9;
    TCol.ArmCON := 0; TCol.ArmPER := 0; TCol.ArmCOR := 1; TCol.ArmFIS := 1; TCol.ArmCRB := 4;
    TCol.Corpo := 1; TCol.Movimento := 9;
    TCol.AdicionarPericia('Intimidar', 'Interpessoal', 99);
    G.AdicionarTemplate(TCol);

    TDai := TPersonagemTemplate.Create;
    TDai.Id := 'daisuke';
    TDai.NomeExibicao := 'Daisuke Satou';
    TDai.Categoria := catBonus;
    TDai.Dificuldade := difMuitoFacil;
    TDai.RetratoArquivo := 'assets/retratos/daisuke-casual.png';
    TDai.ArmaduraOcultaNoCatalogo := True;
    TDai.ExigeEscolhaCaminho := True;
    TDai.VidaMax := 13; TDai.SanidadeMax := 30; TDai.Corpo := 1; TDai.Movimento := 15;
    CamIra.Nome := 'Ira';
    CamIra.Descricao := 'Vingança do clã';
    CamIra.RetratoArquivo := 'assets/retratos/daisuke-kimono.png';
    CamIra.ArmCON := 1; CamIra.ArmPER := 2; CamIra.ArmCOR := 2; CamIra.ArmFIS := 1; CamIra.ArmCRB := 2;
    CamRed.Nome := 'Redenção';
    CamRed.Descricao := 'Paz sem lâminas';
    CamRed.RetratoArquivo := 'assets/retratos/daisuke-casual.png';
    CamRed.ArmCON := 0; CamRed.ArmPER := 0; CamRed.ArmCOR := 1; CamRed.ArmFIS := 1; CamRed.ArmCRB := 3;
    TDai.AdicionarCaminho(CamIra);
    TDai.AdicionarCaminho(CamRed);
    G.AdicionarTemplate(TDai);

    TKat := TPersonagemTemplate.Create;
    TKat.Id := 'katya';
    TKat.NomeExibicao := 'Katya Ivanev';
    TKat.Categoria := catBonus;
    TKat.Dificuldade := difFacil;
    TKat.VidaMax := 12; TKat.SanidadeMax := 20;
    G.AdicionarTemplate(TKat);

    // Visibilidade e spoilers Jogador vs Mestre
    AssertEqStr('??? / ??? / ??? / ??? / ???', TBrit.TextoArmaduraParaUI(puJogador, False), 'Oculto ??? antes da escolha para jogador');
    AssertEqStr('1/2/1/1/2', TBrit.TextoArmaduraParaUI(puJogador, True), 'Revelado apos confirmacao para jogador');
    AssertEqStr('1/2/1/1/2', TBrit.TextoArmaduraParaUI(puMestre, False), 'Mestre sempre ve campos ???');
    AssertTrue(not TBrit.PodeVerSpoilerMestre(puJogador), 'Spoiler do mestre bloqueado para jogador');
    AssertTrue(TBrit.PodeVerSpoilerMestre(puMestre), 'Spoiler do mestre liberado para mestre');
    AssertTrue(Pos('Erik', TBrit.TextoNomeParaUI(puJogador)) = 0, 'Nome secreto Erik nunca vaza para jogador');
    AssertTrue(Pos('Erik', TBrit.TextoNomeParaUI(puMestre)) > 0, 'Nome secreto visivel para mestre');
    AssertEqStr('N/A', TCol.TextoSanidadeParaUI(puJogador, False), 'Colombiano exibe N/A em sanidade');

    // Escolhas e travas de mesa
    AssertTrue(G.ConfirmarEscolha('colombiano', 'Joao', 'Mateo', '', '', Motivo), 'Confirmar Colombiano (1o bonus)');
    AssertEqInt(1, G.ContarBonusUsados, 'ContarBonusUsados = 1');

    // Bloqueia 2o bonus sem excecao
    AssertTrue(not G.PodeEscolher('daisuke', 'Maria', Motivo), 'Bloqueia 2o bonus sem excecao do mestre');
    // Bloqueia troca de personagem pelo mesmo jogador
    AssertTrue(not G.PodeEscolher('o-britanico', 'Joao', Motivo), 'Bloqueia troca de personagem pelo mesmo jogador');
    // Bloqueia repeticao do mesmo personagem por outro jogador
    AssertTrue(not G.PodeEscolher('colombiano', 'Pedro', Motivo), 'Bloqueia repeticao do mesmo personagem');

    // Libera excecao de bonus pelo mestre -> Daisuke exige caminho
    G.PermitirExcecaoBonus := True;
    AssertTrue(not G.ConfirmarEscolha('daisuke', 'Maria', '', '', '', Motivo), 'Exige caminho no Daisuke');
    AssertTrue(G.ConfirmarEscolha('daisuke', 'Maria', '', 'Ira', '', Motivo), 'Confirma Daisuke no caminho Ira');

    // Morte permanente bloqueia o personagem
    AssertTrue(G.MarcarMortePermanente('katya'), 'Marca Katya como morta permanente');
    AssertTrue(not G.PodeEscolher('katya', 'Lucas', Motivo), 'Personagem morto permanece bloqueado');

    // Instanciacao separada do template
    FichaCol := G.InstanciarFichaConfirmada('colombiano');
    AssertTrue(FichaCol <> nil, 'Instanciou ficha do Colombiano');
    AssertEqStr('Mateo', FichaCol.Nome, 'Nome personalizado do Colombiano');
    AssertTrue(not FichaCol.UsaSanidade, 'Colombiano instanciado sem sanidade');
    AssertEqInt(99, FichaCol.Int.Intimidar, 'Pericia Intimidar mapeada para 99');

    FichaDai := G.InstanciarFichaConfirmada('daisuke');
    AssertTrue(FichaDai <> nil, 'Instanciou ficha do Daisuke');
    AssertEqStr('Ira', FichaDai.CaminhoEscolhido, 'Caminho Ira aplicado');
    AssertEqStr('assets/retratos/daisuke-kimono.png', FichaDai.RetratoArquivo, 'Retrato do caminho Ira aplicado');
    AssertEqInt(2, FichaDai.Armadura.PER, 'Armadura do caminho Ira aplicada');
    // Mutar a ficha instanciada nao altera template
    FichaDai.VidaAtual := 2;
    AssertEqInt(13, TDai.VidaMax, 'Template preservado apos mutacao na instancia');
  finally
    if FileExists(TempFile) then DeleteFile(TempFile);
    FichaCol.Free;
    FichaDai.Free;
    G.Free;
    V1Legada.Free;
    Carregada.Free;
    C.Free;
  end;
end;

procedure TestEtapa2PersonagensData;
var
  G: TGerenciadorCatalogoMesa;
  T: TPersonagemTemplate;
  FichaAlan, FichaDaiRed: TCobaia;
  i, QtdNormal, QtdBonus: Integer;
  Motivo: string;
begin
  WriteLn('Running TestEtapa2PersonagensData...');
  G := TGerenciadorCatalogoMesa.Create;
  FichaAlan := nil;
  FichaDaiRed := nil;
  try
    PopularCatalogoEfugio(G);
    AssertEqInt(15, G.QuantidadeTemplates, 'Catalogo possui exatamente 15 personagens');

    QtdNormal := 0;
    QtdBonus := 0;
    for i := 0 to G.QuantidadeTemplates - 1 do
    begin
      T := G.ObterTemplate(i);
      if T.Categoria = catNormal then Inc(QtdNormal) else Inc(QtdBonus);
      AssertTrue(FileExists(T.RetratoArquivo), 'Retrato existe no disco: ' + T.RetratoArquivo);
      AssertTrue(Length(T.Pericias) >= 25, 'Pericias carregadas para ' + T.Id);
    end;
    AssertEqInt(10, QtdNormal, '10 personagens Normais');
    AssertEqInt(5, QtdBonus, '5 personagens Bonus');

    T := G.BuscarTemplate('colombiano');
    AssertTrue(T <> nil, 'Colombiano encontrado');
    AssertTrue(not T.UsaSanidade, 'Colombiano sem Sanidade');
    AssertTrue(T.NomeDefinivelPeloJogador, 'Colombiano tem nome livre');

    T := G.BuscarTemplate('o-britanico');
    AssertTrue(T <> nil, 'O Britanico encontrado');
    AssertEqStr('Erik', T.NomeSecretoMestre, 'Nome secreto Erik no mestre');
    AssertTrue(Pos('Erik', T.TextoNomeParaUI(puJogador)) = 0, 'Erik oculto para jogador');

    T := G.BuscarTemplate('wilhem-brew');
    AssertTrue(T <> nil, 'Wilhem Brew encontrado');
    AssertTrue(T.PericiasOcultasNoCatalogo, 'Wilhem com pericias ocultas ???');
    AssertTrue(T.HabilidadesOcultasNoCatalogo, 'Wilhem com habilidades ocultas ???');

    T := G.BuscarTemplate('talar');
    AssertTrue(T <> nil, 'Talar encontrado');
    AssertTrue(T.HabilidadesOcultasNoCatalogo, 'Talar com habilidades ocultas ???');

    T := G.BuscarTemplate('bento-bismark');
    AssertTrue(T <> nil, 'Bento Bismark encontrado');
    AssertEqInt(16, Length(T.Marcas), 'Bento possui 16 marcas');

    T := G.BuscarTemplate('daisuke-satou');
    AssertTrue(T <> nil, 'Daisuke encontrado');
    AssertEqInt(2, Length(T.Caminhos), 'Daisuke possui 2 caminhos');
    AssertTrue(T.ArmaduraOcultaNoCatalogo, 'Daisuke armadura oculta antes da escolha');

    // Instanciacao completa de Alan Batista e Daisuke Redencao
    AssertTrue(G.ConfirmarEscolha('alan-batista', 'Renan', '', '', '', Motivo), 'Escolher Alan Batista');
    FichaAlan := G.InstanciarFichaConfirmada('alan-batista');
    AssertTrue(FichaAlan <> nil, 'Ficha Alan instanciada');
    AssertEqInt(11, FichaAlan.VidaMax, 'Alan VidaMax 11');
    AssertEqInt(14, FichaAlan.SanidadeMax, 'Alan SanidadeMax 14');
    AssertEqInt(400, FichaAlan.Rublos, 'Alan Rublos 400');
    AssertEqInt(80, FichaAlan.Cog.Inteligencia, 'Alan Inteligencia 80');

    AssertTrue(G.ConfirmarEscolha('daisuke-satou', 'Gabriel', '', 'Redenção', '', Motivo), 'Escolher Daisuke Redencao');
    FichaDaiRed := G.InstanciarFichaConfirmada('daisuke-satou');
    AssertTrue(FichaDaiRed <> nil, 'Ficha Daisuke Redencao instanciada');
    AssertEqStr('Redenção', FichaDaiRed.CaminhoEscolhido, 'Caminho Redencao');
    AssertEqStr('assets/retratos/daisuke-casual.png', FichaDaiRed.RetratoArquivo, 'Retrato casual no caminho Redencao');
    AssertEqInt(3, FichaDaiRed.Armadura.CRB, 'Armadura CRB 3 no caminho Redencao');
    AssertEqInt(85, FichaDaiRed.Fis.Destreza, 'Daisuke Destreza 85');
  finally
    FichaAlan.Free;
    FichaDaiRed.Free;
    G.Free;
  end;
end;

procedure TestEtapa35RetratoCobaia;
var
  C, Carregada: TCobaia;
  TempArq: string;
begin
  WriteLn('Running TestEtapa35RetratoCobaia...');
  AssertTrue(FileExists('assets/marca/efugio_emblema.png'), 'Asset oficial efugio_emblema.png existe');
  AssertTrue(FileExists('assets/marca/efugio_emblema_dark.png'), 'Asset oficial efugio_emblema_dark.png existe');
  AssertTrue(FileExists('assets/marca/efugio_emblema_solido.png'), 'Asset oficial efugio_emblema_solido.png existe');
  AssertTrue(FileExists('assets/marca/efugio_watermark.png'), 'Asset oficial efugio_watermark.png existe');

  TempArq := GetTempFileName('', 'ovs_retrato_');
  C := TCobaia.Create('Talar', 13, 18);
  Carregada := TCobaia.Create('Temp', 1, 1);
  try
    C.RetratoArquivo := 'assets/retratos/talar.png';
    AssertEqInt(0, C.RetratoRevisao, 'RetratoRevisao inicial 0');
    AssertEqStr('assets/retratos/talar.png', C.ObterRetratoEfetivo, 'ObterRetratoEfetivo usa padrao inicialmente');

    C.DefinirRetratoOverride('/tmp/custom_ferido.png', 'Ferido', 'https://cdn.example/ferido.png');
    AssertEqInt(1, C.RetratoRevisao, 'RetratoRevisao incrementado para 1');
    AssertEqStr('/tmp/custom_ferido.png', C.ObterRetratoEfetivo, 'ObterRetratoEfetivo usa custom override');
    AssertEqStr('Ferido', C.RetratoEstado, 'RetratoEstado salvo');
    AssertEqStr('https://cdn.example/ferido.png', C.RetratoRemotoUrl, 'RetratoRemotoUrl salvo');

    C.SalvarEmArquivo(TempArq);
    Carregada.CarregarDeArquivo(TempArq);
    AssertEqInt(1, Carregada.RetratoRevisao, 'Roundtrip preserva RetratoRevisao');
    AssertEqStr('/tmp/custom_ferido.png', Carregada.RetratoCustomCaminho, 'Roundtrip preserva RetratoCustomCaminho');
    AssertEqStr('Ferido', Carregada.RetratoEstado, 'Roundtrip preserva RetratoEstado');
    AssertEqStr('https://cdn.example/ferido.png', Carregada.RetratoRemotoUrl, 'Roundtrip preserva RetratoRemotoUrl');
    AssertEqStr('/tmp/custom_ferido.png', Carregada.ObterRetratoEfetivo, 'Roundtrip preserva ObterRetratoEfetivo');

    Carregada.LimparRetratoOverride;
    AssertEqInt(2, Carregada.RetratoRevisao, 'LimparRetratoOverride incrementa RetratoRevisao para 2');
    AssertEqStr('', Carregada.RetratoCustomCaminho, 'LimparRetratoOverride limpa custom path');
    AssertEqStr('', Carregada.RetratoEstado, 'LimparRetratoOverride limpa estado');
    AssertEqStr('', Carregada.RetratoRemotoUrl, 'LimparRetratoOverride limpa URL remota');
    AssertEqStr('assets/retratos/talar.png', Carregada.ObterRetratoEfetivo, 'LimparRetratoOverride volta para RetratoArquivo');
  finally
    C.Free;
    Carregada.Free;
    if FileExists(TempArq) then
      DeleteFile(TempArq);
  end;
end;

procedure TestEtapa4TemasECloud;
var
  Cat: TGerenciadorCatalogoMesa;
  Tpl: TPersonagemTemplate;
  Tema: TTemaPersonagemOVS;
  Atm: TAtmosferaPersonagem;
  P: TParticulaAtmosfera;
  C: TCobaia;
  JsonStr, Cod1, Cod2, Html: string;
  JData, JCod: TJSONData;
  Resumo: TCloudFichaResumo;
  CodItem: TCloudCodigoItem;
  Cfg: TFirebaseConfigOVS;
  i, k: Integer;
begin
  WriteLn('Running TestEtapa4TemasECloud...');

  Tema := ObterTemaPersonagem('', '');
  AssertTrue(Tema.Efeito = efNenhum, 'Tema padrao Efugio usa efNenhum');

  AssertTrue(ObterTemaPersonagem('katya-ivanev', '').Efeito = efNeve, 'Katya usa efNeve');
  AssertTrue(ObterTemaPersonagem('alan-batista', '').Efeito = efBolhasAlquimia, 'Alan usa efBolhasAlquimia');
  AssertTrue(ObterTemaPersonagem('bento-bismark', '').Efeito = efBrasasSagradas, 'Bento usa efBrasasSagradas');
  AssertTrue(ObterTemaPersonagem('daisuke-satou', 'Ira').Efeito = efPetalaSangue, 'Daisuke Ira usa efPetalaSangue');
  AssertTrue(ObterTemaPersonagem('daisuke-satou', 'Redenção').Efeito = efPetalaSakura, 'Daisuke Redencao usa efPetalaSakura');

  Cat := TGerenciadorCatalogoMesa.Create;
  try
    PopularCatalogoEfugio(Cat);
    AssertEqInt(15, Cat.QuantidadeTemplates, 'Catalogo oficial possui 15 personagens');
    for i := 0 to Cat.QuantidadeTemplates - 1 do
    begin
      Tpl := Cat.ObterTemplate(i);
      Tema := ObterTemaPersonagem(Tpl.Id, '');
      AssertTrue(Tema.NomeTema <> '', 'Tema possui nome para ' + Tpl.Id);
      AssertTrue(Tema.Efeito <> efNenhum, 'Tema possui efeito proprio para ' + Tpl.Id);
    end;
  finally
    Cat.Free;
  end;

  Atm := TAtmosferaPersonagem.Create;
  try
    Atm.Configurar(ObterTemaPersonagem('katya-ivanev', ''));
    for k := 1 to 10 do
      Atm.Avancar(0.05);
    AssertTrue(Atm.ContarParticulas > 0, 'Atmosfera gera particulas apos configuracao');
    for k := 0 to Atm.ContarParticulas - 1 do
    begin
      P := Atm.ObterParticula(k);
      AssertTrue((P.X >= 0.0) and (P.X <= 1.0) and (P.Y >= 0.0) and (P.Y <= 1.0),
        'Particula dentro dos limites normalizados [0..1]');
    end;
  finally
    Atm.Free;
  end;

  Cod1 := GerarCodigoAleatorioOVS;
  Cod2 := GerarCodigoAleatorioOVS;
  AssertTrue(Pos('OVS-', Cod1) = 1, 'Codigo aleatorio comeca com OVS-');
  AssertEqInt(13, Length(Cod1), 'Codigo aleatorio possui 13 caracteres (OVS-XXXX-XXXX)');
  AssertTrue(Cod1 <> Cod2, 'Codigos gerados em sequencia nao se repetem');

  C := TCobaia.Create('Katya Demo', 12, 16);
  try
    C.PersonagemId := 'katya-ivanev';
    C.DefinirRetratoOverride('/tmp/katya_ferida.png', 'Ferido');
    JsonStr := CodificarFichaParaFirestoreJSON('mesa-demo', 'uid-demo', '', 'Mestre',
      '2026-12-18T18:00:00Z', '2026-12-18T18:00:00Z', C);
    JData := GetJSON(JsonStr);
    try
      AssertTrue((JData <> nil) and (JData is TJSONObject), 'Ficha codificada gera JSON objeto valido');
      AssertTrue(DecodificarFichaResumoFirestore(TJSONObject(JData), Resumo),
        'DecodificarFichaResumoFirestore decodifica payload gerado');
      AssertEqStr('Katya Demo', Resumo.Nome, 'Roundtrip cloud preserva Nome');
      AssertEqStr('katya-ivanev', Resumo.PersonagemId, 'Roundtrip cloud preserva PersonagemId');
      AssertEqInt(12, Resumo.VidaAtual, 'Roundtrip cloud preserva VidaAtual');
      AssertEqInt(12, Resumo.VidaMax, 'Roundtrip cloud preserva VidaMax');
      AssertEqInt(16, Resumo.SanidadeMax, 'Roundtrip cloud preserva SanidadeMax');
      AssertEqInt(1, Resumo.RetratoRevisao, 'Roundtrip cloud preserva RetratoRevisao');
      AssertEqStr('Ferido', Resumo.RetratoEstado, 'Roundtrip cloud preserva RetratoEstado');
    finally
      JData.Free;
    end;
  finally
    C.Free;
  end;

  JData := GetJSON(
    '{"name":"projects/p/databases/d/documents/mesas/m1/fichas/u1",' +
    '"fields":{"mesaId":{"stringValue":"m1"},"ownerId":{"stringValue":"u1"},' +
    '"personagemId":{"stringValue":"alan-batista"},"nome":{"stringValue":"Alan"},' +
    '"jogador":{"stringValue":"Renan"},"vidaAtual":{"integerValue":"4"},' +
    '"vidaMax":{"integerValue":"16"},"sanidadeAtual":{"integerValue":"10"},' +
    '"sanidadeMax":{"integerValue":"28"},"usaSanidade":{"booleanValue":true},' +
    '"rublos":{"integerValue":"90"},' +
    '"condicoes":{"arrayValue":{"values":[{"stringValue":"Sangrando"},{"stringValue":"Aflito"}]}}}}');
  try
    AssertTrue(DecodificarFichaResumoFirestore(TJSONObject(JData), Resumo),
      'DecodificarFichaResumoFirestore decodifica ficha com condicoes');
    AssertEqStr('Sangrando, Aflito', Resumo.Condicoes, 'Condicoes decodificadas e unidas com virgula');
  finally
    JData.Free;
  end;

  JCod := GetJSON(
    '{"name":"projects/p/databases/d/documents/mesas/m1/codigos_itens/OVS-TEST-9999",' +
    '"updateTime":"2026-12-18T18:00:00Z",' +
    '"fields":{"codigo":{"stringValue":"OVS-TEST-9999"},"mesaId":{"stringValue":"m1"},' +
    '"nomeItem":{"stringValue":"Rifle Tatico"},"largura":{"integerValue":"4"},' +
    '"altura":{"integerValue":"1"},"cor":{"integerValue":"65280"},' +
    '"imagemArquivo":{"stringValue":"assets/itens/rifle.png"},"descricao":{"stringValue":"Precisao"},' +
    '"quantidade":{"integerValue":"1"},"municaoAtual":{"integerValue":"20"},' +
    '"municaoMax":{"integerValue":"30"},"resgatado":{"booleanValue":false}}}');
  try
    AssertTrue(DecodificarCodigoItemFirestore(TJSONObject(JCod), CodItem),
      'DecodificarCodigoItemFirestore decodifica payload valido');
    AssertEqStr('OVS-TEST-9999', CodItem.Codigo, 'Codigo decodificado corretamente');
    AssertEqStr('Rifle Tatico', CodItem.NomeItem, 'NomeItem decodificado');
    AssertEqInt(4, CodItem.Largura, 'Largura decodificada');
    AssertEqInt(1, CodItem.Altura, 'Altura decodificada');
    AssertTrue(not CodItem.Resgatado, 'Resgatado False decodificado');
  finally
    JCod.Free;
  end;

  Cfg := Default(TFirebaseConfigOVS);
  Cfg.ApiKey := 'AIzaTestKey123';
  Cfg.AuthDomain := 'quadratic-invention-x5zxv.firebaseapp.com';
  Cfg.ProjectId := 'quadratic-invention-x5zxv';
  Cfg.DatabaseId := 'efugio-ovs-db';
  Html := MontarHTMLPopupLoginGoogle(Cfg, 'nonce123', 48721);
  AssertTrue(Pos('AIzaTestKey123', Html) > 0, 'HTML popup contem apiKey');
  AssertTrue(Pos('quadratic-invention-x5zxv.firebaseapp.com', Html) > 0, 'HTML popup contem authDomain');
  AssertTrue(Pos('nonce123', Html) > 0, 'HTML popup contem state nonce');
  AssertTrue(Pos('/callback', Html) > 0, 'HTML popup contem endpoint /callback');
end;

procedure TestBalanceamentoPermanente;
var
  Cat1, Cat2, Cat3: TGerenciadorCatalogoMesa;
  Tpl1, Tpl2, Tpl3: TPersonagemTemplate;
  C1, C2, C3: TCobaia;
  TempArq, MsgErro: string;
  Qtd: Integer;
  VidaOrig: Integer;
begin
  WriteLn('Running TestBalanceamentoPermanente...');
  TempArq := GetTempDir + 'test_ovs_balanceamento.json';
  if FileExists(TempArq) then DeleteFile(TempArq);

  Cat1 := TGerenciadorCatalogoMesa.Create;
  Cat2 := TGerenciadorCatalogoMesa.Create;
  Cat3 := TGerenciadorCatalogoMesa.Create;
  C1 := nil;
  C2 := nil;
  C3 := nil;
  try
    PopularCatalogoEfugio(Cat1);
    PopularCatalogoEfugio(Cat2);
    PopularCatalogoEfugio(Cat3);

    // Arquivo inexistente deve retornar True com 0 aplicados
    Qtd := -1;
    MsgErro := '';
    AssertTrue(CarregarBalanceamentoCatalogo(TempArq, Cat1, Qtd, MsgErro),
      'CarregarBalanceamentoCatalogo sem arquivo retorna True');
    AssertEqInt(0, Qtd, 'Sem arquivo: 0 aplicados');

    Tpl1 := Cat1.BuscarTemplate('alan-batista');
    AssertTrue(Tpl1 <> nil, 'Template alan-batista encontrado');
    VidaOrig := Tpl1.VidaMax;

    C1 := TCobaia.Create(Tpl1.NomeExibicao, Tpl1.VidaMax, Tpl1.SanidadeMax);
    Tpl1.AplicarEmCobaia(C1, 'Mestre', '', '', '');
    C1.VidaMax := 27;
    C1.SanidadeMax := 48;
    C1.Armadura.CRB := 7;
    C1.Movimento := 14;
    C1.Rublos := 321;
    C1.Cog.Inteligencia := 77;
    C1.Bat.AtirarLeves := 68;

    AtualizarTemplateComCobaia(Tpl1, C1);
    MsgErro := '';
    AssertTrue(SalvarBalanceamentoPersonagem(TempArq, Tpl1, MsgErro),
      'SalvarBalanceamentoPersonagem deve ter sucesso: ' + MsgErro);
    AssertTrue(FileExists(TempArq), 'Arquivo JSON de balanceamento criado');

    // Recarrega em catalogo novo (Cat2)
    Qtd := 0;
    MsgErro := '';
    AssertTrue(CarregarBalanceamentoCatalogo(TempArq, Cat2, Qtd, MsgErro),
      'CarregarBalanceamentoCatalogo deve ter sucesso: ' + MsgErro);
    AssertEqInt(1, Qtd, '1 personagem balanceado carregado');

    Tpl2 := Cat2.BuscarTemplate('alan-batista');
    AssertTrue(Tpl2 <> nil, 'Template alan-batista em Cat2');
    C2 := TCobaia.Create(Tpl2.NomeExibicao, Tpl2.VidaMax, Tpl2.SanidadeMax);
    Tpl2.AplicarEmCobaia(C2, 'Jogador', '', '', '');
    AssertEqInt(27, C2.VidaMax, 'VidaMax persistida');
    AssertEqInt(48, C2.SanidadeMax, 'SanidadeMax persistida');
    AssertEqInt(7, C2.Armadura.CRB, 'ArmCRB persistida');
    AssertEqInt(14, C2.Movimento, 'Movimento persistido');
    AssertEqInt(321, C2.Rublos, 'Rublos persistidos');
    AssertEqInt(77, C2.Cog.Inteligencia, 'Inteligencia persistida');
    AssertEqInt(68, C2.Bat.AtirarLeves, 'AtirarLeves persistida');

    // Remove balanceamento e verifica reversao em catalogo novo (Cat3)
    MsgErro := '';
    AssertTrue(RemoverBalanceamentoPersonagem(TempArq, 'alan-batista', MsgErro),
      'RemoverBalanceamentoPersonagem deve ter sucesso: ' + MsgErro);
    Qtd := -1;
    AssertTrue(CarregarBalanceamentoCatalogo(TempArq, Cat3, Qtd, MsgErro),
      'CarregarBalanceamentoCatalogo apos remocao retorna True');
    AssertEqInt(0, Qtd, 'Apos remocao: 0 aplicados');

    Tpl3 := Cat3.BuscarTemplate('alan-batista');
    C3 := TCobaia.Create(Tpl3.NomeExibicao, Tpl3.VidaMax, Tpl3.SanidadeMax);
    Tpl3.AplicarEmCobaia(C3, 'Jogador', '', '', '');
    AssertEqInt(VidaOrig, C3.VidaMax, 'VidaMax revertida ao valor original de fabrica');
  finally
    if FileExists(TempArq) then DeleteFile(TempArq);
    C1.Free;
    C2.Free;
    C3.Free;
    Cat1.Free;
    Cat2.Free;
    Cat3.Free;
  end;
end;

procedure TestCatalogoItensEDocs;
var
  Cat: TItemCatalogoArray;
  Counts: array[TCategoriaItemOVS] of Integer;
  c: TCategoriaItemOVS;
  i, DocCount, DocTestados: Integer;
  RootDir, FullPath, DocsDir, Tit: string;
  Pic: TPicture;
  SR: TSearchRec;
  DocFiles: TStringList;
begin
  WriteLn('Running TestCatalogoItensEDocs...');
  RootDir := GetCurrentDir;
  if not DirectoryExists(IncludeTrailingPathDelimiter(RootDir) + 'assets' + PathDelim + 'itens') then
    RootDir := ExpandFileName(ExtractFilePath(ParamStr(0)) + '..');

  Cat := ObterCatalogoItensMestre;
  AssertEqInt(80, Length(Cat), 'Catalogo de itens deve conter exatamente 80 itens');

  for c := Low(TCategoriaItemOVS) to High(TCategoriaItemOVS) do
    Counts[c] := 0;

  Pic := TPicture.Create;
  DocFiles := TStringList.Create;
  try
    for i := 0 to High(Cat) do
    begin
      Inc(Counts[Cat[i].Categoria]);
      AssertTrue(Trim(Cat[i].Nome) <> '', 'Item ' + IntToStr(i) + ' sem nome');
      AssertTrue(Cat[i].Largura >= 1, 'Item ' + Cat[i].Id + ' largura >= 1');
      AssertTrue(Cat[i].Altura >= 1, 'Item ' + Cat[i].Id + ' altura >= 1');
      FullPath := IncludeTrailingPathDelimiter(RootDir) + SetDirSeparators(Cat[i].ImagemArquivo);
      AssertTrue(FileExists(FullPath), 'Asset de item ausente: ' + FullPath);
      if FileExists(FullPath) then
      begin
        Pic.Clear;
        Pic.LoadFromFile(FullPath);
        AssertTrue((Pic.Width > 0) and (Pic.Height > 0), 'Falha ao decodificar sprite: ' + Cat[i].ImagemArquivo);
      end;
    end;

    AssertEqInt(6, Counts[ciAcessorios], 'Qtd ciAcessorios');
    AssertEqInt(24, Counts[ciArmasBrancas], 'Qtd ciArmasBrancas');
    AssertEqInt(26, Counts[ciArmasFogo], 'Qtd ciArmasFogo');
    AssertEqInt(3, Counts[ciArremessaveis], 'Qtd ciArremessaveis');
    AssertEqInt(1, Counts[ciCura], 'Qtd ciCura');
    AssertEqInt(3, Counts[ciExclusivoLoja], 'Qtd ciExclusivoLoja');
    AssertEqInt(15, Counts[ciItensChave], 'Qtd ciItensChave');
    AssertEqInt(2, Counts[ciUtilidade], 'Qtd ciUtilidade');

    DocsDir := IncludeTrailingPathDelimiter(RootDir) + 'assets' + PathDelim + 'documentos';
    AssertTrue(DirectoryExists(DocsDir), 'Pasta assets/documentos deve existir');
    DocCount := 0;
    if FindFirst(IncludeTrailingPathDelimiter(DocsDir) + '*.jpg', faAnyFile, SR) = 0 then
    begin
      try
        repeat
          if (SR.Attr and faDirectory) = 0 then
          begin
            DocFiles.Add(IncludeTrailingPathDelimiter(DocsDir) + SR.Name);
            Inc(DocCount);
          end;
        until FindNext(SR) <> 0;
      finally
        FindClose(SR);
      end;
    end;
    DocFiles.Sort;
    AssertEqInt(70, DocCount, 'Pasta assets/documentos deve conter exatamente 70 JPGs unicos');

    // Decodifica 10 documentos representativos espacados (inclui inicio, meio e fim)
    DocTestados := 0;
    if DocFiles.Count > 0 then
    begin
      for i := 0 to 9 do
      begin
        FullPath := DocFiles[(i * (DocFiles.Count - 1)) div 9];
        Pic.Clear;
        Pic.LoadFromFile(FullPath);
        AssertTrue((Pic.Width > 0) and (Pic.Height > 0), 'Falha ao decodificar doc JPG: ' + ExtractFileName(FullPath));
        Inc(DocTestados);
      end;
    end;
    AssertEqInt(10, DocTestados, '10 documentos JPG decodificados');

    // Validacao de formatacao de titulos (sem inventar lore para sem-titulo)
    AssertEqStr('Jornal MBQ Traduzida',
      FormatarTituloDocumentoAsset('assets/documentos/jornal-mbq-traduzida.jpg'),
      'FormatarTituloDocumentoAsset jornal MBQ');
    AssertEqStr('PDE 3',
      FormatarTituloDocumentoAsset('assets/documentos/pde-3.jpg'),
      'FormatarTituloDocumentoAsset PDE 3');
    Tit := FormatarTituloDocumentoAsset('assets/documentos/178-sem-titulo-20231120150809.jpg');
    AssertTrue(Pos('[Sem título]', Tit) > 0, 'Doc sem titulo deve manter rotulo neutro [Sem título]: ' + Tit);
  finally
    DocFiles.Free;
    Pic.Free;
  end;
end;

procedure TestArmadurasAnatomicas;
var
  C, CLoad, CLegacy: TCobaia;
  P, Lido: TPecaArmadura;
  z: TZonaArmadura;
  BCON, BPER, BCOR, BFIS, BCRB: Integer;
  TempArq, LegacyArq: string;
  SL: TStringList;
  Parser: TJSONParser;
  JData: TJSONData;
  DanoFinal: Integer;
  AchouHist: Boolean;
  i: Integer;
begin
  WriteLn('Running TestArmadurasAnatomicas...');
  TempArq := GetTempDir + 'test_ovs_armaduras_v6.rpg';
  LegacyArq := GetTempDir + 'test_ovs_armaduras_legacy.rpg';
  C := TCobaia.Create('Cobaia Blindada', 20, 20);
  CLoad := TCobaia.Create('Vazia', 1, 1);
  CLegacy := TCobaia.Create('VaziaLegacy', 1, 1);
  try
    // 1. Todas as 6 zonas comecam vazias e intactas
    for z := Low(TZonaArmadura) to High(TZonaArmadura) do
    begin
      Lido := C.ObterPecaArmadura(z);
      AssertEqStr('', Lido.Nome, 'Zona inicial vazia: ' + ZonaArmaduraParaSlug(z));
      AssertTrue(Lido.Estado = eaIntacta, 'Zona inicial intacta: ' + ZonaArmaduraParaSlug(z));
    end;
    C.CalcularBonusArmadurasCorpo(BCON, BPER, BCOR, BFIS, BCRB);
    AssertEqInt(0, BCON + BPER + BCOR + BFIS + BCRB, 'Bonus inicial total zero');

    // 2. Equipar 3 pecas (Intacta, Danificada, Destruida)
    P.Nome := 'Máscara de Gás';
    P.Estado := eaIntacta;
    P.CON := 1; P.PER := 1; P.COR := 0; P.FIS := 2; P.CRB := 0;
    P.Observacao := 'Filtro integro';
    C.DefinirPecaArmadura(zaCabeca, P);

    P.Nome := 'Colete Balístico';
    P.Estado := eaDanificada;
    P.CON := 3; P.PER := 4; P.COR := 2; P.FIS := 1; P.CRB := 0;
    P.Observacao := 'Placa trincada';
    C.DefinirPecaArmadura(zaTronco, P);

    P.Nome := 'Braçadeira';
    P.Estado := eaDestruida;
    P.CON := 2; P.PER := 2; P.COR := 2; P.FIS := 2; P.CRB := 2;
    P.Observacao := 'Quebrada';
    C.DefinirPecaArmadura(zaBracoEsq, P);

    // Bonus individual
    AssertTrue(C.BonusArmaduraZona(zaCabeca, BCON, BPER, BCOR, BFIS, BCRB), 'Cabeca intacta ativa');
    AssertEqInt(1, BCON, 'Cabeca CON');
    AssertEqInt(1, BPER, 'Cabeca PER');
    AssertEqInt(2, BFIS, 'Cabeca FIS');

    AssertTrue(C.BonusArmaduraZona(zaTronco, BCON, BPER, BCOR, BFIS, BCRB), 'Tronco danificado ativo');
    AssertEqInt(1, BCON, 'Tronco danif CON floor(3/2)=1');
    AssertEqInt(2, BPER, 'Tronco danif PER floor(4/2)=2');
    AssertEqInt(1, BCOR, 'Tronco danif COR floor(2/2)=1');
    AssertEqInt(0, BFIS, 'Tronco danif FIS floor(1/2)=0');

    AssertTrue(not C.BonusArmaduraZona(zaBracoEsq, BCON, BPER, BCOR, BFIS, BCRB), 'Braco destruido inativo');
    AssertEqInt(0, BCON + BPER + BCOR + BFIS + BCRB, 'Braco destruido bonus zero');

    // Soma total
    C.CalcularBonusArmadurasCorpo(BCON, BPER, BCOR, BFIS, BCRB);
    AssertEqInt(2, BCON, 'Soma CON');
    AssertEqInt(3, BPER, 'Soma PER');
    AssertEqInt(1, BCOR, 'Soma COR');
    AssertEqInt(2, BFIS, 'Soma FIS');
    AssertEqInt(0, BCRB, 'Soma CRB');

    // 3. Base + BonusCorpo e AplicarDano
    C.Armadura.PER := 2;
    AssertEqInt(5, C.ObterResistenciaEfetiva(tdPerfurante), 'Res efetiva PER = base(2) + bonus(3)');
    AssertEqInt(0, C.ObterResistenciaEfetiva(tdIgnoraArmadura), 'IgnoraArmadura sempre 0');

    DanoFinal := C.AplicarDano(8, tdPerfurante, 'Tiro de teste');
    AssertEqInt(3, DanoFinal, 'DanoFinal = 8 - 5 = 3');
    AssertEqInt(17, C.VidaAtual, 'VidaAtual = 20 - 3 = 17');

    // 4. AlterarEstadoArmadura atualiza e registra historico
    C.AlterarEstadoArmadura(zaCabeca, eaDanificada);
    AssertTrue(C.ObterPecaArmadura(zaCabeca).Estado = eaDanificada, 'Cabeca alterada para Danificada');
    AchouHist := False;
    for i := 0 to C.Historico.Count - 1 do
      if Pos('Máscara de Gás', C.Historico[i]) > 0 then
        AchouHist := True;
    AssertTrue(AchouHist, 'AlterarEstadoArmadura deve registrar no Historico');

    // 5. Roundtrip schemaVersion = 6
    C.SalvarEmArquivo(TempArq);
    SL := TStringList.Create;
    try
      SL.LoadFromFile(TempArq);
      Parser := TJSONParser.Create(SL.Text, [joUTF8]);
      try
        JData := Parser.Parse;
        try
          AssertEqInt(TCobaia.SCHEMA_VERSION_ATUAL, TJSONObject(JData).Get('schemaVersion', -1), 'schemaVersion deve ser atual');
        finally
          JData.Free;
        end;
      finally
        Parser.Free;
      end;
    finally
      SL.Free;
    end;

    CLoad.CarregarDeArquivo(TempArq);
    Lido := CLoad.ObterPecaArmadura(zaCabeca);
    AssertEqStr('Máscara de Gás', Lido.Nome, 'Roundtrip Cabeca Nome');
    AssertTrue(Lido.Estado = eaDanificada, 'Roundtrip Cabeca Estado');
    AssertEqInt(2, Lido.FIS, 'Roundtrip Cabeca FIS');
    AssertEqStr('Filtro integro', Lido.Observacao, 'Roundtrip Cabeca Obs');

    Lido := CLoad.ObterPecaArmadura(zaTronco);
    AssertEqStr('Colete Balístico', Lido.Nome, 'Roundtrip Tronco Nome');
    AssertTrue(Lido.Estado = eaDanificada, 'Roundtrip Tronco Estado');
    AssertEqInt(4, Lido.PER, 'Roundtrip Tronco PER');

    Lido := CLoad.ObterPecaArmadura(zaBracoEsq);
    AssertEqStr('Braçadeira', Lido.Nome, 'Roundtrip BracoEsq Nome');
    AssertTrue(Lido.Estado = eaDestruida, 'Roundtrip BracoEsq Estado');

    AssertEqStr('', CLoad.ObterPecaArmadura(zaPernas).Nome, 'Roundtrip Pernas vazia');

    // 6. Compatibilidade legada (sem ArmadurasCorpo)
    SL := TStringList.Create;
    try
      SL.Text := '{"schemaVersion":5,"Nome":"Legado","VidaMax":10,"VidaAtual":10,"SanMax":10,"SanAtual":10}';
      SL.SaveToFile(LegacyArq);
    finally
      SL.Free;
    end;
    CLegacy.CarregarDeArquivo(LegacyArq);
    for z := Low(TZonaArmadura) to High(TZonaArmadura) do
    begin
      AssertEqStr('', CLegacy.ObterPecaArmadura(z).Nome, 'Legado zona vazia');
      AssertTrue(CLegacy.ObterPecaArmadura(z).Estado = eaIntacta, 'Legado zona intacta');
    end;
  finally
    if FileExists(TempArq) then DeleteFile(TempArq);
    if FileExists(LegacyArq) then DeleteFile(LegacyArq);
    C.Free;
    CLoad.Free;
    CLegacy.Free;
  end;
end;

procedure TestDurabilidadeArmas;
var
  C, CLoad, CLegacy: TCobaia;
  ItemComum, Faca, Carregada: TItem;
  Quebrou, AchouQuebra: Boolean;
  Msg, TempArq, LegacyArq: string;
  SL: TStringList;
  Parser: TJSONParser;
  JData: TJSONData;
  i: Integer;
begin
  C := TCobaia.Create('TesteDurab', 20, 20);
  CLoad := TCobaia.Create('L', 10, 10);
  CLegacy := TCobaia.Create('G', 10, 10);
  TempArq := GetTempFileName('', 'ovs_dur_');
  LegacyArq := GetTempFileName('', 'ovs_dur_leg_');
  try
    // 1. Item comum (sem durabilidade)
    C.AddItem('Lanterna', 1, 1, 0, 0, clGray);
    ItemComum := C.ObterItemNaPosicao(0, 0);
    AssertEqInt(0, ItemComum.DurabilidadeMax, 'Default DurabilidadeMax = 0');
    AssertEqInt(0, ItemComum.DurabilidadeAtual, 'Default DurabilidadeAtual = 0');
    AssertTrue(not ItemComum.DurabilidadeVisivel, 'Default DurabilidadeVisivel = False');
    AssertTrue(not C.ItemQuebrado(ItemComum), 'Item comum nao esta quebrado');
    AssertTrue(not C.DesgastarArma(ItemComum, Quebrou, 'Teste'), 'Item comum nao desgasta');
    AssertTrue(not Quebrou, 'Item comum nao quebra');

    // 2. Arma branca 2/2 equipada (oculta ao jogador)
    C.AddItem('Faca', 2, 1, 1, 0, clSilver);
    Faca := C.ObterItemNaPosicao(1, 0);
    Faca.DurabilidadeMax := 2;
    Faca.DurabilidadeAtual := 2;
    Faca.DurabilidadeVisivel := False;
    Faca.Equipado := True;

    AssertTrue(C.ObterArmaEquipadaComDurabilidade = Faca, 'Deve encontrar faca equipada');

    // 3. Primeiro desgaste (100 natural): 2 -> 1
    AssertTrue(C.DesgastarArma(Faca, Quebrou, '100 natural em Luta'), 'Primeiro desgaste deve ocorrer');
    AssertTrue(not Quebrou, 'Nao deve quebrar em 1/2');
    AssertEqInt(1, Faca.DurabilidadeAtual, 'Durabilidade deve ir para 1');
    AssertTrue(Faca.Equipado, 'Faca continua equipada em 1/2');

    // 4. Segundo desgaste: 1 -> 0 (quebra e desequipa)
    AssertTrue(C.DesgastarArma(Faca, Quebrou, '100 natural em Luta'), 'Segundo desgaste deve ocorrer');
    AssertTrue(Quebrou, 'Deve quebrar ao chegar em 0');
    AssertEqInt(0, Faca.DurabilidadeAtual, 'Durabilidade deve ir para 0');
    AssertTrue(not Faca.Equipado, 'Arma quebrada deve ser desequipada');
    AssertTrue(C.ItemQuebrado(Faca), 'ItemQuebrado deve ser True');
    AssertTrue(C.ObterArmaEquipadaComDurabilidade = nil, 'Nenhuma arma equipada valida');
    AssertTrue(not C.UsarItem(Faca, Msg), 'UsarItem deve bloquear arma quebrada');
    AssertTrue(Pos('quebrado', Msg) > 0, 'Mensagem deve indicar item quebrado');
    AssertTrue(not C.DesgastarArma(Faca, Quebrou, 'Extra'), 'Nao desgasta arma ja quebrada');

    AchouQuebra := False;
    for i := 0 to C.Historico.Count - 1 do
      if Pos('ARMA QUEBRADA', C.Historico[i]) > 0 then
        AchouQuebra := True;
    AssertTrue(AchouQuebra, 'Historico deve registrar ARMA QUEBRADA');

    // 5. Roundtrip JSON v7 (com arma intacta visivel + arma quebrada oculta)
    Faca.DurabilidadeMax := 3;
    Faca.DurabilidadeAtual := 2;
    Faca.DurabilidadeVisivel := True;
    C.SalvarEmArquivo(TempArq);

    SL := TStringList.Create;
    try
      SL.LoadFromFile(TempArq);
      Parser := TJSONParser.Create(SL.Text, [joUTF8]);
      try
        JData := Parser.Parse;
        try
          AssertEqInt(7, TJSONObject(JData).Get('schemaVersion', -1), 'schemaVersion deve ser 7');
        finally
          JData.Free;
        end;
      finally
        Parser.Free;
      end;
    finally
      SL.Free;
    end;

    CLoad.CarregarDeArquivo(TempArq);
    Carregada := CLoad.ObterItemNaPosicao(1, 0);
    AssertTrue(Carregada <> nil, 'Faca recarregada deve existir');
    AssertEqInt(3, Carregada.DurabilidadeMax, 'Roundtrip DurabilidadeMax');
    AssertEqInt(2, Carregada.DurabilidadeAtual, 'Roundtrip DurabilidadeAtual');
    AssertTrue(Carregada.DurabilidadeVisivel, 'Roundtrip DurabilidadeVisivel');

    // 6. Compatibilidade legada (item sem chaves de durabilidade)
    SL := TStringList.Create;
    try
      SL.Text := '{"schemaVersion":6,"Nome":"Legado","VidaMax":10,"VidaAtual":10,"SanMax":10,"SanAtual":10,' +
        '"Inventario":[{"Nome":"Canivete","Largura":1,"Altura":1,"X":0,"Y":0,"Cor":0}]}';
      SL.SaveToFile(LegacyArq);
    finally
      SL.Free;
    end;
    CLegacy.CarregarDeArquivo(LegacyArq);
    Carregada := CLegacy.ObterItemNaPosicao(0, 0);
    AssertTrue(Carregada <> nil, 'Item legado deve existir');
    AssertEqInt(0, Carregada.DurabilidadeMax, 'Legado DurabilidadeMax = 0');
    AssertEqInt(0, Carregada.DurabilidadeAtual, 'Legado DurabilidadeAtual = 0');
    AssertTrue(not Carregada.DurabilidadeVisivel, 'Legado DurabilidadeVisivel = False');
  finally
    if FileExists(TempArq) then DeleteFile(TempArq);
    if FileExists(LegacyArq) then DeleteFile(LegacyArq);
    C.Free;
    CLoad.Free;
    CLegacy.Free;
  end;
end;

procedure TestCloudResumoArmaduraEArmas;
var
  C: TCobaia;
  Peca: TPecaArmadura;
  Arma: TItem;
  JsonStr: string;
  JData, JLeg: TJSONData;
  Resumo: TCloudFichaResumo;
begin
  WriteLn('Running TestCloudResumoArmaduraEArmas...');
  C := TCobaia.Create('CobaiaSync', 18, 20);
  try
    // Armadura anatômica: intacta, danificada e destruída
    FillChar(Peca, SizeOf(Peca), 0);
    Peca.Nome := 'Máscara de Gás';
    Peca.Estado := eaIntacta;
    Peca.FIS := 2;
    C.DefinirPecaArmadura(zaCabeca, Peca);

    FillChar(Peca, SizeOf(Peca), 0);
    Peca.Nome := 'Colete';
    Peca.Estado := eaDanificada;
    Peca.PER := 4;
    C.DefinirPecaArmadura(zaTronco, Peca);

    FillChar(Peca, SizeOf(Peca), 0);
    Peca.Nome := 'Braçadeira';
    Peca.Estado := eaDestruida;
    Peca.COR := 2;
    C.DefinirPecaArmadura(zaBracoEsq, Peca);

    // Armas com durabilidade (uma equipada 1/2 e outra quebrada 0/2) + item comum
    C.AddItem('Lanterna', 1, 1, 0, 0, clGray);
    C.AddItem('Faca', 2, 1, 1, 0, clSilver);
    Arma := C.ObterItemNaPosicao(1, 0);
    Arma.DurabilidadeMax := 2;
    Arma.DurabilidadeAtual := 1;
    Arma.DurabilidadeVisivel := False;
    Arma.Equipado := True;

    C.AddItem('Machado', 2, 1, 0, 1, clMaroon);
    Arma := C.ObterItemNaPosicao(0, 1);
    Arma.DurabilidadeMax := 2;
    Arma.DurabilidadeAtual := 0;
    Arma.DurabilidadeVisivel := False;
    Arma.Equipado := False;

    JsonStr := CodificarFichaParaFirestoreJSON('mesa-01', 'uid-01', '', '',
      '2026-12-28T00:00:00Z', '2026-12-28T00:00:00Z', C);
    JData := GetJSON(JsonStr);
    try
      AssertTrue(DecodificarFichaResumoFirestore(TJSONObject(JData), Resumo), 'DecodificarFichaResumoFirestore deve retornar True');
      AssertTrue(Pos('Máscara de Gás (OK)', Resumo.ResumoArmaduras) > 0, 'ResumoArmaduras deve conter Máscara OK');
      AssertTrue(Pos('Colete (DAN 50%)', Resumo.ResumoArmaduras) > 0, 'ResumoArmaduras deve conter Colete DAN 50%');
      AssertTrue(Pos('Braçadeira (DESTR)', Resumo.ResumoArmaduras) > 0, 'ResumoArmaduras deve conter Braçadeira DESTR');
      AssertTrue(Pos('Faca [1/2', Resumo.ResumoArmasDurab) > 0, 'ResumoArmasDurab deve conter Faca 1/2');
      AssertTrue(Pos('EQP', Resumo.ResumoArmasDurab) > 0, 'ResumoArmasDurab deve marcar Faca EQP');
      AssertTrue(Pos('Machado [0/2 • QUEBRADA]', Resumo.ResumoArmasDurab) > 0, 'ResumoArmasDurab deve conter Machado QUEBRADA');
      AssertTrue(Pos('Lanterna', Resumo.ResumoArmasDurab) = 0, 'Item sem durabilidade nao deve entrar em ResumoArmasDurab');
    finally
      JData.Free;
    end;

    // Compatibilidade legada: documento sem armadurasCorpo / armasDurabilidade
    JLeg := GetJSON('{"fields":{"ownerId":{"stringValue":"uid-leg"},"nome":{"stringValue":"Legado"},"resumoFichaJson":{"stringValue":"{\"itensQtd\":2}"}}}');
    try
      AssertTrue(DecodificarFichaResumoFirestore(TJSONObject(JLeg), Resumo), 'Legado deve decodificar com sucesso');
      AssertEqStr('', Resumo.ResumoArmaduras, 'Legado ResumoArmaduras vazio');
      AssertEqStr('', Resumo.ResumoArmasDurab, 'Legado ResumoArmasDurab vazio');
    finally
      JLeg.Free;
    end;
  finally
    C.Free;
  end;
end;

procedure TestTokensVisuaisEFontes;
var
  DirRepo: string;
  Tema: TTemaPersonagemOVS;
begin
  ResetarPaletaVisual;
  AssertTrue(TokChapa = RGBToColor($16, $18, $1B), 'TokChapa hex #16181B');
  AssertTrue(TokPoco = RGBToColor($0C, $0D, $0F), 'TokPoco hex #0C0D0F');
  AssertTrue(TokOsso = RGBToColor($D6, $D0, $C2), 'TokOsso hex #D6D0C2');
  AssertTrue(TokChumbo = RGBToColor($7C, $80, $88), 'TokChumbo hex #7C8088');
  AssertTrue(TokSangue = RGBToColor($9C, $14, $1A), 'TokSangue hex #9C141A');
  AssertTrue(TokLatao = RGBToColor($8C, $75, $47), 'TokLatao hex #8C7547');

  // Tingimento de tema deve preservar acento do tema e reset restaurar padrao,
  // mas tokens clinicos do monitor vital NUNCA mudam com tema roxo do personagem
  Tema := ObterTemaPadraoEfugio;
  Tema.CorAcento := RGBToColor(148, 52, 186);
  Tema.CorAcentoVivo := RGBToColor(178, 72, 216);
  Tema.CorAcentoEscuro := RGBToColor(54, 18, 72);
  AplicarPaletaTemaVisual(Tema);
  AssertTrue(TokCrimson = RGBToColor(148, 52, 186), 'AplicarPaletaTemaVisual altera TokCrimson');
  AssertTrue(TokVitalNormal = RGBToColor(58, 178, 92), 'TokVitalNormal permanece verde hospitalar com tema roxo');
  AssertTrue(TokVitalCritico = RGBToColor(186, 28, 34), 'TokVitalCritico permanece vermelho clinico com tema roxo');
  AssertTrue(TokVitalVidaBar = RGBToColor(156, 20, 26), 'TokVitalVidaBar permanece Sangue Arterial com tema roxo');
  ResetarPaletaVisual;
  AssertTrue(TokCrimson = TokSangue, 'ResetarPaletaVisual restaura TokSangue');

  // Modo fallback forcado deve retornar fontes nativas
  AssertTrue(not InicializarFontesVisuais(GetCurrentDir, True), 'ForcarFallback retorna False');
  AssertTrue(FontesUsandoFallback, 'FontesUsandoFallback = True quando forcado');
  AssertEqStr(FonteFallbackNome(fpDisplay), FonteNome(fpDisplay), 'Fallback Display');
  AssertEqStr(FonteFallbackNome(fpTexto), FonteNome(fpTexto), 'Fallback Texto');
  AssertEqStr(FonteFallbackNome(fpDado), FonteNome(fpDado), 'Fallback Dado');

  // Carga das fontes OFL embarcadas a partir da pasta do repositorio
  DirRepo := ExpandFileName(ExtractFilePath(ParamStr(0)) + '..');
  AssertTrue(InicializarFontesVisuais(DirRepo, False), 'InicializarFontesVisuais deve carregar TTFs embarcados');
  AssertTrue(not FontesUsandoFallback, 'FontesUsandoFallback = False quando TTFs carregados');
  AssertEqStr('Barlow Condensed', FonteNome(fpDisplay), 'Display embarcada');
  AssertEqStr('Noto Sans', FonteNome(fpTexto), 'Texto embarcada');
  AssertEqStr('Courier Prime', FonteNome(fpDado), 'Dado embarcada');
end;

procedure TestRealceSilhuetaMaleta;
var
  PicAlpha, PicOpaco: TPicture;
  Intf: TLazIntfImage;
  Desc: TRawImageDescription;
  PngA, PngO, ResA, ResO: TPortableNetworkGraphic;
  x, y, Pad: Integer;
  Gerou: Boolean;
  C: TFPColor;
begin
  // 1. Configuracao de cor e espessura em lugar unico (com clamping 1..8)
  ResetarConfigRealceSilhueta;
  AssertTrue(RealceSilhuetaCor = TokSangue, 'Cor padrao do realce e TokSangue');
  AssertEqInt(TOK_REALCE_SILHUETA_ESP_PADRAO, RealceSilhuetaEspessura, 'Espessura padrao do realce = 2');
  DefinirConfigRealceSilhueta(RGBToColor(200, 30, 40), 12);
  AssertEqInt(TOK_REALCE_SILHUETA_ESP_MAX, RealceSilhuetaEspessura, 'Espessura clamp maximo = 8');
  DefinirConfigRealceSilhueta(RGBToColor(200, 30, 40), 0);
  AssertEqInt(TOK_REALCE_SILHUETA_ESP_MIN, RealceSilhuetaEspessura, 'Espessura clamp minimo = 1');
  ResetarConfigRealceSilhueta;

  // 2. PNG 32x32 com quadrado opaco central 12x12 e fundo transparente -> deve gerar realce
  PicAlpha := TPicture.Create;
  PicOpaco := TPicture.Create;
  try
    Desc.Init_BPP32_B8G8R8A8_BIO_TTB(32, 32);
    Intf := TLazIntfImage.Create(32, 32);
    try
      Intf.DataDescription := Desc;
      for y := 0 to 31 do
        for x := 0 to 31 do
        begin
          if (x >= 10) and (x <= 21) and (y >= 10) and (y <= 21) then
          begin
            C.Red := $8000; C.Green := $8000; C.Blue := $8000; C.Alpha := $FFFF;
          end
          else
          begin
            C.Red := 0; C.Green := 0; C.Blue := 0; C.Alpha := 0;
          end;
          Intf.Colors[x, y] := C;
        end;
      PngA := TPortableNetworkGraphic.Create;
      try
        PngA.LoadFromIntfImage(Intf);
        PicAlpha.Assign(PngA);
      finally
        PngA.Free;
      end;
    finally
      Intf.Free;
    end;

    ResA := GerarSpriteComRealceSilhueta(PicAlpha, 32, 32, TokSangue, 2, Gerou, Pad, False);
    try
      AssertTrue(ResA <> nil, 'Sprite com alfa gera PNG');
      AssertTrue(Gerou, 'Sprite com alfa gera realce');
      AssertEqInt(2, Pad, 'Padding do realce = 2px');
      AssertEqInt(36, ResA.Width, 'Largura com padding = 32 + 4');
      AssertEqInt(36, ResA.Height, 'Altura com padding = 32 + 4');
    finally
      ResA.Free;
    end;

    // 2b. Rotacao 90° horario acompanha imagem + realce
    ResA := GerarSpriteComRealceSilhueta(PicAlpha, 16, 48, TokSangue, 2, Gerou, Pad, True);
    try
      AssertTrue(ResA <> nil, 'Sprite rotacionado 90 gera PNG');
      AssertTrue(Gerou, 'Sprite rotacionado 90 gera realce');
      AssertEqInt(2, Pad, 'Padding do realce rotacionado = 2px');
      AssertEqInt(20, ResA.Width, 'Largura rotacionada com padding = 16 + 4');
      AssertEqInt(52, ResA.Height, 'Altura rotacionada com padding = 48 + 4');
    finally
      ResA.Free;
    end;

    // 3. PNG 32x32 totalmente opaco (sem alfa util) -> sem realce, sem quebrar
    Intf := TLazIntfImage.Create(32, 32);
    try
      Intf.DataDescription := Desc;
      C.Red := $7000; C.Green := $7000; C.Blue := $7000; C.Alpha := $FFFF;
      for y := 0 to 31 do
        for x := 0 to 31 do
          Intf.Colors[x, y] := C;
      PngO := TPortableNetworkGraphic.Create;
      try
        PngO.LoadFromIntfImage(Intf);
        PicOpaco.Assign(PngO);
      finally
        PngO.Free;
      end;
    finally
      Intf.Free;
    end;

    ResO := GerarSpriteComRealceSilhueta(PicOpaco, 32, 32, TokSangue, 2, Gerou, Pad);
    try
      AssertTrue(ResO <> nil, 'Sprite opaco ainda retorna PNG escalado valido');
      AssertTrue(not Gerou, 'Sprite opaco NAO gera realce');
      AssertEqInt(0, Pad, 'Sprite opaco tem padding 0');
      AssertEqInt(32, ResO.Width, 'Largura opaca preservada = 32');
      AssertEqInt(32, ResO.Height, 'Altura opaca preservada = 32');
    finally
      ResO.Free;
    end;
  finally
    PicAlpha.Free;
    PicOpaco.Free;
  end;
end;

procedure TestTarjaCensuraESlotsBloqueados;
var
  C, C2: TCobaia;
  Arq: string;
begin
  Arq := IncludeTrailingPathDelimiter(GetTempDir) + 'test_tarja_slots_efugio.json';
  C := TCobaia.Create('TesteTarja', 12, 50);
  C2 := TCobaia.Create('Vazia', 10, 40);
  try
    // Documentos: bloqueado vs descoberto
    C.AddDocumento('Doc Bloqueado', 'doc1.png', True);
    C.AddDocumento('Doc Descoberto', 'doc2.png', False);
    AssertTrue(C.ObterDocumento(0).Bloqueado, 'Doc 0 nasce bloqueado');
    AssertTrue(not C.ObterDocumento(1).Bloqueado, 'Doc 1 nasce descoberto');

    // Slots bloqueados impedem EspacoLivre
    AssertTrue(C.EspacoLivre(2, 2, 2, 8, nil), 'Area 2x2 livre antes de bloquear');
    C.DefinirSlotBloqueado(3, 9, True);
    AssertTrue(C.SlotEstaBloqueado(3, 9), 'Slot (3,9) marcado bloqueado');
    AssertTrue(not C.EspacoLivre(2, 2, 2, 8, nil), 'EspacoLivre bloqueia sobreposicao em slot bloqueado');
    AssertTrue(C.EspacoLivre(2, 2, 0, 8, nil), 'Area adjacente sem bloqueio segue livre');

    // Round-trip no save preservando Bloqueado e SlotsBloqueados
    C.SalvarEmArquivo(Arq);
    C2.CarregarDeArquivo(Arq);
    AssertEqInt(2, C2.QuantidadeDocumentos, 'Round-trip preserva 2 documentos');
    AssertTrue(C2.ObterDocumento(0).Bloqueado, 'Round-trip preserva Doc 0 bloqueado');
    AssertTrue(not C2.ObterDocumento(1).Bloqueado, 'Round-trip preserva Doc 1 descoberto');
    AssertTrue(C2.SlotEstaBloqueado(3, 9), 'Round-trip preserva slot bloqueado (3,9)');
    AssertTrue(not C2.SlotEstaBloqueado(0, 0), 'Round-trip mantem slot (0,0) desbloqueado');

    // Desbloquear libera EspacoLivre novamente
    C2.DefinirSlotBloqueado(3, 9, False);
    AssertTrue(C2.EspacoLivre(2, 2, 2, 8, nil), 'Desbloquear slot libera EspacoLivre');
  finally
    C.Free;
    C2.Free;
    if FileExists(Arq) then DeleteFile(Arq);
  end;
end;

procedure TestApresentacaoCobaiaEFatia6;
var
  Ger: TGerenciadorCatalogoMesa;
  Rob, Tal, Wil, Bri, Jos: TPersonagemTemplate;
  SL: TStringList;
  TemDet, TemSec, PerCens: Boolean;
  Txt: string;
begin
  Ger := TGerenciadorCatalogoMesa.Create;
  SL := TStringList.Create;
  try
    PopularCatalogoEfugio(Ger);

    // 1. Robert Nanini: descricao literal do Discord + melhores pericias + nomes das habilidades sem descricao
    Rob := Ger.BuscarTemplate('robert-nanini');
    AssertTrue(Rob <> nil, 'Template robert-nanini encontrado');
    AssertTrue(Pos('1.60m/20 Anos/Austro-húngaro/Leal Bom', Rob.Conceito) = 1, 'Robert Nanini usa descricao literal do Discord');
    SL.Clear;
    Rob.FormatarPericiasParaUI(puJogador, False, SL, PerCens);
    AssertEqInt(1, SL.Count, 'Apresentacao exibe apenas 1 linha resumo de melhores pericias');
    AssertTrue(not PerCens, 'Robert Nanini nao tem pericias censuradas');
    AssertTrue(Pos('Avaliação (80)', SL.Text) > 0, 'Melhores pericias inclui Avaliacao (80)');
    AssertTrue(Pos('Curiosidades (75)', SL.Text) > 0, 'Melhores pericias inclui Curiosidades (75)');
    AssertTrue(Pos('Medicina', SL.Text) = 0, 'Apresentacao nao expoe pericias baixas da ficha');

    SL.Clear;
    Rob.FormatarHabilidadesParaUI(puJogador, False, '', SL, TemDet, TemSec);
    Txt := SL.Text;
    AssertTrue(TemDet, 'Apresentacao marca detalhes de habilidades como censurados');
    AssertTrue(Pos('Colecionador', Txt) > 0, 'Nome Colecionador visivel na apresentacao');
    AssertTrue(Pos('Teia de Sangue', Txt) > 0, 'Nome Teia de Sangue visivel na apresentacao');
    AssertTrue(Pos('Manipulação', Txt) > 0, 'Nome Manipulacao visivel na apresentacao');
    AssertTrue(Pos('Conhecimento Oculto', Txt) > 0, 'Nome Conhecimento Oculto visivel na apresentacao');
    AssertTrue(Pos('relíquias', Txt) = 0, 'Descricao de Colecionador NAO vaza antes de descobrir');
    AssertTrue(Pos('trilhas', Txt) = 0, 'Descricao de Teia de Sangue NAO vaza antes de descobrir');

    // Apos confirmar (ou no Mestre), lista completa e detalhes aparecem
    SL.Clear;
    Rob.FormatarPericiasParaUI(puJogador, True, SL, PerCens);
    AssertTrue(SL.Count > 3, 'Ficha assumida exibe lista completa de pericias');
    SL.Clear;
    Rob.FormatarHabilidadesParaUI(puMestre, False, '', SL, TemDet, TemSec);
    AssertTrue(not TemDet, 'Mestre ve habilidades sem censura');
    AssertTrue(Pos('relíquias', SL.Text) > 0, 'Mestre ve descricao completa de Colecionador');

    // 2. Talar: descricao literal do Discord + habilidades integralmente ??? na apresentacao
    Tal := Ger.BuscarTemplate('talar');
    AssertTrue(Tal <> nil, 'Template talar encontrado');
    AssertTrue(Pos('1.77m/Idade desconhecida/Neutro Bom', Tal.Conceito) = 1, 'Talar usa descricao literal do Discord');
    SL.Clear;
    Tal.FormatarHabilidadesParaUI(puJogador, False, '', SL, TemDet, TemSec);
    Txt := SL.Text;
    AssertTrue((not TemDet) and TemSec, 'Talar tem habilidades integralmente ??? na apresentacao');
    AssertEqInt(1, SL.Count, 'Talar exibe apenas 1 linha censurada sem vazar quantidade');
    AssertTrue(Pos('Força Hereditária', Txt) = 0, 'Talar NAO vaza nome de habilidade oculta na apresentacao');
    AssertTrue(Pos('■ ??? — [ CENSURADO ]', Txt) > 0, 'Talar exibe tarja integral ??? na apresentacao');

    // 3. O Britanico: descricao literal do Discord sem espiao/assassino/lore + habilidades ???
    Bri := Ger.BuscarTemplate('o-britanico');
    AssertTrue(Bri <> nil, 'Template o-britanico encontrado');
    AssertTrue(Pos('1.68m/25 Anos/Alemão/Caótico Neutro', Bri.Conceito) = 1, 'O Britanico usa descricao literal do Discord');
    AssertTrue(Pos('Espião', Bri.Conceito) = 0, 'O Britanico NAO menciona Espiao');
    AssertTrue(Pos('assassino', LowerCase(Bri.Conceito)) = 0, 'O Britanico NAO menciona assassino');
    AssertTrue(Pos('matando', LowerCase(Bri.Conceito)) = 0, 'O Britanico NAO revela lore secreta');
    SL.Clear;
    Bri.FormatarHabilidadesParaUI(puJogador, False, '', SL, TemDet, TemSec);
    AssertEqInt(1, SL.Count, 'O Britanico agrupa habilidades secretas em 1 linha ??? sem vazar contagem');
    AssertTrue(Pos('Memória Muscular', SL.Text) = 0, 'O Britanico NAO vaza Memoria Muscular');

    // 4. Joshua Prado: sem citacao inventada
    Jos := Ger.BuscarTemplate('joshua-prado');
    AssertTrue(Jos <> nil, 'Template joshua-prado encontrado');
    AssertEqStr('', Jos.Citacao, 'Joshua Prado mantem citacao vazia (sem inventar)');

    // 5. Wilhem Brew: descricao literal sem Driver + pericias e habilidades ocultas
    Wil := Ger.BuscarTemplate('wilhem-brew');
    AssertTrue(Wil <> nil, 'Template wilhem-brew encontrado');
    AssertTrue(Pos('Driver', Wil.Conceito) = 0, 'Wilhem descricao literal NAO vaza Driver');
    SL.Clear;
    Wil.FormatarPericiasParaUI(puJogador, False, SL, PerCens);
    AssertTrue(PerCens, 'Wilhem mantem pericias censuradas no catalogo');
    SL.Clear;
    Wil.FormatarHabilidadesParaUI(puJogador, False, '', SL, TemDet, TemSec);
    Txt := SL.Text;
    AssertTrue((not TemDet) and TemSec, 'Wilhem so tem habilidades secretas no catalogo publico');
    AssertTrue(Pos('Driver', Txt) = 0, 'Nome secreto Driver NAO vaza para jogador');
    AssertTrue(Pos('Dado Viciado', Txt) = 0, 'Nome secreto Dado Viciado NAO vaza para jogador');
  finally
    SL.Free;
    Ger.Free;
  end;
end;

procedure TestParte1MaletaCropAlfa;
var
  PicLong, PicOpaco, PicEsp: TPicture;
  Intf, ResIntf: TLazIntfImage;
  Desc: TRawImageDescription;
  PngTmp, Res: TPortableNetworkGraphic;
  CropR: TRect;
  x, y, Pad: Integer;
  Gerou, TemAlfa: Boolean;
  C, PxIn, PxHalo: TFPColor;
  CaminhoEsp: string;
begin
  PicLong := TPicture.Create;
  PicOpaco := TPicture.Create;
  PicEsp := TPicture.Create;
  try
    // 1. PNG 64x32 com barra horizontal opaca 60x8 (muito padding vertical transparente, como arma longa)
    Desc.Init_BPP32_B8G8R8A8_BIO_TTB(64, 32);
    Intf := TLazIntfImage.Create(64, 32);
    try
      Intf.DataDescription := Desc;
      for y := 0 to 31 do
        for x := 0 to 63 do
        begin
          if (x >= 2) and (x <= 61) and (y >= 12) and (y <= 19) then
          begin
            C.Red := $9000; C.Green := $9000; C.Blue := $9000; C.Alpha := $FFFF;
          end
          else
          begin
            C.Red := 0; C.Green := 0; C.Blue := 0; C.Alpha := 0;
          end;
          Intf.Colors[x, y] := C;
        end;
      PngTmp := TPortableNetworkGraphic.Create;
      try
        PngTmp.LoadFromIntfImage(Intf);
        PicLong.Assign(PngTmp);
      finally
        PngTmp.Free;
      end;
    finally
      Intf.Free;
    end;

    TemAlfa := ObterBoundingBoxAlfa(PicLong, CropR);
    AssertTrue(TemAlfa, 'ObterBoundingBoxAlfa detecta alfa util em item longo com padding');
    AssertEqInt(2, CropR.Left, 'CropR.Left = 2');
    AssertEqInt(12, CropR.Top, 'CropR.Top = 12');
    AssertEqInt(62, CropR.Right, 'CropR.Right = 62');
    AssertEqInt(20, CropR.Bottom, 'CropR.Bottom = 20');

    // 2. Realce com crop alfa: conteudo preenche ponta a ponta e contorno vermelho envolve as bordas
    Res := GerarSpriteComRealceSilhueta(PicLong, 60, 8, TokSangue, 2, Gerou, Pad, False, True);
    try
      AssertTrue(Res <> nil, 'Sprite recortado gera PNG valido');
      AssertTrue(Gerou, 'Sprite recortado mantem realce de silhueta');
      AssertEqInt(2, Pad, 'Padding do contorno = 2px');
      AssertEqInt(64, Res.Width, 'Largura com contorno = 60 + 4');
      AssertEqInt(12, Res.Height, 'Altura com contorno = 8 + 4');
      ResIntf := Res.CreateIntfImage;
      try
        PxIn := ResIntf.Colors[Pad, Pad];
        PxHalo := ResIntf.Colors[0, Pad];
        AssertTrue(PxIn.Alpha >= $E000, 'Conteudo recortado encosta na borda (ponta a ponta)');
        AssertTrue((PxHalo.Alpha > 0) and (PxHalo.Red > PxHalo.Blue), 'Contorno vermelho envolve a ponta recortada');
      finally
        ResIntf.Free;
      end;
    finally
      Res.Free;
    end;

    // 3. Mesmo item longo rotacionado 90° horario: ocupa 8x60 + contorno 2px
    Res := GerarSpriteComRealceSilhueta(PicLong, 8, 60, TokSangue, 2, Gerou, Pad, True, True);
    try
      AssertTrue(Res <> nil, 'Sprite longo rotacionado gera PNG valido');
      AssertTrue(Gerou, 'Sprite longo rotacionado mantem realce');
      AssertEqInt(12, Res.Width, 'Largura rotacionada = 8 + 4');
      AssertEqInt(64, Res.Height, 'Altura rotacionada = 60 + 4');
      ResIntf := Res.CreateIntfImage;
      try
        PxIn := ResIntf.Colors[Pad, Pad];
        PxHalo := ResIntf.Colors[Pad, 0];
        AssertTrue(PxIn.Alpha >= $E000, 'Sprite rotacionado preenche ponta superior');
        AssertTrue((PxHalo.Alpha > 0) and (PxHalo.Red > PxHalo.Blue), 'Contorno vermelho acompanha rotacao 90');
      finally
        ResIntf.Free;
      end;
    finally
      Res.Free;
    end;

    // 4. PNG totalmente opaco nao recorta nem gera realce
    Desc.Init_BPP32_B8G8R8A8_BIO_TTB(24, 24);
    Intf := TLazIntfImage.Create(24, 24);
    try
      Intf.DataDescription := Desc;
      C.Red := $7000; C.Green := $7000; C.Blue := $7000; C.Alpha := $FFFF;
      for y := 0 to 23 do
        for x := 0 to 23 do
          Intf.Colors[x, y] := C;
      PngTmp := TPortableNetworkGraphic.Create;
      try
        PngTmp.LoadFromIntfImage(Intf);
        PicOpaco.Assign(PngTmp);
      finally
        PngTmp.Free;
      end;
    finally
      Intf.Free;
    end;
    TemAlfa := ObterBoundingBoxAlfa(PicOpaco, CropR);
    AssertTrue(not TemAlfa, 'PNG opaco retorna False em ObterBoundingBoxAlfa');
    AssertEqInt(24, CropR.Right - CropR.Left, 'PNG opaco mantem largura inteira');
    AssertEqInt(24, CropR.Bottom - CropR.Top, 'PNG opaco mantem altura inteira');

    // 5. Asset real da escopeta (se disponivel): recorta padding vertical significativo
    CaminhoEsp := 'assets/itens/armas-de-fogo/espingarda.png';
    if not FileExists(CaminhoEsp) then
      CaminhoEsp := '../assets/itens/armas-de-fogo/espingarda.png';
    if FileExists(CaminhoEsp) then
    begin
      PicEsp.LoadFromFile(CaminhoEsp);
      TemAlfa := ObterBoundingBoxAlfa(PicEsp, CropR);
      AssertTrue(TemAlfa, 'espingarda.png possui canal alfa util');
      AssertTrue((CropR.Bottom - CropR.Top) < (PicEsp.Height div 2),
        'espingarda.png reduz altura transparente em mais de 50% apos crop alfa');
    end;
  finally
    PicEsp.Free;
    PicOpaco.Free;
    PicLong.Free;
  end;
end;

procedure TestRotacaoColisaoMaleta;
var
  C, CLoad: TCobaia;
  Pistola, Escopeta, Longo, ItLoad: TItem;
  Motivo, ArqTmp: string;
  RotAntes: Boolean;
begin
  C := TCobaia.Create('TesteRotacao', 12, 12);
  CLoad := TCobaia.Create('Reload', 12, 12);
  ArqTmp := GetTempDir + 'test_rot_colisao_ovs.rpg';
  try
    // 1. Cenario exato do Renan: Pistola 9mm de pe (1x2) em (0,0) e Escopeta Tatica deitada (4x1) em (1,0)
    C.AddItem('Pistola 9mm', 1, 2, 0, 0, clGray, 'assets/itens/armas-de-fogo/pistola.png');
    C.AddItem('Escopeta Tática', 4, 1, 1, 0, clGray, 'assets/itens/armas-de-fogo/espingarda.png');
    Pistola := C.ObterItemPorIndice(0);
    Escopeta := C.ObterItemPorIndice(1);
    Pistola.Rotacionado := True;
    RotAntes := Pistola.Rotacionado;

    AssertTrue(not C.MaletaTemSobreposicao, 'Estado inicial pistola/escopeta sem sobreposicao');
    AssertTrue(not C.EspacoLivre(2, 1, 0, 0, Pistola),
      'EspacoLivre detecta colisao com Escopeta em (1,0) independente da ordem na lista');
    AssertTrue(not C.TentarRotacionarItem(Pistola, Motivo),
      'Girar Pistola 1x2 colidindo com Escopeta 4x1 ao lado deve ser recusado');
    AssertEqInt(0, Pistola.SlotX, 'Pistola mantem SlotX = 0 apos recusa');
    AssertEqInt(0, Pistola.SlotY, 'Pistola mantem SlotY = 0 apos recusa');
    AssertEqInt(1, Pistola.Largura, 'Pistola mantem Largura = 1 apos recusa');
    AssertEqInt(2, Pistola.Altura, 'Pistola mantem Altura = 2 apos recusa');
    AssertTrue(Pistola.Rotacionado = RotAntes, 'Pistola mantem flag Rotacionado inalterada apos recusa');
    AssertEqInt(1, Escopeta.SlotX, 'Escopeta vizinha nao foi empurrada (SlotX = 1)');
    AssertEqInt(0, Escopeta.SlotY, 'Escopeta vizinha nao foi empurrada (SlotY = 0)');
    AssertTrue(not C.MaletaTemSobreposicao, 'Maleta segue sem sobreposicao apos recusa');

    // Save/load garante que nenhuma sobreposicao e gravada
    C.SalvarEmArquivo(ArqTmp);
    CLoad.CarregarDeArquivo(ArqTmp);
    AssertTrue(not CLoad.MaletaTemSobreposicao, 'Estado salvo/carregado apos recusa nao tem sobreposicao');
    ItLoad := CLoad.ObterItemPorIndice(0);
    AssertEqInt(1, ItLoad.Largura, 'Save preservou Largura=1 da pistola');
    AssertEqInt(2, ItLoad.Altura, 'Save preservou Altura=2 da pistola');

    // 2. Limite da maleta: item 1x4 na ultima coluna (4, 2) tenta girar para 4x1 -> sai da maleta -> recusado
    C.AddItem('Rifle', 1, 4, 4, 2, clGray, '');
    Longo := C.ObterItemPorIndice(2);
    AssertTrue(not C.TentarRotacionarItem(Longo, Motivo),
      'Girar item 1x4 na borda direita (x=4) deve ser recusado por limite da maleta');
    AssertEqInt(1, Longo.Largura, 'Item na borda mantem Largura = 1');
    AssertEqInt(4, Longo.Altura, 'Item na borda mantem Altura = 4');

    // 3. Slot bloqueado no caminho da rotacao -> recusado
    Pistola.SlotX := 0;
    Pistola.SlotY := 3;
    C.DefinirSlotBloqueado(1, 3, True);
    AssertTrue(not C.TentarRotacionarItem(Pistola, Motivo),
      'Girar sobre slot bloqueado deve ser recusado');
    C.DefinirSlotBloqueado(1, 3, False);

    // 4. Rotacao valida quando ha espaco livre -> aceita e volta ao girar de novo
    AssertTrue(C.TentarRotacionarItem(Pistola, Motivo),
      'Girar Pistola 1x2 em (0,3) com (1,3) livre deve ser aceito');
    AssertEqInt(2, Pistola.Largura, 'Pistola girada passou para Largura = 2');
    AssertEqInt(1, Pistola.Altura, 'Pistola girada passou para Altura = 1');
    AssertTrue(Pistola.Rotacionado = (not RotAntes), 'Flag Rotacionado alternada na rotacao valida');
    AssertTrue(not C.MaletaTemSobreposicao, 'Maleta continua sem sobreposicao apos rotacao valida');

    AssertTrue(C.TentarRotacionarItem(Pistola, Motivo), 'Girar de volta para 1x2 com espaco livre funciona');
    AssertEqInt(1, Pistola.Largura, 'Pistola voltou para Largura = 1');
    AssertEqInt(2, Pistola.Altura, 'Pistola voltou para Altura = 2');
  finally
    if FileExists(ArqTmp) then DeleteFile(ArqTmp);
    CLoad.Free;
    C.Free;
  end;
end;

procedure TestCondicoesAtivasEValoresEfetivos;
var
  C: TCobaia;
  Modif: Boolean;
  Efet: Double;
begin
  C := TCobaia.Create('TesteCond', 12, 12);
  try
    C.Movimento := 9;
    C.Corpo := 0;

    // 1. Sem condicoes
    AssertEqStr('NORMAL', C.FormatarCondicoesAtivasResumo, 'Sem condicoes exibe NORMAL');
    AssertEqInt(0, C.ContarCondicoesAtivas, 'ContarCondicoesAtivas = 0 inicialmente');
    Efet := C.MovimentoEfetivo(Modif);
    AssertTrue((not Modif) and (Abs(Efet - 9.0) < 0.001), 'Sem condicoes MOV efetivo = base 9');
    AssertEqStr('MOV 9', C.FormatarMovimentoEfetivo, 'Sem condicoes formata MOV 9');

    // 2. Enlouquecendo: nao altera MOV nem CRP
    C.DefinirCondicao(condEnlouquecendo, True);
    AssertEqStr('ENLOUQUECENDO', C.FormatarCondicoesAtivasResumo, 'Enlouquecendo exibido por completo');
    Efet := C.MovimentoEfetivo(Modif);
    AssertTrue((not Modif) and (Abs(Efet - 9.0) < 0.001), 'Enlouquecendo nao modifica MOV');
    AssertEqStr('MOV 9', C.FormatarMovimentoEfetivo, 'Enlouquecendo mantem MOV 9');
    AssertTrue(Pos('teste de sanidade no início do turno', CondicaoEfeitoResumo(condEnlouquecendo, 9)) > 0,
      'Resumo de Enlouquecendo segue regra literal do Discord');

    // 3. Agarrado: MOV efetivo 0 preservando base 9
    C.DefinirCondicao(condAgarrado, True);
    AssertEqInt(9, C.Movimento, 'Agarrado NAO altera o valor base salvo de Movimento');
    Efet := C.MovimentoEfetivo(Modif);
    AssertTrue(Modif and (Abs(Efet) < 0.001), 'Agarrado reduz MOV efetivo para 0');
    AssertEqStr('MOV 0 (base 9)', C.FormatarMovimentoEfetivo, 'Agarrado formata MOV 0 (base 9)');
    AssertTrue(Pos('MOV 0 (base 9)', CondicaoEfeitoResumo(condAgarrado, 9)) > 0,
      'Chip textual de Agarrado exibe MOV 0 (base 9)');
    AssertEqStr('ENLOUQUECENDO + AGARRADO', C.FormatarCondicoesAtivasResumo,
      'Multiplas condicoes listadas em ordem clinica');

    // 4. Desativar Agarrado restaura exibicao para o valor base
    C.DefinirCondicao(condAgarrado, False);
    Efet := C.MovimentoEfetivo(Modif);
    AssertTrue((not Modif) and (Abs(Efet - 9.0) < 0.001), 'Ao desativar Agarrado, MOV efetivo volta ao base 9');
    AssertEqStr('MOV 9', C.FormatarMovimentoEfetivo, 'Ao desativar Agarrado, volta para MOV 9');

    // 5. Equivalencias, Aflito sem reduzir PS/CRP, e condicoes sem regra no Discord
    C.DefinirCondicao(condAflito, True);
    AssertEqInt(12, C.SanidadeAtual, 'Aflito nao reduz PS');
    AssertEqInt(0, C.Corpo, 'Aflito nao reduz CRP');
    AssertTrue(Pos('teste de sanidade -2', CondicaoEfeitoResumo(condAflito, 9)) > 0, 'Aflito mostra -2 em sanidade');
    AssertTrue(Pos('levantar usa ação de movimento', CondicaoEfeitoResumo(condDerrubado, 9)) > 0,
      'Derrubado usa regra de Caido');
    AssertTrue(Pos('-1 PV/turno', CondicaoEfeitoResumo(condSufocado, 9)) > 0,
      'Sufocado usa regra de Sufocando');
    AssertEqStr('', CondicaoEfeitoResumo(condEnlouquecido, 9), 'Enlouquecido sem regra no Discord nao inventa efeito');
    AssertEqStr('', CondicaoEfeitoResumo(condMorto, 9), 'Morto sem regra no Discord nao inventa efeito');

    // 6. Formatador de movimento com decimal exato (sem arredondar escondido)
    AssertEqStr('9', FormatarValorMovimento(9.0), 'FormatarValorMovimento inteiro sem decimal');
    AssertEqStr('4,5', FormatarValorMovimento(4.5), 'FormatarValorMovimento preserva metade exata 4,5');
  finally
    C.Free;
  end;
end;

procedure TestFatia8AtmosferaContidaEReducedMotion;
var
  Atm: TAtmosferaPersonagem;
  Bmp: TBitmap;
  ExclR: TRect;
  x, y, AlteradosDentro, AlteradosFora, DiffFrames: Integer;
  Px: TColor;
  Frame1: array[0..119, 0..119] of TColor;
  R, G, B: Byte;
  P, P0: TParticulaAtmosfera;
begin
  // 1. Movimento reduzido liga/desliga limpo
  DefinirMovimentoReduzido(False);
  AssertTrue(not MovimentoReduzidoAtivo, 'Movimento reduzido comeca desativado');
  DefinirMovimentoReduzido(True);
  AssertTrue(MovimentoReduzidoAtivo, 'DefinirMovimentoReduzido(True) ativa modo estatico');
  DefinirMovimentoReduzido(False);
  AssertTrue(not MovimentoReduzidoAtivo, 'DefinirMovimentoReduzido(False) restaura atmosfera contida');

  // 2. Poeira ambiente avanca de forma perceptivel mesmo no tema padrao (efNenhum) mantendo [0..1)
  Atm := TAtmosferaPersonagem.Create;
  Bmp := TBitmap.Create;
  try
    Atm.Configurar(ObterTemaPadraoEfugio);
    P0 := Atm.ObterParticula(0);
    // Simula 1.2s (30 ticks de 40ms)
    for x := 1 to 30 do
      Atm.Avancar(0.04);
    P := Atm.ObterParticula(0);
    AssertTrue((P.X >= 0) and (P.X < 1) and (P.Y >= 0) and (P.Y < 1),
      'Particula ambiente mantem coordenadas normalizadas no tema padrao');
    AssertTrue((Abs(P.Y - P0.Y) > 0.015) or (Abs(P.X - P0.X) > 0.005),
      'Particula ambiente se desloca perceptivelmente no tema padrao apos 1.2s');
    AssertTrue(Atm.Tempo >= 1.19, 'Relogio interno da atmosfera avanca continuamente');

    // 3. DesenharPoeiraMoldura NUNCA desenha dentro da area excluida (visor/Tarja/card)
    //    e muda pixels na margem externa entre dois instantes distintos (prova temporal)
    Bmp.SetSize(120, 120);
    Bmp.Canvas.Brush.Color := RGBToColor(14, 15, 17);
    Bmp.Canvas.FillRect(0, 0, 120, 120);
    ExclR := Classes.Rect(24, 24, 96, 96);
    Bmp.Canvas.Brush.Color := clBlack;
    Bmp.Canvas.FillRect(ExclR);

    Atm.DesenharPoeiraMoldura(Bmp.Canvas, Classes.Rect(0, 0, 120, 120), ExclR,
      RGBToColor(14, 15, 17), TokSangue, 0.85, 0.36);

    AlteradosDentro := 0;
    AlteradosFora := 0;
    for y := 0 to 119 do
      for x := 0 to 119 do
      begin
        Px := ColorToRGB(Bmp.Canvas.Pixels[x, y]);
        Frame1[y, x] := Px;
        if (x >= ExclR.Left) and (x < ExclR.Right) and (y >= ExclR.Top) and (y < ExclR.Bottom) then
        begin
          if Px <> ColorToRGB(clBlack) then
            Inc(AlteradosDentro);
        end
        else if Px <> ColorToRGB(RGBToColor(14, 15, 17)) then
        begin
          Inc(AlteradosFora);
          RedGreenBlue(Px, R, G, B);
          // Garante cor contida/dessaturada (nunca ponto laranja/vermelho gritante)
          AssertTrue(R < 135, 'Poeira contida mantem brilho contido e dessaturado');
        end;
      end;

    AssertEqInt(0, AlteradosDentro, 'Zero pixels desenhados dentro da area excluida (cards/documento/Tarja)');
    AssertTrue(AlteradosFora > 0, 'Poeira contida desenha na margem/moldura externa');

    // Avanca mais 1.2s e compara com o frame anterior
    for x := 1 to 30 do
      Atm.Avancar(0.04);
    Bmp.Canvas.Brush.Color := RGBToColor(14, 15, 17);
    Bmp.Canvas.FillRect(0, 0, 120, 120);
    Bmp.Canvas.Brush.Color := clBlack;
    Bmp.Canvas.FillRect(ExclR);
    Atm.DesenharPoeiraMoldura(Bmp.Canvas, Classes.Rect(0, 0, 120, 120), ExclR,
      RGBToColor(14, 15, 17), TokSangue, 0.85, 0.36);

    DiffFrames := 0;
    for y := 0 to 119 do
      for x := 0 to 119 do
        if ColorToRGB(Bmp.Canvas.Pixels[x, y]) <> Frame1[y, x] then
          Inc(DiffFrames);
    AssertTrue(DiffFrames > 0, 'Dois frames separados no tempo apresentam pixels diferentes na moldura externa');
  finally
    Bmp.Free;
    Atm.Free;
  end;
end;

procedure TestParteBSolicitacaoELogMestre;
var
  Ger: TGerenciadorTestesMesa;
  C: TCobaia;
  S1, S2, S3: TSolicitacaoTesteMestre;
  VAtivo, VRes: TSolicitacaoTesteJogadorView;
  RegM: TRolagemRegistro;
  Ent1, EntNpc, EntCheck: TEntradaLogMestre;
  LogMestre, LogJogador: TEntradaLogMestreArray;
  EhAttr: Boolean;
begin
  WriteLn('Running TestParteBSolicitacaoELogMestre...');
  Ger := TGerenciadorTestesMesa.Create;
  C := TCobaia.Create('Cobaia Teste B', 12, 12);
  try
    C.Jogador := 'Jogador1';
    C.Dil.Encontrar := 60;
    C.Bat.Esquiva := 50;

    // 0. Log comeca vazio (zero entradas filler)
    LogMestre := Ger.ObterLogMestre(True);
    AssertEqInt(0, Length(LogMestre), 'Log do Mestre comeca vazio sem entradas filler');

    // 1. Fila com dois pedidos para o mesmo jogador (um ativo por vez)
    //    Pedido 1: contexto e modificador VISIVEIS
    S1 := Ger.SolicitarTeste('uid-j1', 'Cobaia Teste B', 'Encontrar', False,
      1, True, 'Vasculhar arquivo da sala 2', True, osManual);
    //    Pedido 2: contexto e modificador OCULTOS
    S2 := Ger.SolicitarTeste('uid-j1', 'Cobaia Teste B', 'Esquiva', False,
      -2, False, 'Armadilha secreta no teto', False, osManual);

    AssertEqInt(2, Ger.ContarPedidosPendentesJogador('uid-j1'), 'Fila do jogador tem 2 pedidos pendentes');
    AssertTrue(Ger.ObterPedidoAtivoJogador('uid-j1', VAtivo), 'Jogador recebe pedido ativo');
    AssertEqStr(S1.Id, VAtivo.Id, 'Primeiro pedido da fila e o ativo');
    AssertEqInt(1, VAtivo.FilaAguardando, 'Segundo pedido aparece como +1 na fila');
    AssertTrue(VAtivo.ContextoVisivel and (VAtivo.ContextoPublico = 'Vasculhar arquivo da sala 2'),
      'Contexto marcado como visivel chega ao jogador');
    AssertTrue(VAtivo.ModificadorVisivel and (VAtivo.ModificadorPublico = 1),
      'Modificador marcado como visivel chega ao jogador');

    // 2. Ciclo solicitar -> jogador rola -> log do mestre recebe
    AssertTrue(Ger.ResolverPedidoJogador(S1.Id, 'uid-j1', C,
      ObterValorPericiaOuAtributoCobaia(C, 'Encontrar', EhAttr), RegM, Ent1, VRes, 10),
      'Jogador resolve pedido ativo');
    AssertEqInt(10, Ent1.RolagemFinal, 'Rolagem final entra no log do Mestre');
    AssertTrue(Ent1.Resultado = rtExtremo, '10 vs 60 (extremo=12) classifica como Extremo');
    AssertEqStr('', Ent1.ConsequenciaManual, 'Consequencia nunca e gerada automaticamente');
    AssertTrue(not Ent1.ConsequenciaPublicada, 'Consequencia nao e publicada por padrao');

    LogMestre := Ger.ObterLogMestre(True);
    AssertEqInt(1, Length(LogMestre), 'Log do Mestre recebe a rolagem resolvida');

    // 3. Jogador NAO tem acesso ao log completo da mesa
    LogJogador := Ger.ObterLogMestre(False);
    AssertEqInt(0, Length(LogJogador), 'Jogador nao recebe o log completo da mesa');
    AssertTrue(not Ger.ObterEntradaLogMestre(False, Ent1.Id, EntCheck),
      'Jogador nao pode consultar entrada individual do log do Mestre');

    // 4. Consequencia manual editavel e nao publicada por padrao
    AssertTrue(Ger.DefinirConsequenciaManual(Ent1.Id, 'Encontrou a chave de cobre no fundo falso.'),
      'Mestre edita consequencia manual');
    AssertTrue(Ger.ObterUltimoResultadoJogador('uid-j1', VRes), 'Jogador ve o proprio resultado');
    AssertEqStr('', VRes.ConsequenciaPublicada, 'Consequencia privada nao vaza para o jogador');

    AssertTrue(Ger.DefinirPublicacaoConsequencia(Ent1.Id, True), 'Mestre revela consequencia ao jogador');
    AssertTrue(Ger.ObterUltimoResultadoJogador('uid-j1', VRes), 'Jogador consulta resultado apos publicacao');
    AssertEqStr('Encontrou a chave de cobre no fundo falso.', VRes.ConsequenciaPublicada,
      'Consequencia aparece para o jogador somente apos publicacao');

    AssertTrue(Ger.DefinirPublicacaoConsequencia(Ent1.Id, False), 'Mestre pode voltar a ocultar consequencia');
    AssertTrue(Ger.ObterUltimoResultadoJogador('uid-j1', VRes), 'Jogador consulta resultado apos ocultar');
    AssertEqStr('', VRes.ConsequenciaPublicada, 'Consequencia oculta deixa de aparecer ao jogador');

    // 5. Segundo pedido agora e o ativo — contexto e modificador OCULTOS nao vazam
    AssertTrue(Ger.ObterPedidoAtivoJogador('uid-j1', VAtivo), 'Segundo pedido assume como ativo');
    AssertEqStr(S2.Id, VAtivo.Id, 'Fila avancou para o segundo pedido');
    AssertEqInt(0, VAtivo.FilaAguardando, 'Resta apenas 1 pedido ativo na fila');
    AssertTrue(not VAtivo.ContextoVisivel, 'Contexto oculto sinalizado como invisivel');
    AssertEqStr('', VAtivo.ContextoPublico, 'Texto de contexto oculto nao vaza na visao do jogador');
    AssertTrue(not VAtivo.ModificadorVisivel, 'Modificador oculto sinalizado como invisivel');
    AssertEqInt(0, VAtivo.ModificadorPublico, 'Valor de modificador oculto nao vaza na visao do jogador');

    // 6. Cancelar pedido pendente remove da tela do jogador sem gerar rolagem no log
    S3 := Ger.SolicitarTeste('uid-j1', 'Cobaia Teste B', 'Escutar', False, 0, False, '', False);
    AssertEqInt(2, Ger.ContarPedidosPendentesJogador('uid-j1'), '2 pendentes antes do cancelamento');
    AssertTrue(Ger.CancelarPedido(S2.Id), 'Mestre cancela pedido S2');
    AssertTrue(Ger.CancelarPedido(S3.Id), 'Mestre cancela pedido S3');
    AssertEqInt(0, Ger.ContarPedidosPendentesJogador('uid-j1'), 'Cancelamentos zeram pedidos pendentes');
    AssertTrue(not Ger.ObterPedidoAtivoJogador('uid-j1', VAtivo), 'Pedido cancelado some da tela do jogador');
    LogMestre := Ger.ObterLogMestre(True);
    AssertEqInt(1, Length(LogMestre), 'Pedidos cancelados nao geram rolagem no log do Mestre');

    // 7. NPC rolado diretamente pelo Mestre (sem criar pedido de jogador)
    EntNpc := Ger.RolarDiretoNPC('Sentinela Armado', 'Luta', 55, 0, 'Emboscada', osManual, 25);
    AssertTrue(EntNpc.EhNPC, 'Entrada marcada como NPC');
    AssertEqStr('Sentinela Armado', EntNpc.ParticipanteNome, 'Nome do NPC registrado');
    AssertTrue(EntNpc.Resultado = rtBom, '25 vs 55 classifica como Bom');
    AssertEqInt(0, Ger.ContarPedidosPendentesJogador('uid-j1'), 'Rolagem de NPC nao cria pedido para jogador');
    LogMestre := Ger.ObterLogMestre(True);
    AssertEqInt(2, Length(LogMestre), 'Log do Mestre agora contem a rolagem do jogador e do NPC');
    AssertEqInt(0, Length(Ger.ObterLogMestre(False)), 'Jogador continua sem acesso ao log completo');
  finally
    C.Free;
    Ger.Free;
  end;
end;

procedure TestParteCIniciativaAutomatizada;
var
  GerT: TGerenciadorTestesMesa;
  GerI: TGerenciadorIniciativaMesa;
  C1, C2: TCobaia;
  PExt, PBomFast, PBomSlow, PNormHiDes, PNormLoDes, PFalha, POculto: TParticipanteIniciativaMestre;
  VAtivo, VRes: TSolicitacaoTesteJogadorView;
  RegM: TRolagemRegistro;
  EntLog: TEntradaLogMestre;
  EstM, EstJogBloq: TEstadoIniciativaMestre;
  FilaJog: TFilaPublicaIniciativa;
  LogsMestre: TEntradaLogMestreArray;
  MovMod: Boolean;
  JsonFicha: string;
  JDoc: TJSONData;
  ResFicha: TCloudFichaResumo;
begin
  WriteLn('Running TestParteCIniciativaAutomatizada...');
  GerT := TGerenciadorTestesMesa.Create;
  GerI := TGerenciadorIniciativaMesa.Create;
  C1 := TCobaia.Create('Cobaia Agarrada', 12, 12);
  C2 := TCobaia.Create('Cobaia Livre', 12, 12);
  try
    C1.Nome := 'Cobaia Agarrada';
    C1.Movimento := 9;
    C1.Fis.Destreza := 60;
    C1.DefinirCondicao(condAgarrado, True); // Agarrado reduz MOV efetivo para 0!

    C2.Nome := 'Cobaia Livre';
    C2.Movimento := 9;
    C2.Fis.Destreza := 50;

    // 0. Serializacao de MovimentoEfetivo e Destreza no resumo Cloud da ficha
    JsonFicha := CodificarFichaParaFirestoreJSON('mesa-c', 'uid-c1', '', 'uid-c1',
      '2026-12-30T00:00:00Z', '2026-12-30T00:00:00Z', C1);
    JDoc := GetJSON(JsonFicha);
    try
      AssertTrue((JDoc is TJSONObject) and DecodificarFichaResumoFirestore(TJSONObject(JDoc), ResFicha),
        'Resumo Cloud decodifica ficha com MovimentoEfetivo e Destreza');
      AssertEqInt(9, ResFicha.MovimentoBase, 'MovimentoBase preservado no resumo Cloud');
      AssertTrue(Abs(ResFicha.MovimentoEfetivo - 0.0) < 0.001, 'MovimentoEfetivo com Agarrado (0) serializado');
      AssertEqInt(60, ResFicha.Destreza, 'Destreza serializada no resumo Cloud');
    finally
      JDoc.Free;
    end;

    // 1 + 2 + 3. Ordenacao por grau, empate por MOV efetivo (com condicao), empate duplo por Destreza
    PFalha     := GerI.AdicionarParticipante('', 'NPC Lento', '', True, False, 12.0, 80);
    PNormLoDes := GerI.AdicionarParticipante('', 'NPC Normal DES40', '', True, False, 9.0, 40);
    PNormHiDes := GerI.AdicionarParticipante('', 'NPC Normal DES70', '', True, False, 9.0, 70);
    PBomSlow   := GerI.AdicionarParticipante('uid-c1', C1.Nome, 'assets/retratos/a.png', False, False,
                    C1.MovimentoEfetivo(MovMod), C1.Fis.Destreza); // MOV efetivo 0, DES 60
    PBomFast   := GerI.AdicionarParticipante('uid-c2', C2.Nome, 'assets/retratos/b.png', False, False,
                    C2.MovimentoEfetivo(MovMod), C2.Fis.Destreza); // MOV efetivo 9, DES 50
    POculto    := GerI.AdicionarParticipante('', 'Criatura Secreta', 'assets/retratos/secreto.png',
                    True, True, 7.0, 50);

    // Iniciar rolagem envia pedidos de Destreza para os 2 jogadores (mesmo card da Parte B)
    GerI.IniciarRolagemIniciativa(GerT, False);
    AssertEqInt(1, GerT.ContarPedidosPendentesJogador('uid-c1'), 'Jogador C1 recebe pedido de Destreza');
    AssertEqInt(1, GerT.ContarPedidosPendentesJogador('uid-c2'), 'Jogador C2 recebe pedido de Destreza');
    AssertTrue(GerT.ObterPedidoAtivoJogador('uid-c1', VAtivo), 'Pedido ativo de C1 recuperado');
    AssertEqStr('Destreza', VAtivo.Pericia, 'Pedido de iniciativa usa pericia Destreza');
    AssertTrue(VAtivo.Origem = osIniciativa, 'Pedido marcado com origem osIniciativa');

    // Jogador C1 rola Bom (25 vs 60) -> MOV efetivo 0 (Agarrado)
    AssertTrue(GerT.ResolverPedidoJogador(VAtivo.Id, 'uid-c1', C1, C1.Fis.Destreza, RegM, EntLog, VRes, 25),
      'C1 resolve pedido de Destreza');
    AssertTrue(GerI.RegistrarResultadoSolicitacao(VAtivo.Id, RegM, C1.MovimentoEfetivo(MovMod), C1.Fis.Destreza),
      'Resultado de C1 registrado na iniciativa');

    // Jogador C2 rola Bom (20 vs 50) -> MOV efetivo 9 (vence C1 no desempate por MOV mesmo com DES menor!)
    AssertTrue(GerT.ObterPedidoAtivoJogador('uid-c2', VAtivo), 'Pedido ativo de C2 recuperado');
    AssertTrue(GerT.ResolverPedidoJogador(VAtivo.Id, 'uid-c2', C2, C2.Fis.Destreza, RegM, EntLog, VRes, 20),
      'C2 resolve pedido de Destreza');
    AssertTrue(GerI.RegistrarResultadoSolicitacao(VAtivo.Id, RegM, C2.MovimentoEfetivo(MovMod), C2.Fis.Destreza),
      'Resultado de C2 registrado na iniciativa');

    // Mestre rola NPCs e Criatura Oculta
    // POculto -> Extremo (08 vs 50)
    AssertTrue(GerI.RolarParticipantePeloMestre(POculto.Id, GerT, EntLog, 8), 'POculto rolado com Extremo');
    // PNormLoDes -> Normal (35 vs 40, MOV 9, DES 40)
    AssertTrue(GerI.RolarParticipantePeloMestre(PNormLoDes.Id, GerT, EntLog, 35), 'PNormLoDes rolado com Normal');
    // PNormHiDes -> Normal (60 vs 70, MOV 9, DES 70 -> vence empate duplo por DES 70 > 40)
    AssertTrue(GerI.RolarParticipantePeloMestre(PNormHiDes.Id, GerT, EntLog, 60), 'PNormHiDes rolado com Normal');
    // PFalha -> Fracasso (95 vs 80) -> fecha automaticamente ao completar todos!
    AssertTrue(GerI.RolarParticipantePeloMestre(PFalha.Id, GerT, EntLog, 95), 'PFalha rolado com Falha');

    EstM := GerI.ObterEstadoMestre(True);
    AssertTrue(EstM.FilaPublicaAtiva, 'Fila publica ativa automaticamente quando todos rolam');
    AssertEqInt(1, EstM.Rodada, 'Combate inicia na Rodada 1');
    AssertEqInt(6, Length(EstM.Participantes), 'Todos os 6 participantes ordenados');

    // Ordem esperada:
    // #0 POculto (Extremo)
    // #1 PBomFast (Bom, MOV 9)
    // #2 PBomSlow (Bom, MOV 0 por Agarrado)
    // #3 PNormHiDes (Normal, MOV 9, DES 70)
    // #4 PNormLoDes (Normal, MOV 9, DES 40)
    // #5 PFalha (Falha)
    AssertEqStr(POculto.Id, EstM.Participantes[0].Id, '1o lugar: Extremo');
    AssertEqStr(PBomFast.Id, EstM.Participantes[1].Id, '2o lugar: Bom com maior MOV efetivo (9 > 0)');
    AssertEqStr(PBomSlow.Id, EstM.Participantes[2].Id, '3o lugar: Bom com MOV 0 (Agarrado)');
    AssertEqStr(PNormHiDes.Id, EstM.Participantes[3].Id, '4o lugar: empate duplo Normal+MOV9 resolvido por DES (70 > 40)');
    AssertEqStr(PNormLoDes.Id, EstM.Participantes[4].Id, '5o lugar: Normal+MOV9 com DES menor (40)');
    AssertEqStr(PFalha.Id, EstM.Participantes[5].Id, '6o lugar: Falha por ultimo');

    // Rolagens de iniciativa entraram SOMENTE no log do Mestre
    LogsMestre := GerT.ObterLogMestre(True);
    AssertEqInt(6, Length(LogsMestre), 'Todas as 6 rolagens de iniciativa registradas no log do Mestre');
    AssertEqInt(0, Length(GerT.ObterLogMestre(False)), 'Jogador nao acessa rolagens de iniciativa no log');

    // 5 + 8. Participante oculto aparece como ??? e jogador NAO acessa valores de desempate
    EstJogBloq := GerI.ObterEstadoMestre(False);
    AssertEqInt(0, Length(EstJogBloq.Participantes), 'Jogador bloqueado de acessar estado completo/desempate do Mestre');

    FilaJog := GerI.ObterFilaPublicaParaJogador('uid-c2');
    AssertTrue(FilaJog.Ativa, 'Fila publica visivel ao jogador');
    AssertEqInt(1, FilaJog.Rodada, 'Fila publica mostra Rodada 1');
    AssertEqInt(6, Length(FilaJog.Itens), 'Fila publica contem os 6 slots');
    AssertEqStr('???', FilaJog.Itens[0].NomeExibido, 'Participante oculto aparece como ??? para jogador');
    AssertEqStr('', FilaJog.Itens[0].RetratoAsset, 'Participante oculto nao vaza retrato');
    AssertTrue(FilaJog.Itens[0].TurnoAtual, 'Primeiro da fila esta com TurnoAtual=True');
    AssertTrue(FilaJog.Itens[1].EhProprioJogador, 'Proprio personagem destacado na fila do jogador');
    AssertTrue(not FilaJog.Itens[2].EhProprioJogador, 'Outro jogador nao marcado como proprio');

    // Revelar participante oculto
    AssertTrue(GerI.DefinirOculto(POculto.Id, False), 'Mestre revela participante oculto');
    FilaJog := GerI.ObterFilaPublicaParaJogador('uid-c2');
    AssertEqStr('Criatura Secreta', FilaJog.Itens[0].NomeExibido, 'Apos revelar, nome real aparece na fila');
    AssertTrue(GerI.DefinirOculto(POculto.Id, True), 'Mestre pode reocultar');

    // 4. Ajuste manual por arrastar prevalece ate RecalcularOrdem ou nova rolagem
    AssertTrue(GerI.MoverParticipanteManual(5, 0), 'Mestre arrasta ultimo participante para o 1o lugar');
    EstM := GerI.ObterEstadoMestre(True);
    AssertTrue(EstM.OrdemManualAtiva, 'Flag OrdemManualAtiva ligada apos ajuste manual');
    AssertEqStr(PFalha.Id, EstM.Participantes[0].Id, 'Ajuste manual colocou PFalha em 1o');
    GerI.FecharEOrdenarComDisponiveis;
    EstM := GerI.ObterEstadoMestre(True);
    AssertEqStr(PFalha.Id, EstM.Participantes[0].Id, 'Ajuste manual prevalece em FecharEOrdenarComDisponiveis');

    GerI.RecalcularOrdem;
    EstM := GerI.ObterEstadoMestre(True);
    AssertTrue(not EstM.OrdemManualAtiva, 'RecalcularOrdem limpa ajuste manual');
    AssertEqStr(POculto.Id, EstM.Participantes[0].Id, 'RecalcularOrdem restaura ordem automatica');

    // 6. Proximo turno avanca na ordem e incrementa rodada ao voltar ao primeiro
    AssertEqInt(1, EstM.Rodada, 'Antes de avancar: Rodada 1');
    AssertEqInt(0, EstM.IndiceTurnoAtual, 'Turno 0');
    AssertTrue(GerI.ProximoTurno, 'Avanca turno 0 -> 1');
    AssertTrue(GerI.ProximoTurno, 'Avanca turno 1 -> 2');
    AssertTrue(GerI.ProximoTurno, 'Avanca turno 2 -> 3');
    AssertTrue(GerI.ProximoTurno, 'Avanca turno 3 -> 4');
    AssertTrue(GerI.ProximoTurno, 'Avanca turno 4 -> 5');
    EstM := GerI.ObterEstadoMestre(True);
    AssertEqInt(1, EstM.Rodada, 'Ainda na Rodada 1 no ultimo participante');
    AssertEqInt(5, EstM.IndiceTurnoAtual, 'Indice no ultimo participante (5)');
    AssertTrue(GerI.ProximoTurno, 'Avanca turno 5 -> 0 (nova rodada)');
    EstM := GerI.ObterEstadoMestre(True);
    AssertEqInt(2, EstM.Rodada, 'Rodada incrementada para 2 ao voltar ao primeiro');
    AssertEqInt(0, EstM.IndiceTurnoAtual, 'Indice voltou ao primeiro (0)');

    // 7. Encerrar combate limpa fila publica SEM apagar log do Mestre
    PExt := GerI.AdicionarParticipante('uid-c1', 'Extra Pendente', '', False, False, 9.0, 50);
    GerI.EncerrarCombate(GerT);
    FilaJog := GerI.ObterFilaPublicaParaJogador('uid-c2');
    AssertTrue(not FilaJog.Ativa, 'Encerrar combate desativa fila publica');
    AssertEqInt(0, Length(FilaJog.Itens), 'Encerrar combate limpa itens da fila publica');
    LogsMestre := GerT.ObterLogMestre(True);
    AssertEqInt(6, Length(LogsMestre), 'Encerrar combate preserva intacto o log do Mestre');
    AssertTrue(PExt.Id <> '', 'Participante extra criado corretamente');
  finally
    C2.Free;
    C1.Free;
    GerI.Free;
    GerT.Free;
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
  TestEtapa1CatalogoEMaleta;
  TestEtapa2PersonagensData;
  TestEtapa35RetratoCobaia;
  TestEtapa4TemasECloud;
  TestBalanceamentoPermanente;
  TestCatalogoItensEDocs;
  TestArmadurasAnatomicas;
  TestDurabilidadeArmas;
  TestCloudResumoArmaduraEArmas;
  TestTokensVisuaisEFontes;
  TestRealceSilhuetaMaleta;
  TestTarjaCensuraESlotsBloqueados;
  TestApresentacaoCobaiaEFatia6;
  TestParte1MaletaCropAlfa;
  TestRotacaoColisaoMaleta;
  TestCondicoesAtivasEValoresEfetivos;
  TestFatia8AtmosferaContidaEReducedMotion;
  TestParteBSolicitacaoELogMestre;
  TestParteCIniciativaAutomatizada;

  WriteLn('Total assertions: ', Passos, ' | Failures: ', Falhas);
  if Falhas > 0 then
    Halt(1);
end.
