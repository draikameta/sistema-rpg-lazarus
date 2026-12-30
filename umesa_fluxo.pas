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

function ListarNomesPericiasEAtributosEfugio: TStringArray;
function ObterValorPericiaOuAtributoCobaia(Cobaia: TCobaia; const Nome: string; out EhAtributo: Boolean): Integer;
function StatusSolicitacaoParaTexto(St: TStatusSolicitacaoTeste): string;
function TextoParaStatusSolicitacao(const S: string): TStatusSolicitacaoTeste;
function OrigemSolicitacaoParaTexto(O: TOrigemSolicitacaoTeste): string;
function TextoParaOrigemSolicitacao(const S: string): TOrigemSolicitacaoTeste;
function TextoParaResultadoTeste(const S: string): TResultadoTeste;
function GrauResultadoParaOrdem(R: TResultadoTeste): Integer;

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

end.
