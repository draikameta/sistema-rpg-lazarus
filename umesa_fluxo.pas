unit umesa_fluxo;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Math, Ucore;

type
  TStatusSolicitacaoTeste = (
    stPendente,
    stResolvido,
    stCancelado
  );

  TOrigemSolicitacaoTeste = (
    osManual,
    osIniciativa
  );

  { Visao completa do Mestre para um pedido de teste (contem contexto e modificador reais). }
  TSolicitacaoTesteMestre = record
    Id: string;
    TargetUid: string;
    TargetNome: string;
    Pericia: string;
    EhAtributo: Boolean;
    ModificadorReal: Integer;
    MostrarModificador: Boolean;
    ContextoReal: string;
    MostrarContexto: Boolean;
    Origem: TOrigemSolicitacaoTeste;
    Status: TStatusSolicitacaoTeste;
    RolagemId: string;
    ValorAlvo: Integer;
    RolagemFinal: Integer;
    Resultado: TResultadoTeste;
    ConsequenciaPublicada: string;
    CriadoEm: string;
  end;

  { Visao estritamente filtrada entregue ao cliente do jogador.
    Nunca recebe contexto/modificador ocultos nem consequencia privada do mestre. }
  TSolicitacaoTesteJogadorView = record
    Id: string;
    TargetUid: string;
    TargetNome: string;
    Pericia: string;
    EhAtributo: Boolean;
    ModificadorVisivel: Boolean;
    ModificadorPublico: Integer;
    ContextoVisivel: Boolean;
    ContextoPublico: string;
    Origem: TOrigemSolicitacaoTeste;
    Status: TStatusSolicitacaoTeste;
    FilaAguardando: Integer;
    ValorAlvo: Integer;
    RolagemFinal: Integer;
    ResultadoTexto: string;
    ResumoJogador: string;
    ConsequenciaPublicada: string;
  end;

  { Entrada do log exclusivo do Mestre. }
  TEntradaLogMestre = record
    Id: string;
    SolicitacaoId: string;
    OwnerUid: string;
    ParticipanteNome: string;
    JogadorNome: string;
    EhNPC: Boolean;
    Origem: TOrigemSolicitacaoTeste;
    Pericia: string;
    ValorAlvo: Integer;
    ModificadorAplicado: Integer;
    RolagemFinal: Integer;
    Resultado: TResultadoTeste;
    ResultadoTexto: string;
    ResumoMecanico: string;
    ContextoMestre: string;
    ConsequenciaManual: string;
    ConsequenciaPublicada: Boolean;
    CriadoEm: string;
  end;

  TSolicitacaoMestreArray = array of TSolicitacaoTesteMestre;
  TSolicitacaoJogadorArray = array of TSolicitacaoTesteJogadorView;
  TEntradaLogMestreArray = array of TEntradaLogMestre;

  { TGerenciadorTestesMesa }

  TGerenciadorTestesMesa = class
  private
    FSolicitacoes: array of TSolicitacaoTesteMestre;
    FLogMestre: array of TEntradaLogMestre;
    FSeqId: Integer;
    function ProximoId(const Prefixo: string): string;
    function IndiceSolicitacaoPorId(const Id: string): Integer;
    function IndiceLogPorId(const Id: string): Integer;
    function MontarVisaoJogador(const S: TSolicitacaoTesteMestre; QtdAguardando: Integer): TSolicitacaoTesteJogadorView;
  public
    constructor Create;
    procedure LimparTudo;
    procedure LimparSolicitacoes;
    procedure LimparLogMestre;

    { Mestre solicita teste para um participante/jogador (entra na fila daquele targetUid). }
    function SolicitarTeste(const TargetUid, TargetNome, Pericia: string;
      EhAtributo: Boolean; ModDados: Integer; MostrarModificador: Boolean;
      const Contexto: string; MostrarContexto: Boolean;
      Origem: TOrigemSolicitacaoTeste = osManual;
      const IdForcado: string = ''): TSolicitacaoTesteMestre;

    { Mestre cancela pedido pendente; remove da fila do jogador sem gerar rolagem no log. }
    function CancelarPedido(const SolicitacaoId: string): Boolean;

    { Retorna o pedido ativo (primeiro pendente na fila) do jogador, com campos ocultos filtrados. }
    function ObterPedidoAtivoJogador(const TargetUid: string; out View: TSolicitacaoTesteJogadorView): Boolean;
    function ContarPedidosPendentesJogador(const TargetUid: string): Integer;
    function ListarPedidosPendentesMestre: TSolicitacaoMestreArray;
    function ObterUltimoResultadoJogador(const TargetUid: string; out View: TSolicitacaoTesteJogadorView): Boolean;
    function ObterSolicitacaoMestrePorId(const SolicitacaoId: string; out S: TSolicitacaoTesteMestre): Boolean;

    { Jogador resolve o pedido ativo usando as regras reais de TCobaia (RolarPericia).
      Se ModDados estiver oculto, o jogador rola sem ver o modificador; o motor aplica o
      modificador real ao resultado que entra no log do Mestre sem expor o modificador ao jogador. }
    function ResolverPedidoJogador(const SolicitacaoId, TargetUid: string;
      Cobaia: TCobaia; ValorAlvo: Integer;
      out RegMestre: TRolagemRegistro; out EntradaLog: TEntradaLogMestre;
      out ViewJogador: TSolicitacaoTesteJogadorView;
      DadoForcadoBase: Integer = 0): Boolean;

    { Mestre rola diretamente por um NPC ou criatura (sem criar solicitacao de jogador). }
    function RolarDiretoNPC(const NomeNPC, Pericia: string; ValorAlvo: Integer;
      ModDados: Integer = 0; const Contexto: string = '';
      Origem: TOrigemSolicitacaoTeste = osManual;
      DadoForcado: Integer = 0): TEntradaLogMestre;

    { Registra uma rolagem mecanica avulsa no log exclusivo do Mestre (ex.: jogador clicou numa pericia). }
    function RegistrarRolagemNoLogMestre(const OwnerUid, ParticipanteNome, JogadorNome: string;
      const Reg: TRolagemRegistro; EhNPC: Boolean = False;
      const SolicitacaoId: string = ''; const Contexto: string = '';
      Origem: TOrigemSolicitacaoTeste = osManual;
      const IdForcado: string = ''; const CriadoEmForcado: string = ''): TEntradaLogMestre;

    { Mestre edita manualmente a consequencia (nunca gerada automaticamente) e decide se publica. }
    function DefinirConsequenciaManual(const LogId, TextoConsequencia: string): Boolean;
    function DefinirPublicacaoConsequencia(const LogId: string; Publicar: Boolean): Boolean;

    { Acesso estritamente separado: somente Mestre recebe o log completo. }
    function ObterLogMestre(EhMestre: Boolean): TEntradaLogMestreArray;
    function ObterEntradaLogMestre(EhMestre: Boolean; const LogId: string; out Entrada: TEntradaLogMestre): Boolean;

    { Sincronizacao / importacao de estado vindo da nuvem (sem perder integridade). }
    procedure UpsertSolicitacaoRemota(const S: TSolicitacaoTesteMestre);
    procedure UpsertLogRemoto(const E: TEntradaLogMestre);
  end;

  { Parte C: Iniciativa unica automatizada (teste de Destreza -> MOV efetivo -> Destreza). }

  { Dados completos de um participante — exclusivos do painel do Mestre. }
  TParticipanteIniciativaMestre = record
    Id: string;
    TargetUid: string;
    Nome: string;
    RetratoAsset: string;
    EhNPC: Boolean;
    Oculto: Boolean;
    MovimentoEfetivo: Double;
    DestrezaBase: Integer;
    SolicitacaoId: string;
    Rolou: Boolean;
    RolagemFinal: Integer;
    Resultado: TResultadoTeste;
    OrdemBase: Integer;
  end;

  TParticipanteIniciativaMestreArray = array of TParticipanteIniciativaMestre;

  { Item estritamente publico exibido ao jogador: somente nome/retrato (ou ???),
    indicacao de turno atual e destaque do proprio personagem.
    ZERO vida, sanidade, condicao, pericia, movimento, destreza ou resultado. }
  TItemFilaPublicaIniciativa = record
    Id: string;
    TargetUidPublico: string;
    NomeExibido: string;
    RetratoAsset: string;
    EhProprioJogador: Boolean;
    TurnoAtual: Boolean;
    Oculto: Boolean;
  end;

  TItemFilaPublicaIniciativaArray = array of TItemFilaPublicaIniciativa;

  TFilaPublicaIniciativa = record
    Ativa: Boolean;
    Rodada: Integer;
    IndiceTurnoAtual: Integer;
    Itens: TItemFilaPublicaIniciativaArray;
  end;

  TEstadoIniciativaMestre = record
    CombateAtivo: Boolean;
    FilaPublicaAtiva: Boolean;
    AguardandoRolagens: Boolean;
    OrdemManualAtiva: Boolean;
    Rodada: Integer;
    IndiceTurnoAtual: Integer;
    Participantes: TParticipanteIniciativaMestreArray;
  end;

  { TGerenciadorIniciativaMesa }

  TGerenciadorIniciativaMesa = class
  private
    FParticipantes: array of TParticipanteIniciativaMestre;
    FCombateAtivo: Boolean;
    FFilaPublicaAtiva: Boolean;
    FAguardandoRolagens: Boolean;
    FOrdemManualAtiva: Boolean;
    FRodada: Integer;
    FIndiceTurnoAtual: Integer;
    FSeqId: Integer;
    FFilaRemotaJogador: TFilaPublicaIniciativa;
    FUsandoFilaRemota: Boolean;
    function ProximoId: string;
    function IndicePorId(const ParticipanteId: string): Integer;
    function IndicePorSolicitacao(const SolicitacaoId: string): Integer;
    function TodosRolaram: Boolean;
    procedure OrdenarInterno;
  public
    constructor Create;
    procedure LimparTudo;

    function AdicionarParticipante(const TargetUid, Nome, RetratoAsset: string;
      EhNPC, Oculto: Boolean; MovimentoEfetivo: Double; DestrezaBase: Integer;
      const IdForcado: string = ''): TParticipanteIniciativaMestre;
    function RemoverParticipante(const ParticipanteId: string;
      GerTestes: TGerenciadorTestesMesa = nil): Boolean;
    function DefinirOculto(const ParticipanteId: string; Oculto: Boolean): Boolean;
    function AtualizarDesempate(const ParticipanteId: string;
      MovimentoEfetivo: Double; DestrezaBase: Integer): Boolean;

    { Inicia rolagem de iniciativa unica (teste de Destreza):
      - Jogadores recebem solicitacao de teste Destreza (osIniciativa) pelo card da Parte B
      - NPCs/criaturas sao rolados imediatamente se RolarNPCsAutomatico = True }
    function IniciarRolagemIniciativa(GerTestes: TGerenciadorTestesMesa;
      RolarNPCsAutomatico: Boolean = True): Integer;

    { Registra resultado vindo de um jogador que resolveu sua solicitacao de Destreza. }
    function RegistrarResultadoSolicitacao(const SolicitacaoId: string;
      const Reg: TRolagemRegistro; MovimentoEfetivoAtual: Double = -1.0;
      DestrezaAtual: Integer = -1): Boolean;

    { Mestre rola diretamente por um NPC/criatura ou por um jogador pendente (sem travar mesa). }
    function RolarParticipantePeloMestre(const ParticipanteId: string;
      GerTestes: TGerenciadorTestesMesa; out EntradaLog: TEntradaLogMestre;
      DadoForcado: Integer = 0): Boolean;

    { Fecha e ordena com os resultados disponiveis (sem precisar esperar todos se o Mestre quiser). }
    procedure FecharEOrdenarComDisponiveis;
    { Descarta ajuste manual e recalcula ordem automatica. }
    procedure RecalcularOrdem;
    { Ajuste manual do Mestre por arrastar — prevalece ate nova rolagem ou RecalcularOrdem. }
    function MoverParticipanteManual(OrigemIdx, DestinoIdx: Integer): Boolean;

    { Avanca para o proximo turno; ao voltar ao indice 0, incrementa a rodada. }
    function ProximoTurno: Boolean;
    { Encerra o combate e limpa a fila publica SEM apagar o log do Mestre. }
    procedure EncerrarCombate(GerTestes: TGerenciadorTestesMesa = nil);

    function ContarRolados: Integer;
    function ContarPendentes: Integer;
    function QuantidadeParticipantes: Integer;

    { Acesso estritamente separado:
      - ObterFilaPublicaParaJogador: somente dados publicos (sem desempate/ficha).
      - ObterEstadoMestre(False): retorna estado vazio (jogador nunca acessa desempates). }
    function ObterFilaPublicaParaJogador(const UidJogador: string): TFilaPublicaIniciativa;
    function ObterEstadoMestre(EhMestre: Boolean): TEstadoIniciativaMestre;

    { Sincronizacao da fila publica no cliente do jogador (vinda da nuvem). }
    procedure AplicarFilaPublicaRemota(const Fila: TFilaPublicaIniciativa);
    procedure LimparFilaPublicaRemota;
  end;

function ListarNomesPericiasEAtributosEfugio: TStringArray;
function ObterValorPericiaOuAtributoCobaia(Cobaia: TCobaia; const Nome: string; out EhAtributo: Boolean): Integer;
function StatusSolicitacaoParaTexto(St: TStatusSolicitacaoTeste): string;
function TextoParaStatusSolicitacao(const S: string): TStatusSolicitacaoTeste;
function OrigemSolicitacaoParaTexto(O: TOrigemSolicitacaoTeste): string;
function TextoParaOrigemSolicitacao(const S: string): TOrigemSolicitacaoTeste;
function TextoParaResultadoTeste(const S: string): TResultadoTeste;
function GrauResultadoParaOrdem(R: TResultadoTeste): Integer;
function FormatarMovimentoCurto(V: Double): string;

implementation

function StatusSolicitacaoParaTexto(St: TStatusSolicitacaoTeste): string;
begin
  case St of
    stPendente: Result := 'pendente';
    stResolvido: Result := 'resolvido';
  else
    Result := 'cancelado';
  end;
end;

function TextoParaStatusSolicitacao(const S: string): TStatusSolicitacaoTeste;
var
  LowS: string;
begin
  LowS := LowerCase(Trim(S));
  if LowS = 'resolvido' then Result := stResolvido
  else if LowS = 'cancelado' then Result := stCancelado
  else Result := stPendente;
end;

function OrigemSolicitacaoParaTexto(O: TOrigemSolicitacaoTeste): string;
begin
  if O = osIniciativa then Result := 'iniciativa'
  else Result := 'manual';
end;

function TextoParaOrigemSolicitacao(const S: string): TOrigemSolicitacaoTeste;
begin
  if SameText(Trim(S), 'iniciativa') then Result := osIniciativa
  else Result := osManual;
end;

function TextoParaResultadoTeste(const S: string): TResultadoTeste;
var
  Up: string;
begin
  Up := UpperCase(Trim(S));
  if Pos('EXTREMO', Up) > 0 then Result := rtExtremo
  else if Pos('BOM', Up) > 0 then Result := rtBom
  else if Pos('NORMAL', Up) > 0 then Result := rtNormal
  else Result := rtFracasso;
end;

function GrauResultadoParaOrdem(R: TResultadoTeste): Integer;
begin
  // Extremo (3) > Bom (2) > Normal (1) > Falha/Fracasso (0)
  case R of
    rtExtremo: Result := 3;
    rtBom:     Result := 2;
    rtNormal:  Result := 1;
  else
    Result := 0;
  end;
end;

function ListarNomesPericiasEAtributosEfugio: TStringArray;
const
  Nomes: array[0..36] of string = (
    'Destreza',
    'Força',
    'Constituição',
    'Inteligência',
    'Poder',
    'Esquiva',
    'Furtividade',
    'Encontrar',
    'Escutar',
    'Avaliação',
    'Avaliar Alvo',
    'Psicologia',
    'Medicina',
    'Primeiros Socorros',
    'Acrobacia',
    'Arremesso',
    'Atletismo',
    'Aparência',
    'Intimidar',
    'Lábia',
    'Atirar Leves',
    'Atirar Pesadas',
    'Bloqueio',
    'Luta',
    'Modo Rajada',
    'Curiosidades',
    'Mecânica',
    'Sobrevivência',
    'Sorte',
    'Linguagem',
    'Teste de Cognição',
    'Teste Físico',
    'Teste de Diligência',
    'Teste Interpessoal',
    'Teste de Batalha',
    'Teste Geral',
    'Sanidade'
  );
var
  i: Integer;
begin
  SetLength(Result, Length(Nomes));
  for i := 0 to High(Nomes) do
    Result[i] := Nomes[i];
end;

function NormalizarChavePericia(const S: string): string;
begin
  Result := LowerCase(Trim(S));
  Result := StringReplace(Result, 'ç', 'c', [rfReplaceAll]);
  Result := StringReplace(Result, 'ã', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'á', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'â', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'é', 'e', [rfReplaceAll]);
  Result := StringReplace(Result, 'ê', 'e', [rfReplaceAll]);
  Result := StringReplace(Result, 'í', 'i', [rfReplaceAll]);
  Result := StringReplace(Result, 'ó', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'ô', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'õ', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'ú', 'u', [rfReplaceAll]);
  Result := StringReplace(Result, 'Ç', 'c', [rfReplaceAll]);
  Result := StringReplace(Result, 'Ã', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'Á', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'Â', 'a', [rfReplaceAll]);
  Result := StringReplace(Result, 'É', 'e', [rfReplaceAll]);
  Result := StringReplace(Result, 'Ê', 'e', [rfReplaceAll]);
  Result := StringReplace(Result, 'Í', 'i', [rfReplaceAll]);
  Result := StringReplace(Result, 'Ó', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'Ô', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'Õ', 'o', [rfReplaceAll]);
  Result := StringReplace(Result, 'Ú', 'u', [rfReplaceAll]);
end;

function ObterValorPericiaOuAtributoCobaia(Cobaia: TCobaia; const Nome: string; out EhAtributo: Boolean): Integer;
var
  K: string;
begin
  Result := 0;
  EhAtributo := False;
  if Cobaia = nil then Exit;

  K := NormalizarChavePericia(Nome);
  // Cognicao
  if (K = 'inteligencia') then begin EhAtributo := True; Exit(Cobaia.Cog.Inteligencia); end;
  if (K = 'poder') then begin EhAtributo := True; Exit(Cobaia.Cog.Poder); end;
  if (K = 'psicologia') then Exit(Cobaia.Cog.Psicologia);
  if (K = 'medicina') then Exit(Cobaia.Cog.Medicina);
  if (K = 'primeiros socorros') or (K = 'prim. socorros') then Exit(Cobaia.Cog.PrimeirosSocorros);
  if (K = 'teste de cognicao') or (K = 'teste cognicao') then begin EhAtributo := True; Exit(Cobaia.Cog.TesteCognicao); end;

  // Fisico
  if (K = 'acrobacia') then Exit(Cobaia.Fis.Acrobacia);
  if (K = 'arremesso') then Exit(Cobaia.Fis.Arremesso);
  if (K = 'atletismo') then Exit(Cobaia.Fis.Atletismo);
  if (K = 'constituicao') then begin EhAtributo := True; Exit(Cobaia.Fis.Constituicao); end;
  if (K = 'destreza') then begin EhAtributo := True; Exit(Cobaia.Fis.Destreza); end;
  if (K = 'forca') then begin EhAtributo := True; Exit(Cobaia.Fis.Forca); end;
  if (K = 'teste fisico') then begin EhAtributo := True; Exit(Cobaia.Fis.TesteFisico); end;

  // Diligencia
  if (K = 'avaliacao') then Exit(Cobaia.Dil.Avaliacao);
  if (K = 'escutar') then Exit(Cobaia.Dil.Escutar);
  if (K = 'encontrar') then Exit(Cobaia.Dil.Encontrar);
  if (K = 'furtividade') then Exit(Cobaia.Dil.Furtividade);
  if (K = 'avaliar alvo') then Exit(Cobaia.Dil.AvaliarAlvo);
  if (K = 'teste de diligencia') or (K = 'teste diligencia') then begin EhAtributo := True; Exit(Cobaia.Dil.TesteDiligencia); end;

  // Interpessoal
  if (K = 'aparencia') then Exit(Cobaia.Int.Aparencia);
  if (K = 'intimidar') then Exit(Cobaia.Int.Intimidar);
  if (K = 'labia') then Exit(Cobaia.Int.Labia);
  if (K = 'teste interpessoal') then begin EhAtributo := True; Exit(Cobaia.Int.TesteInterpessoal); end;

  // Batalha
  if (K = 'atirar leves') then Exit(Cobaia.Bat.AtirarLeves);
  if (K = 'atirar pesadas') then Exit(Cobaia.Bat.AtirarPesadas);
  if (K = 'bloqueio') then Exit(Cobaia.Bat.Bloqueio);
  if (K = 'esquiva') then Exit(Cobaia.Bat.Esquiva);
  if (K = 'luta') then Exit(Cobaia.Bat.Luta);
  if (K = 'modo rajada') then Exit(Cobaia.Bat.ModoRajada);
  if (K = 'teste de batalha') or (K = 'teste batalha') then begin EhAtributo := True; Exit(Cobaia.Bat.TesteBatalha); end;

  // Geral
  if (K = 'curiosidades') then Exit(Cobaia.Ger.Curiosidades);
  if (K = 'mecanica') then Exit(Cobaia.Ger.Mecanica);
  if (K = 'sobrevivencia') then Exit(Cobaia.Ger.Sobrevivencia);
  if (K = 'sorte') then Exit(Cobaia.Ger.Sorte);
  if (K = 'linguagem') then Exit(Cobaia.Ger.Linguagem);
  if (K = 'teste geral') then begin EhAtributo := True; Exit(Cobaia.Ger.TesteGeral); end;

  // Sanidade
  if (K = 'sanidade') then begin EhAtributo := True; Exit(Cobaia.SanidadeAtual); end;
end;

function FormatarModDadosCurto(ModDados: Integer): string;
begin
  if ModDados > 0 then Result := Format('+%d dado(s)', [ModDados])
  else if ModDados < 0 then Result := Format('%d dado(s)', [ModDados])
  else Result := '';
end;

{ TGerenciadorTestesMesa }

constructor TGerenciadorTestesMesa.Create;
begin
  inherited Create;
  FSeqId := 0;
  SetLength(FSolicitacoes, 0);
  SetLength(FLogMestre, 0);
end;

procedure TGerenciadorTestesMesa.LimparTudo;
begin
  SetLength(FSolicitacoes, 0);
  SetLength(FLogMestre, 0);
end;

procedure TGerenciadorTestesMesa.LimparSolicitacoes;
begin
  SetLength(FSolicitacoes, 0);
end;

procedure TGerenciadorTestesMesa.LimparLogMestre;
begin
  SetLength(FLogMestre, 0);
end;

function TGerenciadorTestesMesa.ProximoId(const Prefixo: string): string;
begin
  Inc(FSeqId);
  Result := Format('%s_%s_%d', [Prefixo, FormatDateTime('yyyymmddhhnnss', Now), FSeqId]);
end;

function TGerenciadorTestesMesa.IndiceSolicitacaoPorId(const Id: string): Integer;
var
  i: Integer;
begin
  Result := -1;
  for i := 0 to High(FSolicitacoes) do
    if SameText(FSolicitacoes[i].Id, Id) then
      Exit(i);
end;

function TGerenciadorTestesMesa.IndiceLogPorId(const Id: string): Integer;
var
  i: Integer;
begin
  Result := -1;
  for i := 0 to High(FLogMestre) do
    if SameText(FLogMestre[i].Id, Id) then
      Exit(i);
end;

function TGerenciadorTestesMesa.MontarVisaoJogador(const S: TSolicitacaoTesteMestre;
  QtdAguardando: Integer): TSolicitacaoTesteJogadorView;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.Id := S.Id;
  Result.TargetUid := S.TargetUid;
  Result.TargetNome := S.TargetNome;
  Result.Pericia := S.Pericia;
  Result.EhAtributo := S.EhAtributo;
  Result.ModificadorVisivel := S.MostrarModificador;
  if S.MostrarModificador then
    Result.ModificadorPublico := S.ModificadorReal
  else
    Result.ModificadorPublico := 0;
  Result.ContextoVisivel := S.MostrarContexto;
  if S.MostrarContexto then
    Result.ContextoPublico := S.ContextoReal
  else
    Result.ContextoPublico := '';
  Result.Origem := S.Origem;
  Result.Status := S.Status;
  Result.FilaAguardando := Max(0, QtdAguardando);
  Result.ValorAlvo := S.ValorAlvo;
  Result.RolagemFinal := S.RolagemFinal;
  if S.Status = stResolvido then
  begin
    Result.ResultadoTexto := ResultadoTesteParaTexto(S.Resultado);
    if S.MostrarModificador and (S.ModificadorReal <> 0) then
      Result.ResumoJogador := Format('%s (%s): d100 -> %d vs %d [%s]',
        [S.Pericia, FormatarModDadosCurto(S.ModificadorReal), S.RolagemFinal, S.ValorAlvo, Result.ResultadoTexto])
    else
      Result.ResumoJogador := Format('%s: d100 -> %d vs %d [%s]',
        [S.Pericia, S.RolagemFinal, S.ValorAlvo, Result.ResultadoTexto]);
  end
  else
  begin
    Result.ResultadoTexto := '';
    Result.ResumoJogador := '';
  end;
  Result.ConsequenciaPublicada := S.ConsequenciaPublicada;
end;

function TGerenciadorTestesMesa.SolicitarTeste(const TargetUid, TargetNome, Pericia: string;
  EhAtributo: Boolean; ModDados: Integer; MostrarModificador: Boolean;
  const Contexto: string; MostrarContexto: Boolean;
  Origem: TOrigemSolicitacaoTeste; const IdForcado: string): TSolicitacaoTesteMestre;
var
  N: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  if Trim(IdForcado) <> '' then
    Result.Id := Trim(IdForcado)
  else
    Result.Id := ProximoId('req');
  Result.TargetUid := Trim(TargetUid);
  Result.TargetNome := Trim(TargetNome);
  Result.Pericia := Trim(Pericia);
  Result.EhAtributo := EhAtributo;
  Result.ModificadorReal := EnsureRange(ModDados, -2, 2);
  Result.MostrarModificador := MostrarModificador;
  Result.ContextoReal := Trim(Contexto);
  Result.MostrarContexto := MostrarContexto;
  Result.Origem := Origem;
  Result.Status := stPendente;
  Result.RolagemId := '';
  Result.ValorAlvo := 0;
  Result.RolagemFinal := 0;
  Result.Resultado := rtFracasso;
  Result.ConsequenciaPublicada := '';
  Result.CriadoEm := FormatDateTime('yyyy-mm-dd"T"hh:nn:ss"Z"', Now);

  N := Length(FSolicitacoes);
  SetLength(FSolicitacoes, N + 1);
  FSolicitacoes[N] := Result;
end;

function TGerenciadorTestesMesa.CancelarPedido(const SolicitacaoId: string): Boolean;
var
  Idx: Integer;
begin
  Result := False;
  Idx := IndiceSolicitacaoPorId(SolicitacaoId);
  if Idx < 0 then Exit;
  if FSolicitacoes[Idx].Status <> stPendente then Exit;
  FSolicitacoes[Idx].Status := stCancelado;
  Result := True;
end;

function TGerenciadorTestesMesa.ContarPedidosPendentesJogador(const TargetUid: string): Integer;
var
  i: Integer;
begin
  Result := 0;
  for i := 0 to High(FSolicitacoes) do
    if (FSolicitacoes[i].Status = stPendente) and SameText(FSolicitacoes[i].TargetUid, Trim(TargetUid)) then
      Inc(Result);
end;

function TGerenciadorTestesMesa.ObterPedidoAtivoJogador(const TargetUid: string;
  out View: TSolicitacaoTesteJogadorView): Boolean;
var
  i, FirstIdx, PendCount: Integer;
begin
  Result := False;
  FillChar(View, SizeOf(View), 0);
  FirstIdx := -1;
  PendCount := 0;
  for i := 0 to High(FSolicitacoes) do
  begin
    if (FSolicitacoes[i].Status = stPendente) and SameText(FSolicitacoes[i].TargetUid, Trim(TargetUid)) then
    begin
      if FirstIdx < 0 then
        FirstIdx := i;
      Inc(PendCount);
    end;
  end;
  if FirstIdx < 0 then Exit;
  View := MontarVisaoJogador(FSolicitacoes[FirstIdx], PendCount - 1);
  Result := True;
end;

function TGerenciadorTestesMesa.ListarPedidosPendentesMestre: TSolicitacaoMestreArray;
var
  i, Count: Integer;
begin
  SetLength(Result, Length(FSolicitacoes));
  Count := 0;
  for i := 0 to High(FSolicitacoes) do
    if FSolicitacoes[i].Status = stPendente then
    begin
      Result[Count] := FSolicitacoes[i];
      Inc(Count);
    end;
  SetLength(Result, Count);
end;

function TGerenciadorTestesMesa.ObterUltimoResultadoJogador(const TargetUid: string;
  out View: TSolicitacaoTesteJogadorView): Boolean;
var
  i: Integer;
begin
  Result := False;
  FillChar(View, SizeOf(View), 0);
  for i := High(FSolicitacoes) downto 0 do
  begin
    if (FSolicitacoes[i].Status = stResolvido) and SameText(FSolicitacoes[i].TargetUid, Trim(TargetUid)) then
    begin
      View := MontarVisaoJogador(FSolicitacoes[i], ContarPedidosPendentesJogador(TargetUid));
      Exit(True);
    end;
  end;
end;

function TGerenciadorTestesMesa.ObterSolicitacaoMestrePorId(const SolicitacaoId: string;
  out S: TSolicitacaoTesteMestre): Boolean;
var
  Idx: Integer;
begin
  Idx := IndiceSolicitacaoPorId(SolicitacaoId);
  Result := Idx >= 0;
  if Result then
    S := FSolicitacoes[Idx]
  else
    FillChar(S, SizeOf(S), 0);
end;

function RolarComDadoBaseOpcional(Cobaia: TCobaia; const NomePericia: string;
  ValorAlvo, ModDados, DadoForcadoBase: Integer): TRolagemRegistro;
var
  QtdDados, i, Escolhido: Integer;
begin
  if DadoForcadoBase <= 0 then
  begin
    if Cobaia <> nil then
      Result := Cobaia.RolarPericia(NomePericia, ValorAlvo, ModDados)
    else
    begin
      // Fallback sem instancia de TCobaia (usa os mesmos limiares de TCobaia)
      if ValorAlvo < 0 then ValorAlvo := 0;
      QtdDados := 1 + Abs(ModDados);
      Result.NomePericia := NomePericia;
      Result.ValorAlvo := ValorAlvo;
      Result.BomAlvo := ValorAlvo div 2;
      Result.ExtremoAlvo := ValorAlvo div 5;
      Result.ModificadorDados := ModDados;
      SetLength(Result.DadosRolados, QtdDados);
      for i := 0 to QtdDados - 1 do
        Result.DadosRolados[i] := Random(100) + 1;
      Escolhido := Result.DadosRolados[0];
      for i := 1 to QtdDados - 1 do
        if ModDados >= 0 then
        begin
          if Result.DadosRolados[i] < Escolhido then Escolhido := Result.DadosRolados[i];
        end
        else
        begin
          if Result.DadosRolados[i] > Escolhido then Escolhido := Result.DadosRolados[i];
        end;
      Result.DadoEscolhido := Escolhido;
      if Escolhido <= Result.ExtremoAlvo then Result.Resultado := rtExtremo
      else if Escolhido <= Result.BomAlvo then Result.Resultado := rtBom
      else if Escolhido <= ValorAlvo then Result.Resultado := rtNormal
      else Result.Resultado := rtFracasso;
    end;
    Exit;
  end;

  // Modo deterministico para testes automatizados
  if ValorAlvo < 0 then ValorAlvo := 0;
  Result.NomePericia := NomePericia;
  Result.ValorAlvo := ValorAlvo;
  if Cobaia <> nil then
  begin
    Result.BomAlvo := Cobaia.CalcBom(ValorAlvo);
    Result.ExtremoAlvo := Cobaia.CalcExtremo(ValorAlvo);
  end
  else
  begin
    Result.BomAlvo := ValorAlvo div 2;
    Result.ExtremoAlvo := ValorAlvo div 5;
  end;
  Result.ModificadorDados := ModDados;
  SetLength(Result.DadosRolados, 1);
  Result.DadosRolados[0] := EnsureRange(DadoForcadoBase, 1, 100);
  Result.DadoEscolhido := Result.DadosRolados[0];
  if Cobaia <> nil then
    Result.Resultado := Cobaia.ClassificarTeste(ValorAlvo, Result.DadoEscolhido)
  else if Result.DadoEscolhido <= Result.ExtremoAlvo then
    Result.Resultado := rtExtremo
  else if Result.DadoEscolhido <= Result.BomAlvo then
    Result.Resultado := rtBom
  else if Result.DadoEscolhido <= ValorAlvo then
    Result.Resultado := rtNormal
  else
    Result.Resultado := rtFracasso;
end;

function TGerenciadorTestesMesa.ResolverPedidoJogador(const SolicitacaoId, TargetUid: string;
  Cobaia: TCobaia; ValorAlvo: Integer;
  out RegMestre: TRolagemRegistro; out EntradaLog: TEntradaLogMestre;
  out ViewJogador: TSolicitacaoTesteJogadorView;
  DadoForcadoBase: Integer): Boolean;
var
  Idx: Integer;
  NomePart, NomeJog: string;
begin
  Result := False;
  FillChar(RegMestre, SizeOf(RegMestre), 0);
  FillChar(EntradaLog, SizeOf(EntradaLog), 0);
  FillChar(ViewJogador, SizeOf(ViewJogador), 0);

  Idx := IndiceSolicitacaoPorId(SolicitacaoId);
  if Idx < 0 then Exit;
  if FSolicitacoes[Idx].Status <> stPendente then Exit;
  if not SameText(FSolicitacoes[Idx].TargetUid, Trim(TargetUid)) then Exit;

  // Usa as regras e limiares ja existentes em TCobaia
  RegMestre := RolarComDadoBaseOpcional(Cobaia, FSolicitacoes[Idx].Pericia, ValorAlvo,
    FSolicitacoes[Idx].ModificadorReal, DadoForcadoBase);

  NomePart := FSolicitacoes[Idx].TargetNome;
  NomeJog := '';
  if Cobaia <> nil then
  begin
    if Trim(Cobaia.Nome) <> '' then NomePart := Cobaia.Nome;
    NomeJog := Cobaia.Jogador;
  end;

  EntradaLog := RegistrarRolagemNoLogMestre(
    FSolicitacoes[Idx].TargetUid, NomePart, NomeJog, RegMestre, False,
    FSolicitacoes[Idx].Id, FSolicitacoes[Idx].ContextoReal, FSolicitacoes[Idx].Origem);

  FSolicitacoes[Idx].Status := stResolvido;
  FSolicitacoes[Idx].RolagemId := EntradaLog.Id;
  FSolicitacoes[Idx].ValorAlvo := ValorAlvo;
  FSolicitacoes[Idx].RolagemFinal := RegMestre.DadoEscolhido;
  FSolicitacoes[Idx].Resultado := RegMestre.Resultado;

  ViewJogador := MontarVisaoJogador(FSolicitacoes[Idx], ContarPedidosPendentesJogador(TargetUid));
  Result := True;
end;

function TGerenciadorTestesMesa.RolarDiretoNPC(const NomeNPC, Pericia: string; ValorAlvo: Integer;
  ModDados: Integer; const Contexto: string; Origem: TOrigemSolicitacaoTeste;
  DadoForcado: Integer): TEntradaLogMestre;
var
  Reg: TRolagemRegistro;
begin
  Reg := RolarComDadoBaseOpcional(nil, Trim(Pericia), ValorAlvo, EnsureRange(ModDados, -2, 2), DadoForcado);
  Result := RegistrarRolagemNoLogMestre('', Trim(NomeNPC), 'NPC/Mestre', Reg, True, '', Trim(Contexto), Origem);
end;

function TGerenciadorTestesMesa.RegistrarRolagemNoLogMestre(const OwnerUid, ParticipanteNome,
  JogadorNome: string; const Reg: TRolagemRegistro; EhNPC: Boolean;
  const SolicitacaoId, Contexto: string; Origem: TOrigemSolicitacaoTeste;
  const IdForcado, CriadoEmForcado: string): TEntradaLogMestre;
var
  N, i: Integer;
  ModTxt: string;
begin
  FillChar(Result, SizeOf(Result), 0);
  if Trim(IdForcado) <> '' then
    Result.Id := Trim(IdForcado)
  else
    Result.Id := ProximoId('log');
  Result.SolicitacaoId := Trim(SolicitacaoId);
  Result.OwnerUid := Trim(OwnerUid);
  Result.ParticipanteNome := Trim(ParticipanteNome);
  Result.JogadorNome := Trim(JogadorNome);
  Result.EhNPC := EhNPC;
  Result.Origem := Origem;
  Result.Pericia := Trim(Reg.NomePericia);
  Result.ValorAlvo := Reg.ValorAlvo;
  Result.ModificadorAplicado := Reg.ModificadorDados;
  Result.RolagemFinal := Reg.DadoEscolhido;
  Result.Resultado := Reg.Resultado;
  Result.ResultadoTexto := ResultadoTesteParaTexto(Reg.Resultado);

  ModTxt := FormatarModDadosCurto(Reg.ModificadorDados);
  if ModTxt <> '' then
    Result.ResumoMecanico := Format('%s [%d/%d/%d • %s] -> %d: %s',
      [Result.Pericia, Reg.ValorAlvo, Reg.BomAlvo, Reg.ExtremoAlvo, ModTxt,
       Reg.DadoEscolhido, Result.ResultadoTexto])
  else
    Result.ResumoMecanico := Format('%s [%d/%d/%d] -> %d: %s',
      [Result.Pericia, Reg.ValorAlvo, Reg.BomAlvo, Reg.ExtremoAlvo,
       Reg.DadoEscolhido, Result.ResultadoTexto]);

  Result.ContextoMestre := Trim(Contexto);
  // Consequencia NUNCA e gerada automaticamente — sempre manual e privada por padrao
  Result.ConsequenciaManual := '';
  Result.ConsequenciaPublicada := False;
  if Trim(CriadoEmForcado) <> '' then
    Result.CriadoEm := Trim(CriadoEmForcado)
  else
    Result.CriadoEm := FormatDateTime('yyyy-mm-dd"T"hh:nn:ss"Z"', Now);

  // Insere no topo (mais recente primeiro)
  N := Length(FLogMestre);
  SetLength(FLogMestre, N + 1);
  for i := N downto 1 do
    FLogMestre[i] := FLogMestre[i - 1];
  FLogMestre[0] := Result;
end;

function TGerenciadorTestesMesa.DefinirConsequenciaManual(const LogId, TextoConsequencia: string): Boolean;
var
  Idx, SIdx: Integer;
begin
  Result := False;
  Idx := IndiceLogPorId(LogId);
  if Idx < 0 then Exit;
  FLogMestre[Idx].ConsequenciaManual := Trim(TextoConsequencia);
  if FLogMestre[Idx].ConsequenciaPublicada and (FLogMestre[Idx].SolicitacaoId <> '') then
  begin
    SIdx := IndiceSolicitacaoPorId(FLogMestre[Idx].SolicitacaoId);
    if SIdx >= 0 then
      FSolicitacoes[SIdx].ConsequenciaPublicada := FLogMestre[Idx].ConsequenciaManual;
  end;
  Result := True;
end;

function TGerenciadorTestesMesa.DefinirPublicacaoConsequencia(const LogId: string; Publicar: Boolean): Boolean;
var
  Idx, SIdx: Integer;
begin
  Result := False;
  Idx := IndiceLogPorId(LogId);
  if Idx < 0 then Exit;
  FLogMestre[Idx].ConsequenciaPublicada := Publicar;
  if FLogMestre[Idx].SolicitacaoId <> '' then
  begin
    SIdx := IndiceSolicitacaoPorId(FLogMestre[Idx].SolicitacaoId);
    if SIdx >= 0 then
    begin
      if Publicar then
        FSolicitacoes[SIdx].ConsequenciaPublicada := FLogMestre[Idx].ConsequenciaManual
      else
        FSolicitacoes[SIdx].ConsequenciaPublicada := '';
    end;
  end;
  Result := True;
end;

function TGerenciadorTestesMesa.ObterLogMestre(EhMestre: Boolean): TEntradaLogMestreArray;
var
  i: Integer;
begin
  // Jogador NUNCA recebe o log completo da mesa
  if not EhMestre then
  begin
    SetLength(Result, 0);
    Exit;
  end;
  SetLength(Result, Length(FLogMestre));
  for i := 0 to High(FLogMestre) do
    Result[i] := FLogMestre[i];
end;

function TGerenciadorTestesMesa.ObterEntradaLogMestre(EhMestre: Boolean; const LogId: string;
  out Entrada: TEntradaLogMestre): Boolean;
var
  Idx: Integer;
begin
  FillChar(Entrada, SizeOf(Entrada), 0);
  if not EhMestre then Exit(False);
  Idx := IndiceLogPorId(LogId);
  Result := Idx >= 0;
  if Result then
    Entrada := FLogMestre[Idx];
end;

procedure TGerenciadorTestesMesa.UpsertSolicitacaoRemota(const S: TSolicitacaoTesteMestre);
var
  Idx, N: Integer;
begin
  Idx := IndiceSolicitacaoPorId(S.Id);
  if Idx >= 0 then
    FSolicitacoes[Idx] := S
  else
  begin
    N := Length(FSolicitacoes);
    SetLength(FSolicitacoes, N + 1);
    FSolicitacoes[N] := S;
  end;
end;

procedure TGerenciadorTestesMesa.UpsertLogRemoto(const E: TEntradaLogMestre);
var
  Idx, N: Integer;
begin
  Idx := IndiceLogPorId(E.Id);
  if Idx >= 0 then
    FLogMestre[Idx] := E
  else
  begin
    N := Length(FLogMestre);
    SetLength(FLogMestre, N + 1);
    FLogMestre[N] := E;
  end;
end;

function FormatarMovimentoCurto(V: Double): string;
var
  IntPart: Integer;
  FS: TFormatSettings;
begin
  IntPart := Round(V);
  if Abs(V - IntPart) < 0.001 then
    Result := IntToStr(IntPart)
  else
  begin
    FS := DefaultFormatSettings;
    FS.DecimalSeparator := ',';
    Result := FormatFloat('0.#', V, FS);
  end;
end;

{ TGerenciadorIniciativaMesa }

constructor TGerenciadorIniciativaMesa.Create;
begin
  inherited Create;
  FSeqId := 0;
  LimparTudo;
end;

procedure TGerenciadorIniciativaMesa.LimparTudo;
begin
  SetLength(FParticipantes, 0);
  FCombateAtivo := False;
  FFilaPublicaAtiva := False;
  FAguardandoRolagens := False;
  FOrdemManualAtiva := False;
  FRodada := 0;
  FIndiceTurnoAtual := 0;
  FillChar(FFilaRemotaJogador, SizeOf(FFilaRemotaJogador), 0);
  SetLength(FFilaRemotaJogador.Itens, 0);
  FUsandoFilaRemota := False;
end;

function TGerenciadorIniciativaMesa.ProximoId: string;
begin
  Inc(FSeqId);
  Result := Format('ini_%s_%d', [FormatDateTime('yyyymmddhhnnss', Now), FSeqId]);
end;

function TGerenciadorIniciativaMesa.IndicePorId(const ParticipanteId: string): Integer;
var
  i: Integer;
begin
  Result := -1;
  for i := 0 to High(FParticipantes) do
    if SameText(FParticipantes[i].Id, ParticipanteId) then
      Exit(i);
end;

function TGerenciadorIniciativaMesa.IndicePorSolicitacao(const SolicitacaoId: string): Integer;
var
  i: Integer;
begin
  Result := -1;
  if Trim(SolicitacaoId) = '' then Exit;
  for i := 0 to High(FParticipantes) do
    if SameText(FParticipantes[i].SolicitacaoId, SolicitacaoId) then
      Exit(i);
end;

function TGerenciadorIniciativaMesa.TodosRolaram: Boolean;
var
  i: Integer;
begin
  if Length(FParticipantes) = 0 then Exit(False);
  Result := True;
  for i := 0 to High(FParticipantes) do
    if not FParticipantes[i].Rolou then
      Exit(False);
end;

function DeveVirAntesIniciativa(const A, B: TParticipanteIniciativaMestre): Boolean;
var
  GA, GB: Integer;
begin
  // Quem ja rolou vem antes de quem ainda esta pendente
  if A.Rolou <> B.Rolou then
    Exit(A.Rolou);

  if A.Rolou and B.Rolou then
  begin
    // 1o criterio: Grau do teste de Destreza (Extremo > Bom > Normal > Falha)
    GA := GrauResultadoParaOrdem(A.Resultado);
    GB := GrauResultadoParaOrdem(B.Resultado);
    if GA <> GB then
      Exit(GA > GB);
  end;

  // 2o criterio (empate): maior movimento efetivo atual primeiro
  if Abs(A.MovimentoEfetivo - B.MovimentoEfetivo) > 0.0001 then
    Exit(A.MovimentoEfetivo > B.MovimentoEfetivo);

  // 3o criterio (empate duplo): maior valor da pericia Destreza primeiro
  if A.DestrezaBase <> B.DestrezaBase then
    Exit(A.DestrezaBase > B.DestrezaBase);

  // Estabilidade deterministica
  Result := A.OrdemBase < B.OrdemBase;
end;

procedure TGerenciadorIniciativaMesa.OrdenarInterno;
var
  i, j: Integer;
  Chave: TParticipanteIniciativaMestre;
begin
  // Insertion sort estavel preservando OrdemBase
  for i := 1 to High(FParticipantes) do
  begin
    Chave := FParticipantes[i];
    j := i - 1;
    while (j >= 0) and DeveVirAntesIniciativa(Chave, FParticipantes[j]) do
    begin
      FParticipantes[j + 1] := FParticipantes[j];
      Dec(j);
    end;
    FParticipantes[j + 1] := Chave;
  end;
end;

function TGerenciadorIniciativaMesa.AdicionarParticipante(const TargetUid, Nome, RetratoAsset: string;
  EhNPC, Oculto: Boolean; MovimentoEfetivo: Double; DestrezaBase: Integer;
  const IdForcado: string): TParticipanteIniciativaMestre;
var
  N: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  if Trim(IdForcado) <> '' then
    Result.Id := Trim(IdForcado)
  else
    Result.Id := ProximoId;
  Result.TargetUid := Trim(TargetUid);
  Result.Nome := Trim(Nome);
  if Result.Nome = '' then
  begin
    if EhNPC then Result.Nome := 'NPC / Criatura'
    else Result.Nome := 'Participante';
  end;
  Result.RetratoAsset := Trim(RetratoAsset);
  Result.EhNPC := EhNPC;
  Result.Oculto := Oculto;
  Result.MovimentoEfetivo := Max(0.0, MovimentoEfetivo);
  Result.DestrezaBase := EnsureRange(DestrezaBase, 0, 999);
  Result.SolicitacaoId := '';
  Result.Rolou := False;
  Result.RolagemFinal := 0;
  Result.Resultado := rtFracasso;

  N := Length(FParticipantes);
  Result.OrdemBase := N;
  SetLength(FParticipantes, N + 1);
  FParticipantes[N] := Result;
  FUsandoFilaRemota := False;
end;

function TGerenciadorIniciativaMesa.RemoverParticipante(const ParticipanteId: string;
  GerTestes: TGerenciadorTestesMesa): Boolean;
var
  Idx, i: Integer;
begin
  Result := False;
  Idx := IndicePorId(ParticipanteId);
  if Idx < 0 then Exit;

  if (GerTestes <> nil) and (FParticipantes[Idx].SolicitacaoId <> '') then
    GerTestes.CancelarPedido(FParticipantes[Idx].SolicitacaoId);

  for i := Idx to High(FParticipantes) - 1 do
    FParticipantes[i] := FParticipantes[i + 1];
  SetLength(FParticipantes, Length(FParticipantes) - 1);

  if Length(FParticipantes) = 0 then
  begin
    FIndiceTurnoAtual := 0;
    FFilaPublicaAtiva := False;
    FAguardandoRolagens := False;
    FCombateAtivo := False;
    FRodada := 0;
  end
  else
  begin
    if Idx < FIndiceTurnoAtual then
      Dec(FIndiceTurnoAtual)
    else if FIndiceTurnoAtual >= Length(FParticipantes) then
      FIndiceTurnoAtual := 0;
    if FAguardandoRolagens and TodosRolaram then
      FecharEOrdenarComDisponiveis;
  end;
  Result := True;
end;

function TGerenciadorIniciativaMesa.DefinirOculto(const ParticipanteId: string; Oculto: Boolean): Boolean;
var
  Idx: Integer;
begin
  Result := False;
  Idx := IndicePorId(ParticipanteId);
  if Idx < 0 then Exit;
  FParticipantes[Idx].Oculto := Oculto;
  Result := True;
end;

function TGerenciadorIniciativaMesa.AtualizarDesempate(const ParticipanteId: string;
  MovimentoEfetivo: Double; DestrezaBase: Integer): Boolean;
var
  Idx: Integer;
begin
  Result := False;
  Idx := IndicePorId(ParticipanteId);
  if Idx < 0 then Exit;
  FParticipantes[Idx].MovimentoEfetivo := Max(0.0, MovimentoEfetivo);
  FParticipantes[Idx].DestrezaBase := EnsureRange(DestrezaBase, 0, 999);
  Result := True;
end;

function TGerenciadorIniciativaMesa.IniciarRolagemIniciativa(GerTestes: TGerenciadorTestesMesa;
  RolarNPCsAutomatico: Boolean): Integer;
var
  i: Integer;
  S: TSolicitacaoTesteMestre;
  EntNpc: TEntradaLogMestre;
begin
  Result := 0;
  if Length(FParticipantes) = 0 then Exit;

  FUsandoFilaRemota := False;
  // Nova rolagem de iniciativa invalida ajuste manual anterior
  FOrdemManualAtiva := False;
  FCombateAtivo := True;
  FFilaPublicaAtiva := False;
  FAguardandoRolagens := True;
  FRodada := 1;
  FIndiceTurnoAtual := 0;

  for i := 0 to High(FParticipantes) do
  begin
    // Cancela pedido antigo de iniciativa ainda aberto, se houver
    if (GerTestes <> nil) and (FParticipantes[i].SolicitacaoId <> '') then
      GerTestes.CancelarPedido(FParticipantes[i].SolicitacaoId);

    FParticipantes[i].SolicitacaoId := '';
    FParticipantes[i].Rolou := False;
    FParticipantes[i].RolagemFinal := 0;
    FParticipantes[i].Resultado := rtFracasso;
    FParticipantes[i].OrdemBase := i;

    if FParticipantes[i].EhNPC then
    begin
      if RolarNPCsAutomatico and (GerTestes <> nil) then
      begin
        EntNpc := GerTestes.RolarDiretoNPC(FParticipantes[i].Nome, 'Destreza',
          FParticipantes[i].DestrezaBase, 0, 'Iniciativa (Destreza)', osIniciativa);
        FParticipantes[i].Rolou := True;
        FParticipantes[i].RolagemFinal := EntNpc.RolagemFinal;
        FParticipantes[i].Resultado := EntNpc.Resultado;
        Inc(Result);
      end;
    end
    else
    begin
      if (GerTestes <> nil) and (Trim(FParticipantes[i].TargetUid) <> '') then
      begin
        S := GerTestes.SolicitarTeste(FParticipantes[i].TargetUid, FParticipantes[i].Nome,
          'Destreza', True, 0, True, 'Teste de Iniciativa (Destreza)', True, osIniciativa);
        FParticipantes[i].SolicitacaoId := S.Id;
        Inc(Result);
      end;
    end;
  end;

  if TodosRolaram then
    FecharEOrdenarComDisponiveis;
end;

function TGerenciadorIniciativaMesa.RegistrarResultadoSolicitacao(const SolicitacaoId: string;
  const Reg: TRolagemRegistro; MovimentoEfetivoAtual: Double; DestrezaAtual: Integer): Boolean;
var
  Idx: Integer;
begin
  Result := False;
  Idx := IndicePorSolicitacao(SolicitacaoId);
  if Idx < 0 then Exit;

  FParticipantes[Idx].Rolou := True;
  FParticipantes[Idx].RolagemFinal := Reg.DadoEscolhido;
  FParticipantes[Idx].Resultado := Reg.Resultado;
  if MovimentoEfetivoAtual >= 0.0 then
    FParticipantes[Idx].MovimentoEfetivo := MovimentoEfetivoAtual;
  if DestrezaAtual >= 0 then
    FParticipantes[Idx].DestrezaBase := DestrezaAtual;

  if TodosRolaram then
    FecharEOrdenarComDisponiveis
  else if FFilaPublicaAtiva and (not FOrdemManualAtiva) then
    OrdenarInterno;

  Result := True;
end;

function TGerenciadorIniciativaMesa.RolarParticipantePeloMestre(const ParticipanteId: string;
  GerTestes: TGerenciadorTestesMesa; out EntradaLog: TEntradaLogMestre;
  DadoForcado: Integer): Boolean;
var
  Idx: Integer;
  Reg: TRolagemRegistro;
  JogNome: string;
begin
  Result := False;
  FillChar(EntradaLog, SizeOf(EntradaLog), 0);
  Idx := IndicePorId(ParticipanteId);
  if Idx < 0 then Exit;

  // Se havia pedido pendente para este jogador, cancela para nao duplicar
  if (GerTestes <> nil) and (FParticipantes[Idx].SolicitacaoId <> '') then
  begin
    GerTestes.CancelarPedido(FParticipantes[Idx].SolicitacaoId);
    FParticipantes[Idx].SolicitacaoId := '';
  end;

  Reg := RolarComDadoBaseOpcional(nil, 'Destreza', FParticipantes[Idx].DestrezaBase, 0, DadoForcado);
  if FParticipantes[Idx].EhNPC then
    JogNome := 'NPC/Mestre'
  else
    JogNome := 'Rolado pelo Mestre';

  if GerTestes <> nil then
    EntradaLog := GerTestes.RegistrarRolagemNoLogMestre(
      FParticipantes[Idx].TargetUid, FParticipantes[Idx].Nome, JogNome, Reg,
      FParticipantes[Idx].EhNPC, '', 'Iniciativa (Destreza)', osIniciativa);

  FParticipantes[Idx].Rolou := True;
  FParticipantes[Idx].RolagemFinal := Reg.DadoEscolhido;
  FParticipantes[Idx].Resultado := Reg.Resultado;

  if TodosRolaram then
    FecharEOrdenarComDisponiveis
  else if FFilaPublicaAtiva and (not FOrdemManualAtiva) then
    OrdenarInterno;

  Result := True;
end;

procedure TGerenciadorIniciativaMesa.FecharEOrdenarComDisponiveis;
begin
  if Length(FParticipantes) = 0 then Exit;
  if not FOrdemManualAtiva then
    OrdenarInterno;
  FCombateAtivo := True;
  FFilaPublicaAtiva := True;
  FAguardandoRolagens := not TodosRolaram;
  if FRodada < 1 then
    FRodada := 1;
  if (FIndiceTurnoAtual < 0) or (FIndiceTurnoAtual >= Length(FParticipantes)) then
    FIndiceTurnoAtual := 0;
end;

procedure TGerenciadorIniciativaMesa.RecalcularOrdem;
begin
  if Length(FParticipantes) = 0 then Exit;
  FOrdemManualAtiva := False;
  OrdenarInterno;
  FIndiceTurnoAtual := 0;
  if FCombateAtivo then
  begin
    FFilaPublicaAtiva := True;
    if FRodada < 1 then FRodada := 1;
  end;
end;

function TGerenciadorIniciativaMesa.MoverParticipanteManual(OrigemIdx, DestinoIdx: Integer): Boolean;
var
  Item: TParticipanteIniciativaMestre;
  i: Integer;
begin
  Result := False;
  if (OrigemIdx < 0) or (OrigemIdx > High(FParticipantes)) then Exit;
  if (DestinoIdx < 0) or (DestinoIdx > High(FParticipantes)) then Exit;
  if OrigemIdx = DestinoIdx then Exit(True);

  Item := FParticipantes[OrigemIdx];
  if OrigemIdx < DestinoIdx then
  begin
    for i := OrigemIdx to DestinoIdx - 1 do
      FParticipantes[i] := FParticipantes[i + 1];
  end
  else
  begin
    for i := OrigemIdx downto DestinoIdx + 1 do
      FParticipantes[i] := FParticipantes[i - 1];
  end;
  FParticipantes[DestinoIdx] := Item;

  // Mantem turno acompanhando o participante correto
  if FFilaPublicaAtiva then
  begin
    if FIndiceTurnoAtual = OrigemIdx then
      FIndiceTurnoAtual := DestinoIdx
    else if (OrigemIdx < FIndiceTurnoAtual) and (DestinoIdx >= FIndiceTurnoAtual) then
      Dec(FIndiceTurnoAtual)
    else if (OrigemIdx > FIndiceTurnoAtual) and (DestinoIdx <= FIndiceTurnoAtual) then
      Inc(FIndiceTurnoAtual);
  end;

  FOrdemManualAtiva := True;
  Result := True;
end;

function TGerenciadorIniciativaMesa.ProximoTurno: Boolean;
begin
  Result := False;
  if (not FFilaPublicaAtiva) or (Length(FParticipantes) = 0) then Exit;
  Inc(FIndiceTurnoAtual);
  if FIndiceTurnoAtual >= Length(FParticipantes) then
  begin
    FIndiceTurnoAtual := 0;
    Inc(FRodada);
  end;
  Result := True;
end;

procedure TGerenciadorIniciativaMesa.EncerrarCombate(GerTestes: TGerenciadorTestesMesa);
var
  i: Integer;
begin
  // Cancela pedidos de iniciativa ainda pendentes SEM tocar no log do Mestre
  if GerTestes <> nil then
  begin
    for i := 0 to High(FParticipantes) do
    begin
      if FParticipantes[i].SolicitacaoId <> '' then
        GerTestes.CancelarPedido(FParticipantes[i].SolicitacaoId);
    end;
  end;

  for i := 0 to High(FParticipantes) do
  begin
    FParticipantes[i].SolicitacaoId := '';
    FParticipantes[i].Rolou := False;
    FParticipantes[i].RolagemFinal := 0;
    FParticipantes[i].Resultado := rtFracasso;
  end;

  FCombateAtivo := False;
  FFilaPublicaAtiva := False;
  FAguardandoRolagens := False;
  FOrdemManualAtiva := False;
  FRodada := 0;
  FIndiceTurnoAtual := 0;
  LimparFilaPublicaRemota;
end;

function TGerenciadorIniciativaMesa.ContarRolados: Integer;
var
  i: Integer;
begin
  Result := 0;
  for i := 0 to High(FParticipantes) do
    if FParticipantes[i].Rolou then
      Inc(Result);
end;

function TGerenciadorIniciativaMesa.ContarPendentes: Integer;
begin
  Result := Length(FParticipantes) - ContarRolados;
end;

function TGerenciadorIniciativaMesa.QuantidadeParticipantes: Integer;
begin
  Result := Length(FParticipantes);
end;

function TGerenciadorIniciativaMesa.ObterFilaPublicaParaJogador(
  const UidJogador: string): TFilaPublicaIniciativa;
var
  i: Integer;
  UidTrim: string;
begin
  if FUsandoFilaRemota then
  begin
    Result := FFilaRemotaJogador;
    SetLength(Result.Itens, Length(FFilaRemotaJogador.Itens));
    UidTrim := Trim(UidJogador);
    for i := 0 to High(FFilaRemotaJogador.Itens) do
    begin
      Result.Itens[i] := FFilaRemotaJogador.Itens[i];
      if Result.Itens[i].Oculto then
      begin
        Result.Itens[i].NomeExibido := '???';
        Result.Itens[i].RetratoAsset := '';
      end;
      Result.Itens[i].EhProprioJogador := (UidTrim <> '') and
        (Result.Itens[i].TargetUidPublico <> '') and
        SameText(Result.Itens[i].TargetUidPublico, UidTrim);
      Result.Itens[i].TurnoAtual := Result.Ativa and (i = Result.IndiceTurnoAtual);
    end;
    Exit;
  end;

  FillChar(Result, SizeOf(Result), 0);
  SetLength(Result.Itens, 0);
  if (not FFilaPublicaAtiva) or (Length(FParticipantes) = 0) then Exit;

  UidTrim := Trim(UidJogador);
  Result.Ativa := True;
  Result.Rodada := Max(1, FRodada);
  Result.IndiceTurnoAtual := EnsureRange(FIndiceTurnoAtual, 0, High(FParticipantes));
  SetLength(Result.Itens, Length(FParticipantes));

  for i := 0 to High(FParticipantes) do
  begin
    FillChar(Result.Itens[i], SizeOf(Result.Itens[i]), 0);
    Result.Itens[i].Id := FParticipantes[i].Id;
    Result.Itens[i].Oculto := FParticipantes[i].Oculto;
    if FParticipantes[i].Oculto then
    begin
      // Participante oculto aparece como ??? sem vazar nome real nem retrato
      Result.Itens[i].NomeExibido := '???';
      Result.Itens[i].RetratoAsset := '';
      Result.Itens[i].TargetUidPublico := '';
    end
    else
    begin
      Result.Itens[i].NomeExibido := FParticipantes[i].Nome;
      Result.Itens[i].RetratoAsset := FParticipantes[i].RetratoAsset;
      if FParticipantes[i].EhNPC then
        Result.Itens[i].TargetUidPublico := ''
      else
        Result.Itens[i].TargetUidPublico := FParticipantes[i].TargetUid;
    end;
    Result.Itens[i].EhProprioJogador := (UidTrim <> '') and
      (Result.Itens[i].TargetUidPublico <> '') and
      SameText(Result.Itens[i].TargetUidPublico, UidTrim);
    Result.Itens[i].TurnoAtual := (i = Result.IndiceTurnoAtual);
  end;
end;

function TGerenciadorIniciativaMesa.ObterEstadoMestre(EhMestre: Boolean): TEstadoIniciativaMestre;
var
  i: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  SetLength(Result.Participantes, 0);
  // Jogador NUNCA tem acesso a valores de desempate (MOV, Destreza, resultado de terceiros)
  if not EhMestre then Exit;

  Result.CombateAtivo := FCombateAtivo;
  Result.FilaPublicaAtiva := FFilaPublicaAtiva;
  Result.AguardandoRolagens := FAguardandoRolagens;
  Result.OrdemManualAtiva := FOrdemManualAtiva;
  Result.Rodada := FRodada;
  Result.IndiceTurnoAtual := FIndiceTurnoAtual;
  SetLength(Result.Participantes, Length(FParticipantes));
  for i := 0 to High(FParticipantes) do
    Result.Participantes[i] := FParticipantes[i];
end;

procedure TGerenciadorIniciativaMesa.AplicarFilaPublicaRemota(const Fila: TFilaPublicaIniciativa);
var
  i: Integer;
begin
  FFilaRemotaJogador.Ativa := Fila.Ativa;
  FFilaRemotaJogador.Rodada := Fila.Rodada;
  FFilaRemotaJogador.IndiceTurnoAtual := Fila.IndiceTurnoAtual;
  SetLength(FFilaRemotaJogador.Itens, Length(Fila.Itens));
  for i := 0 to High(Fila.Itens) do
  begin
    FFilaRemotaJogador.Itens[i] := Fila.Itens[i];
    if FFilaRemotaJogador.Itens[i].Oculto then
    begin
      FFilaRemotaJogador.Itens[i].NomeExibido := '???';
      FFilaRemotaJogador.Itens[i].RetratoAsset := '';
      FFilaRemotaJogador.Itens[i].TargetUidPublico := '';
    end;
  end;
  FUsandoFilaRemota := True;
end;

procedure TGerenciadorIniciativaMesa.LimparFilaPublicaRemota;
begin
  FillChar(FFilaRemotaJogador, SizeOf(FFilaRemotaJogador), 0);
  SetLength(FFilaRemotaJogador.Itens, 0);
  FUsandoFilaRemota := False;
end;

end.
