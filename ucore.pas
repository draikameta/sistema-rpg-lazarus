unit Ucore;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Math, Contnrs, Graphics, fpjson, jsonparser, jsonscanner;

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
    Bloqueado: Boolean;
  end;

  TItem = class
  public
   Nome: string;
   Largura: Integer;
   Altura: Integer;
   SlotX, SlotY: Integer;
   Cor: TColor;
   ImagemArquivo: string;
   Descricao: string;
   Quantidade: Integer;
   MunicaoAtual: Integer;
   MunicaoMax: Integer;
   Equipado: Boolean;
   CodigoOrigem: string;
   DurabilidadeAtual: Integer;
   DurabilidadeMax: Integer;
   DurabilidadeVisivel: Boolean;
   Rotacionado: Boolean; // somente em memoria (nao altera formato de save)
  end;

  TTipoTrauma = (trFisico, trPsicologico, trSobrenatural);

  TTipoDano = (tdConcussivo, tdPerfurante, tdCortante, tdFisico, tdCerebral, tdIgnoraArmadura);

  TResultadoTeste = (rtExtremo, rtBom, rtNormal, rtFracasso);

  TTipoPericia = (tpNormal, tpReduzida, tpAumentada);

  TCondicao = (
    condIncauto,
    condAflito,
    condEnlouquecendo,
    condEnlouquecido,
    condMorrendo,
    condMorto,
    condAgarrado,
    condSufocado,
    condDerrubado,
    condSangrando,
    condEnvenenado,
    condQueimando,
    condEnjoado,
    condDebilitado,
    condMedoPanico,
    condAlucinado,
    condAtordoado,
    condImobilizado,
    condCego,
    condSurdo,
    condExausto
  );
  TCondicoes = set of TCondicao;

  TRolagemRegistro = record
    NomePericia: string;
    ValorAlvo: Integer;
    BomAlvo: Integer;
    ExtremoAlvo: Integer;
    ModificadorDados: Integer;
    DadosRolados: array of Integer;
    DadoEscolhido: Integer;
    Resultado: TResultadoTeste;
  end;

  TZonaArmadura = (
    zaCabeca,
    zaTronco,
    zaBracoEsq,
    zaBracoDir,
    zaPernas,
    zaPes
  );

  TEstadoArmadura = (
    eaIntacta,
    eaDanificada,
    eaDestruida
  );

  TPecaArmadura = record
    Nome: string;
    Estado: TEstadoArmadura;
    CON, PER, COR, FIS, CRB: Integer;
    Observacao: string;
  end;

  TCobaia = class
    public
      const SCHEMA_VERSION_ATUAL = 7;
    private
      FNome: string;
      FJogador: string;
      FTendencia: string;
      FPotencial: string;
      FCorpo: Integer;
      FMovimento: Integer;

      FVidaAtual, FVidaMax: Integer;
      FSanidadeAtual, FSanidadeMax: Integer;
      FUsaSanidade: Boolean;

      FMaletaColunas, FMaletaLinhas: Integer;
      FSlotsBloqueados: array[0..11, 0..11] of Boolean;
      FRublos: Integer;
      FPersonagemId: string;
      FRetratoArquivo: string;
      FRetratoCustomCaminho: string;
      FRetratoEstado: string;
      FRetratoRemotoUrl: string;
      FRetratoRevisao: Integer;
      FCaminhoEscolhido: string;
      FFobiaEscolhida: string;

      FCondicoes: TCondicoes;
      FAflicoes: string;
      FContadorEnlouquecendoSessao: Integer;

      FAnotacoes: string;
      FDiario: string;
      FCaminhoFichaAtual: string;

      FArmadura: TResistencias;
      FArmadurasCorpo: array[TZonaArmadura] of TPecaArmadura;
      FSkillCognicao: TCognicao;
      FSkillFisico: TFisico;
      FSkillDiligencia: TDiligencia;
      FSkillInterpessoal: TInterpessoal;
      FSkillBatalha: TBatalha;
      FSkillGeral: TGeral;

      FInventario: TList;
      FDocumentos: TList;
      FHistorico: TStringList;
      FCodigosResgatados: TStringList;

      procedure SetVidaAtual(AValue: Integer);
      procedure SetVidaMax(AValue: Integer);
      procedure SetSanidadeAtual(AValue: Integer);
      procedure SetSanidadeMax(AValue: Integer);
      procedure SetUsaSanidade(AValue: Boolean);
      procedure SetRublos(AValue: Integer);
      procedure SetCorpo(AValue: Integer);
      procedure SetMovimento(AValue: Integer);
      procedure SetContadorEnlouquecendoSessao(AValue: Integer);

      public
        function EncontrarVaga(Larg, Alt: Integer; out VagaX, VagaY: Integer): Boolean;
        function RedimensionarMaleta(NovasColunas, NovasLinhas: Integer): Boolean;
        function SlotEstaBloqueado(Col, Row: Integer): Boolean;
        procedure DefinirSlotBloqueado(Col, Row: Integer; Bloqueado: Boolean);
        procedure LimparSlotsBloqueados;
        function ChaveSlotsBloqueados: string;
        function JaResgatouCodigo(const Codigo: string): Boolean;
        function RegistrarCodigoResgatado(const Codigo: string): Boolean;

        procedure RemoverItem(ItemParaRemover: TItem);
        function QuantidadeItens: Integer;
        function ObterItemPorIndice(Index: Integer): TItem;
        function UsarItem(Item: TItem; out MsgResultado: string): Boolean;
        function ItemQuebrado(Item: TItem): Boolean;
        function DesgastarArma(Item: TItem; out Quebrou: Boolean; const Motivo: string = ''): Boolean;
        function ObterArmaEquipadaComDurabilidade: TItem;
        function AplicarTorniqueteImprovisado: Boolean;
        function ResolverCaminhoAsset(const CaminhoRelativo: string): string;

        procedure AddDocumento(Titulo, CaminhoArquivo: string; Bloqueado: Boolean = False);
        procedure LimparDocumentos;
        function QuantidadeDocumentos: Integer;
        function ObterDocumento(Index: Integer): TDocumento;

        procedure LimparFicha(const NovoNome: string = 'Nova Cobaia');
        procedure RegistrarHistorico(const Evento: string);
        procedure LimparHistorico;
        procedure SalvarEmArquivo(CaminhoArquivo: string);
        procedure CarregarDeArquivo(CaminhoArquivo: string);

        constructor Create(NomeInicial: string; VdMax, SanMax: Integer);
        destructor Destroy; override;

        procedure ReceberDano(Qtd: Integer);
        function AplicarDano(DanoBruto: Integer; Tipo: TTipoDano; const Motivo: string = ''): Integer;
        procedure Curar(Qtd: Integer);
        procedure AplicarCura(Qtd: Integer; const Motivo: string = '');
        procedure PerderSanidade(Qtd: Integer; Tipo: TTipoTrauma; const Motivo: string = '');
        procedure RecuperarSanidade(Qtd: Integer; const Motivo: string = '');

        procedure DefinirCondicao(Cond: TCondicao; Ativa: Boolean);
        function TemCondicao(Cond: TCondicao): Boolean;
        function ContarCondicoesAtivas: Integer;
        function MovimentoEfetivo(out Modificado: Boolean): Double;
        function FormatarMovimentoEfetivo: string;
        function FormatarCondicoesAtivasResumo: string;

        procedure AddItem(Nome: string; Larg, Alt, X, Y: Integer; CorItem: TColor; Img: string = '');
        function ObterItemNaPosicao(X, Y: Integer): TItem;
        function EspacoLivre(Larg, Alt, X, Y: INteger; ItemIgnorado: TItem): Boolean;
        function TentarRotacionarItem(Item: TItem; out MotivoErro: string): Boolean;
        function MaletaTemSobreposicao: Boolean;

        function CalcBom(ValorBase: Integer): Integer;
        function CalcExtremo(ValorBase: Integer): Integer;
        function CalcBomTipo(ValorBase: Integer; Tipo: TTipoPericia): Integer;
        function CalcExtremoTipo(ValorBase: Integer; Tipo: TTipoPericia): Integer;
        function ClassificarTeste(ValorPericia, Rolagem: Integer): TResultadoTeste;
        function ClassificarTesteTipo(ValorPericia, Rolagem: Integer; Tipo: TTipoPericia): TResultadoTeste;
        function RolarPericia(const NomePericia: string; ValorPericia: Integer; ModDados: Integer = 0): TRolagemRegistro;
        function RolarPericiaTipo(const NomePericia: string; ValorPericia: Integer; Tipo: TTipoPericia; ModDados: Integer = 0): TRolagemRegistro;
        function FormatarRolagem(const Reg: TRolagemRegistro): string;
        function CalcularPotencialPontos(QtdHabilidadesEspeciais: Integer = 0): Integer;
        function ClassificarPotencial(Pontos: Integer): string;

        property Nome: string read FNome write FNome;
        property Jogador: string read FJogador write FJogador;
        property Tendencia: string read FTendencia write FTendencia;
        property Potencial: string read FPotencial write FPotencial;
        property Corpo: Integer read FCorpo write SetCorpo;
        property Movimento: Integer read FMovimento write SetMovimento;

        property VidaAtual: Integer read FVidaAtual write SetVidaAtual;
        property VidaMax: Integer read FVidaMax write SetVidaMax;
        property SanidadeAtual: Integer read FSanidadeAtual write SetSanidadeAtual;
        property SanidadeMax: Integer read FSanidadeMax write SetSanidadeMax;
        property UsaSanidade: Boolean read FUsaSanidade write SetUsaSanidade;

        property MaletaColunas: Integer read FMaletaColunas;
        property MaletaLinhas: Integer read FMaletaLinhas;
        property Rublos: Integer read FRublos write SetRublos;
        property PersonagemId: string read FPersonagemId write FPersonagemId;
        property RetratoArquivo: string read FRetratoArquivo write FRetratoArquivo;
        property RetratoCustomCaminho: string read FRetratoCustomCaminho write FRetratoCustomCaminho;
        property RetratoEstado: string read FRetratoEstado write FRetratoEstado;
        property RetratoRemotoUrl: string read FRetratoRemotoUrl write FRetratoRemotoUrl;
        property RetratoRevisao: Integer read FRetratoRevisao write FRetratoRevisao;
        function ObterRetratoEfetivo: string;
        procedure DefinirRetratoOverride(const Caminho, Estado: string; const UrlRemota: string = '');
        procedure LimparRetratoOverride;
        property CaminhoEscolhido: string read FCaminhoEscolhido write FCaminhoEscolhido;
        property FobiaEscolhida: string read FFobiaEscolhida write FFobiaEscolhida;

        property Condicoes: TCondicoes read FCondicoes write FCondicoes;
        property Aflicoes: string read FAflicoes write FAflicoes;
        property ContadorEnlouquecendoSessao: Integer read FContadorEnlouquecendoSessao write SetContadorEnlouquecendoSessao;
        property Anotacoes: string read FAnotacoes write FAnotacoes;
        property Diario: string read FDiario write FDiario;
        property CaminhoFichaAtual: string read FCaminhoFichaAtual write FCaminhoFichaAtual;
        property Historico: TStringList read FHistorico;
        property CodigosResgatados: TStringList read FCodigosResgatados;

        property Armadura: TResistencias read FArmadura;
        property Cog: TCognicao read FSkillCognicao;
        property Fis: TFisico read FSkillFisico;
        property Dil: TDiligencia read FSkillDiligencia;
        property Int: TInterpessoal read FSkillInterpessoal;
        property Bat: TBatalha read FSkillBatalha;
        property Ger: TGeral read FSkillGeral;

        function ObterPecaArmadura(Zona: TZonaArmadura): TPecaArmadura;
        procedure DefinirPecaArmadura(Zona: TZonaArmadura; const Peca: TPecaArmadura);
        procedure AlterarEstadoArmadura(Zona: TZonaArmadura; NovoEstado: TEstadoArmadura);
        procedure LimparPecaArmadura(Zona: TZonaArmadura);
        procedure LimparArmadurasCorpo;
        function BonusArmaduraZona(Zona: TZonaArmadura; out BCON, BPER, BCOR, BFIS, BCRB: Integer): Boolean;
        procedure CalcularBonusArmadurasCorpo(out BCON, BPER, BCOR, BFIS, BCRB: Integer);
        function ObterResistenciaEfetiva(Tipo: TTipoDano): Integer;
  end;

  function CondicaoParaTexto(Cond: TCondicao): string;
  function TextoParaCondicao(const S: string; out Cond: TCondicao): Boolean;
  function CondicaoEfeitoResumo(Cond: TCondicao; MovBase: Integer): string;
  function FormatarValorMovimento(Val: Double): string;
  function TipoDanoParaTexto(Tipo: TTipoDano): string;
  function TipoTraumaParaTexto(Tipo: TTipoTrauma): string;
  function ResultadoTesteParaTexto(Res: TResultadoTeste): string;
  function TipoPericiaParaTexto(Tipo: TTipoPericia): string;
  function ZonaArmaduraParaTexto(Zona: TZonaArmadura): string;
  function ZonaArmaduraParaSlug(Zona: TZonaArmadura): string;
  function EstadoArmaduraParaTexto(Estado: TEstadoArmadura): string;
  function EstadoArmaduraParaSlug(Estado: TEstadoArmadura): string;
  function SlugParaEstadoArmadura(const S: string): TEstadoArmadura;

  implementation

  { TCobaia }

  function CondicaoParaTexto(Cond: TCondicao): string;
  begin
    case Cond of
      condIncauto: Result := 'Incauto';
      condAflito: Result := 'Aflito';
      condEnlouquecendo: Result := 'Enlouquecendo';
      condEnlouquecido: Result := 'Enlouquecido';
      condMorrendo: Result := 'Morrendo';
      condMorto: Result := 'Morto';
      condAgarrado: Result := 'Agarrado';
      condSufocado: Result := 'Sufocado';
      condDerrubado: Result := 'Derrubado';
      condSangrando: Result := 'Sangrando';
      condEnvenenado: Result := 'Envenenado';
      condQueimando: Result := 'Queimando';
      condEnjoado: Result := 'Enjoado';
      condDebilitado: Result := 'Debilitado';
      condMedoPanico: Result := 'Medo/Pânico';
      condAlucinado: Result := 'Alucinado';
      condAtordoado: Result := 'Atordoado';
      condImobilizado: Result := 'Imobilizado';
      condCego: Result := 'Cego';
      condSurdo: Result := 'Surdo';
      condExausto: Result := 'Exausto';
    end;
  end;

  function TextoParaCondicao(const S: string; out Cond: TCondicao): Boolean;
  var
    c: TCondicao;
  begin
    Result := False;
    for c := Low(TCondicao) to High(TCondicao) do
    begin
      if SameText(S, CondicaoParaTexto(c)) then
      begin
        Cond := c;
        Result := True;
        Exit;
      end;
    end;
  end;

  function FormatarValorMovimento(Val: Double): string;
  var
    Arred: Integer;
    FS: TFormatSettings;
  begin
    Arred := Round(Val);
    if Abs(Val - Arred) < 0.001 then
      Result := IntToStr(Arred)
    else
    begin
      FS := DefaultFormatSettings;
      FS.DecimalSeparator := ',';
      Result := FormatFloat('0.##', Val, FS);
    end;
  end;

  function CondicaoEfeitoResumo(Cond: TCondicao; MovBase: Integer): string;
  begin
    // Textos estritamente baseados nas regras do Discord (#o-sistema, "Estados", "Morrendo" e "Sanidade").
    // Equivalencias sem renomear save/identificador: Derrubado = Caido; Sufocado = Sufocando.
    // Condicoes sem regra definida na tabela retornam '' (nao inventar efeito).
    case Cond of
      condDerrubado:
        Result := 'vantagem em ataques corpo a corpo contra ele; desvantagem nos ataques dele; levantar usa ação de movimento.';
      condIncauto:
        Result := 'desvantagem em atenção/percepção; sem ações de reação.';
      condAflito:
        Result := 'desvantagem em manipulação; teste de sanidade -2.';
      condAgarrado:
        Result := Format('MOV 0 (base %d); desvantagem em força/destreza.', [MovBase]);
      condSufocado:
        Result := '-1 PV/turno.';
      condSangrando:
        Result := '-1 PV a cada 2 turnos.';
      condEnvenenado:
        Result := '-1 PV/turno; desvantagem em constituição.';
      condAtordoado:
        Result := 'perde a próxima ação; desvantagem em percepção.';
      condMorrendo:
        Result := 'teste de constituição no início do turno; 3 falhas = morre; 3 sucessos = estabiliza com 1 PV.';
      condEnlouquecendo:
        Result := 'teste de sanidade no início do turno; falha = perde o controle das ações naquele turno.';
    else
      Result := '';
    end;
  end;

  function TipoDanoParaTexto(Tipo: TTipoDano): string;
  begin
    case Tipo of
      tdConcussivo: Result := 'Concussivo (CON)';
      tdPerfurante: Result := 'Perfurante (PER)';
      tdCortante: Result := 'Cortante (COR)';
      tdFisico: Result := 'Físico (FIS)';
      tdCerebral: Result := 'Cerebral (CRB)';
      tdIgnoraArmadura: Result := 'Ignora Armadura';
    end;
  end;

  function TipoTraumaParaTexto(Tipo: TTipoTrauma): string;
  begin
    case Tipo of
      trFisico: Result := 'Físico';
      trPsicologico: Result := 'Psicológico';
      trSobrenatural: Result := 'Sobrenatural';
    end;
  end;

  function ResultadoTesteParaTexto(Res: TResultadoTeste): string;
  begin
    case Res of
      rtExtremo: Result := 'Extremo';
      rtBom: Result := 'Bom';
      rtNormal: Result := 'Normal';
      rtFracasso: Result := 'Fracasso';
    end;
  end;

  function TipoPericiaParaTexto(Tipo: TTipoPericia): string;
  begin
    case Tipo of
      tpNormal: Result := 'Normal';
      tpReduzida: Result := 'Reduzida';
      tpAumentada: Result := 'Aumentada';
    end;
  end;

  function ZonaArmaduraParaTexto(Zona: TZonaArmadura): string;
  begin
    case Zona of
      zaCabeca: Result := 'Cabeça';
      zaTronco: Result := 'Tronco';
      zaBracoEsq: Result := 'Braço Esq.';
      zaBracoDir: Result := 'Braço Dir.';
      zaPernas: Result := 'Pernas';
      zaPes: Result := 'Pés / Botas';
    end;
  end;

  function ZonaArmaduraParaSlug(Zona: TZonaArmadura): string;
  begin
    case Zona of
      zaCabeca: Result := 'cabeca';
      zaTronco: Result := 'tronco';
      zaBracoEsq: Result := 'braco_esq';
      zaBracoDir: Result := 'braco_dir';
      zaPernas: Result := 'pernas';
      zaPes: Result := 'pes';
    end;
  end;

  function EstadoArmaduraParaTexto(Estado: TEstadoArmadura): string;
  begin
    case Estado of
      eaIntacta: Result := 'Intacta';
      eaDanificada: Result := 'Danificada';
      eaDestruida: Result := 'Destruída';
    end;
  end;

  function EstadoArmaduraParaSlug(Estado: TEstadoArmadura): string;
  begin
    case Estado of
      eaIntacta: Result := 'intacta';
      eaDanificada: Result := 'danificada';
      eaDestruida: Result := 'destruida';
    end;
  end;

  function SlugParaEstadoArmadura(const S: string): TEstadoArmadura;
  var
    LowS: string;
  begin
    LowS := LowerCase(Trim(S));
    if (LowS = 'danificada') or (LowS = 'danificado') then
      Result := eaDanificada
    else if (LowS = 'destruida') or (LowS = 'destruída') or (LowS = 'destruido') then
      Result := eaDestruida
    else
      Result := eaIntacta;
  end;

  function TCobaia.ObterPecaArmadura(Zona: TZonaArmadura): TPecaArmadura;
  begin
    Result := FArmadurasCorpo[Zona];
  end;

  procedure TCobaia.DefinirPecaArmadura(Zona: TZonaArmadura; const Peca: TPecaArmadura);
  var
    Limpa: TPecaArmadura;
  begin
    Limpa.Nome := Trim(Peca.Nome);
    Limpa.Estado := Peca.Estado;
    Limpa.CON := Max(0, Peca.CON);
    Limpa.PER := Max(0, Peca.PER);
    Limpa.COR := Max(0, Peca.COR);
    Limpa.FIS := Max(0, Peca.FIS);
    Limpa.CRB := Max(0, Peca.CRB);
    Limpa.Observacao := Trim(Peca.Observacao);
    FArmadurasCorpo[Zona] := Limpa;
  end;

  procedure TCobaia.AlterarEstadoArmadura(Zona: TZonaArmadura; NovoEstado: TEstadoArmadura);
  var
    EstadoAnt: TEstadoArmadura;
  begin
    EstadoAnt := FArmadurasCorpo[Zona].Estado;
    FArmadurasCorpo[Zona].Estado := NovoEstado;
    if (Trim(FArmadurasCorpo[Zona].Nome) <> '') and (EstadoAnt <> NovoEstado) then
      RegistrarHistorico(Format('Armadura [%s — %s]: %s -> %s',
        [ZonaArmaduraParaTexto(Zona), FArmadurasCorpo[Zona].Nome,
         EstadoArmaduraParaTexto(EstadoAnt), EstadoArmaduraParaTexto(NovoEstado)]));
  end;

  procedure TCobaia.LimparPecaArmadura(Zona: TZonaArmadura);
  begin
    FArmadurasCorpo[Zona].Nome := '';
    FArmadurasCorpo[Zona].Estado := eaIntacta;
    FArmadurasCorpo[Zona].CON := 0;
    FArmadurasCorpo[Zona].PER := 0;
    FArmadurasCorpo[Zona].COR := 0;
    FArmadurasCorpo[Zona].FIS := 0;
    FArmadurasCorpo[Zona].CRB := 0;
    FArmadurasCorpo[Zona].Observacao := '';
  end;

  procedure TCobaia.LimparArmadurasCorpo;
  var
    z: TZonaArmadura;
  begin
    for z := Low(TZonaArmadura) to High(TZonaArmadura) do
      LimparPecaArmadura(z);
  end;

  function TCobaia.BonusArmaduraZona(Zona: TZonaArmadura; out BCON, BPER, BCOR, BFIS, BCRB: Integer): Boolean;
  var
    P: TPecaArmadura;
  begin
    BCON := 0; BPER := 0; BCOR := 0; BFIS := 0; BCRB := 0;
    P := FArmadurasCorpo[Zona];
    if (Trim(P.Nome) = '') or (P.Estado = eaDestruida) then
      Exit(False);

    case P.Estado of
      eaIntacta:
        begin
          BCON := Max(0, P.CON);
          BPER := Max(0, P.PER);
          BCOR := Max(0, P.COR);
          BFIS := Max(0, P.FIS);
          BCRB := Max(0, P.CRB);
          Result := True;
        end;
      eaDanificada:
        begin
          BCON := Max(0, P.CON) div 2;
          BPER := Max(0, P.PER) div 2;
          BCOR := Max(0, P.COR) div 2;
          BFIS := Max(0, P.FIS) div 2;
          BCRB := Max(0, P.CRB) div 2;
          Result := True;
        end;
    else
      Result := False;
    end;
  end;

  procedure TCobaia.CalcularBonusArmadurasCorpo(out BCON, BPER, BCOR, BFIS, BCRB: Integer);
  var
    z: TZonaArmadura;
    zCON, zPER, zCOR, zFIS, zCRB: Integer;
  begin
    BCON := 0; BPER := 0; BCOR := 0; BFIS := 0; BCRB := 0;
    for z := Low(TZonaArmadura) to High(TZonaArmadura) do
    begin
      if BonusArmaduraZona(z, zCON, zPER, zCOR, zFIS, zCRB) then
      begin
        Inc(BCON, zCON);
        Inc(BPER, zPER);
        Inc(BCOR, zCOR);
        Inc(BFIS, zFIS);
        Inc(BCRB, zCRB);
      end;
    end;
  end;

  function TCobaia.ObterResistenciaEfetiva(Tipo: TTipoDano): Integer;
  var
    BCON, BPER, BCOR, BFIS, BCRB: Integer;
  begin
    CalcularBonusArmadurasCorpo(BCON, BPER, BCOR, BFIS, BCRB);
    case Tipo of
      tdConcussivo: Result := Armadura.CON + BCON;
      tdPerfurante: Result := Armadura.PER + BPER;
      tdCortante: Result := Armadura.COR + BCOR;
      tdFisico: Result := Armadura.FIS + BFIS;
      tdCerebral: Result := Armadura.CRB + BCRB;
      tdIgnoraArmadura: Result := 0;
    end;
  end;

  constructor TCobaia.Create(NomeInicial: string; VdMax, SanMax: Integer);
  begin
    FNome := NomeInicial;
    FJogador := '';
    FTendencia := 'Neutro';
    FPotencial := '';
    FCorpo := 0;
    FMovimento := 9;

    FMaletaColunas := 5;
    FMaletaLinhas := 10;
    LimparSlotsBloqueados;
    FRublos := 0;
    FPersonagemId := '';
    FRetratoArquivo := '';
    FRetratoCustomCaminho := '';
    FRetratoEstado := '';
    FRetratoRemotoUrl := '';
    FRetratoRevisao := 0;
    FCaminhoEscolhido := '';
    FFobiaEscolhida := '';
    FUsaSanidade := True;

    if VdMax < 1 then VdMax := 1;
    if SanMax < 1 then SanMax := 1;
    FVidaMax := VdMax;
    FVidaAtual := VdMax;
    FSanidadeMax := SanMax;
    FSanidadeAtual := SanMax;

    FCondicoes := [];
    FAflicoes := '';
    FContadorEnlouquecendoSessao := 0;

    FArmadura := TResistencias.Create;
    FSkillCognicao := TCognicao.Create;
    FSkillFisico := TFisico.Create;
    FSkillDiligencia := TDiligencia.Create;
    FSkillInterpessoal := TInterpessoal.Create;
    FSkillBatalha := TBatalha.Create;
    FSkillGeral := TGeral.Create;

    FInventario := TList.Create;
    FDocumentos := TList.Create;
    FHistorico := TStringList.Create;
    FCodigosResgatados := TStringList.Create;

    FArmadura.CON := 0;
    FArmadura.PER := 0;
    FArmadura.COR := 0;
    FArmadura.FIS := 0;
    FArmadura.CRB := 0;
    LimparArmadurasCorpo;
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

    if Assigned(FHistorico) then FHistorico.Free;
    if Assigned(FCodigosResgatados) then FCodigosResgatados.Free;

    inherited Destroy;
  end;

  procedure TCobaia.SetVidaAtual(AValue: Integer);
  begin
    if AValue < 0 then AValue := 0;
    if AValue > FVidaMax then AValue := FVidaMax;
    FVidaAtual := AValue;
  end;

  procedure TCobaia.SetVidaMax(AValue: Integer);
  begin
    if AValue < 1 then AValue := 1;
    FVidaMax := AValue;
    if FVidaAtual > FVidaMax then FVidaAtual := FVidaMax;
  end;

  procedure TCobaia.SetSanidadeAtual(AValue: Integer);
  begin
    if not FUsaSanidade then
    begin
      FSanidadeAtual := 0;
      FSanidadeMax := 0;
      Exit;
    end;
    if AValue < 0 then AValue := 0;
    if AValue > FSanidadeMax then AValue := FSanidadeMax;
    FSanidadeAtual := AValue;
  end;

  procedure TCobaia.SetSanidadeMax(AValue: Integer);
  begin
    if not FUsaSanidade then
    begin
      FSanidadeMax := 0;
      FSanidadeAtual := 0;
      Exit;
    end;
    if AValue < 1 then AValue := 1;
    FSanidadeMax := AValue;
    if FSanidadeAtual > FSanidadeMax then FSanidadeAtual := FSanidadeMax;
  end;

  procedure TCobaia.SetUsaSanidade(AValue: Boolean);
  begin
    FUsaSanidade := AValue;
    if not FUsaSanidade then
    begin
      FSanidadeMax := 0;
      FSanidadeAtual := 0;
      Exclude(FCondicoes, condEnlouquecendo);
      Exclude(FCondicoes, condEnlouquecido);
    end
    else
    begin
      if FSanidadeMax < 1 then FSanidadeMax := 1;
      if FSanidadeAtual > FSanidadeMax then FSanidadeAtual := FSanidadeMax;
    end;
  end;

  procedure TCobaia.SetRublos(AValue: Integer);
  begin
    if AValue < 0 then AValue := 0;
    FRublos := AValue;
  end;

  procedure TCobaia.SetCorpo(AValue: Integer);
  begin
    if AValue < -1 then AValue := -1;
    if AValue > 3 then AValue := 3;
    FCorpo := AValue;
  end;

  procedure TCobaia.SetMovimento(AValue: Integer);
  begin
    if AValue < 0 then AValue := 0;
    FMovimento := AValue;
  end;

  procedure TCobaia.SetContadorEnlouquecendoSessao(AValue: Integer);
  begin
    if AValue < 0 then AValue := 0;
    FContadorEnlouquecendoSessao := AValue;
  end;

  function TCobaia.RedimensionarMaleta(NovasColunas, NovasLinhas: Integer): Boolean;
  var
    i: Integer;
    Item: TItem;
  begin
    Result := False;
    if (NovasColunas < 3) or (NovasColunas > 12) or (NovasLinhas < 4) or (NovasLinhas > 12) then
      Exit;

    for i := 0 to FInventario.Count - 1 do
    begin
      Item := TItem(FInventario[i]);
      if (Item.SlotX < 0) or (Item.SlotY < 0) or
         (Item.SlotX + Item.Largura > NovasColunas) or
         (Item.SlotY + Item.Altura > NovasLinhas) then
        Exit;
    end;

    FMaletaColunas := NovasColunas;
    FMaletaLinhas := NovasLinhas;
    Result := True;
  end;

  function TCobaia.JaResgatouCodigo(const Codigo: string): Boolean;
  var
    Norm: string;
    i: Integer;
  begin
    Result := False;
    Norm := UpperCase(Trim(Codigo));
    if Norm = '' then Exit;
    for i := 0 to FCodigosResgatados.Count - 1 do
      if UpperCase(Trim(FCodigosResgatados[i])) = Norm then
        Exit(True);
  end;

  function TCobaia.RegistrarCodigoResgatado(const Codigo: string): Boolean;
  var
    Norm: string;
  begin
    Result := False;
    Norm := UpperCase(Trim(Codigo));
    if Norm = '' then Exit;
    if JaResgatouCodigo(Norm) then Exit;
    FCodigosResgatados.Add(Norm);
    Result := True;
  end;

  procedure TCobaia.RegistrarHistorico(const Evento: string);
  begin
    FHistorico.Add('[' + FormatDateTime('hh:nn:ss', Now) + '] ' + Evento);
  end;

  procedure TCobaia.LimparHistorico;
  begin
    FHistorico.Clear;
  end;

  function TCobaia.ObterRetratoEfetivo: string;
  begin
    if Trim(FRetratoCustomCaminho) <> '' then
      Result := Trim(FRetratoCustomCaminho)
    else
      Result := Trim(FRetratoArquivo);
  end;

  procedure TCobaia.DefinirRetratoOverride(const Caminho, Estado: string; const UrlRemota: string = '');
  begin
    FRetratoCustomCaminho := Trim(Caminho);
    FRetratoEstado := Trim(Estado);
    FRetratoRemotoUrl := Trim(UrlRemota);
    Inc(FRetratoRevisao);
  end;

  procedure TCobaia.LimparRetratoOverride;
  begin
    FRetratoCustomCaminho := '';
    FRetratoEstado := '';
    FRetratoRemotoUrl := '';
    Inc(FRetratoRevisao);
  end;

  procedure TCobaia.LimparFicha(const NovoNome: string = 'Nova Cobaia');
  var
    i: Integer;
  begin
    FNome := NovoNome;
    FJogador := '';
    FTendencia := 'Neutro';
    FPotencial := '';
    FCorpo := 0;
    FMovimento := 9;
    FMaletaColunas := 5;
    FMaletaLinhas := 10;
    LimparSlotsBloqueados;
    FRublos := 0;
    FUsaSanidade := True;
    FPersonagemId := '';
    FRetratoArquivo := '';
    FRetratoCustomCaminho := '';
    FRetratoEstado := '';
    FRetratoRemotoUrl := '';
    FRetratoRevisao := 0;
    FCaminhoEscolhido := '';
    FFobiaEscolhida := '';
    FVidaMax := 10;
    FVidaAtual := 10;
    FSanidadeMax := 10;
    FSanidadeAtual := 10;
    FCondicoes := [];
    FAflicoes := '';
    FContadorEnlouquecendoSessao := 0;
    FAnotacoes := '';
    FDiario := '';

    Armadura.CON := 0; Armadura.PER := 0; Armadura.COR := 0; Armadura.FIS := 0; Armadura.CRB := 0;
    LimparArmadurasCorpo;

    Cog.Inteligencia := 0; Cog.Poder := 0; Cog.Psicologia := 0;
    Cog.Medicina := 0; Cog.PrimeirosSocorros := 0; Cog.TesteCognicao := 0;

    Fis.Acrobacia := 0; Fis.Arremesso := 0; Fis.Atletismo := 0;
    Fis.Constituicao := 0; Fis.Destreza := 0; Fis.Forca := 0; Fis.TesteFisico := 0;

    Dil.Avaliacao := 0; Dil.Escutar := 0; Dil.Encontrar := 0;
    Dil.Furtividade := 0; Dil.AvaliarAlvo := 0; Dil.TesteDiligencia := 0;

    Int.Aparencia := 0; Int.Intimidar := 0; Int.Labia := 0; Int.TesteInterpessoal := 0;

    Bat.AtirarLeves := 0; Bat.AtirarPesadas := 0; Bat.Bloqueio := 0;
    Bat.Esquiva := 0; Bat.Luta := 0; Bat.ModoRajada := 0; Bat.TesteBatalha := 0;

    Ger.Curiosidades := 0; Ger.Mecanica := 0; Ger.Sobrevivencia := 0;
    Ger.Sorte := 0; Ger.Linguagem := 0; Ger.TesteGeral := 0;

    for i := 0 to FInventario.Count - 1 do TItem(FInventario[i]).Free;
    FInventario.Clear;
    FCodigosResgatados.Clear;
    LimparDocumentos;
    LimparHistorico;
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

  function TCobaia.ResolverCaminhoAsset(const CaminhoRelativo: string): string;
  var
    Normalizado, BaseExe, BaseFicha, Tentativa: string;
  begin
    Result := '';
    if Trim(CaminhoRelativo) = '' then Exit;

    Normalizado := SetDirSeparators(Trim(CaminhoRelativo));
    if FileExists(Normalizado) then
    begin
      Result := Normalizado;
      Exit;
    end;

    BaseExe := ExtractFilePath(ParamStr(0));
    if BaseExe <> '' then
    begin
      Tentativa := IncludeTrailingPathDelimiter(BaseExe) + Normalizado;
      if FileExists(Tentativa) then
      begin
        Result := Tentativa;
        Exit;
      end;
    end;

    if FCaminhoFichaAtual <> '' then
    begin
      BaseFicha := ExtractFilePath(FCaminhoFichaAtual);
      if BaseFicha <> '' then
      begin
        Tentativa := IncludeTrailingPathDelimiter(BaseFicha) + Normalizado;
        if FileExists(Tentativa) then
        begin
          Result := Tentativa;
          Exit;
        end;
      end;
    end;
  end;

  function TCobaia.UsarItem(Item: TItem; out MsgResultado: string): Boolean;
  begin
    Result := False;
    MsgResultado := '';
    if Item = nil then Exit;

    if ItemQuebrado(Item) then
    begin
      MsgResultado := Format('%s está quebrado(a) e não pode ser usado(a).', [Item.Nome]);
      Exit;
    end;

    if Item.MunicaoMax > 0 then
    begin
      if Item.MunicaoAtual > 0 then
      begin
        Dec(Item.MunicaoAtual);
        MsgResultado := Format('Uso de %s: munição %d/%d', [Item.Nome, Item.MunicaoAtual, Item.MunicaoMax]);
        RegistrarHistorico(MsgResultado);
        Result := True;
      end
      else
        MsgResultado := Format('%s está sem munição (0/%d).', [Item.Nome, Item.MunicaoMax]);
      Exit;
    end;

    if Item.Quantidade > 1 then
    begin
      Dec(Item.Quantidade);
      MsgResultado := Format('Consumiu 1x %s (restam %d)', [Item.Nome, Item.Quantidade]);
      RegistrarHistorico(MsgResultado);
      Result := True;
      Exit;
    end;

    MsgResultado := Format('Usou %s', [Item.Nome]);
    RegistrarHistorico(MsgResultado);
    Result := True;
  end;

  function TCobaia.ItemQuebrado(Item: TItem): Boolean;
  begin
    Result := (Item <> nil) and (Item.DurabilidadeMax > 0) and (Item.DurabilidadeAtual <= 0);
  end;

  function TCobaia.DesgastarArma(Item: TItem; out Quebrou: Boolean; const Motivo: string = ''): Boolean;
  var
    SufixoMotivo: string;
  begin
    Result := False;
    Quebrou := False;
    if (Item = nil) or (Item.DurabilidadeMax <= 0) or (Item.DurabilidadeAtual <= 0) then Exit;

    Dec(Item.DurabilidadeAtual);
    if Item.DurabilidadeAtual < 0 then Item.DurabilidadeAtual := 0;
    Quebrou := (Item.DurabilidadeAtual = 0);

    if Trim(Motivo) <> '' then
      SufixoMotivo := ' (' + Trim(Motivo) + ')'
    else
      SufixoMotivo := '';

    if Quebrou then
    begin
      Item.Equipado := False;
      RegistrarHistorico(Format('ARMA QUEBRADA: %s se rompeu%s [0/%d]',
        [Item.Nome, SufixoMotivo, Item.DurabilidadeMax]));
    end
    else
      RegistrarHistorico(Format('Desgaste em %s%s [%d/%d]',
        [Item.Nome, SufixoMotivo, Item.DurabilidadeAtual, Item.DurabilidadeMax]));

    Result := True;
  end;

  function TCobaia.ObterArmaEquipadaComDurabilidade: TItem;
  var
    i: Integer;
    Item: TItem;
  begin
    Result := nil;
    for i := 0 to FInventario.Count - 1 do
    begin
      Item := TItem(FInventario[i]);
      if (Item <> nil) and Item.Equipado and (Item.DurabilidadeMax > 0) and (Item.DurabilidadeAtual > 0) then
      begin
        Result := Item;
        Exit;
      end;
    end;
  end;

  function TCobaia.AplicarTorniqueteImprovisado: Boolean;
  begin
    Result := False;
    if Armadura.COR <= 0 then Exit;

    Armadura.COR := Armadura.COR - 1;
    DefinirCondicao(condSangrando, False);
    RegistrarHistorico(Format('Torniquete improvisado: Sangrando removido (-1 Armadura COR, atual %d)', [Armadura.COR]));
    Result := True;
  end;

  function TCobaia.SlotEstaBloqueado(Col, Row: Integer): Boolean;
  begin
    if (Col >= 0) and (Col <= 11) and (Row >= 0) and (Row <= 11) then
      Result := FSlotsBloqueados[Col, Row]
    else
      Result := False;
  end;

  procedure TCobaia.DefinirSlotBloqueado(Col, Row: Integer; Bloqueado: Boolean);
  begin
    if (Col >= 0) and (Col <= 11) and (Row >= 0) and (Row <= 11) then
      FSlotsBloqueados[Col, Row] := Bloqueado;
  end;

  procedure TCobaia.LimparSlotsBloqueados;
  var
    c, r: Integer;
  begin
    for c := 0 to 11 do
      for r := 0 to 11 do
        FSlotsBloqueados[c, r] := False;
  end;

  function TCobaia.ChaveSlotsBloqueados: string;
  var
    c, r: Integer;
  begin
    Result := '';
    for r := 0 to FMaletaLinhas - 1 do
      for c := 0 to FMaletaColunas - 1 do
        if SlotEstaBloqueado(c, r) then
          Result := Result + IntToStr(c) + ',' + IntToStr(r) + ';';
  end;

  procedure TCobaia.AddDocumento(Titulo, CaminhoArquivo: string; Bloqueado: Boolean = False);
  var
    Doc: TDocumento;
  begin
    Doc := TDocumento.Create;
    Doc.Titulo := Titulo;
    Doc.CaminhoArquivo := CaminhoArquivo;
    Doc.Bloqueado := Bloqueado;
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
    JRaiz, JAtributos, JIdentidade, JItem, JDoc, JArmCorpo, JPeca: TJSONObject;
    JArrayItens, JArrayDocs, JArrayCond, JArrayHist, JArrayCodigos, JArraySlotsBlq: TJSONArray;
    i, sc, sr: Integer;
    c: TCondicao;
    z: TZonaArmadura;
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

      JIdentidade := TJSONObject.Create;
      JIdentidade.Add('Jogador', FJogador);
      JIdentidade.Add('Tendencia', FTendencia);
      JIdentidade.Add('Potencial', FPotencial);
      JIdentidade.Add('Corpo', FCorpo);
      JIdentidade.Add('Movimento', FMovimento);
      JIdentidade.Add('Aflicoes', FAflicoes);
      JIdentidade.Add('ContadorEnlouquecendoSessao', FContadorEnlouquecendoSessao);
      JIdentidade.Add('Rublos', FRublos);
      JIdentidade.Add('MaletaColunas', FMaletaColunas);
      JIdentidade.Add('MaletaLinhas', FMaletaLinhas);
      JIdentidade.Add('UsaSanidade', FUsaSanidade);
      JIdentidade.Add('PersonagemId', FPersonagemId);
      JIdentidade.Add('RetratoArquivo', FRetratoArquivo);
      JIdentidade.Add('RetratoCustomCaminho', FRetratoCustomCaminho);
      JIdentidade.Add('RetratoEstado', FRetratoEstado);
      JIdentidade.Add('RetratoRemotoUrl', FRetratoRemotoUrl);
      JIdentidade.Add('RetratoRevisao', FRetratoRevisao);
      JIdentidade.Add('CaminhoEscolhido', FCaminhoEscolhido);
      JIdentidade.Add('FobiaEscolhida', FFobiaEscolhida);
      JRaiz.Add('Identidade', JIdentidade);

      JArrayCond := TJSONArray.Create;
      for c := Low(TCondicao) to High(TCondicao) do
        if TemCondicao(c) then
          JArrayCond.Add(CondicaoParaTexto(c));
      JRaiz.Add('Condicoes', JArrayCond);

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

      JArmCorpo := TJSONObject.Create;
      for z := Low(TZonaArmadura) to High(TZonaArmadura) do
      begin
        JPeca := TJSONObject.Create;
        JPeca.Add('Nome', FArmadurasCorpo[z].Nome);
        JPeca.Add('Estado', EstadoArmaduraParaSlug(FArmadurasCorpo[z].Estado));
        JPeca.Add('CON', FArmadurasCorpo[z].CON);
        JPeca.Add('PER', FArmadurasCorpo[z].PER);
        JPeca.Add('COR', FArmadurasCorpo[z].COR);
        JPeca.Add('FIS', FArmadurasCorpo[z].FIS);
        JPeca.Add('CRB', FArmadurasCorpo[z].CRB);
        JPeca.Add('Observacao', FArmadurasCorpo[z].Observacao);
        JArmCorpo.Add(ZonaArmaduraParaSlug(z), JPeca);
      end;
      JRaiz.Add('ArmadurasCorpo', JArmCorpo);

      JRaiz.Add('Anotacoes', FAnotacoes);
      JRaiz.Add('Diario', FDiario);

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
          JItem.Add('Descricao', ItemAtual.Descricao);
          JItem.Add('Quantidade', ItemAtual.Quantidade);
          JItem.Add('MunicaoAtual', ItemAtual.MunicaoAtual);
          JItem.Add('MunicaoMax', ItemAtual.MunicaoMax);
          JItem.Add('Equipado', ItemAtual.Equipado);
          JItem.Add('CodigoOrigem', ItemAtual.CodigoOrigem);
          JItem.Add('DurabilidadeAtual', ItemAtual.DurabilidadeAtual);
          JItem.Add('DurabilidadeMax', ItemAtual.DurabilidadeMax);
          JItem.Add('DurabilidadeVisivel', ItemAtual.DurabilidadeVisivel);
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
        if DocAtual.Bloqueado then
          JDoc.Add('Bloqueado', True);
        JArrayDocs.Add(JDoc);
      end;
      JRaiz.Add('Documentos', JArrayDocs);

      if ChaveSlotsBloqueados <> '' then
      begin
        JArraySlotsBlq := TJSONArray.Create;
        for sr := 0 to FMaletaLinhas - 1 do
          for sc := 0 to FMaletaColunas - 1 do
            if SlotEstaBloqueado(sc, sr) then
              JArraySlotsBlq.Add(IntToStr(sc) + ',' + IntToStr(sr));
        JRaiz.Add('SlotsBloqueados', JArraySlotsBlq);
      end;

      JArrayHist := TJSONArray.Create;
      for i := 0 to FHistorico.Count - 1 do
        JArrayHist.Add(FHistorico[i]);
      JRaiz.Add('Historico', JArrayHist);

      JArrayCodigos := TJSONArray.Create;
      for i := 0 to FCodigosResgatados.Count - 1 do
        JArrayCodigos.Add(FCodigosResgatados[i]);
      JRaiz.Add('CodigosResgatados', JArrayCodigos);

        Arquivo := TStringList.Create;
        try
          Arquivo.Text := JRaiz.AsJSON;
          Arquivo.SaveToFile(CaminhoArquivo);
          FCaminhoFichaAtual := CaminhoArquivo;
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
    JRaiz, JAtributos, JIdentidade, JArmCorpo, JPeca: TJSONObject;
    JArrayItens, JArrayDocs, JArrayCond, JArrayHist, JArrayCodigos, JArraySlotsBlq: TJSONArray;
    JItem, JDoc: TJSONObject;
    Temp: TCobaia;
    SchemaVersao: Integer;
    i, SepSlot, SC, SR: Integer;
    CondTemp: TCondicao;
    z: TZonaArmadura;
    NomeItem, ImgItem, TituloDoc, ArqDoc, SlotStr: string;
    Larg, Alt, PosX, PosY, CorInt, ColMaleta, LinMaleta: Integer;
    UsaSanTemp: Boolean;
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
      Temp.SetVidaMax(JRaiz.Get('VidaMax', 1));
      Temp.SetVidaAtual(JRaiz.Get('VidaAtual', 1));

      UsaSanTemp := True;
      if JRaiz.Find('Identidade', JIdentidade) then
      begin
        Temp.FJogador := JIdentidade.Get('Jogador', '');
        Temp.FTendencia := JIdentidade.Get('Tendencia', 'Neutro');
        Temp.FPotencial := JIdentidade.Get('Potencial', '');
        Temp.SetCorpo(JIdentidade.Get('Corpo', 0));
        Temp.SetMovimento(JIdentidade.Get('Movimento', 9));
        Temp.FAflicoes := JIdentidade.Get('Aflicoes', '');
        Temp.SetContadorEnlouquecendoSessao(JIdentidade.Get('ContadorEnlouquecendoSessao', 0));
        Temp.SetRublos(JIdentidade.Get('Rublos', 0));

        ColMaleta := JIdentidade.Get('MaletaColunas', 5);
        LinMaleta := JIdentidade.Get('MaletaLinhas', 10);
        if (ColMaleta < 3) or (ColMaleta > 12) or (LinMaleta < 4) or (LinMaleta > 12) then
          raise ECobaiaLoadError.Create('Dimensões de maleta inválidas na ficha.');
        Temp.FMaletaColunas := ColMaleta;
        Temp.FMaletaLinhas := LinMaleta;

        UsaSanTemp := JIdentidade.Get('UsaSanidade', True);
        Temp.FPersonagemId := JIdentidade.Get('PersonagemId', '');
        Temp.FRetratoArquivo := JIdentidade.Get('RetratoArquivo', '');
        Temp.FRetratoCustomCaminho := JIdentidade.Get('RetratoCustomCaminho', '');
        Temp.FRetratoEstado := JIdentidade.Get('RetratoEstado', '');
        Temp.FRetratoRemotoUrl := JIdentidade.Get('RetratoRemotoUrl', '');
        Temp.FRetratoRevisao := JIdentidade.Get('RetratoRevisao', 0);
        Temp.FCaminhoEscolhido := JIdentidade.Get('CaminhoEscolhido', '');
        Temp.FFobiaEscolhida := JIdentidade.Get('FobiaEscolhida', '');
      end;

      Temp.SetUsaSanidade(UsaSanTemp);
      if UsaSanTemp then
      begin
        Temp.SetSanidadeMax(JRaiz.Get('SanMax', 1));
        Temp.SetSanidadeAtual(JRaiz.Get('SanAtual', 1));
      end;

      if JRaiz.Find('Condicoes', JArrayCond) then
      begin
        for i := 0 to JArrayCond.Count - 1 do
          if TextoParaCondicao(JArrayCond.Strings[i], CondTemp) then
            Temp.DefinirCondicao(CondTemp, True);
      end;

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

      if JRaiz.Find('ArmadurasCorpo', JArmCorpo) then
      begin
        for z := Low(TZonaArmadura) to High(TZonaArmadura) do
        begin
          if JArmCorpo.Find(ZonaArmaduraParaSlug(z), JPeca) then
          begin
            Temp.FArmadurasCorpo[z].Nome := Trim(JPeca.Get('Nome', ''));
            Temp.FArmadurasCorpo[z].Estado := SlugParaEstadoArmadura(JPeca.Get('Estado', 'intacta'));
            Temp.FArmadurasCorpo[z].CON := Max(0, JPeca.Get('CON', 0));
            Temp.FArmadurasCorpo[z].PER := Max(0, JPeca.Get('PER', 0));
            Temp.FArmadurasCorpo[z].COR := Max(0, JPeca.Get('COR', 0));
            Temp.FArmadurasCorpo[z].FIS := Max(0, JPeca.Get('FIS', 0));
            Temp.FArmadurasCorpo[z].CRB := Max(0, JPeca.Get('CRB', 0));
            Temp.FArmadurasCorpo[z].Observacao := Trim(JPeca.Get('Observacao', ''));
          end;
        end;
      end;

      Temp.FAnotacoes := JRaiz.Get('Anotacoes', '');
      Temp.FDiario := JRaiz.Get('Diario', '');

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
          with Temp.ObterItemPorIndice(Temp.QuantidadeItens - 1) do
          begin
            Descricao := JItem.Get('Descricao', '');
            Quantidade := JItem.Get('Quantidade', 1);
            if Quantidade < 0 then Quantidade := 0;
            MunicaoAtual := JItem.Get('MunicaoAtual', 0);
            if MunicaoAtual < 0 then MunicaoAtual := 0;
            MunicaoMax := JItem.Get('MunicaoMax', 0);
            if MunicaoMax < 0 then MunicaoMax := 0;
            Equipado := JItem.Get('Equipado', False);
            CodigoOrigem := JItem.Get('CodigoOrigem', '');
            DurabilidadeMax := JItem.Get('DurabilidadeMax', 0);
            if DurabilidadeMax < 0 then DurabilidadeMax := 0;
            DurabilidadeAtual := JItem.Get('DurabilidadeAtual', 0);
            if DurabilidadeAtual < 0 then DurabilidadeAtual := 0;
            if (DurabilidadeMax > 0) and (DurabilidadeAtual > DurabilidadeMax) then
              DurabilidadeAtual := DurabilidadeMax;
            DurabilidadeVisivel := JItem.Get('DurabilidadeVisivel', False);
          end;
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
          Temp.AddDocumento(TituloDoc, ArqDoc, JDoc.Get('Bloqueado', False));
        end;
      end;

      if JRaiz.Find('SlotsBloqueados', JArraySlotsBlq) then
      begin
        for i := 0 to JArraySlotsBlq.Count - 1 do
        begin
          SlotStr := Trim(JArraySlotsBlq.Strings[i]);
          SepSlot := Pos(',', SlotStr);
          if SepSlot > 1 then
          begin
            SC := StrToIntDef(Copy(SlotStr, 1, SepSlot - 1), -1);
            SR := StrToIntDef(Copy(SlotStr, SepSlot + 1, 10), -1);
            if (SC >= 0) and (SC <= 11) and (SR >= 0) and (SR <= 11) then
              Temp.DefinirSlotBloqueado(SC, SR, True);
          end;
        end;
      end;

      if JRaiz.Find('Historico', JArrayHist) then
      begin
        for i := 0 to JArrayHist.Count - 1 do
          Temp.FHistorico.Add(JArrayHist.Strings[i]);
      end;

      if JRaiz.Find('CodigosResgatados', JArrayCodigos) then
      begin
        for i := 0 to JArrayCodigos.Count - 1 do
          Temp.RegistrarCodigoResgatado(JArrayCodigos.Strings[i]);
      end;

      // Commit atômico: só substitui Self depois que tudo foi validado
      FNome := Temp.FNome;
      FJogador := Temp.FJogador;
      FTendencia := Temp.FTendencia;
      FPotencial := Temp.FPotencial;
      FCorpo := Temp.FCorpo;
      FMovimento := Temp.FMovimento;
      FRublos := Temp.FRublos;
      FMaletaColunas := Temp.FMaletaColunas;
      FMaletaLinhas := Temp.FMaletaLinhas;
      FSlotsBloqueados := Temp.FSlotsBloqueados;
      FUsaSanidade := Temp.FUsaSanidade;
      FPersonagemId := Temp.FPersonagemId;
      FRetratoArquivo := Temp.FRetratoArquivo;
      FRetratoCustomCaminho := Temp.FRetratoCustomCaminho;
      FRetratoEstado := Temp.FRetratoEstado;
      FRetratoRemotoUrl := Temp.FRetratoRemotoUrl;
      FRetratoRevisao := Temp.FRetratoRevisao;
      FCaminhoEscolhido := Temp.FCaminhoEscolhido;
      FFobiaEscolhida := Temp.FFobiaEscolhida;
      FVidaAtual := Temp.FVidaAtual;
      FVidaMax := Temp.FVidaMax;
      FSanidadeAtual := Temp.FSanidadeAtual;
      FSanidadeMax := Temp.FSanidadeMax;
      FCondicoes := Temp.FCondicoes;
      FAflicoes := Temp.FAflicoes;
      FContadorEnlouquecendoSessao := Temp.FContadorEnlouquecendoSessao;
      FAnotacoes := Temp.FAnotacoes;
      FDiario := Temp.FDiario;
      FCaminhoFichaAtual := CaminhoArquivo;

      Armadura.CON := Temp.Armadura.CON;
      Armadura.PER := Temp.Armadura.PER;
      Armadura.COR := Temp.Armadura.COR;
      Armadura.FIS := Temp.Armadura.FIS;
      Armadura.CRB := Temp.Armadura.CRB;
      FArmadurasCorpo := Temp.FArmadurasCorpo;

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

      FHistorico.Assign(Temp.FHistorico);
      FCodigosResgatados.Assign(Temp.FCodigosResgatados);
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

    for y := 0 to FMaletaLinhas - 1 do
    begin
      for x := 0 to FMaletaColunas - 1 do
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
    Novo.Descricao := '';
    Novo.Quantidade := 1;
    Novo.MunicaoAtual := 0;
    Novo.MunicaoMax := 0;
    Novo.Equipado := False;
    Novo.CodigoOrigem := '';
    Novo.DurabilidadeAtual := 0;
    Novo.DurabilidadeMax := 0;
    Novo.DurabilidadeVisivel := False;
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
    if Qtd < 0 then Qtd := 0;
    SetVidaAtual(FVidaAtual - Qtd);
  end;

  function TCobaia.AplicarDano(DanoBruto: Integer; Tipo: TTipoDano; const Motivo: string = ''): Integer;
  var
    Resistencia, DanoFinal: Integer;
    Msg: string;
  begin
    if DanoBruto < 0 then DanoBruto := 0;

    Resistencia := ObterResistenciaEfetiva(Tipo);

    DanoFinal := DanoBruto - Resistencia;
    if DanoFinal < 0 then DanoFinal := 0;

    SetVidaAtual(FVidaAtual - DanoFinal);

    if FVidaAtual = 0 then
    begin
      if TemCondicao(condEnlouquecido) then
      begin
        DefinirCondicao(condMorrendo, False);
        DefinirCondicao(condMorto, True);
      end
      else
        DefinirCondicao(condMorrendo, True);
    end;

    Msg := Format('Dano %s: bruto %d - res %d = %d PV (PV: %d/%d)',
      [TipoDanoParaTexto(Tipo), DanoBruto, Resistencia, DanoFinal, FVidaAtual, FVidaMax]);
    if Motivo <> '' then Msg := Msg + ' [' + Motivo + ']';
    RegistrarHistorico(Msg);

    Result := DanoFinal;
  end;

  procedure TCobaia.Curar(Qtd: Integer);
  begin
    if Qtd < 0 then Qtd := 0;
    SetVidaAtual(FVidaAtual + Qtd);
  end;

  procedure TCobaia.AplicarCura(Qtd: Integer; const Motivo: string = '');
  var
    Msg: string;
  begin
    if Qtd < 0 then Qtd := 0;
    SetVidaAtual(FVidaAtual + Qtd);
    if (FVidaAtual > 0) and TemCondicao(condMorrendo) and not TemCondicao(condMorto) then
      DefinirCondicao(condMorrendo, False);

    Msg := Format('Cura: +%d PV (PV: %d/%d)', [Qtd, FVidaAtual, FVidaMax]);
    if Motivo <> '' then Msg := Msg + ' [' + Motivo + ']';
    RegistrarHistorico(Msg);
  end;

  procedure TCobaia.PerderSanidade(Qtd: Integer; Tipo: TTipoTrauma; const Motivo: string = '');
  var
    Msg: string;
  begin
    if not FUsaSanidade then
    begin
      RegistrarHistorico('Sanidade N/A (cobaia não possui Sanidade)');
      Exit;
    end;
    if Qtd < 0 then Qtd := 0;
    SetSanidadeAtual(FSanidadeAtual - Qtd);

    if (FSanidadeAtual = 0) and not TemCondicao(condEnlouquecido) then
    begin
      if not TemCondicao(condEnlouquecendo) then
      begin
        Inc(FContadorEnlouquecendoSessao);
        if FContadorEnlouquecendoSessao >= 3 then
        begin
          DefinirCondicao(condEnlouquecendo, False);
          DefinirCondicao(condEnlouquecido, True);
        end
        else
          DefinirCondicao(condEnlouquecendo, True);
      end;
    end;

    Msg := Format('Perda PS (%s): -%d PS (PS: %d/%d)',
      [TipoTraumaParaTexto(Tipo), Qtd, FSanidadeAtual, FSanidadeMax]);
    if Motivo <> '' then Msg := Msg + ' [' + Motivo + ']';
    RegistrarHistorico(Msg);
  end;

  procedure TCobaia.RecuperarSanidade(Qtd: Integer; const Motivo: string = '');
  var
    Msg: string;
  begin
    if not FUsaSanidade then
    begin
      RegistrarHistorico('Sanidade N/A (cobaia não possui Sanidade)');
      Exit;
    end;
    if Qtd < 0 then Qtd := 0;
    SetSanidadeAtual(FSanidadeAtual + Qtd);
    if (FSanidadeAtual > 0) and TemCondicao(condEnlouquecendo) then
      DefinirCondicao(condEnlouquecendo, False);

    Msg := Format('Recuperação PS: +%d PS (PS: %d/%d)', [Qtd, FSanidadeAtual, FSanidadeMax]);
    if Motivo <> '' then Msg := Msg + ' [' + Motivo + ']';
    RegistrarHistorico(Msg);
  end;

  procedure TCobaia.DefinirCondicao(Cond: TCondicao; Ativa: Boolean);
  begin
    if Ativa then
      Include(FCondicoes, Cond)
    else
      Exclude(FCondicoes, Cond);
  end;

  function TCobaia.TemCondicao(Cond: TCondicao): Boolean;
  begin
    Result := Cond in FCondicoes;
  end;

  function TCobaia.CalcBom(ValorBase: Integer): Integer;
  begin
    Result := CalcBomTipo(ValorBase, tpNormal);
  end;

  function TCobaia.CalcExtremo(ValorBase: Integer): Integer;
  begin
    Result := CalcExtremoTipo(ValorBase, tpNormal);
  end;

  function TCobaia.CalcBomTipo(ValorBase: Integer; Tipo: TTipoPericia): Integer;
  begin
    if ValorBase < 0 then ValorBase := 0;
    case Tipo of
      tpReduzida: Result := 0;
      tpNormal, tpAumentada: Result := ValorBase div 2;
    end;
  end;

  function TCobaia.CalcExtremoTipo(ValorBase: Integer; Tipo: TTipoPericia): Integer;
  begin
    if ValorBase < 0 then ValorBase := 0;
    case Tipo of
      tpReduzida: Result := 0;
      tpNormal: Result := ValorBase div 5;
      tpAumentada: Result := ValorBase div 3;
    end;
  end;

  function TCobaia.ClassificarTeste(ValorPericia, Rolagem: Integer): TResultadoTeste;
  begin
    Result := ClassificarTesteTipo(ValorPericia, Rolagem, tpNormal);
  end;

  function TCobaia.ClassificarTesteTipo(ValorPericia, Rolagem: Integer; Tipo: TTipoPericia): TResultadoTeste;
  begin
    if Tipo = tpReduzida then
    begin
      if Rolagem <= ValorPericia then
        Result := rtNormal
      else
        Result := rtFracasso;
      Exit;
    end;

    if Rolagem <= CalcExtremoTipo(ValorPericia, Tipo) then
      Result := rtExtremo
    else if Rolagem <= CalcBomTipo(ValorPericia, Tipo) then
      Result := rtBom
    else if Rolagem <= ValorPericia then
      Result := rtNormal
    else
      Result := rtFracasso;
  end;

  function TCobaia.RolarPericia(const NomePericia: string; ValorPericia: Integer; ModDados: Integer = 0): TRolagemRegistro;
  begin
    Result := RolarPericiaTipo(NomePericia, ValorPericia, tpNormal, ModDados);
  end;

  function TCobaia.RolarPericiaTipo(const NomePericia: string; ValorPericia: Integer; Tipo: TTipoPericia; ModDados: Integer = 0): TRolagemRegistro;
  var
    QtdDados, i, Escolhido: Integer;
  begin
    if ValorPericia < 0 then ValorPericia := 0;
    QtdDados := 1 + Abs(ModDados);

    Result.NomePericia := NomePericia;
    Result.ValorAlvo := ValorPericia;
    Result.BomAlvo := CalcBomTipo(ValorPericia, Tipo);
    Result.ExtremoAlvo := CalcExtremoTipo(ValorPericia, Tipo);
    Result.ModificadorDados := ModDados;
    SetLength(Result.DadosRolados, QtdDados);

    for i := 0 to QtdDados - 1 do
      Result.DadosRolados[i] := Random(100) + 1;

    Escolhido := Result.DadosRolados[0];
    for i := 1 to QtdDados - 1 do
    begin
      if ModDados >= 0 then
      begin
        if Result.DadosRolados[i] < Escolhido then
          Escolhido := Result.DadosRolados[i];
      end
      else
      begin
        if Result.DadosRolados[i] > Escolhido then
          Escolhido := Result.DadosRolados[i];
      end;
    end;

    Result.DadoEscolhido := Escolhido;
    Result.Resultado := ClassificarTesteTipo(ValorPericia, Escolhido, Tipo);
    RegistrarHistorico(FormatarRolagem(Result));
  end;

  function TCobaia.FormatarRolagem(const Reg: TRolagemRegistro): string;
  var
    i: Integer;
    ListaDados: string;
  begin
    ListaDados := '';
    for i := 0 to Length(Reg.DadosRolados) - 1 do
    begin
      if i > 0 then ListaDados := ListaDados + ', ';
      ListaDados := ListaDados + IntToStr(Reg.DadosRolados[i]);
    end;
    Result := Format('[%s %d/%d/%d] d100(%s) -> %d: %s',
      [Reg.NomePericia, Reg.ValorAlvo, Reg.BomAlvo, Reg.ExtremoAlvo,
       ListaDados, Reg.DadoEscolhido, ResultadoTesteParaTexto(Reg.Resultado)]);
  end;

  function TCobaia.CalcularPotencialPontos(QtdHabilidadesEspeciais: Integer = 0): Integer;
  var
    SomaPericias, SomaArmadura, SanPontos: Integer;
  begin
    SomaPericias :=
      Cog.Inteligencia + Cog.Poder + Cog.Psicologia + Cog.Medicina + Cog.PrimeirosSocorros +
      Fis.Acrobacia + Fis.Arremesso + Fis.Atletismo + Fis.Constituicao + Fis.Destreza + Fis.Forca +
      Dil.Avaliacao + Dil.Escutar + Dil.Encontrar + Dil.Furtividade + Dil.AvaliarAlvo +
      Int.Aparencia + Int.Intimidar + Int.Labia +
      Bat.AtirarLeves + Bat.AtirarPesadas + Bat.Bloqueio + Bat.Esquiva + Bat.Luta + Bat.ModoRajada +
      Ger.Curiosidades + Ger.Mecanica + Ger.Sobrevivencia + Ger.Sorte + Ger.Linguagem;

    SomaArmadura := Armadura.CON + Armadura.PER + Armadura.COR + Armadura.FIS + Armadura.CRB;
    if FUsaSanidade then
      SanPontos := FSanidadeMax
    else
      SanPontos := 0;

    Result := SomaPericias + (QtdHabilidadesEspeciais * 20) + (FCorpo * 10) +
              (SomaArmadura * 5) + (FVidaMax * 2) + (SanPontos * 2);
    if Result < 0 then
      Result := 0;
  end;

  function TCobaia.ClassificarPotencial(Pontos: Integer): string;
  begin
    if Pontos <= 100 then
      Result := 'E - Baixo'
    else if Pontos <= 175 then
      Result := 'D - Médio Baixo'
    else if Pontos <= 250 then
      Result := 'C - Médio Alto'
    else if Pontos <= 400 then
      Result := 'B - Alto'
    else if Pontos <= 600 then
      Result := 'A - Extremo'
    else
      Result := 'S - Transcendente';
  end;

  function TCobaia.EspacoLivre(Larg, Alt, X, Y: Integer; ItemIgnorado: TItem): Boolean;
  var
    cx, cy, i: Integer;
    Outro: TItem;
  begin
    Result := False;

    if (Larg < 1) or (Alt < 1) or
       (X < 0) or (X + Larg > FMaletaColunas) or
       (Y < 0) or (Y + Alt > FMaletaLinhas) then
      Exit;

    for cx := X to X + Larg - 1 do
      for cy := Y to Y + Alt - 1 do
        if SlotEstaBloqueado(cx, cy) then
          Exit;

    // Verifica interseccao direta com TODOS os demais itens da maleta (independente da ordem na lista)
    for i := 0 to FInventario.Count - 1 do
    begin
      Outro := TItem(FInventario[i]);
      if (Outro = nil) or (Outro = ItemIgnorado) then Continue;
      if (X < Outro.SlotX + Outro.Largura) and (X + Larg > Outro.SlotX) and
         (Y < Outro.SlotY + Outro.Altura) and (Y + Alt > Outro.SlotY) then
        Exit;
    end;

    Result := True;
  end;

  function TCobaia.TentarRotacionarItem(Item: TItem; out MotivoErro: string): Boolean;
  var
    NovaLarg, NovaAlt: Integer;
  begin
    Result := False;
    MotivoErro := '';
    if (Item = nil) or (FInventario.IndexOf(Item) < 0) then
    begin
      MotivoErro := 'Item inválido.';
      Exit;
    end;

    NovaLarg := Item.Altura;
    NovaAlt := Item.Largura;

    if (Item.SlotX < 0) or (Item.SlotY < 0) or
       (Item.SlotX + NovaLarg > FMaletaColunas) or
       (Item.SlotY + NovaAlt > FMaletaLinhas) then
    begin
      MotivoErro := 'O item sairia dos limites da maleta.';
      Exit;
    end;

    if not EspacoLivre(NovaLarg, NovaAlt, Item.SlotX, Item.SlotY, Item) then
    begin
      MotivoErro := 'Há outro item ou slot bloqueado ocupando o espaço.';
      Exit;
    end;

    Item.Largura := NovaLarg;
    Item.Altura := NovaAlt;
    Item.Rotacionado := not Item.Rotacionado;
    Result := True;
  end;

  function TCobaia.MaletaTemSobreposicao: Boolean;
  var
    i, j, cx, cy: Integer;
    A, B: TItem;
  begin
    Result := False;
    for i := 0 to FInventario.Count - 1 do
    begin
      A := TItem(FInventario[i]);
      if (A.SlotX < 0) or (A.SlotY < 0) or (A.Largura < 1) or (A.Altura < 1) or
         (A.SlotX + A.Largura > FMaletaColunas) or (A.SlotY + A.Altura > FMaletaLinhas) then
        Exit(True);

      for cx := A.SlotX to A.SlotX + A.Largura - 1 do
        for cy := A.SlotY to A.SlotY + A.Altura - 1 do
          if SlotEstaBloqueado(cx, cy) then
            Exit(True);

      for j := i + 1 to FInventario.Count - 1 do
      begin
        B := TItem(FInventario[j]);
        if (A.SlotX < B.SlotX + B.Largura) and (A.SlotX + A.Largura > B.SlotX) and
           (A.SlotY < B.SlotY + B.Altura) and (A.SlotY + A.Altura > B.SlotY) then
          Exit(True);
      end;
    end;
  end;

  function TCobaia.ContarCondicoesAtivas: Integer;
  var
    c: TCondicao;
  begin
    Result := 0;
    for c := Low(TCondicao) to High(TCondicao) do
      if c in FCondicoes then
        Inc(Result);
  end;

  function TCobaia.MovimentoEfetivo(out Modificado: Boolean): Double;
  begin
    Result := FMovimento;
    Modificado := False;
    if condAgarrado in FCondicoes then
    begin
      Result := 0.0;
      Modificado := True;
    end;
  end;

  function TCobaia.FormatarMovimentoEfetivo: string;
  var
    Efet: Double;
    Modif: Boolean;
  begin
    Efet := MovimentoEfetivo(Modif);
    if Modif then
      Result := Format('MOV %s (base %d)', [FormatarValorMovimento(Efet), FMovimento])
    else
      Result := Format('MOV %d', [FMovimento]);
  end;

  function TCobaia.FormatarCondicoesAtivasResumo: string;
  const
    Ordem: array[0..20] of TCondicao = (
      condMorto, condMorrendo, condEnlouquecido, condEnlouquecendo,
      condSangrando, condSufocado, condEnvenenado, condAgarrado,
      condDerrubado, condAtordoado, condAflito, condIncauto,
      condQueimando, condImobilizado, condMedoPanico, condAlucinado,
      condDebilitado, condEnjoado, condCego, condSurdo, condExausto
    );
  var
    i: Integer;
    NomeUp: string;
  begin
    Result := '';
    for i := Low(Ordem) to High(Ordem) do
    begin
      if Ordem[i] in FCondicoes then
      begin
        case Ordem[i] of
          condMedoPanico: NomeUp := 'MEDO/PÂNICO';
        else
          NomeUp := UpperCase(CondicaoParaTexto(Ordem[i]));
        end;
        if Result <> '' then
          Result := Result + ' + ';
        Result := Result + NomeUp;
      end;
    end;
    if Result = '' then
      Result := 'NORMAL';
  end;

  end.


