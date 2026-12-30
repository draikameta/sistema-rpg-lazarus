unit upersonagens_catalogo;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Contnrs, Graphics, Ucore;

type
  TCategoriaCatalogo = (catNormal, catBonus);

  TDificuldadePersonagem = (
    difMuitoFacil,
    difFacil,
    difIntermediario,
    difDificil,
    difPesadelo
  );

  TPapelUsuario = (puJogador, puMestre);

  TStatusEscolhaMesa = (emDisponivel, emEscolhido, emMorto);

  TPericiaTemplate = record
    Nome: string;
    Categoria: string;
    ValorBase: Integer;
    Tipo: TTipoPericia;
    BomOverride: Integer;
    ExtremoOverride: Integer;
    EhAnomalia: Boolean;
    EhEspecial: Boolean;
  end;

  THabilidadeTemplate = record
    Nome: string;
    Descricao: string;
    Custo: string;
    Limite: string;
    Requisito: string;
    DesbloqueadaInicialmente: Boolean;
    SemDescricaoNaFonte: Boolean;
    EhSpoilerMestre: Boolean;
  end;

  TLembrancaTemplate = record
    Nivel: string;
    Texto: string;
    EhSpoilerMestre: Boolean;
  end;

  TMarcaTemplate = record
    AlvoNpc: string;
    Descricao: string;
    Incompleta: Boolean;
    EhSpoilerMestre: Boolean;
  end;

  TCaminhoVariante = record
    Nome: string;
    Descricao: string;
    RetratoArquivo: string;
    ArmCON, ArmPER, ArmCOR, ArmFIS, ArmCRB: Integer;
    PericiaEspecialNome: string;
    PericiaEspecialValor: Integer;
    Habilidades: array of THabilidadeTemplate;
    Lembrancas: array of TLembrancaTemplate;
  end;

  TPersonagemTemplate = class
  public
    Id: string;
    NomeExibicao: string;
    NomeDefinivelPeloJogador: Boolean;
    Categoria: TCategoriaCatalogo;
    Dificuldade: TDificuldadePersonagem;
    RetratoArquivo: string;
    LigacaoEnredo: string;
    Altura: string;
    IdadeTexto: string;
    Nacionalidade: string;
    Tendencia: string;
    SentidoAgucado: string;
    Linguas: string;
    Conceito: string;
    Citacao: string;
    NotasPublicas: TStringList;
    DivergenciaNota: string;

    UsaSanidade: Boolean;
    SanidadeOcultaNoCatalogo: Boolean;
    ArmaduraOcultaNoCatalogo: Boolean;
    PericiasOcultasNoCatalogo: Boolean;
    HabilidadesOcultasNoCatalogo: Boolean;

    ExigeEscolhaCaminho: Boolean;
    ExigeEscolhaFobia: Boolean;
    ExigeEscolhaPocoes: Boolean;
    ExigeEscolhaArmaInicial: Boolean;

    VidaMax: Integer;
    SanidadeMax: Integer;
    ArmCON, ArmPER, ArmCOR, ArmFIS, ArmCRB: Integer;
    Corpo: Integer;
    Movimento: Integer;
    MaletaColunas: Integer;
    MaletaLinhas: Integer;
    RublosIniciais: Integer;

    NomeSecretoMestre: string;
    NotasSpoilerMestre: TStringList;

    Pericias: array of TPericiaTemplate;
    Habilidades: array of THabilidadeTemplate;
    Lembrancas: array of TLembrancaTemplate;
    Marcas: array of TMarcaTemplate;
    Caminhos: array of TCaminhoVariante;

    constructor Create;
    destructor Destroy; override;

    procedure AdicionarPericia(const ANome, ACategoria: string; AValorBase: Integer;
      ATipo: TTipoPericia = tpNormal; ABomOverride: Integer = -1; AExtremoOverride: Integer = -1;
      AEhAnomalia: Boolean = False; AEhEspecial: Boolean = False);
    procedure AdicionarHabilidade(const ANome, ADescricao: string; const ACusto: string = '';
      const ALimite: string = ''; const ARequisito: string = '';
      ADesbloqueadaInicialmente: Boolean = True; ASemDescricaoNaFonte: Boolean = False;
      AEhSpoilerMestre: Boolean = False);
    procedure AdicionarLembranca(const ANivel, ATexto: string; AEhSpoilerMestre: Boolean = False);
    procedure AdicionarMarca(const AAlvoNpc, ADescricao: string;
      AIncompleta: Boolean = False; AEhSpoilerMestre: Boolean = False);
    procedure AdicionarCaminho(const ACaminho: TCaminhoVariante);
    function BuscarCaminho(const NomeCaminho: string; out CaminhoOut: TCaminhoVariante): Boolean;

    function PodeVerDadoOculto(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean): Boolean;
    function PodeVerSpoilerMestre(Papel: TPapelUsuario): Boolean;
    function TextoSanidadeParaUI(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean): string;
    function TextoArmaduraParaUI(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean): string;
    function TextoNomeParaUI(Papel: TPapelUsuario): string;
    function ObterMelhoresPericiasResumo(MaxItens: Integer = 3): string;
    function HabilidadeNomeEhSecreto(const H: THabilidadeTemplate): Boolean;
    procedure FormatarHabilidadesParaUI(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean;
      const CaminhoSelecionado: string; Destino: TStrings;
      out TemDetalheCensurado, TemNomeSecreto: Boolean);
    procedure FormatarPericiasParaUI(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean;
      Destino: TStrings; out PericiasCensuradas: Boolean);

    procedure AplicarEmCobaia(Destino: TCobaia; const NomeJogador, NomePersonalizado,
      Caminho, Fobia: string);
  end;

  TEscolhaMesa = class
  public
    PersonagemId: string;
    Jogador: string;
    NomePersonalizado: string;
    CaminhoEscolhido: string;
    FobiaEscolhida: string;
    Status: TStatusEscolhaMesa;
    AprovadoPeloMestre: Boolean;
  end;

  TGerenciadorCatalogoMesa = class
  private
    FTemplates: TObjectList;
    FEscolhas: TObjectList;
    FPermitirExcecaoBonus: Boolean;
  public
    constructor Create;
    destructor Destroy; override;

    procedure LimparTemplates;
    procedure LimparEscolhas;

    procedure AdicionarTemplate(Template: TPersonagemTemplate);
    function BuscarTemplate(const PersonagemId: string): TPersonagemTemplate;
    function QuantidadeTemplates: Integer;
    function ObterTemplate(Index: Integer): TPersonagemTemplate;

    function StatusPersonagem(const PersonagemId: string): TStatusEscolhaMesa;
    function ObterEscolha(const PersonagemId: string): TEscolhaMesa;
    function ContarBonusUsados: Integer;
    function JogadorJaTemEscolha(const Jogador: string): Boolean;

    function PodeEscolher(const PersonagemId, Jogador: string; out MotivoBloqueio: string): Boolean;
    function ConfirmarEscolha(const PersonagemId, Jogador, NomePersonalizado, Caminho, Fobia: string;
      out MotivoErro: string): Boolean;
    function MarcarMortePermanente(const PersonagemId: string): Boolean;
    function InstanciarFichaConfirmada(const PersonagemId: string): TCobaia;

    property PermitirExcecaoBonus: Boolean read FPermitirExcecaoBonus write FPermitirExcecaoBonus;
  end;

function CategoriaCatalogoParaTexto(Cat: TCategoriaCatalogo): string;
function DificuldadeParaTexto(Dif: TDificuldadePersonagem): string;
function StatusEscolhaParaTexto(Status: TStatusEscolhaMesa): string;

implementation

function NormalizarChavePericia(const S: string): string;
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

procedure AplicarPericiaEmCobaia(Destino: TCobaia; const NomePericia: string; ValorBase: Integer);
var
  Key: string;
begin
  if Destino = nil then Exit;
  Key := NormalizarChavePericia(NomePericia);

  if (Key = 'inteligencia') then Destino.Cog.Inteligencia := ValorBase
  else if (Key = 'poder') then Destino.Cog.Poder := ValorBase
  else if (Key = 'psicologia') or (Key = 'psicologia social') then Destino.Cog.Psicologia := ValorBase
  else if (Key = 'medicina') then Destino.Cog.Medicina := ValorBase
  else if (Key = 'primeiros socorros') then Destino.Cog.PrimeirosSocorros := ValorBase
  else if (Key = 'cognicao') or (Key = 'teste de cognicao') or (Key = 'teste cognicao') then Destino.Cog.TesteCognicao := ValorBase

  else if (Key = 'acrobacia') then Destino.Fis.Acrobacia := ValorBase
  else if (Key = 'arremesso') then Destino.Fis.Arremesso := ValorBase
  else if (Key = 'atletismo') then Destino.Fis.Atletismo := ValorBase
  else if (Key = 'constituicao') then Destino.Fis.Constituicao := ValorBase
  else if (Key = 'destreza') then Destino.Fis.Destreza := ValorBase
  else if (Key = 'forca') then Destino.Fis.Forca := ValorBase
  else if (Key = 'fisico') or (Key = 'teste de fisico') or (Key = 'teste fisico') then Destino.Fis.TesteFisico := ValorBase

  else if (Key = 'avaliacao') then Destino.Dil.Avaliacao := ValorBase
  else if (Key = 'escutar') then Destino.Dil.Escutar := ValorBase
  else if (Key = 'encontrar') or (Key = 'investigacao') then Destino.Dil.Encontrar := ValorBase
  else if (Key = 'furtividade') then Destino.Dil.Furtividade := ValorBase
  else if (Key = 'avaliar alvo') then Destino.Dil.AvaliarAlvo := ValorBase
  else if (Key = 'diligencia') or (Key = 'teste de diligencia') or (Key = 'teste diligencia') then Destino.Dil.TesteDiligencia := ValorBase

  else if (Key = 'aparencia') then Destino.Int.Aparencia := ValorBase
  else if (Key = 'intimidar') or (Key = 'intimidacao') then Destino.Int.Intimidar := ValorBase
  else if (Key = 'labia') then Destino.Int.Labia := ValorBase
  else if (Key = 'interpessoal') or (Key = 'teste interpessoal') or (Key = 'teste de interpessoal') then Destino.Int.TesteInterpessoal := ValorBase

  else if (Key = 'atirar leves') or (Key = 'atirar pistolas') or (Key = 'atirar') then Destino.Bat.AtirarLeves := ValorBase
  else if (Key = 'atirar pesadas') then Destino.Bat.AtirarPesadas := ValorBase
  else if (Key = 'bloqueio') then Destino.Bat.Bloqueio := ValorBase
  else if (Key = 'esquiva') then Destino.Bat.Esquiva := ValorBase
  else if (Key = 'luta') then Destino.Bat.Luta := ValorBase
  else if (Key = 'modo rajada') or (Key = 'rajada') then Destino.Bat.ModoRajada := ValorBase
  else if (Key = 'batalha') or (Key = 'teste de batalha') or (Key = 'teste batalha') then Destino.Bat.TesteBatalha := ValorBase

  else if (Key = 'curiosidades') then Destino.Ger.Curiosidades := ValorBase
  else if (Key = 'mecanica') then Destino.Ger.Mecanica := ValorBase
  else if (Key = 'sobrevivencia') then Destino.Ger.Sobrevivencia := ValorBase
  else if (Key = 'sorte') then Destino.Ger.Sorte := ValorBase
  else if (Key = 'linguagem') then Destino.Ger.Linguagem := ValorBase
  else if (Key = 'geral') or (Key = 'teste de geral') or (Key = 'teste geral') then Destino.Ger.TesteGeral := ValorBase;
end;

function CategoriaCatalogoParaTexto(Cat: TCategoriaCatalogo): string;
begin
  case Cat of
    catNormal: Result := 'Normal';
    catBonus: Result := 'Bônus';
  end;
end;

function DificuldadeParaTexto(Dif: TDificuldadePersonagem): string;
begin
  case Dif of
    difMuitoFacil: Result := 'Muito Fácil';
    difFacil: Result := 'Fácil';
    difIntermediario: Result := 'Intermediário';
    difDificil: Result := 'Difícil';
    difPesadelo: Result := 'PESADELO';
  end;
end;

function StatusEscolhaParaTexto(Status: TStatusEscolhaMesa): string;
begin
  case Status of
    emDisponivel: Result := 'Disponível';
    emEscolhido: Result := 'Escolhido';
    emMorto: Result := 'Morto (Permanente)';
  end;
end;

{ TPersonagemTemplate }

constructor TPersonagemTemplate.Create;
begin
  inherited Create;
  NotasPublicas := TStringList.Create;
  NotasSpoilerMestre := TStringList.Create;
  Categoria := catNormal;
  Dificuldade := difFacil;
  Tendencia := 'Neutro';
  UsaSanidade := True;
  VidaMax := 10;
  SanidadeMax := 10;
  MaletaColunas := 5;
  MaletaLinhas := 10;
  Movimento := 9;
end;

destructor TPersonagemTemplate.Destroy;
begin
  NotasPublicas.Free;
  NotasSpoilerMestre.Free;
  inherited Destroy;
end;

procedure TPersonagemTemplate.AdicionarPericia(const ANome, ACategoria: string; AValorBase: Integer;
  ATipo: TTipoPericia = tpNormal; ABomOverride: Integer = -1; AExtremoOverride: Integer = -1;
  AEhAnomalia: Boolean = False; AEhEspecial: Boolean = False);
var
  N: Integer;
begin
  N := Length(Pericias);
  SetLength(Pericias, N + 1);
  Pericias[N].Nome := ANome;
  Pericias[N].Categoria := ACategoria;
  Pericias[N].ValorBase := AValorBase;
  Pericias[N].Tipo := ATipo;
  Pericias[N].BomOverride := ABomOverride;
  Pericias[N].ExtremoOverride := AExtremoOverride;
  Pericias[N].EhAnomalia := AEhAnomalia;
  Pericias[N].EhEspecial := AEhEspecial;
end;

procedure TPersonagemTemplate.AdicionarHabilidade(const ANome, ADescricao: string; const ACusto: string = '';
  const ALimite: string = ''; const ARequisito: string = '';
  ADesbloqueadaInicialmente: Boolean = True; ASemDescricaoNaFonte: Boolean = False;
  AEhSpoilerMestre: Boolean = False);
var
  N: Integer;
begin
  N := Length(Habilidades);
  SetLength(Habilidades, N + 1);
  Habilidades[N].Nome := ANome;
  Habilidades[N].Descricao := ADescricao;
  Habilidades[N].Custo := ACusto;
  Habilidades[N].Limite := ALimite;
  Habilidades[N].Requisito := ARequisito;
  Habilidades[N].DesbloqueadaInicialmente := ADesbloqueadaInicialmente;
  Habilidades[N].SemDescricaoNaFonte := ASemDescricaoNaFonte;
  Habilidades[N].EhSpoilerMestre := AEhSpoilerMestre;
end;

procedure TPersonagemTemplate.AdicionarLembranca(const ANivel, ATexto: string; AEhSpoilerMestre: Boolean = False);
var
  N: Integer;
begin
  N := Length(Lembrancas);
  SetLength(Lembrancas, N + 1);
  Lembrancas[N].Nivel := ANivel;
  Lembrancas[N].Texto := ATexto;
  Lembrancas[N].EhSpoilerMestre := AEhSpoilerMestre;
end;

procedure TPersonagemTemplate.AdicionarMarca(const AAlvoNpc, ADescricao: string;
  AIncompleta: Boolean = False; AEhSpoilerMestre: Boolean = False);
var
  N: Integer;
begin
  N := Length(Marcas);
  SetLength(Marcas, N + 1);
  Marcas[N].AlvoNpc := AAlvoNpc;
  Marcas[N].Descricao := ADescricao;
  Marcas[N].Incompleta := AIncompleta;
  Marcas[N].EhSpoilerMestre := AEhSpoilerMestre;
end;

procedure TPersonagemTemplate.AdicionarCaminho(const ACaminho: TCaminhoVariante);
var
  N: Integer;
begin
  N := Length(Caminhos);
  SetLength(Caminhos, N + 1);
  Caminhos[N] := ACaminho;
end;

function TPersonagemTemplate.BuscarCaminho(const NomeCaminho: string; out CaminhoOut: TCaminhoVariante): Boolean;
var
  i: Integer;
begin
  Result := False;
  for i := 0 to High(Caminhos) do
  begin
    if SameText(Trim(Caminhos[i].Nome), Trim(NomeCaminho)) then
    begin
      CaminhoOut := Caminhos[i];
      Exit(True);
    end;
  end;
end;

function TPersonagemTemplate.PodeVerDadoOculto(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean): Boolean;
begin
  Result := (Papel = puMestre) or ConfirmadoParaJogador;
end;

function TPersonagemTemplate.PodeVerSpoilerMestre(Papel: TPapelUsuario): Boolean;
begin
  Result := Papel = puMestre;
end;

function TPersonagemTemplate.TextoSanidadeParaUI(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean): string;
begin
  if not UsaSanidade then
    Result := 'N/A'
  else if SanidadeOcultaNoCatalogo and not PodeVerDadoOculto(Papel, ConfirmadoParaJogador) then
    Result := '???'
  else
    Result := IntToStr(SanidadeMax);
end;

function TPersonagemTemplate.TextoArmaduraParaUI(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean): string;
begin
  if ArmaduraOcultaNoCatalogo and not PodeVerDadoOculto(Papel, ConfirmadoParaJogador) then
    Result := '??? / ??? / ??? / ??? / ???'
  else
    Result := Format('%d/%d/%d/%d/%d', [ArmCON, ArmPER, ArmCOR, ArmFIS, ArmCRB]);
end;

function TPersonagemTemplate.TextoNomeParaUI(Papel: TPapelUsuario): string;
begin
  if NomeDefinivelPeloJogador then
    Result := NomeExibicao + ' (Nome livre)'
  else
    Result := NomeExibicao;

  if (Papel = puMestre) and (Trim(NomeSecretoMestre) <> '') then
    Result := Result + ' [Mestre: ' + NomeSecretoMestre + ']';
end;

function TPersonagemTemplate.ObterMelhoresPericiasResumo(MaxItens: Integer): string;
var
  IdxList: array of Integer;
  i, j, Tmp, N, Limite: Integer;
  Nm, Cat: string;

  function EhResumoCategoria(const ANome, ACat: string): Boolean;
  begin
    Result := SameText(Trim(ANome), Trim(ACat)) or
              SameText(Trim(ANome), 'Cognição') or
              SameText(Trim(ANome), 'Físico') or
              SameText(Trim(ANome), 'Diligência') or
              SameText(Trim(ANome), 'Interpessoal') or
              SameText(Trim(ANome), 'Batalha') or
              SameText(Trim(ANome), 'Geral');
  end;
begin
  Result := '';
  if MaxItens <= 0 then Exit;

  N := 0;
  SetLength(IdxList, Length(Pericias));
  for i := 0 to High(Pericias) do
  begin
    Nm := Trim(Pericias[i].Nome);
    Cat := Trim(Pericias[i].Categoria);
    if (Nm <> '') and (not EhResumoCategoria(Nm, Cat)) then
    begin
      IdxList[N] := i;
      Inc(N);
    end;
  end;
  SetLength(IdxList, N);

  // Ordenacao estavel por ValorBase decrescente
  for i := 1 to N - 1 do
  begin
    Tmp := IdxList[i];
    j := i - 1;
    while (j >= 0) and (Pericias[IdxList[j]].ValorBase < Pericias[Tmp].ValorBase) do
    begin
      IdxList[j + 1] := IdxList[j];
      Dec(j);
    end;
    IdxList[j + 1] := Tmp;
  end;

  Limite := MaxItens;
  if Limite > N then Limite := N;
  for i := 0 to Limite - 1 do
  begin
    if i > 0 then Result := Result + ', ';
    Result := Result + Format('%s (%d)', [Pericias[IdxList[i]].Nome, Pericias[IdxList[i]].ValorBase]);
  end;
end;

function TPersonagemTemplate.HabilidadeNomeEhSecreto(const H: THabilidadeTemplate): Boolean;
var
  Nm: string;
begin
  Nm := Trim(H.Nome);
  Result := H.EhSpoilerMestre or (Nm = '') or (Nm = '???');
end;

procedure TPersonagemTemplate.FormatarHabilidadesParaUI(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean;
  const CaminhoSelecionado: string; Destino: TStrings;
  out TemDetalheCensurado, TemNomeSecreto: Boolean);
var
  i: Integer;
  PodeVerDetalhes, PodeVerSpoiler, JaEmitiuSecreta: Boolean;
  VarCam: TCaminhoVariante;
  TemCam: Boolean;

  procedure EmitirHabilidade(const H: THabilidadeTemplate; const Prefixo: string);
  var
    LnLim: string;
  begin
    if HabilidadeNomeEhSecreto(H) and (not PodeVerSpoiler) then
    begin
      // Habilidade secreta sem nome revelado -> tarja integral "???" (sem vazar nome, detalhe nem quantidade)
      if not JaEmitiuSecreta then
      begin
        Destino.Add('■ ??? — [ CENSURADO ]');
        JaEmitiuSecreta := True;
      end;
      TemNomeSecreto := True;
      Exit;
    end;

    if PodeVerDetalhes then
    begin
      LnLim := Prefixo + H.Nome + ': ' + H.Descricao;
      if H.Custo <> '' then
        LnLim := LnLim + ' [Custo: ' + H.Custo + ']';
      if H.Limite <> '' then
        LnLim := LnLim + ' [Limite: ' + H.Limite + ']';
      if H.EhSpoilerMestre and PodeVerSpoiler then
        LnLim := LnLim + ' [OCULTO]';
      Destino.Add('• ' + LnLim);
    end
    else
    begin
      // Apresentacao da cobaia: somente o nome (sem descricao, custo, limite ou efeito)
      Destino.Add('• ' + Prefixo + H.Nome);
      TemDetalheCensurado := True;
    end;
  end;
begin
  TemDetalheCensurado := False;
  TemNomeSecreto := False;
  JaEmitiuSecreta := False;
  if Destino = nil then Exit;

  PodeVerDetalhes := PodeVerDadoOculto(Papel, ConfirmadoParaJogador);
  PodeVerSpoiler := PodeVerSpoilerMestre(Papel);

  // Personagens cujas habilidades sao integralmente ??? na apresentacao (ex.: Talar, Wilhem Brew)
  if HabilidadesOcultasNoCatalogo and (not PodeVerDetalhes) then
  begin
    Destino.Add('■ ??? — [ CENSURADO ]');
    TemNomeSecreto := True;
    Exit;
  end;

  TemCam := False;
  if ExigeEscolhaCaminho and (Trim(CaminhoSelecionado) <> '') then
    TemCam := BuscarCaminho(CaminhoSelecionado, VarCam);

  for i := 0 to High(Habilidades) do
    EmitirHabilidade(Habilidades[i], '');

  if TemCam then
    for i := 0 to High(VarCam.Habilidades) do
      EmitirHabilidade(VarCam.Habilidades[i], '[' + VarCam.Nome + '] ');
end;

procedure TPersonagemTemplate.FormatarPericiasParaUI(Papel: TPapelUsuario; ConfirmadoParaJogador: Boolean;
  Destino: TStrings; out PericiasCensuradas: Boolean);
var
  i: Integer;
  Resumo: string;
begin
  PericiasCensuradas := False;
  if Destino = nil then Exit;

  if PodeVerDadoOculto(Papel, ConfirmadoParaJogador) then
  begin
    // Mestre ou ficha ja assumida pelo jogador: lista completa da ficha
    for i := 0 to High(Pericias) do
    begin
      if Pericias[i].EhEspecial then
        Destino.Add(Format('★ %s (%s): %d [%s]', [Pericias[i].Nome, Pericias[i].Categoria,
          Pericias[i].ValorBase, TipoPericiaParaTexto(Pericias[i].Tipo)]))
      else if Pericias[i].ValorBase >= 55 then
        Destino.Add(Format('• %s (%s): %d [%s]', [Pericias[i].Nome, Pericias[i].Categoria,
          Pericias[i].ValorBase, TipoPericiaParaTexto(Pericias[i].Tipo)]));
    end;
  end
  else if PericiasOcultasNoCatalogo then
  begin
    PericiasCensuradas := True;
    Destino.Add('■ [ ??? ] — CENSURADO (valores ocultos no catálogo público).');
  end
  else
  begin
    // Apresentacao da cobaia: somente as melhores pericias, nunca a lista completa
    Resumo := ObterMelhoresPericiasResumo(3);
    if Resumo <> '' then
      Destino.Add('Melhores: ' + Resumo)
    else
      Destino.Add('—');
  end;
end;

procedure TPersonagemTemplate.AplicarEmCobaia(Destino: TCobaia; const NomeJogador, NomePersonalizado,
  Caminho, Fobia: string);
var
  NomeFinal: string;
  VarCaminho: TCaminhoVariante;
  i, Pts: Integer;
begin
  if Destino = nil then Exit;

  if NomeDefinivelPeloJogador and (Trim(NomePersonalizado) <> '') then
    NomeFinal := Trim(NomePersonalizado)
  else
    NomeFinal := NomeExibicao;

  Destino.LimparFicha(NomeFinal);
  Destino.Jogador := Trim(NomeJogador);
  Destino.PersonagemId := Id;
  Destino.Tendencia := Tendencia;
  Destino.VidaMax := VidaMax;
  Destino.VidaAtual := VidaMax;

  Destino.UsaSanidade := UsaSanidade;
  if UsaSanidade then
  begin
    Destino.SanidadeMax := SanidadeMax;
    Destino.SanidadeAtual := SanidadeMax;
  end;

  Destino.Corpo := Corpo;
  Destino.Movimento := Movimento;
  Destino.Rublos := RublosIniciais;
  Destino.RetratoArquivo := RetratoArquivo;
  Destino.RedimensionarMaleta(MaletaColunas, MaletaLinhas);

  Destino.Armadura.CON := ArmCON;
  Destino.Armadura.PER := ArmPER;
  Destino.Armadura.COR := ArmCOR;
  Destino.Armadura.FIS := ArmFIS;
  Destino.Armadura.CRB := ArmCRB;

  if (Trim(Caminho) <> '') and BuscarCaminho(Caminho, VarCaminho) then
  begin
    Destino.CaminhoEscolhido := VarCaminho.Nome;
    if Trim(VarCaminho.RetratoArquivo) <> '' then
      Destino.RetratoArquivo := VarCaminho.RetratoArquivo;
    Destino.Armadura.CON := VarCaminho.ArmCON;
    Destino.Armadura.PER := VarCaminho.ArmPER;
    Destino.Armadura.COR := VarCaminho.ArmCOR;
    Destino.Armadura.FIS := VarCaminho.ArmFIS;
    Destino.Armadura.CRB := VarCaminho.ArmCRB;
  end
  else
    Destino.CaminhoEscolhido := Trim(Caminho);

  Destino.FobiaEscolhida := Trim(Fobia);

  for i := 0 to High(Pericias) do
    AplicarPericiaEmCobaia(Destino, Pericias[i].Nome, Pericias[i].ValorBase);

  Pts := Destino.CalcularPotencialPontos(Length(Habilidades));
  Destino.Potencial := Destino.ClassificarPotencial(Pts);

  Destino.RegistrarHistorico(Format('Ficha instanciada do catálogo: %s (%s)',
    [Destino.Nome, Id]));
end;

{ TGerenciadorCatalogoMesa }

constructor TGerenciadorCatalogoMesa.Create;
begin
  inherited Create;
  FTemplates := TObjectList.Create(True);
  FEscolhas := TObjectList.Create(True);
  FPermitirExcecaoBonus := False;
end;

destructor TGerenciadorCatalogoMesa.Destroy;
begin
  FTemplates.Free;
  FEscolhas.Free;
  inherited Destroy;
end;

procedure TGerenciadorCatalogoMesa.LimparTemplates;
begin
  FTemplates.Clear;
end;

procedure TGerenciadorCatalogoMesa.LimparEscolhas;
begin
  FEscolhas.Clear;
end;

procedure TGerenciadorCatalogoMesa.AdicionarTemplate(Template: TPersonagemTemplate);
begin
  if Template = nil then Exit;
  if BuscarTemplate(Template.Id) <> nil then
  begin
    Template.Free;
    Exit;
  end;
  FTemplates.Add(Template);
end;

function TGerenciadorCatalogoMesa.BuscarTemplate(const PersonagemId: string): TPersonagemTemplate;
var
  i: Integer;
  T: TPersonagemTemplate;
begin
  Result := nil;
  for i := 0 to FTemplates.Count - 1 do
  begin
    T := TPersonagemTemplate(FTemplates[i]);
    if SameText(T.Id, Trim(PersonagemId)) then
      Exit(T);
  end;
end;

function TGerenciadorCatalogoMesa.QuantidadeTemplates: Integer;
begin
  Result := FTemplates.Count;
end;

function TGerenciadorCatalogoMesa.ObterTemplate(Index: Integer): TPersonagemTemplate;
begin
  if (Index >= 0) and (Index < FTemplates.Count) then
    Result := TPersonagemTemplate(FTemplates[Index])
  else
    Result := nil;
end;

function TGerenciadorCatalogoMesa.ObterEscolha(const PersonagemId: string): TEscolhaMesa;
var
  i: Integer;
  E: TEscolhaMesa;
begin
  Result := nil;
  for i := 0 to FEscolhas.Count - 1 do
  begin
    E := TEscolhaMesa(FEscolhas[i]);
    if SameText(E.PersonagemId, Trim(PersonagemId)) then
      Exit(E);
  end;
end;

function TGerenciadorCatalogoMesa.StatusPersonagem(const PersonagemId: string): TStatusEscolhaMesa;
var
  E: TEscolhaMesa;
begin
  E := ObterEscolha(PersonagemId);
  if E = nil then
    Result := emDisponivel
  else
    Result := E.Status;
end;

function TGerenciadorCatalogoMesa.ContarBonusUsados: Integer;
var
  i: Integer;
  E: TEscolhaMesa;
  T: TPersonagemTemplate;
begin
  Result := 0;
  for i := 0 to FEscolhas.Count - 1 do
  begin
    E := TEscolhaMesa(FEscolhas[i]);
    if E.Status in [emEscolhido, emMorto] then
    begin
      T := BuscarTemplate(E.PersonagemId);
      if (T <> nil) and (T.Categoria = catBonus) then
        Inc(Result);
    end;
  end;
end;

function TGerenciadorCatalogoMesa.JogadorJaTemEscolha(const Jogador: string): Boolean;
var
  i: Integer;
  J: string;
  E: TEscolhaMesa;
begin
  Result := False;
  J := Trim(Jogador);
  if J = '' then Exit;
  for i := 0 to FEscolhas.Count - 1 do
  begin
    E := TEscolhaMesa(FEscolhas[i]);
    if (E.Status in [emEscolhido, emMorto]) and SameText(Trim(E.Jogador), J) then
      Exit(True);
  end;
end;

function TGerenciadorCatalogoMesa.PodeEscolher(const PersonagemId, Jogador: string;
  out MotivoBloqueio: string): Boolean;
var
  T: TPersonagemTemplate;
  St: TStatusEscolhaMesa;
begin
  Result := False;
  MotivoBloqueio := '';

  if Trim(Jogador) = '' then
  begin
    MotivoBloqueio := 'Informe o nome do jogador.';
    Exit;
  end;

  T := BuscarTemplate(PersonagemId);
  if T = nil then
  begin
    MotivoBloqueio := 'Personagem não encontrado no catálogo.';
    Exit;
  end;

  St := StatusPersonagem(PersonagemId);
  if St = emMorto then
  begin
    MotivoBloqueio := 'Personagem morreu permanentemente nesta mesa.';
    Exit;
  end;
  if St = emEscolhido then
  begin
    MotivoBloqueio := 'Personagem já escolhido na mesa (sem repetição).';
    Exit;
  end;

  if JogadorJaTemEscolha(Jogador) then
  begin
    MotivoBloqueio := 'Jogador já possui personagem escolhido nesta mesa (sem troca).';
    Exit;
  end;

  if (T.Categoria = catBonus) and (ContarBonusUsados >= 1) and (not FPermitirExcecaoBonus) then
  begin
    MotivoBloqueio := 'Limite de 1 personagem Bônus por mesa atingido (exige exceção do mestre).';
    Exit;
  end;

  Result := True;
end;

function TGerenciadorCatalogoMesa.ConfirmarEscolha(const PersonagemId, Jogador, NomePersonalizado,
  Caminho, Fobia: string; out MotivoErro: string): Boolean;
var
  T: TPersonagemTemplate;
  VarCaminho: TCaminhoVariante;
  E: TEscolhaMesa;
begin
  Result := False;
  if not PodeEscolher(PersonagemId, Jogador, MotivoErro) then
    Exit;

  T := BuscarTemplate(PersonagemId);
  if T = nil then
  begin
    MotivoErro := 'Personagem não encontrado no catálogo.';
    Exit;
  end;

  if T.NomeDefinivelPeloJogador and (Trim(NomePersonalizado) = '') then
  begin
    MotivoErro := 'Este personagem exige definição de nome pelo jogador.';
    Exit;
  end;

  if T.ExigeEscolhaCaminho then
  begin
    if Trim(Caminho) = '' then
    begin
      MotivoErro := 'Este personagem exige escolha de caminho (ex.: Ira ou Redenção).';
      Exit;
    end;
    if not T.BuscarCaminho(Caminho, VarCaminho) then
    begin
      MotivoErro := 'Caminho inválido para este personagem.';
      Exit;
    end;
  end;

  if T.ExigeEscolhaFobia and (Trim(Fobia) = '') then
  begin
    MotivoErro := 'Este personagem exige definição de fobia pelo jogador.';
    Exit;
  end;

  E := TEscolhaMesa.Create;
  E.PersonagemId := T.Id;
  E.Jogador := Trim(Jogador);
  E.NomePersonalizado := Trim(NomePersonalizado);
  E.CaminhoEscolhido := Trim(Caminho);
  E.FobiaEscolhida := Trim(Fobia);
  E.Status := emEscolhido;
  E.AprovadoPeloMestre := False;
  FEscolhas.Add(E);

  Result := True;
end;

function TGerenciadorCatalogoMesa.MarcarMortePermanente(const PersonagemId: string): Boolean;
var
  E: TEscolhaMesa;
  T: TPersonagemTemplate;
begin
  Result := False;
  T := BuscarTemplate(PersonagemId);
  if T = nil then Exit;

  E := ObterEscolha(PersonagemId);
  if E = nil then
  begin
    E := TEscolhaMesa.Create;
    E.PersonagemId := T.Id;
    E.Jogador := '';
    FEscolhas.Add(E);
  end;
  E.Status := emMorto;
  Result := True;
end;

function TGerenciadorCatalogoMesa.InstanciarFichaConfirmada(const PersonagemId: string): TCobaia;
var
  E: TEscolhaMesa;
  T: TPersonagemTemplate;
  SanIni: Integer;
begin
  Result := nil;
  E := ObterEscolha(PersonagemId);
  if (E = nil) or (E.Status <> emEscolhido) then Exit;

  T := BuscarTemplate(PersonagemId);
  if T = nil then Exit;

  if T.UsaSanidade then
    SanIni := T.SanidadeMax
  else
    SanIni := 1;
  Result := TCobaia.Create(T.NomeExibicao, T.VidaMax, SanIni);
  T.AplicarEmCobaia(Result, E.Jogador, E.NomePersonalizado, E.CaminhoEscolhido, E.FobiaEscolhida);
end;

end.
