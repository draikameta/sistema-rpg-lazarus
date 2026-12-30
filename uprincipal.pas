unit UPrincipal;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, ComCtrls,
  StdCtrls, Spin, Grids, Buttons, Menus, Math, LCLType, LCLIntf, LazUTF8,
  Ucore, Types, upersonagens_catalogo, upersonagens_data, ucatalogo_ui,
  uretrato_ui, utemas_personagem, ucloud, ucloud_ui, ubalanceamento, uarmadura_ui,
  utokens_visual, umesa_fluxo;

type

  { TForm1 }

  TForm1 = class(TForm)
    btnSalvar: TSpeedButton;
    btnCarregar: TSpeedButton;
    btnReceberItem: TSpeedButton;
    btnNovoItemManual: TSpeedButton;
    btnReceberDoc: TSpeedButton;
    gbCognicao: TPanel;
    gbBatalha: TPanel;
    gbGeral: TPanel;
    gbInterpessoal: TPanel;
    gbFisico: TPanel;
    gbDiligencia: TPanel;
    imgDocumento: TImage;
    laAtirarLeves: TLabel;
    laAtirarPesadas: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    laArmaduras: TLabel;
    laBloqueio: TLabel;
    laAvalicao: TLabel;
    laCON: TLabel;
    laCOR: TLabel;
    laCRB: TLabel;
    laEsquiva: TLabel;
    laFIS: TLabel;
    laMecanica: TLabel;
    laLuta: TLabel;
    laEscutar: TLabel;
    laEncontrar: TLabel;
    laPER: TLabel;
    laSorte: TLabel;
    laModoRajada: TLabel;
    laFurtividade: TLabel;
    laAvaliarAlvo: TLabel;
    laAparencia: TLabel;
    laCuriosidades: TLabel;
    laLinguagem: TLabel;
    laSobrevivencia: TLabel;
    laTesteBatalha: TLabel;
    laTesteGeral: TLabel;
    lbAtirarLevesBom: TLabel;
    lbAtirarLevesExtremo: TLabel;
    lbAtirarPesadasBom: TLabel;
    lbAtirarPesadasExtremo: TLabel;
    lbBloqueioExtremo: TLabel;
    lbEsquivaBom: TLabel;
    lbBloqueioBom: TLabel;
    lbEsquivaExtremo: TLabel;
    lbMecanicaBom: TLabel;
    lbMecanicaExtremo: TLabel;
    lbLutaBom: TLabel;
    lbLutaExtremo: TLabel;
    lbSorteBom: TLabel;
    lbSorteExtremo: TLabel;
    lbModoRajadaBom: TLabel;
    lbModoRajadaExtremo: TLabel;
    lbCuriosidadesBom: TLabel;
    lbCuriosidadesExtremo: TLabel;
    lbLinguagemBom: TLabel;
    lbLinguagemExtremo: TLabel;
    lbSobrevivenciaBom: TLabel;
    lbSobrevivenciaExtremo: TLabel;
    lbTesteBatalhaBom: TLabel;
    lbTesteBatalhaExtremo: TLabel;
    lbTesteGeralBom: TLabel;
    lbTesteGeralExtremo: TLabel;
    lbTesteInterpessoal: TLabel;
    laIntimidar: TLabel;
    laLabia: TLabel;
    laTesteDiligencia: TLabel;
    laInteligencia: TLabel;
    laAcrobacia: TLabel;
    laConstituicao: TLabel;
    laArremesso: TLabel;
    laPrimeirosSocorros: TLabel;
    laPoder: TLabel;
    laDestreza: TLabel;
    laAtletismo: TLabel;
    laTesteCognicao: TLabel;
    laPsicologia: TLabel;
    laMedicina: TLabel;
    laForca: TLabel;
    laTesteFisico: TLabel;
    lbAcrobaciaBom: TLabel;
    lbAvaliacaoBom: TLabel;
    lbAcrobaciaExtremo: TLabel;
    lbAvaliacaoExtremo: TLabel;
    lbEscutarBom: TLabel;
    lbEscutarExtremo: TLabel;
    lbEncontrarBom: TLabel;
    lbEncontrarExtremo: TLabel;
    lbConstituicaoBom: TLabel;
    lbFurtividadeBom: TLabel;
    lbConstituicaoExtremo: TLabel;
    lbFurtividadeExtremo: TLabel;
    lbAvaliarAlvoBom: TLabel;
    lbAvaliarAlvoExtremo: TLabel;
    lbAparenciaBom: TLabel;
    lbAparenciaExtremo: TLabel;
    lbTesteInterpessoalBom: TLabel;
    lbTesteInterpessoalExtremo: TLabel;
    lbIntimidarBom: TLabel;
    lbIntimidarExtremo: TLabel;
    lbLabiaBom: TLabel;
    lbLabiaExtremo: TLabel;
    lbTesteDiligenciaBom: TLabel;
    lbTesteDiligenciaExtremo: TLabel;
    lbTesteFisicoBom: TLabel;
    lbTesteFisicoExtremo: TLabel;
    lbPoderBom: TLabel;
    lbArremessoBom: TLabel;
    lbArremessoExtremo: TLabel;
    lbDestrezaBom: TLabel;
    lbDestrezaExtremo: TLabel;
    lbAtletismoBom: TLabel;
    lbAtletismoExtremo: TLabel;
    lbForcaBom: TLabel;
    lbTesteCognicaoExtremo: TLabel;
    lbTesteCognicaoBom: TLabel;
    lbPsicologiaBom: TLabel;
    lbInteligenciaExtremo: TLabel;
    lbInteligenciaBom: TLabel;
    lbPoderExtremo: TLabel;
    lbMedicinaBom: TLabel;
    lbPrimeirosSocorrosBom: TLabel;
    lbPsicologiaExtremo: TLabel;
    lbMedicinaExtremo: TLabel;
    lbPrimeirosSocorrosExtremo: TLabel;
    lbForcaExtremo: TLabel;
    lbDocumentos: TListBox;
    miDescartar: TMenuItem;
    OpenDialog1: TOpenDialog;

    // estrutura
    PageControl1: TPageControl;
    paArmadura: TPanel;
    pbSanidade: TPaintBox;
    pbVida: TPaintBox;
    pbVital: TPaintBox;
    pbTopNav: TPaintBox;
    pbMaleta: TPaintBox;
    pnlLateral: TPanel;
    pnlMainArea: TPanel;
    pnlTopNav: TPanel;
    pnlPericiasRoot: TPanel;
    pnlInventarioRoot: TPanel;
    pnlMaletaArea: TPanel;
    pnlMaletaTopo: TPanel;
    laMaletaDica: TLabel;
    pnlDocsRoot: TPanel;
    pnlDocsLista: TPanel;
    pnlDocsBtnBar: TPanel;
    pnlDocViewer: TPanel;
    pnlEstadoRoot: TPanel;
    pnlHistBtnBar: TPanel;
    pmInventario: TPopupMenu;
    SaveDialog1: TSaveDialog;
    ScrollBox1: TScrollBox;
    seAcrobacia: TSpinEdit;
    seAtirarLeves: TSpinEdit;
    seAtirarPesadas: TSpinEdit;
    seBloqueio: TSpinEdit;
    seAvaliacao: TSpinEdit;
    seEsquiva: TSpinEdit;
    seMecanica: TSpinEdit;
    seLuta: TSpinEdit;
    seEscutar: TSpinEdit;
    seEncontrar: TSpinEdit;
    seConstituicao: TSpinEdit;
    seArremesso: TSpinEdit;
    seResCON: TSpinEdit;
    seResCOR: TSpinEdit;
    seResCRB: TSpinEdit;
    seResFIS: TSpinEdit;
    seResPER: TSpinEdit;
    seSanAtual: TSpinEdit;
    seSanMax: TSpinEdit;
    seSorte: TSpinEdit;
    seModoRajada: TSpinEdit;
    seFurtividade: TSpinEdit;
    seDestreza: TSpinEdit;
    seAtletismo: TSpinEdit;
    seAvaliarAlvo: TSpinEdit;
    seForca: TSpinEdit;
    seAparencia: TSpinEdit;
    seCuriosidades: TSpinEdit;
    seLinguagem: TSpinEdit;
    seSobrevivencia: TSpinEdit;
    seTesteBatalha: TSpinEdit;
    seTesteGeral: TSpinEdit;
    seTesteInterpessoal: TSpinEdit;
    seIntimidar: TSpinEdit;
    seLabia: TSpinEdit;
    seTesteDiligencia: TSpinEdit;
    seTesteFisico: TSpinEdit;
    seVidaAtual: TSpinEdit;
    seVidaMax: TSpinEdit;
    sArmadura: TShape;
    StringGrid1: TStringGrid;
    tsDocumentos: TTabSheet;
    tsInventario: TTabSheet;
    tsPericias: TTabSheet;
    tsEstado: TTabSheet;
    tmrPulso: TTimer;

    seInteligencia: TSpinEdit;
    sePoder: TSpinEdit;
    seTesteCognicao: TSpinEdit;
    sePsicologia: TSpinEdit;
    seMedicina: TSpinEdit;
    sePrimeirosSocorros: TSpinEdit;

    gbIdentidade: TPanel;
    laNome: TLabel;
    edNome: TEdit;
    laJogador: TLabel;
    edJogador: TEdit;
    laTendencia: TLabel;
    cbTendencia: TComboBox;
    laPotencial: TLabel;
    edPotencial: TEdit;
    laCorpo: TLabel;
    seCorpo: TSpinEdit;
    laMovimento: TLabel;
    seMovimento: TSpinEdit;

    gbCombate: TPanel;
    laDano: TLabel;
    seQtdDano: TSpinEdit;
    cbTipoDano: TComboBox;
    btnAplicarDano: TSpeedButton;
    btnCurarPV: TSpeedButton;
    laSanDelta: TLabel;
    seQtdSan: TSpinEdit;
    cbTipoTrauma: TComboBox;
    btnPerderPS: TSpeedButton;
    btnRecuperarPS: TSpeedButton;
    pnlLateralBotoes: TPanel;
    btnNovo: TSpeedButton;

    pnlRolagem: TPanel;
    laDicaRolagem: TLabel;
    cbModRolagem: TComboBox;
    lbResultadoRolagem: TLabel;

    gbCondicoes: TPanel;
    chkIncauto: TSpeedButton;
    chkAflito: TSpeedButton;
    chkEnlouquecendo: TSpeedButton;
    chkEnlouquecido: TSpeedButton;
    chkMorrendo: TSpeedButton;
    chkMorto: TSpeedButton;
    chkAgarrado: TSpeedButton;
    chkSufocado: TSpeedButton;
    chkDerrubado: TSpeedButton;
    chkSangrando: TSpeedButton;
    laEnlouquecendoCount: TLabel;
    seEnlouquecendoSessao: TSpinEdit;
    laAflicoes: TLabel;
    edAflicoes: TEdit;
    gbHistorico: TPanel;
    mmHistorico: TMemo;
    btnLimparHistorico: TSpeedButton;

    pnlDetalhesItem: TPanel;
    gbDetalhesItem: TPanel;
    laItemNome: TLabel;
    laItemTamanho: TLabel;
    chkItemEquipado: TSpeedButton;
    laItemQtd: TLabel;
    seItemQtd: TSpinEdit;
    laItemMun: TLabel;
    seItemMunAtual: TSpinEdit;
    seItemMunMax: TSpinEdit;
    laItemImg: TLabel;
    edItemImg: TEdit;
    laItemDesc: TLabel;
    mmItemDesc: TMemo;
    btnUsarItem: TSpeedButton;
    btnRecarregarItem: TSpeedButton;
    btnDescartarSel: TSpeedButton;
    lbItemFeedback: TLabel;
    gbAcoesMedicas: TPanel;
    btnTorniquete: TSpeedButton;
    laTorniqueteDica: TLabel;

    pnlAnotacoes: TPanel;
    laAnotacoes: TLabel;
    mmAnotacoes: TMemo;
    laDiario: TLabel;
    mmDiario: TMemo;

    // procedures
    procedure btnAplicarDanoClick(Sender: TObject);
    procedure btnCarregarClick(Sender: TObject);
    procedure btnCurarPVClick(Sender: TObject);
    procedure btnDescartarSelClick(Sender: TObject);
    procedure btnLimparHistoricoClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnNovoItemManualClick(Sender: TObject);
    procedure btnPerderPSClick(Sender: TObject);
    procedure btnRecarregarItemClick(Sender: TObject);
    procedure btnReceberDocClick(Sender: TObject);
    procedure btnReceberItemClick(Sender: TObject);
    procedure btnRecuperarPSClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnTorniqueteClick(Sender: TObject);
    procedure btnUsarItemClick(Sender: TObject);
    procedure cbTendenciaChange(Sender: TObject);
    procedure chkCondicaoChange(Sender: TObject);
    procedure chkItemEquipadoChange(Sender: TObject);
    procedure edAflicoesChange(Sender: TObject);
    procedure edItemImgChange(Sender: TObject);
    procedure edJogadorChange(Sender: TObject);
    procedure edNomeChange(Sender: TObject);
    procedure edPotencialChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormResize(Sender: TObject);
    procedure ScrollBox1Resize(Sender: TObject);
    procedure laPericiaClick(Sender: TObject);
    procedure SkillLabelMouseEnter(Sender: TObject);
    procedure SkillLabelMouseLeave(Sender: TObject);
    procedure laResPERChange(Sender: TObject);
    procedure lbDocumentosClick(Sender: TObject);
    procedure miDescartarClick(Sender: TObject);
    procedure mmAnotacoesChange(Sender: TObject);
    procedure mmDiarioChange(Sender: TObject);
    procedure mmItemDescChange(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    function LarguraAbaTopNav: Integer;
    procedure pbVitalPaint(Sender: TObject);
    procedure pbTopNavPaint(Sender: TObject);
    procedure pbTopNavMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure pbTopNavMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure pbTopNavMouseLeave(Sender: TObject);
    procedure pbBarraVitalPaint(Sender: TObject);
    procedure CardPanelPaint(Sender: TObject);
    procedure SkillCardPaint(Sender: TObject);
    procedure pnlRolagemPaint(Sender: TObject);
    procedure DocViewerPaint(Sender: TObject);
    procedure TacticalButtonPaint(Sender: TObject);
    procedure TogglePillPaint(Sender: TObject);
    procedure ComboDarkDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
    procedure pbMaletaPaint(Sender: TObject);
    procedure pbMaletaMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure pbMaletaMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure pbMaletaMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure pbMaletaMouseLeave(Sender: TObject);
    procedure pnlLateralClick(Sender: TObject);
    procedure seAparenciaChange(Sender: TObject);
    procedure seArremessoChange(Sender: TObject);
    procedure seAtirarLevesChange(Sender: TObject);
    procedure seAtirarPesadasChange(Sender: TObject);
    procedure seAtletismoChange(Sender: TObject);
    procedure seAvaliacaoChange(Sender: TObject);
    procedure seAvaliarAlvoChange(Sender: TObject);
    procedure seBloqueioChange(Sender: TObject);
    procedure seConstituicaoChange(Sender: TObject);
    procedure seCorpoChange(Sender: TObject);
    procedure seCuriosidadesChange(Sender: TObject);
    procedure seDestrezaChange(Sender: TObject);
    procedure seEncontrarChange(Sender: TObject);
    procedure seEnlouquecendoSessaoChange(Sender: TObject);
    procedure seEscutarChange(Sender: TObject);
    procedure seEsquivaChange(Sender: TObject);
    procedure seForcaChange(Sender: TObject);
    procedure seFurtividadeChange(Sender: TObject);
    procedure seIntimidarChange(Sender: TObject);
    procedure seItemMunAtualChange(Sender: TObject);
    procedure seItemMunMaxChange(Sender: TObject);
    procedure seItemQtdChange(Sender: TObject);
    procedure seLabiaChange(Sender: TObject);
    procedure seLinguagemChange(Sender: TObject);
    procedure seLutaChange(Sender: TObject);
    procedure seMecanicaChange(Sender: TObject);
    procedure seMedicinaChange(Sender: TObject);
    procedure seModoRajadaChange(Sender: TObject);
    procedure seMovimentoChange(Sender: TObject);
    procedure sePrimeirosSocorrosChange(Sender: TObject);
    procedure seResCONChange(Sender: TObject);
    procedure seResCORChange(Sender: TObject);
    procedure seResCRBChange(Sender: TObject);
    procedure seResFISChange(Sender: TObject);
    procedure seResPERChange(Sender: TObject);
    procedure seSanAtualChange(Sender: TObject);
    procedure seSanMaxChange(Sender: TObject);
    procedure seSobrevivenciaChange(Sender: TObject);
    procedure seSorteChange(Sender: TObject);
    procedure seTesteBatalhaChange(Sender: TObject);
    procedure seTesteCognicaoChange(Sender: TObject);
    procedure seTesteDiligenciaChange(Sender: TObject);
    procedure seTesteFisicoChange(Sender: TObject);
    procedure seTesteGeralChange(Sender: TObject);
    procedure seTesteInterpessoalChange(Sender: TObject);
    procedure seVidaAtualChange(Sender: TObject);
    procedure seVidaMaxChange(Sender: TObject);
    procedure StringGrid1DrawCell(Sender: TObject; aCol, aRow: Integer; aRect: TRect; aState: TGridDrawState);
    procedure StringGrid1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure StringGrid1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure StringGrid1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tmrPulsoTimer(Sender: TObject);
    procedure seInteligenciaChange(Sender: TObject);
    procedure sePsicologiaChange(Sender: TObject);
    procedure sePoderChange(Sender: TObject);
    procedure seAcrobaciaChange(Sender: TObject);

  private
    CobaiaPlayer: TCobaia;
    DeslocamentoX: Integer;
    ItemSegurado: TItem;
    ItemSelecionado: TItem;
    OrigemX: Integer;
    OrigemY: Integer;
    OrigemLarg, OrigemAlt: Integer;
    OrigemRot: Boolean;
    FDragLarg, FDragAlt: Integer;
    FDragRot: Boolean;
    ItemAlvoMenu: TItem;
    CaminhosDocs: TStringList;
    CacheImagensItens: TStringList;
    FSincronizandoUI: Boolean;
    FTabHoverIdx: Integer;
    FMaletaCellSize: Integer;
    FMaletaOriginX: Integer;
    FMaletaOriginY: Integer;
    FMaletaCaseRect: TRect;
    FMaletaHoverCol: Integer;
    FMaletaHoverRow: Integer;
    FMaletaDragOffCol: Integer;
    FMaletaDragOffRow: Integer;
    FHoverSkillLbl: TLabel;
    FUltimaRolagemTipo: TResultadoTeste;
    FTemRolagem: Boolean;
    FDocSelecionadoBloqueado: Boolean;
    FCatalogoMesa: TGerenciadorCatalogoMesa;
    FPainelCatalogo: TPanelCatalogoOVS;
    FtsCatalogo: TTabSheet;
    pbRetratoCobaia: TPaintBox;
    FRetratoHover: Boolean;
    FPicRetratoAtual: TPicture;
    FPicEmblemaIcone: TPicture;
    FPicEmblemaDark: TPicture;
    FPicEmblemaWatermark: TPicture;
    FRetratoCarregadoPath: string;
    FTemaAtual: TTemaPersonagemOVS;
    FAtmosfera: TAtmosferaPersonagem;
    FAnimTickAtm: Integer;
    FModoDemoChar: string;
    FModoDemoCaminho: string;
    FCloudCliente: TCloudClienteOVS;
    FPainelCloud: TPanelCloudOVS;
    FtsCloud: TTabSheet;
    tmrCloudSync: TTimer;
    FModoDevAtivo: Boolean;
    FDevClickCount: Integer;
    FDevLastClickTick: QWord;
    FLastAnimTick: QWord;
    FDeslocamentoXFloat: Double;
    FBufVital: TBitmap;
    FBufRetrato: TBitmap;
    FBufMaleta: TBitmap;
    FBufMaletaFundo: TBitmap;
    FMaletaFundoKey: string;
    FCacheRealceItens: TStringList;
    FCacheDimAlfaItens: TStringList;
    FBtnSalvarBaseDev: TSpeedButton;
    FPainelArmadura: TPanelArmaduraOVS;
    FBtnAbrirArmaduras: TSpeedButton;
    FModoArmaduraAtivo: Boolean;
    FPnlDurabDev: TPanel;
    FLbDurabDevTit: TLabel;
    FSeItemDurAtual: TSpinEdit;
    FSeItemDurMax: TSpinEdit;
    FBtnDesgastarDev: TSpeedButton;
    FBtnRevelarDurDev: TSpeedButton;
    FPnlFaixaCondicoes: TPanel;
    FPbFaixaCondicoes: TPaintBox;
    FLbMovEfetivo: TLabel;
    FGerenciadorTestes: TGerenciadorTestesMesa;
    FGerenciadorIniciativa: TGerenciadorIniciativaMesa;
    FPnlFilaIniciativa: TPanel;
    FPbFilaIniciativa: TPaintBox;
    FFilaIniciativaPublica: TFilaPublicaIniciativa;
    FDemoIniciativaMestre: Boolean;
    FPnlTesteSolicitado: TPanel;
    FPbTesteSolicitado: TPaintBox;
    FBtnIrPericiaSolicitada: TSpeedButton;
    FBtnRolarSolicitado: TSpeedButton;
    FBtnDispensarResTeste: TSpeedButton;
    FPedidoAtivoView: TSolicitacaoTesteJogadorView;
    FTemPedidoAtivo: Boolean;
    FUltimoResView: TSolicitacaoTesteJogadorView;
    FMostrarUltimoRes: Boolean;
    FUltimoResDispensadoId: string;
    FPnlPreferenciasUI: TPanel;
    FLbPrefDesc: TLabel;
    FChkMovReduzido: TSpeedButton;
    FMaletaPulsoNivel: Integer;
    FDemoPulsoNivel: Integer;
    FDocLuzPasso: Integer;
    FUltimaDigitacaoTick: QWord;
    procedure OnCatalogoFichaInstanciada(NovaCobaia: TCobaia);
    procedure OnCloudCobaiaAtualizada(Sender: TObject);
    procedure OnCloudConexaoMudou(Sender: TObject);
    procedure OnCloudFluxoMesaAlterado(Sender: TObject);
    function ObterUidJogadorAtual: string;
    procedure AtualizarFilaIniciativaUI;
    procedure PbFilaIniciativaPaint(Sender: TObject);
    procedure AtualizarBannerTesteSolicitadoUI;
    procedure ReposicionarBannerTesteSolicitado;
    procedure PbTesteSolicitadoPaint(Sender: TObject);
    procedure PbTesteSolicitadoClick(Sender: TObject);
    procedure BtnIrPericiaSolicitadaClick(Sender: TObject);
    procedure BtnRolarSolicitadoClick(Sender: TObject);
    procedure BtnDispensarResTesteClick(Sender: TObject);
    function ResolverPedidoAtivoJogador(const NomePericiaOpcional: string = ''): Boolean;
    procedure tmrCloudSyncTimer(Sender: TObject);
    procedure pbVitalMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure BtnSalvarBaseDevClick(Sender: TObject);
    procedure SeItemDurAtualChange(Sender: TObject);
    procedure SeItemDurMaxChange(Sender: TObject);
    procedure BtnDesgastarDevClick(Sender: TObject);
    procedure BtnRevelarDurDevClick(Sender: TObject);
    procedure ChkMovReduzidoClick(Sender: TObject);
    procedure FormShowAtm(Sender: TObject);
    function AtmosferaPausadaParaEdicaoOuModal: Boolean;
    function CorPulsoSilhuetaSelecionada(Nivel: Integer): TColor;
    procedure AlternarModoArmadura(Ativar: Boolean);
    procedure BtnAbrirArmadurasClick(Sender: TObject);
    procedure OnVoltarMaletaClick(Sender: TObject);
    procedure OnArmaduraAlterada(Sender: TObject);
    procedure paArmaduraClick(Sender: TObject);
    procedure AplicarTemaPersonagemAtual;
    procedure InicializarCloudOVS;
    procedure ScrollBoxPericiasPaint(Sender: TObject);
    procedure PnlEstadoRootPaint(Sender: TObject);
    procedure PnlDocsRootPaint(Sender: TObject);
    procedure PnlLateralPaint(Sender: TObject);
    procedure pbRetratoCobaiaPaint(Sender: TObject);
    procedure pbRetratoCobaiaClick(Sender: TObject);
    procedure pbRetratoCobaiaMouseEnter(Sender: TObject);
    procedure pbRetratoCobaiaMouseLeave(Sender: TObject);
    procedure CarregarAssetsMarca;
    procedure AtualizarRetratoCobaiaUI(Forcar: Boolean = False);
    procedure OrganizarLayoutLateral;
    procedure AtualizarBarras;
    procedure AtualizarTituloJanela;
    procedure AtualizarHistoricoUI;
    procedure AtualizarCondicoesUI;
    function CorDaCondicao(Cond: TCondicao): TColor;
    procedure AtualizarFaixaCondicoesUI;
    procedure PbFaixaCondicoesPaint(Sender: TObject);
    procedure AtualizarDetalhesItemUI;
    procedure ConfigurarCliquesPericias;
    procedure SincronizarUIComCobaia;
    procedure AplicarTemaVisual;
    procedure AplicarTemaControle(Ctrl: TControl);
    procedure OrganizarLayoutPericias;
    procedure LayoutSkillCard(Card: TPanel; const Labels, BomLbls, ExtLbls: array of TLabel;
      const Spins: array of TSpinEdit; CardLeft, CardTop, CardW, CardH: Integer);
    procedure ReposicionarTopoMaleta;
    procedure CalcularGeometriaMaleta;
    function PontoParaSlotMaleta(X, Y: Integer; out Col, Row: Integer): Boolean;
    procedure ObterSlotDrop(HoverCol, HoverRow, Larg, Alt: Integer; out DropCol, DropRow: Integer);
    procedure DesenharSilhuetaItem(Canv: TCanvas; const R: TRect; const Nome: string; CorBase: TColor);
    function ObterSpinEditPorLabel(Lbl: TLabel): TSpinEdit;
    function ObterImagemCache(const CaminhoRelativo: string): TPicture;
    procedure LimparCacheImagens;
    procedure ObterDimensoesVisiveisItem(const CaminhoRelativo: string; Pic: TPicture;
      out CropW, CropH: Integer);
    function ItemDeveRotacionar90Dim(Larg, Alt: Integer; RotFlag: Boolean;
      const ImgArq: string; Pic: TPicture): Boolean;
    function ItemDeveRotacionar90(Item: TItem; Pic: TPicture): Boolean;
    function ObterSpriteRealceMaleta(const CaminhoRelativo: string;
      DrawW, DrawH: Integer; CorRealce: TColor; Espessura: Integer;
      out PaddingUsado: Integer; Rot90: Boolean = False): TPortableNetworkGraphic;
    procedure LimparCacheRealceItens;
    procedure ControleMouseWheelSemFoco(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    function PodeEditarAtributos: Boolean;
    procedure AtualizarPermissaoEdicaoAtributos;
    procedure AtualizarListaDocumentosUI;
    procedure lbDocumentosDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
    procedure ExecutarBenchmarkMaleta;

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

function ColDarkBg: TColor; inline; begin Result := TokDarkBg; end;
function ColSidebar: TColor; inline; begin Result := TokSidebar; end;
function ColCard: TColor; inline; begin Result := TokCard; end;
function ColCardHdr: TColor; inline; begin Result := TokCardHdr; end;
function ColWell: TColor; inline; begin Result := TokWell; end;
function ColHover: TColor; inline; begin Result := TokHover; end;
function ColBorder: TColor; inline; begin Result := TokBorder; end;
function ColBorderHi: TColor; inline; begin Result := TokBorderHi; end;
function ColTxtPrimary: TColor; inline; begin Result := TokTxtPrimary; end;
function ColTxtMuted: TColor; inline; begin Result := TokTxtMuted; end;
function ColTxtDim: TColor; inline; begin Result := TokTxtDim; end;
function ColCrimson: TColor; inline; begin Result := TokCrimson; end;
function ColCrimsonBright: TColor; inline; begin Result := TokCrimsonBright; end;
function ColCrimsonDark: TColor; inline; begin Result := TokCrimsonDark; end;
function ColCrimsonText: TColor; inline; begin Result := TokCrimsonText; end;
function ColSanBlue: TColor; inline; begin Result := TokSanBlue; end;
function ColSanDark: TColor; inline; begin Result := TokSanDark; end;
function ColBrass: TColor; inline; begin Result := TokCrimson; end;
function ColBrassDark: TColor; inline; begin Result := TokCrimsonDark; end;
function ColGreen: TColor; inline; begin Result := TokGreen; end;
function ColGreenDark: TColor; inline; begin Result := TokGreenDark; end;
function ColCyan: TColor; inline; begin Result := TokCyan; end;
function ColAmber: TColor; inline; begin Result := TokAmber; end;

function MixColor(C1, C2: TColor; T: Double): TColor; inline;
begin
  Result := MixColorVis(C1, C2, T);
end;

procedure AplicarPaletaTema(const ATema: TTemaPersonagemOVS); inline;
begin
  AplicarPaletaTemaVisual(ATema);
end;

{ TForm1 }

procedure TForm1.AplicarTemaPersonagemAtual;
var
  Pid, Cam: string;
begin
  Pid := '';
  Cam := '';
  if CobaiaPlayer <> nil then
  begin
    Pid := CobaiaPlayer.PersonagemId;
    Cam := CobaiaPlayer.CaminhoEscolhido;
  end
  else if FModoDemoChar <> '' then
  begin
    Pid := FModoDemoChar;
    Cam := FModoDemoCaminho;
  end;

  FTemaAtual := ObterTemaPersonagem(Pid, Cam);
  AplicarPaletaTema(FTemaAtual);
  if Assigned(FAtmosfera) then
    FAtmosfera.Configurar(FTemaAtual);

  AplicarTemaVisual;

  if laTesteCognicao <> nil then laTesteCognicao.Font.Color := ColCrimsonText;
  if laTesteFisico <> nil then laTesteFisico.Font.Color := ColCrimsonText;
  if laTesteDiligencia <> nil then laTesteDiligencia.Font.Color := ColCrimsonText;
  if lbTesteInterpessoal <> nil then lbTesteInterpessoal.Font.Color := ColCrimsonText;
  if laTesteBatalha <> nil then laTesteBatalha.Font.Color := ColCrimsonText;
  if laTesteGeral <> nil then laTesteGeral.Font.Color := ColCrimsonText;

  if Assigned(FtsCatalogo) then FtsCatalogo.Color := ColDarkBg;
  if Assigned(FtsCloud) then FtsCloud.Color := ColDarkBg;
  if Assigned(FPainelCloud) then
    FPainelCloud.AplicarTema(FTemaAtual);

  if pbTopNav <> nil then pbTopNav.Invalidate;
  if pnlLateral <> nil then pnlLateral.Invalidate;
  if pbRetratoCobaia <> nil then pbRetratoCobaia.Invalidate;
  if pbVital <> nil then pbVital.Invalidate;
  if pbVida <> nil then pbVida.Invalidate;
  if pbSanidade <> nil then pbSanidade.Invalidate;
  if pbMaleta <> nil then pbMaleta.Invalidate;
  if pnlDocViewer <> nil then pnlDocViewer.Invalidate;
  if pnlRolagem <> nil then pnlRolagem.Invalidate;
  if ScrollBox1 <> nil then ScrollBox1.Invalidate;
  if pnlPericiasRoot <> nil then pnlPericiasRoot.Invalidate;
  if gbCognicao <> nil then gbCognicao.Invalidate;
  if gbFisico <> nil then gbFisico.Invalidate;
  if gbDiligencia <> nil then gbDiligencia.Invalidate;
  if gbInterpessoal <> nil then gbInterpessoal.Invalidate;
  if gbBatalha <> nil then gbBatalha.Invalidate;
  if gbGeral <> nil then gbGeral.Invalidate;
  if paArmadura <> nil then paArmadura.Invalidate;
  if gbIdentidade <> nil then gbIdentidade.Invalidate;
  if gbCombate <> nil then gbCombate.Invalidate;
  if gbDetalhesItem <> nil then gbDetalhesItem.Invalidate;
  if gbAcoesMedicas <> nil then gbAcoesMedicas.Invalidate;
  if pnlDocsLista <> nil then pnlDocsLista.Invalidate;
  if pnlAnotacoes <> nil then pnlAnotacoes.Invalidate;
  if gbCondicoes <> nil then gbCondicoes.Invalidate;
  if gbHistorico <> nil then gbHistorico.Invalidate;
  if Assigned(FPainelCatalogo) then FPainelCatalogo.Invalidate;
  if Assigned(FPainelArmadura) then FPainelArmadura.AplicarTema(FTemaAtual);
end;

procedure TForm1.AlternarModoArmadura(Ativar: Boolean);
begin
  FModoArmaduraAtivo := Ativar;
  if pnlMaletaArea <> nil then pnlMaletaArea.Visible := not Ativar;
  if pnlDetalhesItem <> nil then pnlDetalhesItem.Visible := not Ativar;
  if Assigned(FPainelArmadura) then
  begin
    FPainelArmadura.Visible := Ativar;
    if Ativar then
    begin
      FPainelArmadura.Configurar(CobaiaPlayer);
      FPainelArmadura.AplicarTema(FTemaAtual);
      FPainelArmadura.AtualizarDados;
      FPainelArmadura.AtualizarLayout;
      FPainelArmadura.BringToFront;
    end;
  end;
  ReposicionarTopoMaleta;
end;

procedure TForm1.BtnAbrirArmadurasClick(Sender: TObject);
begin
  AlternarModoArmadura(True);
end;

procedure TForm1.OnVoltarMaletaClick(Sender: TObject);
begin
  AlternarModoArmadura(False);
  CalcularGeometriaMaleta;
  if pbMaleta <> nil then pbMaleta.Invalidate;
end;

procedure TForm1.OnArmaduraAlterada(Sender: TObject);
begin
  AtualizarHistoricoUI;
  if paArmadura <> nil then paArmadura.Invalidate;
end;

procedure TForm1.paArmaduraClick(Sender: TObject);
begin
  PageControl1.ActivePageIndex := 1;
  AlternarModoArmadura(True);
  if pbTopNav <> nil then pbTopNav.Invalidate;
end;

procedure TForm1.ScrollBoxPericiasPaint(Sender: TObject);
var
  Excl: array[0..5] of TRect;
  Cards: array[0..5] of TPanel;
  i: Integer;
begin
  if ScrollBox1 = nil then Exit;
  ScrollBox1.Canvas.Brush.Color := ColDarkBg;
  ScrollBox1.Canvas.FillRect(ScrollBox1.ClientRect);

  if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
  begin
    Cards[0] := gbCognicao;
    Cards[1] := gbFisico;
    Cards[2] := gbDiligencia;
    Cards[3] := gbInterpessoal;
    Cards[4] := gbBatalha;
    Cards[5] := gbGeral;
    for i := 0 to 5 do
    begin
      if (Cards[i] <> nil) and Cards[i].Visible then
        Excl[i] := Cards[i].BoundsRect
      else
        Excl[i] := Classes.Rect(0, 0, 0, 0);
    end;
    // Poeira sutil restrita ao fundo/vaos entre cards — nunca sobre cards, textos ou inputs
    FAtmosfera.DesenharPoeiraContida(ScrollBox1.Canvas, ScrollBox1.ClientRect,
      ColDarkBg, ColCrimson, 0.70, 0.38, Excl);
  end;
end;

procedure TForm1.PnlEstadoRootPaint(Sender: TObject);
var
  Excl: array of TRect;
  i, Count, sy, W, H: Integer;
  Ctrl: TControl;
begin
  if pnlEstadoRoot = nil then Exit;
  W := pnlEstadoRoot.ClientWidth;
  H := pnlEstadoRoot.ClientHeight;
  pnlEstadoRoot.Canvas.Brush.Color := ColDarkBg;
  pnlEstadoRoot.Canvas.FillRect(pnlEstadoRoot.ClientRect);

  if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
  begin
    // Scanline muito sutil restrita as margens laterais de 11px (fora dos cards)
    pnlEstadoRoot.Canvas.Pen.Color := MixColor(ColDarkBg, ColBorder, 0.34);
    sy := 2 + (FDocLuzPasso mod 3) * 2;
    while sy < H do
    begin
      pnlEstadoRoot.Canvas.MoveTo(1, sy);
      pnlEstadoRoot.Canvas.LineTo(10, sy);
      if W > 12 then
      begin
        pnlEstadoRoot.Canvas.MoveTo(W - 10, sy);
        pnlEstadoRoot.Canvas.LineTo(W - 1, sy);
      end;
      Inc(sy, 6);
    end;

    SetLength(Excl, pnlEstadoRoot.ControlCount);
    Count := 0;
    for i := 0 to pnlEstadoRoot.ControlCount - 1 do
    begin
      Ctrl := pnlEstadoRoot.Controls[i];
      if (Ctrl <> nil) and Ctrl.Visible then
      begin
        Excl[Count] := Ctrl.BoundsRect;
        Inc(Count);
      end;
    end;
    SetLength(Excl, Count);
    // Poeira contida somente nas margens e vaos ao redor dos cards da aba 04 Estado
    FAtmosfera.DesenharPoeiraContida(pnlEstadoRoot.Canvas, pnlEstadoRoot.ClientRect,
      ColDarkBg, ColCrimson, 1.0, 0.42, Excl);
  end;
end;

procedure TForm1.PnlDocsRootPaint(Sender: TObject);
var
  Excl: array of TRect;
  i, Count: Integer;
  Ctrl: TControl;
begin
  if pnlDocsRoot = nil then Exit;
  pnlDocsRoot.Canvas.Brush.Color := ColDarkBg;
  pnlDocsRoot.Canvas.FillRect(pnlDocsRoot.ClientRect);

  if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
  begin
    SetLength(Excl, pnlDocsRoot.ControlCount);
    Count := 0;
    for i := 0 to pnlDocsRoot.ControlCount - 1 do
    begin
      Ctrl := pnlDocsRoot.Controls[i];
      if (Ctrl <> nil) and Ctrl.Visible then
      begin
        Excl[Count] := Ctrl.BoundsRect;
        Inc(Count);
      end;
    end;
    SetLength(Excl, Count);
    // Poeira contida somente nas margens/vaos externos da aba 03 Documentos
    FAtmosfera.DesenharPoeiraContida(pnlDocsRoot.Canvas, pnlDocsRoot.ClientRect,
      ColDarkBg, ColCrimson, 0.55, 0.32, Excl);
  end;
end;

procedure TForm1.FormShowAtm(Sender: TObject);
begin
  // Evita que o Win32 deixe foco inicial ocioso preso no primeiro TSpinEdit/TEdit
  if (ActiveControl <> nil) and (ActiveControl is TCustomEdit) then
    ActiveControl := nil;
  FLastAnimTick := GetTickCount64;
  if FDemoIniciativaMestre and Assigned(FPainelCloud) then
    FPainelCloud.RolarParaIniciativa;
end;

procedure TForm1.ChkMovReduzidoClick(Sender: TObject);
begin
  if FChkMovReduzido = nil then Exit;
  DefinirMovimentoReduzido(FChkMovReduzido.Down);
  if MovimentoReduzidoAtivo then
    FMaletaPulsoNivel := 0
  else
  begin
    // Ao religar, retoma o relogio de animacao imediatamente
    FLastAnimTick := GetTickCount64;
    FUltimaDigitacaoTick := 0;
  end;
  FChkMovReduzido.Invalidate;
  if ScrollBox1 <> nil then ScrollBox1.Invalidate;
  if pnlRolagem <> nil then pnlRolagem.Invalidate;
  if pnlDocViewer <> nil then pnlDocViewer.Invalidate;
  if pnlDocsRoot <> nil then pnlDocsRoot.Invalidate;
  if pnlEstadoRoot <> nil then pnlEstadoRoot.Invalidate;
  if pbMaleta <> nil then pbMaleta.Invalidate;
  if pbRetratoCobaia <> nil then pbRetratoCobaia.Invalidate;
  if Assigned(FPainelCatalogo) then FPainelCatalogo.TickAtmosfera;
  if Assigned(FPainelCloud) then FPainelCloud.TickAtmosfera;
end;

function TForm1.AtmosferaPausadaParaEdicaoOuModal: Boolean;
var
  OutroModal, DigitandoAgora: Boolean;
begin
  // Pausa apenas quando existe outra janela/modal do aplicativo aberta (nao quando ActiveCustomForm = nil)
  OutroModal := (Screen.ActiveCustomForm <> nil) and (Screen.ActiveCustomForm <> Self);
  // Pausa por edicao apenas durante digitacao ativa recente (650 ms), nunca por foco ocioso em TCustomEdit no Win32
  DigitandoAgora := (ActiveControl <> nil) and (ActiveControl is TCustomEdit) and
                    (FUltimaDigitacaoTick > 0) and
                    ((GetTickCount64 - FUltimaDigitacaoTick) < 650);
  Result := OutroModal or DigitandoAgora;
end;

function TForm1.CorPulsoSilhuetaSelecionada(Nivel: Integer): TColor;
begin
  // Mantem a cor aprovada (RealceSilhuetaCor = TokSangue) no nivel 0 e modula dentro
  // da familia Sangue Arterial nos niveis 1 e 2 (3 estados cacheados em O(1), sem recalcular alfa).
  case EnsureRange(Nivel, 0, 2) of
    1: Result := MixColorVis(RealceSilhuetaCor, TokCrimsonBright, 0.55);
    2: Result := MixColorVis(TokCrimsonBright, TokOsso, 0.28);
  else
    Result := RealceSilhuetaCor;
  end;
end;

procedure TForm1.OnCloudCobaiaAtualizada(Sender: TObject);
begin
  AtualizarRetratoCobaiaUI(True);
  SincronizarUIComCobaia;
end;

procedure TForm1.OnCloudConexaoMudou(Sender: TObject);
begin
  if Assigned(FPainelCloud) and Assigned(tmrCloudSync) then
    tmrCloudSync.Enabled := FCloudCliente.ConectadoNaMesa and FPainelCloud.AutoSync;
  if pbTopNav <> nil then
    pbTopNav.Invalidate;
  if Assigned(FPainelCatalogo) then
    FPainelCatalogo.Invalidate;
  AtualizarPermissaoEdicaoAtributos;
  AtualizarBannerTesteSolicitadoUI;
  AtualizarFilaIniciativaUI;
end;

procedure TForm1.OnCloudFluxoMesaAlterado(Sender: TObject);
begin
  AtualizarBannerTesteSolicitadoUI;
  AtualizarFilaIniciativaUI;
end;

function TForm1.ObterUidJogadorAtual: string;
begin
  if (FCloudCliente <> nil) and (Trim(FCloudCliente.Sessao.Uid) <> '') then
    Result := Trim(FCloudCliente.Sessao.Uid)
  else
    Result := 'local-player';
end;

procedure TForm1.AtualizarFilaIniciativaUI;
begin
  if FGerenciadorIniciativa = nil then Exit;
  FFilaIniciativaPublica := FGerenciadorIniciativa.ObterFilaPublicaParaJogador(ObterUidJogadorAtual);
  if FPnlFilaIniciativa <> nil then
  begin
    FPnlFilaIniciativa.Visible := FFilaIniciativaPublica.Ativa and (Length(FFilaIniciativaPublica.Itens) > 0);
    if FPnlFilaIniciativa.Visible and (FPbFilaIniciativa <> nil) then
      FPbFilaIniciativa.Invalidate;
  end;
end;

procedure TForm1.PbFilaIniciativaPaint(Sender: TObject);
var
  W, H, XCur, CardW, i, AvSz: Integer;
  C: TCanvas;
  TS: TTextStyle;
  Item: TItemFilaPublicaIniciativa;
  R, AvR: TRect;
  IniChar, TagTxt: string;
  CardBg, CardBorder: TColor;
begin
  if FPbFilaIniciativa = nil then Exit;
  W := FPbFilaIniciativa.Width;
  H := FPbFilaIniciativa.Height;
  if (W <= 10) or (H <= 10) then Exit;

  C := FPbFilaIniciativa.Canvas;
  C.Brush.Style := bsSolid;
  C.Brush.Color := RGBToColor(16, 17, 20);
  C.FillRect(0, 0, W, H);
  C.Pen.Color := ColBorder;
  C.MoveTo(0, H - 1);
  C.LineTo(W, H - 1);

  if (not FFilaIniciativaPublica.Ativa) or (Length(FFilaIniciativaPublica.Itens) = 0) then Exit;

  TS := C.TextStyle;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;
  TS.Layout := tlCenter;

  // Bloco esquerdo: INICIATIVA + RODADA N
  C.Brush.Color := RGBToColor(24, 18, 20);
  C.FillRect(0, 0, 118, H - 1);
  C.Brush.Color := TokCrimsonBright;
  C.FillRect(0, 0, 4, H - 1);
  C.Pen.Color := ColBorder;
  C.MoveTo(118, 0);
  C.LineTo(118, H - 1);

  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpDisplay);
  C.Font.Height := -11;
  C.Font.Style := [fsBold];
  C.Font.Color := TokOsso;
  TS.Alignment := taLeftJustify;
  C.TextRect(Classes.Rect(12, 4, 114, 22), 12, 4, 'INICIATIVA', TS);

  C.Font.Name := FonteNome(fpDado);
  C.Font.Height := -10;
  C.Font.Style := [fsBold];
  C.Font.Color := ColAmber;
  C.TextRect(Classes.Rect(12, 22, 114, H - 4), 12, 22,
    Format('RODADA %d', [Max(1, FFilaIniciativaPublica.Rodada)]), TS);
  C.Brush.Style := bsSolid;

  // Fila pública horizontal (somente nome/retrato ou ???, turno atual e destaque do próprio jogador)
  XCur := 126;
  CardW := EnsureRange((W - 134 - (Length(FFilaIniciativaPublica.Itens) - 1) * 6) div
    Max(1, Length(FFilaIniciativaPublica.Itens)), 112, 184);
  AvSz := 26;

  for i := 0 to High(FFilaIniciativaPublica.Itens) do
  begin
    if XCur + 70 > W - 6 then Break;
    Item := FFilaIniciativaPublica.Itens[i];
    R := Classes.Rect(XCur, 6, Min(W - 8, XCur + CardW), H - 6);

    if Item.TurnoAtual then
    begin
      CardBg := RGBToColor(36, 20, 22);
      CardBorder := TokCrimsonBright;
    end
    else if Item.EhProprioJogador then
    begin
      CardBg := RGBToColor(24, 26, 30);
      CardBorder := ColAmber;
    end
    else
    begin
      CardBg := ColCard;
      CardBorder := ColBorder;
    end;

    C.Brush.Color := CardBg;
    C.FillRect(R);
    C.Pen.Color := CardBorder;
    C.Rectangle(R);

    // Avatar / emblema (participante oculto nunca mostra retrato real — somente ???)
    AvR := Classes.Rect(R.Left + 5, R.Top + (R.Bottom - R.Top - AvSz) div 2,
      R.Left + 5 + AvSz, R.Top + (R.Bottom - R.Top - AvSz) div 2 + AvSz);
    C.Brush.Color := RGBToColor(12, 13, 16);
    C.FillRect(AvR);
    C.Pen.Color := IfThen(Item.TurnoAtual, TokCrimsonBright, ColBorder);
    C.Rectangle(AvR);

    C.Brush.Style := bsClear;
    if Item.Oculto then
      IniChar := '???'
    else if Trim(Item.NomeExibido) <> '' then
      IniChar := UTF8UpperCase(UTF8Copy(Trim(Item.NomeExibido), 1, 2))
    else
      IniChar := '#';
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := IfThen(Item.Oculto, -8, -10);
    C.Font.Style := [fsBold];
    C.Font.Color := IfThen(Item.Oculto, ColTxtDim, TokOsso);
    TS.Alignment := taCenter;
    C.TextRect(AvR, AvR.Left, AvR.Top, IniChar, TS);

    // Nome exibido (ou ??? se oculto)
    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -10;
    if Item.TurnoAtual or Item.EhProprioJogador then C.Font.Style := [fsBold] else C.Font.Style := [];
    C.Font.Color := IfThen(Item.Oculto, ColTxtMuted, TokOsso);
    TS.Alignment := taLeftJustify;
    C.TextRect(Classes.Rect(AvR.Right + 6, R.Top + 2, R.Right - 4, R.Top + 18),
      AvR.Right + 6, R.Top + 2, Item.NomeExibido, TS);

    // Sub-rótulo exclusivamente de turno / próprio jogador (ZERO dados mecânicos)
    TagTxt := '';
    if Item.TurnoAtual and Item.EhProprioJogador then
      TagTxt := 'SUA VEZ'
    else if Item.TurnoAtual then
      TagTxt := 'VEZ ATUAL'
    else if Item.EhProprioJogador then
      TagTxt := 'VOCÊ'
    else if Item.Oculto then
      TagTxt := 'OCULTO'
    else
      TagTxt := Format('#%d NA ORDEM', [i + 1]);

    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -8;
    C.Font.Style := [fsBold];
    if Item.TurnoAtual then
      C.Font.Color := TokCrimsonBright
    else if Item.EhProprioJogador then
      C.Font.Color := ColAmber
    else
      C.Font.Color := ColTxtDim;
    C.TextRect(Classes.Rect(AvR.Right + 6, R.Top + 18, R.Right - 4, R.Bottom - 2),
      AvR.Right + 6, R.Top + 18, TagTxt, TS);
    C.Brush.Style := bsSolid;

    Inc(XCur, CardW + 6);
  end;
end;

procedure TForm1.ReposicionarBannerTesteSolicitado;
var
  W, BtnR: Integer;
begin
  if (FPnlTesteSolicitado = nil) or (not FPnlTesteSolicitado.Visible) then Exit;
  W := FPnlTesteSolicitado.ClientWidth;
  if FTemPedidoAtivo then
  begin
    if FBtnDispensarResTeste <> nil then FBtnDispensarResTeste.Visible := False;
    if FBtnRolarSolicitado <> nil then
    begin
      FBtnRolarSolicitado.Visible := True;
      FBtnRolarSolicitado.Anchors := [akTop, akRight];
      FBtnRolarSolicitado.SetBounds(Max(180, W - 124), 9, 110, 28);
    end;
    if FBtnIrPericiaSolicitada <> nil then
    begin
      FBtnIrPericiaSolicitada.Visible := True;
      FBtnIrPericiaSolicitada.Anchors := [akTop, akRight];
      FBtnIrPericiaSolicitada.SetBounds(Max(60, W - 246), 9, 114, 28);
    end;
  end
  else if FMostrarUltimoRes then
  begin
    if FBtnRolarSolicitado <> nil then FBtnRolarSolicitado.Visible := False;
    if FBtnIrPericiaSolicitada <> nil then FBtnIrPericiaSolicitada.Visible := False;
    if FBtnDispensarResTeste <> nil then
    begin
      BtnR := Max(40, W - 38);
      FBtnDispensarResTeste.Visible := True;
      FBtnDispensarResTeste.Anchors := [akTop, akRight];
      FBtnDispensarResTeste.SetBounds(BtnR, 10, 26, 26);
    end;
  end;
  if FPbTesteSolicitado <> nil then
    FPbTesteSolicitado.Invalidate;
end;

procedure TForm1.AtualizarBannerTesteSolicitadoUI;
var
  Uid: string;
  TemRes, Mostrar: Boolean;
  ResView: TSolicitacaoTesteJogadorView;
begin
  if FGerenciadorTestes = nil then Exit;
  Uid := ObterUidJogadorAtual;
  FTemPedidoAtivo := FGerenciadorTestes.ObterPedidoAtivoJogador(Uid, FPedidoAtivoView);
  TemRes := FGerenciadorTestes.ObterUltimoResultadoJogador(Uid, ResView);

  if TemRes then
  begin
    // Se uma consequencia nova foi publicada pelo Mestre, reexibe mesmo se o resultado anterior havia sido dispensado
    if (Trim(ResView.ConsequenciaPublicada) <> '') and
       ((not SameText(FUltimoResView.Id, ResView.Id)) or
        (FUltimoResView.ConsequenciaPublicada <> ResView.ConsequenciaPublicada)) then
      FUltimoResDispensadoId := '';
    FUltimoResView := ResView;
  end;

  FMostrarUltimoRes := (not FTemPedidoAtivo) and TemRes and (not SameText(ResView.Id, FUltimoResDispensadoId));
  Mostrar := FTemPedidoAtivo or FMostrarUltimoRes;

  if FPnlTesteSolicitado <> nil then
  begin
    if Mostrar then
    begin
      if FTemPedidoAtivo and (FPedidoAtivoView.ContextoVisivel and (Trim(FPedidoAtivoView.ContextoPublico) <> '')) then
        FPnlTesteSolicitado.Height := 52
      else if FMostrarUltimoRes and (Trim(FUltimoResView.ConsequenciaPublicada) <> '') then
        FPnlTesteSolicitado.Height := 52
      else
        FPnlTesteSolicitado.Height := 46;
      FPnlTesteSolicitado.Visible := True;
      ReposicionarBannerTesteSolicitado;
    end
    else
      FPnlTesteSolicitado.Visible := False;
  end;

  if pbTopNav <> nil then pbTopNav.Invalidate;
  if gbCognicao <> nil then gbCognicao.Invalidate;
  if gbFisico <> nil then gbFisico.Invalidate;
  if gbDiligencia <> nil then gbDiligencia.Invalidate;
  if gbInterpessoal <> nil then gbInterpessoal.Invalidate;
  if gbBatalha <> nil then gbBatalha.Invalidate;
  if gbGeral <> nil then gbGeral.Invalidate;
end;

procedure TForm1.PbTesteSolicitadoPaint(Sender: TObject);
var
  W, H, RightPad: Integer;
  C: TCanvas;
  TS: TTextStyle;
  Tit, Sub, ModTxt, OrigTxt: string;
  AccentCol: TColor;
begin
  if FPbTesteSolicitado = nil then Exit;
  W := FPbTesteSolicitado.Width;
  H := FPbTesteSolicitado.Height;
  if (W <= 10) or (H <= 10) then Exit;

  C := FPbTesteSolicitado.Canvas;
  if FTemPedidoAtivo then
    AccentCol := TokCrimsonBright
  else
    AccentCol := ColAmber;

  C.Brush.Style := bsSolid;
  C.Brush.Color := RGBToColor(19, 17, 19);
  C.FillRect(0, 0, W, H);
  C.Brush.Color := AccentCol;
  C.FillRect(0, 0, 4, H);
  C.Pen.Color := MixColor(ColBorder, AccentCol, 0.65);
  C.MoveTo(0, H - 1);
  C.LineTo(W, H - 1);

  TS := C.TextStyle;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;
  TS.Layout := tlCenter;
  TS.Alignment := taLeftJustify;

  C.Brush.Style := bsClear;
  if FTemPedidoAtivo then
  begin
    RightPad := 256;
    if FPedidoAtivoView.Origem = osIniciativa then
      OrigTxt := 'INICIATIVA — '
    else
      OrigTxt := '';
    Tit := 'TESTE SOLICITADO  •  ' + OrigTxt + UTF8UpperCase(FPedidoAtivoView.Pericia);
    if FPedidoAtivoView.ModificadorVisivel and (FPedidoAtivoView.ModificadorPublico <> 0) then
    begin
      if FPedidoAtivoView.ModificadorPublico > 0 then
        ModTxt := Format('+%d dado', [FPedidoAtivoView.ModificadorPublico])
      else
        ModTxt := Format('%d dado(s)', [FPedidoAtivoView.ModificadorPublico]);
      Tit := Tit + '  [' + ModTxt + ']';
    end;
    if FPedidoAtivoView.FilaAguardando > 0 then
      Tit := Tit + Format('  (+%d na fila)', [FPedidoAtivoView.FilaAguardando]);

    if FPedidoAtivoView.ContextoVisivel and (Trim(FPedidoAtivoView.ContextoPublico) <> '') then
      Sub := FPedidoAtivoView.ContextoPublico
    else
      Sub := 'Clique aqui para ir à perícia ou use "Rolar Teste" quando estiver pronto.';

    C.Font.Name := FonteNome(fpDisplay);
    C.Font.Height := -12;
    C.Font.Style := [fsBold];
    C.Font.Color := TokOsso;
    C.TextRect(Classes.Rect(14, 4, Max(20, W - RightPad), 24), 14, 4, Tit, TS);

    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -10;
    C.Font.Style := [];
    C.Font.Color := ColTxtMuted;
    C.TextRect(Classes.Rect(14, 24, Max(20, W - RightPad), H - 4), 14, 24, Sub, TS);
  end
  else if FMostrarUltimoRes then
  begin
    RightPad := 46;
    Tit := 'SEU RESULTADO  •  ' + FUltimoResView.ResumoJogador;
    if Trim(FUltimoResView.ConsequenciaPublicada) <> '' then
      Sub := 'Consequência (Mestre): ' + FUltimoResView.ConsequenciaPublicada
    else
      Sub := 'Resultado enviado ao Mestre.';

    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -11;
    C.Font.Style := [fsBold];
    C.Font.Color := TokOsso;
    C.TextRect(Classes.Rect(14, 4, Max(20, W - RightPad), 24), 14, 4, Tit, TS);

    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -10;
    if Trim(FUltimoResView.ConsequenciaPublicada) <> '' then
    begin
      C.Font.Style := [fsBold];
      C.Font.Color := ColGreen;
    end
    else
    begin
      C.Font.Style := [];
      C.Font.Color := ColTxtDim;
    end;
    C.TextRect(Classes.Rect(14, 24, Max(20, W - RightPad), H - 4), 14, 24, Sub, TS);
  end;
  C.Brush.Style := bsSolid;
end;

procedure TForm1.PbTesteSolicitadoClick(Sender: TObject);
begin
  if FTemPedidoAtivo then
    BtnIrPericiaSolicitadaClick(Sender);
end;

procedure TForm1.BtnIrPericiaSolicitadaClick(Sender: TObject);
begin
  if (PageControl1 = nil) or (not FTemPedidoAtivo) then Exit;
  if PageControl1.ActivePageIndex <> 0 then
  begin
    PageControl1.ActivePageIndex := 0;
    OrganizarLayoutPericias;
  end;
  if pbTopNav <> nil then pbTopNav.Invalidate;
  if ScrollBox1 <> nil then ScrollBox1.Invalidate;
end;

function TForm1.ResolverPedidoAtivoJogador(const NomePericiaOpcional: string): Boolean;
var
  Uid, MsgErr, ResTxt: string;
  EhAttr, MovMod: Boolean;
  ValorAlvo: Integer;
  RegMestre: TRolagemRegistro;
  EntLog: TEntradaLogMestre;
  ViewJog: TSolicitacaoTesteJogadorView;
begin
  Result := False;
  if (FGerenciadorTestes = nil) or (CobaiaPlayer = nil) or (not FTemPedidoAtivo) then Exit;
  if (Trim(NomePericiaOpcional) <> '') and
     (not SameText(Trim(NomePericiaOpcional), Trim(FPedidoAtivoView.Pericia))) then
    Exit;

  Uid := ObterUidJogadorAtual;
  ValorAlvo := ObterValorPericiaOuAtributoCobaia(CobaiaPlayer, FPedidoAtivoView.Pericia, EhAttr);
  if not FGerenciadorTestes.ResolverPedidoJogador(FPedidoAtivoView.Id, Uid, CobaiaPlayer, ValorAlvo,
    RegMestre, EntLog, ViewJog) then
    Exit;

  FTemRolagem := True;
  FUltimaRolagemTipo := RegMestre.Resultado;
  lbResultadoRolagem.Caption := ViewJog.ResumoJogador;
  case RegMestre.Resultado of
    rtExtremo: lbResultadoRolagem.Font.Color := ColCyan;
    rtBom: lbResultadoRolagem.Font.Color := ColGreen;
    rtNormal: lbResultadoRolagem.Font.Color := ColTxtPrimary;
    rtFracasso: lbResultadoRolagem.Font.Color := ColCrimson;
  end;
  if pnlRolagem <> nil then pnlRolagem.Invalidate;
  AtualizarHistoricoUI;

  // Se o pedido veio da iniciativa, alimenta o motor com MOV efetivo e Destreza atuais
  if (FPedidoAtivoView.Origem = osIniciativa) and Assigned(FGerenciadorIniciativa) then
    FGerenciadorIniciativa.RegistrarResultadoSolicitacao(
      FPedidoAtivoView.Id, RegMestre,
      CobaiaPlayer.MovimentoEfetivo(MovMod), CobaiaPlayer.Fis.Destreza);

  if Assigned(FCloudCliente) and FCloudCliente.ConectadoNaMesa then
  begin
    case RegMestre.Resultado of
      rtExtremo: ResTxt := 'Extremo';
      rtBom: ResTxt := 'Bom';
      rtNormal: ResTxt := 'Normal';
    else
      ResTxt := 'Fracasso';
    end;
    FCloudCliente.PublicarRolagem(FCloudCliente.MesaAtualId, CobaiaPlayer, RegMestre, MsgErr,
      FPedidoAtivoView.Id, '', FPedidoAtivoView.Origem);
    FCloudCliente.ResolverSolicitacaoTesteNuvem(FCloudCliente.MesaAtualId, FPedidoAtivoView.Id,
      EntLog.Id, ResTxt, ViewJog.ResumoJogador, ValorAlvo, RegMestre.DadoEscolhido, MsgErr);
  end;

  if Assigned(FPainelCloud) then
  begin
    FPainelCloud.AtualizarFluxoTestesUI;
    FPainelCloud.AtualizarFluxoIniciativaUI;
  end;
  AtualizarBannerTesteSolicitadoUI;
  AtualizarFilaIniciativaUI;
  Result := True;
end;

procedure TForm1.BtnRolarSolicitadoClick(Sender: TObject);
begin
  ResolverPedidoAtivoJogador('');
end;

procedure TForm1.BtnDispensarResTesteClick(Sender: TObject);
begin
  if FMostrarUltimoRes then
  begin
    FUltimoResDispensadoId := FUltimoResView.Id;
    AtualizarBannerTesteSolicitadoUI;
  end;
end;

procedure TForm1.tmrCloudSyncTimer(Sender: TObject);
var
  Atualizou: Boolean;
  MsgErroCloud: string;
  Solicitacoes: TSolicitacaoMestreArray;
  FilaPub: TFilaPublicaIniciativa;
  i: Integer;
begin
  if (FCloudCliente = nil) or (not FCloudCliente.ConectadoNaMesa) then Exit;
  if (FPainelCloud <> nil) and (not FPainelCloud.AutoSync) then Exit;

  if CobaiaPlayer <> nil then
  begin
    Atualizou := False;
    if FCloudCliente.BuscarAtualizacaoPortrait(FCloudCliente.MesaAtualId,
      FCloudCliente.Sessao.Uid, CobaiaPlayer,
      IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'cache_retratos',
      Atualizou, MsgErroCloud) and Atualizou then
    begin
      AtualizarRetratoCobaiaUI(True);
      if pbTopNav <> nil then
        pbTopNav.Invalidate;
    end;
  end;

  // Atualiza pedidos de teste e consequencias publicadas em qualquer aba (sem bloquear a tela)
  if (FGerenciadorTestes <> nil) and
     FCloudCliente.ListarSolicitacoesTesteNuvem(FCloudCliente.MesaAtualId, Solicitacoes, MsgErroCloud) then
  begin
    for i := 0 to High(Solicitacoes) do
      FGerenciadorTestes.UpsertSolicitacaoRemota(Solicitacoes[i]);
    AtualizarBannerTesteSolicitadoUI;
  end;

  // Atualiza fila publica de iniciativa para o jogador em qualquer aba (zero spoiler/desempate)
  if (FGerenciadorIniciativa <> nil) and (not FCloudCliente.EhMestre) and
     FCloudCliente.ObterIniciativaPublicaNuvem(FCloudCliente.MesaAtualId,
       FCloudCliente.Sessao.Uid, FilaPub, MsgErroCloud) then
  begin
    FGerenciadorIniciativa.AplicarFilaPublicaRemota(FilaPub);
    AtualizarFilaIniciativaUI;
  end;

  if (PageControl1.ActivePageIndex = 5) and Assigned(FPainelCloud) then
    FPainelCloud.ExecutarSincronizacaoCompleta(True);
end;

procedure TForm1.InicializarCloudOVS;
begin
  if FCloudCliente = nil then
  begin
    FCloudCliente := TCloudClienteOVS.Create;
    FCloudCliente.CarregarConfiguracao('');
    FCloudCliente.CarregarSessaoLocal;
  end;

  if (FtsCloud = nil) and Assigned(PageControl1) then
  begin
    FtsCloud := TTabSheet.Create(PageControl1);
    FtsCloud.PageControl := PageControl1;
    FtsCloud.Caption := 'Cloud';
    FtsCloud.Color := ColDarkBg;
  end;

  if (FPainelCloud = nil) and Assigned(FtsCloud) then
  begin
    FPainelCloud := TPanelCloudOVS.Create(FtsCloud);
    FPainelCloud.Parent := FtsCloud;
    FPainelCloud.Align := alClient;
    FPainelCloud.Configurar(FCloudCliente, CobaiaPlayer, FCatalogoMesa);
    FPainelCloud.DefinirGerenciadorTestes(FGerenciadorTestes);
    FPainelCloud.DefinirGerenciadorIniciativa(FGerenciadorIniciativa);
    FPainelCloud.DefinirAtmosfera(FAtmosfera);
    FPainelCloud.OnCobaiaAtualizada := @OnCloudCobaiaAtualizada;
    FPainelCloud.OnConexaoMudou := @OnCloudConexaoMudou;
    FPainelCloud.OnFluxoMesaAlterado := @OnCloudFluxoMesaAlterado;
    FPainelCloud.AplicarTema(FTemaAtual);
  end;

  if tmrCloudSync = nil then
  begin
    tmrCloudSync := TTimer.Create(Self);
    tmrCloudSync.Interval := 5000;
    tmrCloudSync.OnTimer := @tmrCloudSyncTimer;
    tmrCloudSync.Enabled := False;
  end;
end;

procedure TForm1.AtualizarBarras;
begin
  if CobaiaPlayer = nil then Exit;
  pbVida.Invalidate;
  pbSanidade.Invalidate;
  pbTopNav.Invalidate;
  pbVital.Invalidate;
  if pbRetratoCobaia <> nil then
    pbRetratoCobaia.Invalidate;
end;

procedure TForm1.seVidaAtualChange(Sender: TObject);
begin
  if (CobaiaPlayer = nil) or FSincronizandoUI then Exit;

  CobaiaPlayer.VidaAtual := seVidaAtual.Value;

  AtualizarBarras;
end;

procedure TForm1.seVidaMaxChange(Sender: TObject);
begin
  if (CobaiaPlayer = nil) or FSincronizandoUI then Exit;
  CobaiaPlayer.VidaMax := seVidaMax.Value;
  AtualizarBarras;
end;

procedure TForm1.seSanAtualChange(Sender: TObject);
begin
  if (CobaiaPlayer = nil) or FSincronizandoUI then Exit;
  CobaiaPlayer.SanidadeAtual := seSanAtual.Value;
  AtualizarBarras;
end;

procedure TForm1.seSanMaxChange(Sender: TObject);
begin
  if (CobaiaPlayer = nil) or FSincronizandoUI then Exit;
  CobaiaPlayer.SanidadeMax := seSanMax.Value;
  AtualizarBarras;
end;

procedure TForm1.seResCONChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Armadura.CON := seResCON.Value;
    if Assigned(FPainelArmadura) and FPainelArmadura.Visible then FPainelArmadura.AtualizarDados;
  end;
end;

procedure TForm1.seResPERChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Armadura.PER := seResPER.Value;
    if Assigned(FPainelArmadura) and FPainelArmadura.Visible then FPainelArmadura.AtualizarDados;
  end;
end;

procedure TForm1.seResCORChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Armadura.COR := seResCOR.Value;
    if Assigned(FPainelArmadura) and FPainelArmadura.Visible then FPainelArmadura.AtualizarDados;
  end;
end;

procedure TForm1.seResFISChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Armadura.FIS := seResFIS.Value;
    if Assigned(FPainelArmadura) and FPainelArmadura.Visible then FPainelArmadura.AtualizarDados;
  end;
end;

procedure TForm1.seResCRBChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Armadura.CRB := seResCRB.Value;
    if Assigned(FPainelArmadura) and FPainelArmadura.Visible then FPainelArmadura.AtualizarDados;
  end;
end;


procedure TForm1.AtualizarTituloJanela;
begin
  if CobaiaPlayer <> nil then
    Caption := 'EFÚGIO // OVS — ' + CobaiaPlayer.Nome
  else
    Caption := 'EFÚGIO // OVS';
end;

procedure TForm1.AtualizarHistoricoUI;
begin
  if CobaiaPlayer = nil then Exit;
  mmHistorico.Lines.Assign(CobaiaPlayer.Historico);
  if mmHistorico.Lines.Count > 0 then
    mmHistorico.SelStart := Length(mmHistorico.Text);
end;

procedure TForm1.AtualizarCondicoesUI;
begin
  if CobaiaPlayer = nil then Exit;
  FSincronizandoUI := True;
  try
    chkIncauto.Down := CobaiaPlayer.TemCondicao(condIncauto); chkIncauto.Invalidate;
    chkAflito.Down := CobaiaPlayer.TemCondicao(condAflito); chkAflito.Invalidate;
    chkEnlouquecendo.Down := CobaiaPlayer.TemCondicao(condEnlouquecendo); chkEnlouquecendo.Invalidate;
    chkEnlouquecido.Down := CobaiaPlayer.TemCondicao(condEnlouquecido); chkEnlouquecido.Invalidate;
    chkMorrendo.Down := CobaiaPlayer.TemCondicao(condMorrendo); chkMorrendo.Invalidate;
    chkMorto.Down := CobaiaPlayer.TemCondicao(condMorto); chkMorto.Invalidate;
    chkAgarrado.Down := CobaiaPlayer.TemCondicao(condAgarrado); chkAgarrado.Invalidate;
    chkSufocado.Down := CobaiaPlayer.TemCondicao(condSufocado); chkSufocado.Invalidate;
    chkDerrubado.Down := CobaiaPlayer.TemCondicao(condDerrubado); chkDerrubado.Invalidate;
    chkSangrando.Down := CobaiaPlayer.TemCondicao(condSangrando); chkSangrando.Invalidate;
    seEnlouquecendoSessao.Value := CobaiaPlayer.ContadorEnlouquecendoSessao;
    edAflicoes.Text := CobaiaPlayer.Aflicoes;
  finally
    FSincronizandoUI := False;
  end;
  AtualizarFaixaCondicoesUI;
  pbTopNav.Invalidate;
  pbVital.Invalidate;
  if pbRetratoCobaia <> nil then
    pbRetratoCobaia.Invalidate;
end;

function TForm1.ObterSpinEditPorLabel(Lbl: TLabel): TSpinEdit;
begin
  Result := nil;
  if Lbl = laInteligencia then Result := seInteligencia
  else if Lbl = laPoder then Result := sePoder
  else if Lbl = laPsicologia then Result := sePsicologia
  else if Lbl = laMedicina then Result := seMedicina
  else if Lbl = laPrimeirosSocorros then Result := sePrimeirosSocorros
  else if Lbl = laTesteCognicao then Result := seTesteCognicao
  else if Lbl = laAcrobacia then Result := seAcrobacia
  else if Lbl = laArremesso then Result := seArremesso
  else if Lbl = laAtletismo then Result := seAtletismo
  else if Lbl = laConstituicao then Result := seConstituicao
  else if Lbl = laDestreza then Result := seDestreza
  else if Lbl = laForca then Result := seForca
  else if Lbl = laTesteFisico then Result := seTesteFisico
  else if Lbl = laAvalicao then Result := seAvaliacao
  else if Lbl = laEscutar then Result := seEscutar
  else if Lbl = laEncontrar then Result := seEncontrar
  else if Lbl = laFurtividade then Result := seFurtividade
  else if Lbl = laAvaliarAlvo then Result := seAvaliarAlvo
  else if Lbl = laTesteDiligencia then Result := seTesteDiligencia
  else if Lbl = laAparencia then Result := seAparencia
  else if Lbl = laIntimidar then Result := seIntimidar
  else if Lbl = laLabia then Result := seLabia
  else if Lbl = lbTesteInterpessoal then Result := seTesteInterpessoal
  else if Lbl = laAtirarLeves then Result := seAtirarLeves
  else if Lbl = laAtirarPesadas then Result := seAtirarPesadas
  else if Lbl = laBloqueio then Result := seBloqueio
  else if Lbl = laEsquiva then Result := seEsquiva
  else if Lbl = laLuta then Result := seLuta
  else if Lbl = laModoRajada then Result := seModoRajada
  else if Lbl = laTesteBatalha then Result := seTesteBatalha
  else if Lbl = laCuriosidades then Result := seCuriosidades
  else if Lbl = laMecanica then Result := seMecanica
  else if Lbl = laSobrevivencia then Result := seSobrevivencia
  else if Lbl = laSorte then Result := seSorte
  else if Lbl = laLinguagem then Result := seLinguagem
  else if Lbl = laTesteGeral then Result := seTesteGeral;
end;

procedure TForm1.SkillLabelMouseEnter(Sender: TObject);
begin
  if Sender is TLabel then
  begin
    FHoverSkillLbl := TLabel(Sender);
    FHoverSkillLbl.Font.Color := ColAmber;
    FHoverSkillLbl.Font.Style := FHoverSkillLbl.Font.Style + [fsUnderline];
    if FHoverSkillLbl.Parent <> nil then
      FHoverSkillLbl.Parent.Invalidate;
  end;
end;

procedure TForm1.SkillLabelMouseLeave(Sender: TObject);
var
  Lbl: TLabel;
begin
  if Sender is TLabel then
  begin
    Lbl := TLabel(Sender);
    if FHoverSkillLbl = Lbl then
      FHoverSkillLbl := nil;
    Lbl.Font.Style := Lbl.Font.Style - [fsUnderline];
    if (Lbl = laTesteCognicao) or (Lbl = laTesteFisico) or (Lbl = laTesteDiligencia) or
       (Lbl = lbTesteInterpessoal) or (Lbl = laTesteBatalha) or (Lbl = laTesteGeral) then
      Lbl.Font.Color := ColCrimsonText
    else
      Lbl.Font.Color := ColTxtPrimary;
    if Lbl.Parent <> nil then
      Lbl.Parent.Invalidate;
  end;
end;

procedure TForm1.ConfigurarCliquesPericias;
var
  Labels: array[0..35] of TLabel;
  i: Integer;
begin
  Labels[0] := laInteligencia; Labels[1] := laPoder; Labels[2] := laPsicologia;
  Labels[3] := laMedicina; Labels[4] := laPrimeirosSocorros; Labels[5] := laTesteCognicao;
  Labels[6] := laAcrobacia; Labels[7] := laArremesso; Labels[8] := laAtletismo;
  Labels[9] := laConstituicao; Labels[10] := laDestreza; Labels[11] := laForca;
  Labels[12] := laTesteFisico; Labels[13] := laAvalicao; Labels[14] := laEscutar;
  Labels[15] := laEncontrar; Labels[16] := laFurtividade; Labels[17] := laAvaliarAlvo;
  Labels[18] := laTesteDiligencia; Labels[19] := laAparencia; Labels[20] := laIntimidar;
  Labels[21] := laLabia; Labels[22] := lbTesteInterpessoal; Labels[23] := laAtirarLeves;
  Labels[24] := laAtirarPesadas; Labels[25] := laBloqueio; Labels[26] := laEsquiva;
  Labels[27] := laLuta; Labels[28] := laModoRajada; Labels[29] := laTesteBatalha;
  Labels[30] := laCuriosidades; Labels[31] := laMecanica; Labels[32] := laSobrevivencia;
  Labels[33] := laSorte; Labels[34] := laLinguagem; Labels[35] := laTesteGeral;

  for i := 0 to High(Labels) do
  begin
    if Labels[i] <> nil then
    begin
      Labels[i].Cursor := crHandPoint;
      Labels[i].OnClick := @laPericiaClick;
      Labels[i].OnMouseEnter := @SkillLabelMouseEnter;
      Labels[i].OnMouseLeave := @SkillLabelMouseLeave;
    end;
  end;
end;

procedure TForm1.OnCatalogoFichaInstanciada(NovaCobaia: TCobaia);
var
  MsgErroCloud: string;
  Tpl: TPersonagemTemplate;
  Cat: TCategoriaCatalogo;
begin
  if NovaCobaia = nil then Exit;
  ItemSelecionado := nil;
  ItemSegurado := nil;
  ItemAlvoMenu := nil;
  FreeAndNil(CobaiaPlayer);
  CobaiaPlayer := NovaCobaia;

  if (not FModoDevAtivo) and Assigned(FCloudCliente) and FCloudCliente.ConectadoNaMesa then
  begin
    Cat := catNormal;
    if Assigned(FCatalogoMesa) then
    begin
      Tpl := FCatalogoMesa.BuscarTemplate(CobaiaPlayer.PersonagemId);
      if Tpl <> nil then
        Cat := Tpl.Categoria;
    end;
    FCloudCliente.ConfirmarEscolhaNuvem(FCloudCliente.MesaAtualId,
      CobaiaPlayer.PersonagemId, CobaiaPlayer.Jogador,
      Cat, CobaiaPlayer.Nome, CobaiaPlayer.CaminhoEscolhido,
      CobaiaPlayer.FobiaEscolhida, MsgErroCloud);
    if Assigned(FPainelCatalogo) then
      FPainelCatalogo.Invalidate;
  end;

  AtualizarRetratoCobaiaUI(True);
  SincronizarUIComCobaia;
  AtualizarDetalhesItemUI;
  OrganizarLayoutPericias;
  CalcularGeometriaMaleta;
  PageControl1.ActivePageIndex := 0;
  pbTopNav.Invalidate;
end;

procedure TForm1.SincronizarUIComCobaia;
var
  i: Integer;
  Doc: TDocumento;
begin
  if CobaiaPlayer = nil then Exit;
  FSincronizandoUI := True;
  try
    AtualizarTituloJanela;

    edNome.Text := CobaiaPlayer.Nome;
    edJogador.Text := CobaiaPlayer.Jogador;
    cbTendencia.Text := CobaiaPlayer.Tendencia;
    edPotencial.Text := CobaiaPlayer.Potencial;
    seCorpo.Value := CobaiaPlayer.Corpo;
    seMovimento.Value := CobaiaPlayer.Movimento;

    if not CobaiaPlayer.UsaSanidade then
    begin
      seSanMax.MinValue := 0;
      seSanAtual.MinValue := 0;
    end
    else
    begin
      seSanMax.MinValue := 1;
      seSanAtual.MinValue := 0;
    end;
    seSanMax.Enabled := CobaiaPlayer.UsaSanidade;
    seSanAtual.Enabled := CobaiaPlayer.UsaSanidade;

    seVidaMax.Value := CobaiaPlayer.VidaMax;
    seVidaAtual.Value := CobaiaPlayer.VidaAtual;
    seSanMax.Value := CobaiaPlayer.SanidadeMax;
    seSanAtual.Value := CobaiaPlayer.SanidadeAtual;
    if Assigned(FPainelCatalogo) then
    begin
      if Trim(CobaiaPlayer.Jogador) <> '' then
        FPainelCatalogo.DefinirNomeJogadorPadrao(CobaiaPlayer.Jogador);
      FPainelCatalogo.DefinirPersonagemAssumido(CobaiaPlayer.PersonagemId);
    end;
    AtualizarRetratoCobaiaUI;
    AtualizarBarras;
    gbIdentidade.Invalidate;

    seResCON.Value := CobaiaPlayer.Armadura.CON;
    seResPER.Value := CobaiaPlayer.Armadura.PER;
    seResCOR.Value := CobaiaPlayer.Armadura.COR;
    seResFIS.Value := CobaiaPlayer.Armadura.FIS;
    seResCRB.Value := CobaiaPlayer.Armadura.CRB;

    seInteligencia.Value := CobaiaPlayer.Cog.Inteligencia;
    sePoder.Value := CobaiaPlayer.Cog.Poder;
    sePsicologia.Value := CobaiaPlayer.Cog.Psicologia;
    seMedicina.Value := CobaiaPlayer.Cog.Medicina;
    sePrimeirosSocorros.Value := CobaiaPlayer.Cog.PrimeirosSocorros;
    seTesteCognicao.Value := CobaiaPlayer.Cog.TesteCognicao;

    seAcrobacia.Value := CobaiaPlayer.Fis.Acrobacia;
    seArremesso.Value := CobaiaPlayer.Fis.Arremesso;
    seAtletismo.Value := CobaiaPlayer.Fis.Atletismo;
    seConstituicao.Value := CobaiaPlayer.Fis.Constituicao;
    seDestreza.Value := CobaiaPlayer.Fis.Destreza;
    seForca.Value := CobaiaPlayer.Fis.Forca;
    seTesteFisico.Value := CobaiaPlayer.Fis.TesteFisico;

    seAvaliacao.Value := CobaiaPlayer.Dil.Avaliacao;
    seEscutar.Value := CobaiaPlayer.Dil.Escutar;
    seEncontrar.Value := CobaiaPlayer.Dil.Encontrar;
    seFurtividade.Value := CobaiaPlayer.Dil.Furtividade;
    seAvaliarAlvo.Value := CobaiaPlayer.Dil.AvaliarAlvo;
    seTesteDiligencia.Value := CobaiaPlayer.Dil.TesteDiligencia;

    seAparencia.Value := CobaiaPlayer.Int.Aparencia;
    seIntimidar.Value := CobaiaPlayer.Int.Intimidar;
    seLabia.Value := CobaiaPlayer.Int.Labia;
    seTesteInterpessoal.Value := CobaiaPlayer.Int.TesteInterpessoal;

    seAtirarLeves.Value := CobaiaPlayer.Bat.AtirarLeves;
    seAtirarPesadas.Value := CobaiaPlayer.Bat.AtirarPesadas;
    seBloqueio.Value := CobaiaPlayer.Bat.Bloqueio;
    seEsquiva.Value := CobaiaPlayer.Bat.Esquiva;
    seLuta.Value := CobaiaPlayer.Bat.Luta;
    seModoRajada.Value := CobaiaPlayer.Bat.ModoRajada;
    seTesteBatalha.Value := CobaiaPlayer.Bat.TesteBatalha;

    seCuriosidades.Value := CobaiaPlayer.Ger.Curiosidades;
    seMecanica.Value := CobaiaPlayer.Ger.Mecanica;
    seSobrevivencia.Value := CobaiaPlayer.Ger.Sobrevivencia;
    seSorte.Value := CobaiaPlayer.Ger.Sorte;
    seLinguagem.Value := CobaiaPlayer.Ger.Linguagem;
    seTesteGeral.Value := CobaiaPlayer.Ger.TesteGeral;

    AtualizarListaDocumentosUI;

    mmAnotacoes.Text := CobaiaPlayer.Anotacoes;
    mmDiario.Text := CobaiaPlayer.Diario;
    ItemSelecionado := nil;

    AtualizarHistoricoUI;
    pbMaleta.Invalidate;
  finally
    FSincronizandoUI := False;
  end;

  AtualizarCondicoesUI;
  AtualizarDetalhesItemUI;

  // Garante atualização dos labels Bom/Extremo mesmo quando SpinEdit mantém o mesmo valor
  seInteligenciaChange(nil); sePoderChange(nil); sePsicologiaChange(nil);
  seMedicinaChange(nil); sePrimeirosSocorrosChange(nil); seTesteCognicaoChange(nil);
  seAcrobaciaChange(nil); seArremessoChange(nil); seAtletismoChange(nil);
  seConstituicaoChange(nil); seDestrezaChange(nil); seForcaChange(nil); seTesteFisicoChange(nil);
  seAvaliacaoChange(nil); seEscutarChange(nil); seEncontrarChange(nil);
  seFurtividadeChange(nil); seAvaliarAlvoChange(nil); seTesteDiligenciaChange(nil);
  seAparenciaChange(nil); seIntimidarChange(nil); seLabiaChange(nil); seTesteInterpessoalChange(nil);
  seAtirarLevesChange(nil); seAtirarPesadasChange(nil); seBloqueioChange(nil);
  seEsquivaChange(nil); seLutaChange(nil); seModoRajadaChange(nil); seTesteBatalhaChange(nil);
  seCuriosidadesChange(nil); seMecanicaChange(nil); seSobrevivenciaChange(nil);
  seSorteChange(nil); seLinguagemChange(nil); seTesteGeralChange(nil);

  AplicarTemaPersonagemAtual;
  if Assigned(FPainelCloud) then
    FPainelCloud.AtualizarReferenciaCobaia(CobaiaPlayer);
  if Assigned(FPainelArmadura) then
    FPainelArmadura.Configurar(CobaiaPlayer);
end;

procedure TForm1.laPericiaClick(Sender: TObject);
var
  Lbl: TLabel;
  Spin: TSpinEdit;
  ModDados: Integer;
  Reg: TRolagemRegistro;
  MsgErroCloud, NomePerUp: string;
  Arma: TItem;
  Quebrou: Boolean;
begin
  if (CobaiaPlayer = nil) or not (Sender is TLabel) then Exit;
  Lbl := TLabel(Sender);
  // Se o jogador clicou na pericia de um TESTE SOLICITADO ativo, resolve diretamente o pedido da fila
  if FTemPedidoAtivo and SameText(Trim(Lbl.Caption), Trim(FPedidoAtivoView.Pericia)) then
  begin
    if ResolverPedidoAtivoJogador(Lbl.Caption) then
      Exit;
  end;

  Spin := ObterSpinEditPorLabel(Lbl);
  if Spin = nil then Exit;

  case cbModRolagem.ItemIndex of
    1: ModDados := 1;
    2: ModDados := -1;
    3: ModDados := -2;
  else
    ModDados := 0;
  end;

  Reg := CobaiaPlayer.RolarPericia(Lbl.Caption, Spin.Value, ModDados);
  FTemRolagem := True;
  FUltimaRolagemTipo := Reg.Resultado;
  lbResultadoRolagem.Caption := CobaiaPlayer.FormatarRolagem(Reg);

  // Regra de desgaste de armas brancas: 100 natural reduz 1 de durabilidade (oculta ao jogador salvo se visível/Dev)
  if Reg.DadoEscolhido = 100 then
  begin
    NomePerUp := UpperCase(Trim(Lbl.Caption));
    if (Pos('LUTA', NomePerUp) > 0) or (Pos('BLOQUEIO', NomePerUp) > 0) then
    begin
      Arma := CobaiaPlayer.ObterArmaEquipadaComDurabilidade;
      if (Arma <> nil) and CobaiaPlayer.DesgastarArma(Arma, Quebrou, '100 natural em ' + Trim(Lbl.Caption)) then
      begin
        if Quebrou then
        begin
          lbResultadoRolagem.Caption := lbResultadoRolagem.Caption + '  •  ' + Arma.Nome + ' QUEBROU!';
          lbItemFeedback.Caption := Format('Falha crítica! %s se rompeu.', [Arma.Nome]);
        end
        else if Arma.DurabilidadeVisivel or FModoDevAtivo then
          lbItemFeedback.Caption := Format('Desgaste em %s (%d/%d).',
            [Arma.Nome, Arma.DurabilidadeAtual, Arma.DurabilidadeMax]);
        AtualizarDetalhesItemUI;
        pbMaleta.Invalidate;
      end;
    end;
  end;

  case Reg.Resultado of
    rtExtremo: lbResultadoRolagem.Font.Color := ColCyan;
    rtBom: lbResultadoRolagem.Font.Color := ColGreen;
    rtNormal: lbResultadoRolagem.Font.Color := ColTxtPrimary;
    rtFracasso: lbResultadoRolagem.Font.Color := ColCrimson;
  end;
  pnlRolagem.Invalidate;
  AtualizarHistoricoUI;
  if Assigned(FGerenciadorTestes) then
  begin
    FGerenciadorTestes.RegistrarRolagemNoLogMestre(ObterUidJogadorAtual, CobaiaPlayer.Nome,
      CobaiaPlayer.Jogador, Reg, False, '', '', osManual);
    if Assigned(FPainelCloud) then
      FPainelCloud.AtualizarFluxoTestesUI;
  end;
  if Assigned(FCloudCliente) and FCloudCliente.ConectadoNaMesa then
    FCloudCliente.PublicarRolagem(FCloudCliente.MesaAtualId, CobaiaPlayer, Reg, MsgErroCloud);
end;

procedure TForm1.edNomeChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Nome := edNome.Text;
  AtualizarTituloJanela;
  pbTopNav.Invalidate;
  if pnlAnotacoes <> nil then pnlAnotacoes.Invalidate;
end;

procedure TForm1.edJogadorChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Jogador := edJogador.Text;
end;

procedure TForm1.cbTendenciaChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Tendencia := cbTendencia.Text;
end;

procedure TForm1.edPotencialChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Potencial := edPotencial.Text;
end;

procedure TForm1.seCorpoChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Corpo := seCorpo.Value;
  pbTopNav.Invalidate;
end;

procedure TForm1.seMovimentoChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Movimento := seMovimento.Value;
  AtualizarFaixaCondicoesUI;
  pbTopNav.Invalidate;
end;

procedure TForm1.btnAplicarDanoClick(Sender: TObject);
var
  Tipo: TTipoDano;
begin
  if CobaiaPlayer = nil then Exit;
  case cbTipoDano.ItemIndex of
    0: Tipo := tdConcussivo;
    1: Tipo := tdPerfurante;
    2: Tipo := tdCortante;
    3: Tipo := tdFisico;
    4: Tipo := tdCerebral;
  else
    Tipo := tdIgnoraArmadura;
  end;

  CobaiaPlayer.AplicarDano(seQtdDano.Value, Tipo);
  seVidaAtual.Value := CobaiaPlayer.VidaAtual;
  AtualizarBarras;
  AtualizarCondicoesUI;
  AtualizarHistoricoUI;
end;

procedure TForm1.btnCurarPVClick(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  CobaiaPlayer.AplicarCura(seQtdDano.Value);
  seVidaAtual.Value := CobaiaPlayer.VidaAtual;
  AtualizarBarras;
  AtualizarCondicoesUI;
  AtualizarHistoricoUI;
end;

procedure TForm1.btnPerderPSClick(Sender: TObject);
var
  Tipo: TTipoTrauma;
begin
  if CobaiaPlayer = nil then Exit;
  case cbTipoTrauma.ItemIndex of
    0: Tipo := trFisico;
    2: Tipo := trSobrenatural;
  else
    Tipo := trPsicologico;
  end;

  CobaiaPlayer.PerderSanidade(seQtdSan.Value, Tipo);
  seSanAtual.Value := CobaiaPlayer.SanidadeAtual;
  AtualizarBarras;
  AtualizarCondicoesUI;
  AtualizarHistoricoUI;
end;

procedure TForm1.btnRecuperarPSClick(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  CobaiaPlayer.RecuperarSanidade(seQtdSan.Value);
  seSanAtual.Value := CobaiaPlayer.SanidadeAtual;
  AtualizarBarras;
  AtualizarCondicoesUI;
  AtualizarHistoricoUI;
end;

procedure TForm1.btnNovoClick(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  if MessageDlg('Novo Personagem', 'Deseja limpar a ficha atual e iniciar uma nova cobaia?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    CobaiaPlayer.LimparFicha('Nova Cobaia');
    FTemRolagem := False;
    lbResultadoRolagem.Caption := 'Clique em qualquer perícia abaixo para rolar 1d100';
    lbResultadoRolagem.Font.Color := ColTxtMuted;
    pnlRolagem.Invalidate;
    SincronizarUIComCobaia;
  end;
end;

procedure TForm1.chkCondicaoChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.DefinirCondicao(condIncauto, chkIncauto.Down);
  CobaiaPlayer.DefinirCondicao(condAflito, chkAflito.Down);
  CobaiaPlayer.DefinirCondicao(condEnlouquecendo, chkEnlouquecendo.Down);
  CobaiaPlayer.DefinirCondicao(condEnlouquecido, chkEnlouquecido.Down);
  CobaiaPlayer.DefinirCondicao(condMorrendo, chkMorrendo.Down);
  CobaiaPlayer.DefinirCondicao(condMorto, chkMorto.Down);
  CobaiaPlayer.DefinirCondicao(condAgarrado, chkAgarrado.Down);
  CobaiaPlayer.DefinirCondicao(condSufocado, chkSufocado.Down);
  CobaiaPlayer.DefinirCondicao(condDerrubado, chkDerrubado.Down);
  CobaiaPlayer.DefinirCondicao(condSangrando, chkSangrando.Down);
  if Sender is TSpeedButton then
    TSpeedButton(Sender).Invalidate;
  AtualizarFaixaCondicoesUI;
  pbTopNav.Invalidate;
  pbVital.Invalidate;
end;

procedure TForm1.seEnlouquecendoSessaoChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.ContadorEnlouquecendoSessao := seEnlouquecendoSessao.Value;
end;

procedure TForm1.edAflicoesChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Aflicoes := edAflicoes.Text;
end;

procedure TForm1.btnLimparHistoricoClick(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  CobaiaPlayer.LimparHistorico;
  AtualizarHistoricoUI;
end;

procedure TForm1.LimparCacheRealceItens;
var
  i: Integer;
begin
  if FCacheRealceItens = nil then Exit;
  for i := 0 to FCacheRealceItens.Count - 1 do
    if FCacheRealceItens.Objects[i] <> nil then
      TPortableNetworkGraphic(FCacheRealceItens.Objects[i]).Free;
  FCacheRealceItens.Clear;
end;

procedure TForm1.LimparCacheImagens;
var
  i: Integer;
begin
  LimparCacheRealceItens;
  if FCacheDimAlfaItens <> nil then
    FCacheDimAlfaItens.Clear;
  if CacheImagensItens = nil then Exit;
  for i := 0 to CacheImagensItens.Count - 1 do
    if CacheImagensItens.Objects[i] <> nil then
      TPicture(CacheImagensItens.Objects[i]).Free;
  CacheImagensItens.Clear;
end;

procedure TForm1.ObterDimensoesVisiveisItem(const CaminhoRelativo: string; Pic: TPicture;
  out CropW, CropH: Integer);
var
  Idx: Integer;
  Empacotado: PtrInt;
  CropR: TRect;
begin
  CropW := 0;
  CropH := 0;
  if (Pic = nil) or (Pic.Width <= 0) or (Pic.Height <= 0) then Exit;
  CropW := Pic.Width;
  CropH := Pic.Height;
  if Trim(CaminhoRelativo) = '' then Exit;

  if FCacheDimAlfaItens = nil then
  begin
    FCacheDimAlfaItens := TStringList.Create;
    FCacheDimAlfaItens.Sorted := True;
    FCacheDimAlfaItens.Duplicates := dupIgnore;
  end;

  Idx := FCacheDimAlfaItens.IndexOf(CaminhoRelativo);
  if Idx >= 0 then
  begin
    Empacotado := PtrInt(FCacheDimAlfaItens.Objects[Idx]);
    CropW := (Empacotado shr 16) and $FFFF;
    CropH := Empacotado and $FFFF;
    if (CropW <= 0) or (CropH <= 0) then
    begin
      CropW := Pic.Width;
      CropH := Pic.Height;
    end;
    Exit;
  end;

  if ObterBoundingBoxAlfa(Pic, CropR) then
  begin
    CropW := Max(1, CropR.Right - CropR.Left);
    CropH := Max(1, CropR.Bottom - CropR.Top);
  end;
  Empacotado := (PtrInt(CropW and $FFFF) shl 16) or PtrInt(CropH and $FFFF);
  FCacheDimAlfaItens.AddObject(CaminhoRelativo, TObject(Empacotado));
end;

function TForm1.ItemDeveRotacionar90Dim(Larg, Alt: Integer; RotFlag: Boolean;
  const ImgArq: string; Pic: TPicture): Boolean;
var
  VisW, VisH: Integer;
begin
  Result := False;
  if Pic = nil then Exit;
  ObterDimensoesVisiveisItem(ImgArq, Pic, VisW, VisH);
  if (Larg <> Alt) and (VisW <> VisH) then
    Result := ((Larg > Alt) <> (VisW > VisH))
  else
    Result := RotFlag;
end;

function TForm1.ItemDeveRotacionar90(Item: TItem; Pic: TPicture): Boolean;
begin
  Result := False;
  if (Item = nil) or (Pic = nil) then Exit;
  Result := ItemDeveRotacionar90Dim(Item.Largura, Item.Altura, Item.Rotacionado, Item.ImagemArquivo, Pic);
end;

function TForm1.ObterSpriteRealceMaleta(const CaminhoRelativo: string;
  DrawW, DrawH: Integer; CorRealce: TColor; Espessura: Integer;
  out PaddingUsado: Integer; Rot90: Boolean = False): TPortableNetworkGraphic;
var
  Chave: string;
  Idx: Integer;
  Pic: TPicture;
  Gerou: Boolean;
begin
  Result := nil;
  PaddingUsado := 0;
  if (Trim(CaminhoRelativo) = '') or (DrawW <= 0) or (DrawH <= 0) then Exit;

  if FCacheRealceItens = nil then
  begin
    FCacheRealceItens := TStringList.Create;
    FCacheRealceItens.Sorted := True;
    FCacheRealceItens.Duplicates := dupIgnore;
  end;

  Chave := Format('%s|%dx%d|%d|%d|%d', [CaminhoRelativo, DrawW, DrawH, ColorToRGB(CorRealce), Espessura, Ord(Rot90)]);
  Idx := FCacheRealceItens.IndexOf(Chave);
  if Idx >= 0 then
  begin
    Result := TPortableNetworkGraphic(FCacheRealceItens.Objects[Idx]);
    if Result <> nil then
      PaddingUsado := Max(0, (Result.Width - DrawW) div 2);
    Exit;
  end;

  Pic := ObterImagemCache(CaminhoRelativo);
  if (Pic = nil) or (Pic.Width <= 0) or (Pic.Height <= 0) then Exit;

  // Evita acumulo excessivo em redimensionamentos sucessivos
  if FCacheRealceItens.Count >= 96 then
    LimparCacheRealceItens;

  Result := GerarSpriteComRealceSilhueta(Pic, DrawW, DrawH, CorRealce, Espessura, Gerou, PaddingUsado, Rot90);
  if Result <> nil then
    FCacheRealceItens.AddObject(Chave, Result);
end;

procedure TForm1.ControleMouseWheelSemFoco(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  TratarScrollSemFoco(Sender, WheelDelta, Handled);
end;

function TForm1.PodeEditarAtributos: Boolean;
begin
  Result := FModoDevAtivo or
    (Assigned(FCloudCliente) and FCloudCliente.ConectadoNaMesa and FCloudCliente.EhMestre) or
    (Assigned(FPainelCloud) and FPainelCloud.ModoMestreAtivo);
end;

procedure TForm1.AtualizarPermissaoEdicaoAtributos;
var
  Pode: Boolean;
  SpinsAttr: array[0..44] of TSpinEdit;
  i: Integer;
begin
  Pode := PodeEditarAtributos;
  // 36 atributos/pericias BASE dos 6 cards de Pericias
  SpinsAttr[0]  := seInteligencia;     SpinsAttr[1]  := sePoder;
  SpinsAttr[2]  := sePsicologia;       SpinsAttr[3]  := seMedicina;
  SpinsAttr[4]  := sePrimeirosSocorros; SpinsAttr[5] := seTesteCognicao;
  SpinsAttr[6]  := seAcrobacia;        SpinsAttr[7]  := seArremesso;
  SpinsAttr[8]  := seAtletismo;        SpinsAttr[9]  := seConstituicao;
  SpinsAttr[10] := seDestreza;         SpinsAttr[11] := seForca;
  SpinsAttr[12] := seTesteFisico;      SpinsAttr[13] := seAvaliacao;
  SpinsAttr[14] := seEscutar;          SpinsAttr[15] := seEncontrar;
  SpinsAttr[16] := seFurtividade;      SpinsAttr[17] := seAvaliarAlvo;
  SpinsAttr[18] := seTesteDiligencia;  SpinsAttr[19] := seAparencia;
  SpinsAttr[20] := seIntimidar;        SpinsAttr[21] := seLabia;
  SpinsAttr[22] := seTesteInterpessoal; SpinsAttr[23] := seAtirarLeves;
  SpinsAttr[24] := seAtirarPesadas;    SpinsAttr[25] := seBloqueio;
  SpinsAttr[26] := seEsquiva;          SpinsAttr[27] := seLuta;
  SpinsAttr[28] := seModoRajada;       SpinsAttr[29] := seTesteBatalha;
  SpinsAttr[30] := seCuriosidades;     SpinsAttr[31] := seMecanica;
  SpinsAttr[32] := seSobrevivencia;    SpinsAttr[33] := seSorte;
  SpinsAttr[34] := seLinguagem;        SpinsAttr[35] := seTesteGeral;
  // 9 atributos fixos da ficha na lateral (maximos, resistencias base, corpo e mov)
  SpinsAttr[36] := seVidaMax;          SpinsAttr[37] := seSanMax;
  SpinsAttr[38] := seResCON;           SpinsAttr[39] := seResCRB;
  SpinsAttr[40] := seResFIS;           SpinsAttr[41] := seResCOR;
  SpinsAttr[42] := seResPER;           SpinsAttr[43] := seCorpo;
  SpinsAttr[44] := seMovimento;

  for i := 0 to High(SpinsAttr) do
    if SpinsAttr[i] <> nil then
    begin
      SpinsAttr[i].ReadOnly := not Pode;
      SpinsAttr[i].Enabled := Pode;
      SpinsAttr[i].TabStop := Pode;
      if i <= 35 then
        SpinsAttr[i].Visible := Pode;
    end;

  if gbCognicao <> nil then gbCognicao.Invalidate;
  if gbFisico <> nil then gbFisico.Invalidate;
  if gbDiligencia <> nil then gbDiligencia.Invalidate;
  if gbInterpessoal <> nil then gbInterpessoal.Invalidate;
  if gbBatalha <> nil then gbBatalha.Invalidate;
  if gbGeral <> nil then gbGeral.Invalidate;

  // Sincroniza visao Jogador vs Mestre no Catalogo, Documentos e Maleta (Tarja de Censura)
  if Assigned(FPainelCatalogo) then
  begin
    if Pode then
      FPainelCatalogo.DefinirPapel(puMestre)
    else
      FPainelCatalogo.DefinirPapel(puJogador);
  end;
  AtualizarListaDocumentosUI;
  FMaletaFundoKey := '';
  if pbMaleta <> nil then pbMaleta.Invalidate;
end;

procedure TForm1.AtualizarListaDocumentosUI;
var
  i, SelAnt: Integer;
  Doc: TDocumento;
  EhMestre: Boolean;
begin
  if (lbDocumentos = nil) or (CaminhosDocs = nil) or (CobaiaPlayer = nil) then Exit;
  SelAnt := lbDocumentos.ItemIndex;
  EhMestre := PodeEditarAtributos;

  lbDocumentos.Items.BeginUpdate;
  try
    lbDocumentos.Items.Clear;
    CaminhosDocs.Clear;
    for i := 0 to CobaiaPlayer.QuantidadeDocumentos - 1 do
    begin
      Doc := CobaiaPlayer.ObterDocumento(i);
      if Doc <> nil then
      begin
        if Doc.Bloqueado and (not EhMestre) then
        begin
          // Spoiler blindado: nunca coloca titulo ou caminho real no ListBox
          lbDocumentos.Items.Add('??? — [ARQUIVO CENSURADO]');
          CaminhosDocs.Add('');
        end
        else
        begin
          lbDocumentos.Items.Add(Doc.Titulo);
          CaminhosDocs.Add(Doc.CaminhoArquivo);
        end;
      end;
    end;
  finally
    lbDocumentos.Items.EndUpdate;
  end;

  if (SelAnt >= 0) and (SelAnt < lbDocumentos.Items.Count) then
  begin
    lbDocumentos.ItemIndex := SelAnt;
    lbDocumentosClick(nil);
  end
  else
  begin
    FDocSelecionadoBloqueado := False;
    if imgDocumento <> nil then
    begin
      imgDocumento.Picture.Clear;
      imgDocumento.Visible := True;
    end;
    if pnlDocViewer <> nil then pnlDocViewer.Invalidate;
  end;
end;

procedure TForm1.lbDocumentosDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
var
  LB: TListBox;
  Doc: TDocumento;
  EhMestre, Bloq, IsSel: Boolean;
  Txt, TagTxt: string;
  TS: TTextStyle;
  TagW: Integer;
  ItemR, TagR, TxtR: TRect;
begin
  if not (Control is TListBox) then Exit;
  LB := TListBox(Control);
  if (Index < 0) or (Index >= LB.Items.Count) then Exit;

  EhMestre := PodeEditarAtributos;
  Doc := nil;
  if CobaiaPlayer <> nil then
    Doc := CobaiaPlayer.ObterDocumento(Index);
  Bloq := (Doc <> nil) and Doc.Bloqueado;
  IsSel := odSelected in State;

  with LB.Canvas do
  begin
    Brush.Style := bsSolid;
    Brush.Color := ColWell;
    FillRect(ARect);

    ItemR := Classes.Rect(ARect.Left + 2, ARect.Top + 1, ARect.Right - 2, ARect.Bottom - 1);

    if Bloq and (not EhMestre) then
    begin
      // Tarja de censura sobre documento bloqueado (texto real nunca renderizado)
      DesenharTarjaCensura(LB.Canvas, ItemR, '???  //  CENSURADO', True, False);
      if IsSel then
      begin
        Brush.Style := bsClear;
        Pen.Color := ColCrimsonBright;
        Rectangle(ItemR);
        Brush.Style := bsSolid;
      end;
      Exit;
    end;

    if IsSel then
    begin
      Brush.Color := MixColorVis(ColCard, ColCrimson, 0.22);
      Pen.Color := ColCrimsonBright;
    end
    else
    begin
      Brush.Color := ColWell;
      Pen.Color := ColWell;
    end;
    Rectangle(ItemR);

    TS := TextStyle;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;

    TxtR := Classes.Rect(ItemR.Left + 8, ItemR.Top, ItemR.Right - 8, ItemR.Bottom);

    if Bloq and EhMestre then
    begin
      TagTxt := 'OCULTO';
      Font.Name := FonteNome(fpDado);
      Font.Height := -9;
      Font.Style := [fsBold];
      TagW := TextWidth(TagTxt) + 10;
      TagR := Classes.Rect(ItemR.Right - TagW - 6, ItemR.Top + 3, ItemR.Right - 6, ItemR.Bottom - 3);
      Brush.Color := TokTarjaFundo;
      Pen.Color := TokAmber;
      Rectangle(TagR);
      Brush.Style := bsClear;
      Font.Color := TokAmber;
      TS.Alignment := taCenter;
      TextRect(TagR, TagR.Left, TagR.Top, TagTxt, TS);
      TxtR.Right := TagR.Left - 6;
    end;

    Txt := LB.Items[Index];
    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
    Font.Height := -11;
    if IsSel then Font.Style := [fsBold] else Font.Style := [];
    Font.Color := ColTxtPrimary;
    TS.Alignment := taLeftJustify;
    TextRect(TxtR, TxtR.Left, TxtR.Top, Txt, TS);
    Brush.Style := bsSolid;
  end;
end;

function TForm1.ObterImagemCache(const CaminhoRelativo: string): TPicture;
var
  Idx: Integer;
  Resolvido: string;
  Pic: TPicture;
begin
  Result := nil;
  if (CobaiaPlayer = nil) or (Trim(CaminhoRelativo) = '') then Exit;

  Idx := CacheImagensItens.IndexOf(CaminhoRelativo);
  if Idx >= 0 then
  begin
    Result := TPicture(CacheImagensItens.Objects[Idx]);
    Exit;
  end;

  Resolvido := CobaiaPlayer.ResolverCaminhoAsset(CaminhoRelativo);
  if Resolvido = '' then
  begin
    CacheImagensItens.AddObject(CaminhoRelativo, nil);
    Exit;
  end;

  Pic := TPicture.Create;
  try
    Pic.LoadFromFile(Resolvido);
    CacheImagensItens.AddObject(CaminhoRelativo, Pic);
    Result := Pic;
  except
    Pic.Free;
    CacheImagensItens.AddObject(CaminhoRelativo, nil);
    Result := nil;
  end;
end;

procedure TForm1.AtualizarDetalhesItemUI;
var
  AlvoDescH, BaseBottom: Integer;
begin
  FSincronizandoUI := True;
  try
    if Assigned(FPnlDurabDev) then
    begin
      FPnlDurabDev.Visible := FModoDevAtivo;
      if (mmItemDesc <> nil) and (btnUsarItem <> nil) then
      begin
        if FModoDevAtivo then
          BaseBottom := FPnlDurabDev.Top - 8
        else
          BaseBottom := btnUsarItem.Top - 12;
        AlvoDescH := Max(60, BaseBottom - mmItemDesc.Top);
        if mmItemDesc.Height <> AlvoDescH then
          mmItemDesc.Height := AlvoDescH;
      end;
    end;

    if ItemSelecionado = nil then
    begin
      laItemNome.Caption := 'Nenhum item selecionado';
      laItemTamanho.Caption := 'Slots: -';
      chkItemEquipado.Down := False;
      chkItemEquipado.Enabled := False;
      seItemQtd.Value := 0;
      seItemQtd.Enabled := False;
      seItemMunAtual.Value := 0;
      seItemMunAtual.Enabled := False;
      seItemMunMax.Value := 0;
      seItemMunMax.Enabled := False;
      edItemImg.Text := '';
      edItemImg.Enabled := False;
      mmItemDesc.Text := '';
      mmItemDesc.Enabled := False;
      btnUsarItem.Enabled := False;
      btnRecarregarItem.Enabled := False;
      btnDescartarSel.Enabled := False;
      lbItemFeedback.Caption := 'Clique em um item na maleta para inspecionar; arraste para mover e pressione R para girar.';
      if Assigned(FSeItemDurAtual) then
      begin
        FSeItemDurAtual.Value := 0;
        FSeItemDurAtual.Enabled := False;
        FSeItemDurMax.Value := 0;
        FSeItemDurMax.Enabled := False;
        FBtnDesgastarDev.Enabled := False;
        FBtnRevelarDurDev.Enabled := False;
        FBtnRevelarDurDev.Caption := 'Oculta';
      end;
    end
    else
    begin
      laItemNome.Caption := ItemSelecionado.Nome;
      laItemTamanho.Caption := Format('Slots: %dx%d  •  Posição: (%d, %d)',
        [ItemSelecionado.Largura, ItemSelecionado.Altura, ItemSelecionado.SlotX + 1, ItemSelecionado.SlotY + 1]);
      if (CobaiaPlayer <> nil) and CobaiaPlayer.ItemQuebrado(ItemSelecionado) then
      begin
        laItemTamanho.Caption := laItemTamanho.Caption + '  •  [QUEBRADA]';
        chkItemEquipado.Enabled := False;
        chkItemEquipado.Down := False;
      end
      else
      begin
        if (ItemSelecionado.DurabilidadeMax > 0) and (ItemSelecionado.DurabilidadeVisivel or FModoDevAtivo) then
          laItemTamanho.Caption := laItemTamanho.Caption +
            Format('  •  Durab.: %d/%d', [ItemSelecionado.DurabilidadeAtual, ItemSelecionado.DurabilidadeMax]);
        chkItemEquipado.Enabled := True;
        chkItemEquipado.Down := ItemSelecionado.Equipado;
      end;
      seItemQtd.Enabled := True;
      seItemQtd.Value := ItemSelecionado.Quantidade;
      seItemMunAtual.Enabled := True;
      seItemMunAtual.Value := ItemSelecionado.MunicaoAtual;
      seItemMunMax.Enabled := True;
      seItemMunMax.Value := ItemSelecionado.MunicaoMax;
      edItemImg.Enabled := True;
      edItemImg.Text := ItemSelecionado.ImagemArquivo;
      mmItemDesc.Enabled := True;
      mmItemDesc.Text := ItemSelecionado.Descricao;
      btnUsarItem.Enabled := True;
      btnRecarregarItem.Enabled := ItemSelecionado.MunicaoMax > 0;
      btnDescartarSel.Enabled := True;
      if Assigned(FSeItemDurAtual) then
      begin
        FSeItemDurAtual.Enabled := True;
        FSeItemDurMax.Enabled := True;
        FSeItemDurMax.Value := EnsureRange(ItemSelecionado.DurabilidadeMax, 0, 99);
        FSeItemDurAtual.Value := EnsureRange(ItemSelecionado.DurabilidadeAtual, 0, 99);
        FBtnDesgastarDev.Enabled := (ItemSelecionado.DurabilidadeMax > 0) and (ItemSelecionado.DurabilidadeAtual > 0);
        FBtnRevelarDurDev.Enabled := ItemSelecionado.DurabilidadeMax > 0;
        if ItemSelecionado.DurabilidadeVisivel then
          FBtnRevelarDurDev.Caption := 'Visível'
        else
          FBtnRevelarDurDev.Caption := 'Oculta';
        FBtnDesgastarDev.Invalidate;
        FBtnRevelarDurDev.Invalidate;
      end;
    end;
    chkItemEquipado.Invalidate;
    btnUsarItem.Invalidate;
    btnRecarregarItem.Invalidate;
    btnDescartarSel.Invalidate;
  finally
    FSincronizandoUI := False;
  end;
end;

procedure TForm1.chkItemEquipadoChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.Equipado := chkItemEquipado.Down;
  chkItemEquipado.Invalidate;
  pbMaleta.Invalidate;
end;

procedure TForm1.seItemQtdChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.Quantidade := seItemQtd.Value;
  pbMaleta.Invalidate;
end;

procedure TForm1.seItemMunAtualChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.MunicaoAtual := seItemMunAtual.Value;
  pbMaleta.Invalidate;
end;

procedure TForm1.seItemMunMaxChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.MunicaoMax := seItemMunMax.Value;
  btnRecarregarItem.Enabled := ItemSelecionado.MunicaoMax > 0;
  btnRecarregarItem.Invalidate;
  pbMaleta.Invalidate;
end;

procedure TForm1.SeItemDurAtualChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) or (FSeItemDurAtual = nil) then Exit;
  ItemSelecionado.DurabilidadeAtual := EnsureRange(FSeItemDurAtual.Value, 0, 99);
  if (ItemSelecionado.DurabilidadeMax > 0) and (ItemSelecionado.DurabilidadeAtual > ItemSelecionado.DurabilidadeMax) then
    ItemSelecionado.DurabilidadeMax := ItemSelecionado.DurabilidadeAtual;
  if (CobaiaPlayer <> nil) and CobaiaPlayer.ItemQuebrado(ItemSelecionado) then
    ItemSelecionado.Equipado := False;
  AtualizarDetalhesItemUI;
  pbMaleta.Invalidate;
end;

procedure TForm1.SeItemDurMaxChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) or (FSeItemDurMax = nil) then Exit;
  ItemSelecionado.DurabilidadeMax := EnsureRange(FSeItemDurMax.Value, 0, 99);
  if ItemSelecionado.DurabilidadeMax = 0 then
    ItemSelecionado.DurabilidadeAtual := 0
  else if ItemSelecionado.DurabilidadeAtual > ItemSelecionado.DurabilidadeMax then
    ItemSelecionado.DurabilidadeAtual := ItemSelecionado.DurabilidadeMax;
  AtualizarDetalhesItemUI;
  pbMaleta.Invalidate;
end;

procedure TForm1.BtnDesgastarDevClick(Sender: TObject);
var
  Quebrou: Boolean;
begin
  if (CobaiaPlayer = nil) or (ItemSelecionado = nil) then Exit;
  if CobaiaPlayer.DesgastarArma(ItemSelecionado, Quebrou, 'Manual [DEV/Mestre]') then
  begin
    if Quebrou then
      lbItemFeedback.Caption := Format('[DEV] %s QUEBROU (0/%d).',
        [ItemSelecionado.Nome, ItemSelecionado.DurabilidadeMax])
    else
      lbItemFeedback.Caption := Format('[DEV] Desgaste aplicado em %s (%d/%d).',
        [ItemSelecionado.Nome, ItemSelecionado.DurabilidadeAtual, ItemSelecionado.DurabilidadeMax]);
    AtualizarDetalhesItemUI;
    AtualizarHistoricoUI;
    pbMaleta.Invalidate;
  end;
end;

procedure TForm1.BtnRevelarDurDevClick(Sender: TObject);
begin
  if ItemSelecionado = nil then Exit;
  ItemSelecionado.DurabilidadeVisivel := not ItemSelecionado.DurabilidadeVisivel;
  if ItemSelecionado.DurabilidadeVisivel then
    lbItemFeedback.Caption := Format('[DEV] Durabilidade de %s agora VISÍVEL para o jogador.', [ItemSelecionado.Nome])
  else
    lbItemFeedback.Caption := Format('[DEV] Durabilidade de %s voltou a ficar OCULTA.', [ItemSelecionado.Nome]);
  AtualizarDetalhesItemUI;
  pbMaleta.Invalidate;
end;

procedure TForm1.edItemImgChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.ImagemArquivo := Trim(edItemImg.Text);
  pbMaleta.Invalidate;
end;

procedure TForm1.mmItemDescChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.Descricao := mmItemDesc.Text;
end;

procedure TForm1.btnUsarItemClick(Sender: TObject);
var
  Msg: string;
begin
  if (CobaiaPlayer = nil) or (ItemSelecionado = nil) then Exit;
  if CobaiaPlayer.UsarItem(ItemSelecionado, Msg) then
  begin
    seVidaAtual.Value := CobaiaPlayer.VidaAtual;
    seSanAtual.Value := CobaiaPlayer.SanidadeAtual;
    AtualizarBarras;
    AtualizarCondicoesUI;
    AtualizarDetalhesItemUI;
    AtualizarHistoricoUI;
    pbMaleta.Invalidate;
  end;
  lbItemFeedback.Caption := Msg;
end;

procedure TForm1.btnRecarregarItemClick(Sender: TObject);
begin
  if (CobaiaPlayer = nil) or (ItemSelecionado = nil) then Exit;
  if ItemSelecionado.MunicaoMax > 0 then
  begin
    ItemSelecionado.MunicaoAtual := ItemSelecionado.MunicaoMax;
    CobaiaPlayer.RegistrarHistorico(Format('Recarregou %s (%d/%d)',
      [ItemSelecionado.Nome, ItemSelecionado.MunicaoAtual, ItemSelecionado.MunicaoMax]));
    AtualizarDetalhesItemUI;
    AtualizarHistoricoUI;
    pbMaleta.Invalidate;
    lbItemFeedback.Caption := ItemSelecionado.Nome + ' recarregado!';
  end;
end;

procedure TForm1.btnDescartarSelClick(Sender: TObject);
begin
  if (CobaiaPlayer = nil) or (ItemSelecionado = nil) then Exit;
  CobaiaPlayer.RemoverItem(ItemSelecionado);
  ItemSelecionado := nil;
  AtualizarDetalhesItemUI;
  pbMaleta.Invalidate;
end;

procedure TForm1.btnTorniqueteClick(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  if CobaiaPlayer.AplicarTorniqueteImprovisado then
  begin
    SincronizarUIComCobaia;
    lbItemFeedback.Caption := 'Torniquete aplicado: Sangrando removido (-1 COR).';
  end
  else
    ShowMessage('Não é possível fazer torniquete improvisado com Armadura Cortante (COR) em 0.');
end;

procedure TForm1.mmAnotacoesChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Anotacoes := mmAnotacoes.Text;
end;

procedure TForm1.mmDiarioChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Diario := mmDiario.Text;
end;

procedure TForm1.AplicarTemaControle(Ctrl: TControl);
var
  i: Integer;
  WC: TWinControl;
begin
  if Ctrl = nil then Exit;

  if Ctrl is TWinControl then
  begin
    WC := TWinControl(Ctrl);
    WC.DoubleBuffered := True;
  end;

  if (Ctrl is TEdit) then
  begin
    TEdit(Ctrl).Color := TokPoco;
    TEdit(Ctrl).Font.Color := TokOsso;
    TEdit(Ctrl).Font.Name := FonteNome(fpTexto);
    TEdit(Ctrl).ParentFont := False;
  end
  else if (Ctrl is TMemo) then
  begin
    TMemo(Ctrl).Color := TokPoco;
    TMemo(Ctrl).Font.Color := TokOsso;
    if Ctrl = mmHistorico then
      TMemo(Ctrl).Font.Name := FonteNome(fpDado)
    else
      TMemo(Ctrl).Font.Name := FonteNome(fpTexto);
    TMemo(Ctrl).ParentFont := False;
  end
  else if (Ctrl is TListBox) then
  begin
    TListBox(Ctrl).Color := TokPoco;
    TListBox(Ctrl).Font.Color := TokOsso;
    TListBox(Ctrl).Font.Name := FonteNome(fpTexto);
    TListBox(Ctrl).ParentFont := False;
  end
  else if (Ctrl is TSpinEdit) then
  begin
    TSpinEdit(Ctrl).Color := TokPoco;
    TSpinEdit(Ctrl).Font.Color := TokOsso;
    TSpinEdit(Ctrl).Font.Name := FonteNome(fpDado);
    TSpinEdit(Ctrl).ParentFont := False;
    TSpinEdit(Ctrl).OnMouseWheel := @ControleMouseWheelSemFoco;
  end
  else if (Ctrl is TComboBox) then
  begin
    TComboBox(Ctrl).Color := TokPoco;
    TComboBox(Ctrl).Font.Color := TokOsso;
    TComboBox(Ctrl).Font.Name := FonteNome(fpTexto);
    TComboBox(Ctrl).ParentFont := False;
    TComboBox(Ctrl).OnMouseWheel := @ControleMouseWheelSemFoco;
  end;

  if Ctrl is TWinControl then
  begin
    WC := TWinControl(Ctrl);
    for i := 0 to WC.ControlCount - 1 do
      AplicarTemaControle(WC.Controls[i]);
  end;
end;

procedure TForm1.AplicarTemaVisual;
var
  TesteLbls: array[0..5] of TLabel;
  SkillLbls: array[0..29] of TLabel;
  BomLbls: array[0..35] of TLabel;
  ExtLbls: array[0..35] of TLabel;
  i: Integer;
begin
  Color := ColDarkBg;
  Font.Color := ColTxtPrimary;
  pnlLateral.Color := ColSidebar;
  pnlLateralBotoes.Color := ColSidebar;
  pnlTopNav.Color := ColSidebar;
  pnlMainArea.Color := ColDarkBg;
  ScrollBox1.Color := ColDarkBg;
  ScrollBox1.HorzScrollBar.Visible := False;
  pnlPericiasRoot.Color := ColDarkBg;
  pnlInventarioRoot.Color := ColDarkBg;
  pnlMaletaArea.Color := ColDarkBg;
  pnlDocsRoot.Color := ColDarkBg;
  pnlDocViewer.Color := ColDarkBg;
  if pnlDocsBtnBar <> nil then
    pnlDocsBtnBar.Color := ColCard;
  if pnlAnotacoes <> nil then
    pnlAnotacoes.Color := ColCard;
  if pnlDocsLista <> nil then
    pnlDocsLista.Color := ColCard;
  pnlEstadoRoot.Color := ColDarkBg;

  if lbDocumentos <> nil then
  begin
    lbDocumentos.Style := lbOwnerDrawFixed;
    lbDocumentos.ItemHeight := 26;
    lbDocumentos.Color := TokPoco;
    lbDocumentos.Font.Color := TokOsso;
    lbDocumentos.OnDrawItem := @lbDocumentosDrawItem;
  end;

  AplicarTemaControle(Self);

  if laAnotacoes <> nil then
  begin
    laAnotacoes.Transparent := True;
    laAnotacoes.Font.Name := FonteNome(fpDisplay);
    laAnotacoes.Font.Height := -11;
    laAnotacoes.Font.Style := [fsBold];
    laAnotacoes.Font.Color := ColTxtMuted;
    laAnotacoes.ParentFont := False;
  end;
  if laDiario <> nil then
  begin
    laDiario.Transparent := True;
    laDiario.Font.Name := FonteNome(fpDisplay);
    laDiario.Font.Height := -11;
    laDiario.Font.Style := [fsBold];
    laDiario.Font.Color := ColTxtMuted;
    laDiario.ParentFont := False;
  end;

  if Label1 <> nil then Label1.Font.Color := TokVitalCritico;
  if Label3 <> nil then Label3.Font.Color := ColSanBlue;
  if laCRB <> nil then laCRB.Font.Color := ColSanBlue;
  if laDano <> nil then laDano.Font.Color := ColCrimsonText;
  if laSanDelta <> nil then laSanDelta.Font.Color := ColSanBlue;

  // Regular skill labels
  SkillLbls[0] := laInteligencia; SkillLbls[1] := laPoder; SkillLbls[2] := laPsicologia;
  SkillLbls[3] := laMedicina; SkillLbls[4] := laPrimeirosSocorros;
  SkillLbls[5] := laAcrobacia; SkillLbls[6] := laArremesso; SkillLbls[7] := laAtletismo;
  SkillLbls[8] := laConstituicao; SkillLbls[9] := laDestreza; SkillLbls[10] := laForca;
  SkillLbls[11] := laAvalicao; SkillLbls[12] := laEscutar; SkillLbls[13] := laEncontrar;
  SkillLbls[14] := laFurtividade; SkillLbls[15] := laAvaliarAlvo;
  SkillLbls[16] := laAparencia; SkillLbls[17] := laIntimidar; SkillLbls[18] := laLabia;
  SkillLbls[19] := laAtirarLeves; SkillLbls[20] := laAtirarPesadas; SkillLbls[21] := laBloqueio;
  SkillLbls[22] := laEsquiva; SkillLbls[23] := laLuta; SkillLbls[24] := laModoRajada;
  SkillLbls[25] := laCuriosidades; SkillLbls[26] := laMecanica; SkillLbls[27] := laSobrevivencia;
  SkillLbls[28] := laSorte; SkillLbls[29] := laLinguagem;

  for i := 0 to High(SkillLbls) do
    if SkillLbls[i] <> nil then
    begin
      SkillLbls[i].Transparent := True;
      SkillLbls[i].Font.Color := ColTxtPrimary;
      SkillLbls[i].Font.Style := [];
      SkillLbls[i].ParentFont := False;
    end;

  // Group summary test labels
  TesteLbls[0] := laTesteCognicao;
  TesteLbls[1] := laTesteFisico;
  TesteLbls[2] := laTesteDiligencia;
  TesteLbls[3] := lbTesteInterpessoal;
  TesteLbls[4] := laTesteBatalha;
  TesteLbls[5] := laTesteGeral;
  for i := 0 to High(TesteLbls) do
    if TesteLbls[i] <> nil then
    begin
      TesteLbls[i].Transparent := True;
      TesteLbls[i].Font.Color := ColCrimsonText;
      TesteLbls[i].Font.Style := [fsBold];
      TesteLbls[i].ParentFont := False;
    end;

  // Bom & Extremo value labels
  BomLbls[0] := lbInteligenciaBom; BomLbls[1] := lbPoderBom; BomLbls[2] := lbPsicologiaBom;
  BomLbls[3] := lbMedicinaBom; BomLbls[4] := lbPrimeirosSocorrosBom; BomLbls[5] := lbTesteCognicaoBom;
  BomLbls[6] := lbAcrobaciaBom; BomLbls[7] := lbArremessoBom; BomLbls[8] := lbAtletismoBom;
  BomLbls[9] := lbConstituicaoBom; BomLbls[10] := lbDestrezaBom; BomLbls[11] := lbForcaBom; BomLbls[12] := lbTesteFisicoBom;
  BomLbls[13] := lbAvaliacaoBom; BomLbls[14] := lbEscutarBom; BomLbls[15] := lbEncontrarBom;
  BomLbls[16] := lbFurtividadeBom; BomLbls[17] := lbAvaliarAlvoBom; BomLbls[18] := lbTesteDiligenciaBom;
  BomLbls[19] := lbAparenciaBom; BomLbls[20] := lbIntimidarBom; BomLbls[21] := lbLabiaBom; BomLbls[22] := lbTesteInterpessoalBom;
  BomLbls[23] := lbAtirarLevesBom; BomLbls[24] := lbAtirarPesadasBom; BomLbls[25] := lbBloqueioBom;
  BomLbls[26] := lbEsquivaBom; BomLbls[27] := lbLutaBom; BomLbls[28] := lbModoRajadaBom; BomLbls[29] := lbTesteBatalhaBom;
  BomLbls[30] := lbCuriosidadesBom; BomLbls[31] := lbMecanicaBom; BomLbls[32] := lbSobrevivenciaBom;
  BomLbls[33] := lbSorteBom; BomLbls[34] := lbLinguagemBom; BomLbls[35] := lbTesteGeralBom;

  ExtLbls[0] := lbInteligenciaExtremo; ExtLbls[1] := lbPoderExtremo; ExtLbls[2] := lbPsicologiaExtremo;
  ExtLbls[3] := lbMedicinaExtremo; ExtLbls[4] := lbPrimeirosSocorrosExtremo; ExtLbls[5] := lbTesteCognicaoExtremo;
  ExtLbls[6] := lbAcrobaciaExtremo; ExtLbls[7] := lbArremessoExtremo; ExtLbls[8] := lbAtletismoExtremo;
  ExtLbls[9] := lbConstituicaoExtremo; ExtLbls[10] := lbDestrezaExtremo; ExtLbls[11] := lbForcaExtremo; ExtLbls[12] := lbTesteFisicoExtremo;
  ExtLbls[13] := lbAvaliacaoExtremo; ExtLbls[14] := lbEscutarExtremo; ExtLbls[15] := lbEncontrarExtremo;
  ExtLbls[16] := lbFurtividadeExtremo; ExtLbls[17] := lbAvaliarAlvoExtremo; ExtLbls[18] := lbTesteDiligenciaExtremo;
  ExtLbls[19] := lbAparenciaExtremo; ExtLbls[20] := lbIntimidarExtremo; ExtLbls[21] := lbLabiaExtremo; ExtLbls[22] := lbTesteInterpessoalExtremo;
  ExtLbls[23] := lbAtirarLevesExtremo; ExtLbls[24] := lbAtirarPesadasExtremo; ExtLbls[25] := lbBloqueioExtremo;
  ExtLbls[26] := lbEsquivaExtremo; ExtLbls[27] := lbLutaExtremo; ExtLbls[28] := lbModoRajadaExtremo; ExtLbls[29] := lbTesteBatalhaExtremo;
  ExtLbls[30] := lbCuriosidadesExtremo; ExtLbls[31] := lbMecanicaExtremo; ExtLbls[32] := lbSobrevivenciaExtremo;
  ExtLbls[33] := lbSorteExtremo; ExtLbls[34] := lbLinguagemExtremo; ExtLbls[35] := lbTesteGeralExtremo;

  for i := 0 to High(BomLbls) do
  begin
    if BomLbls[i] <> nil then
    begin
      BomLbls[i].Transparent := True;
      BomLbls[i].AutoSize := False;
      BomLbls[i].Alignment := taCenter;
      BomLbls[i].Layout := tlCenter;
      BomLbls[i].Font.Color := ColGreen;
      BomLbls[i].Font.Style := [fsBold];
      BomLbls[i].ParentFont := False;
    end;
    if ExtLbls[i] <> nil then
    begin
      ExtLbls[i].Transparent := True;
      ExtLbls[i].AutoSize := False;
      ExtLbls[i].Alignment := taCenter;
      ExtLbls[i].Layout := tlCenter;
      ExtLbls[i].Font.Color := ColCyan;
      ExtLbls[i].Font.Style := [fsBold];
      ExtLbls[i].ParentFont := False;
    end;
  end;
end;

procedure TForm1.LayoutSkillCard(Card: TPanel; const Labels, BomLbls, ExtLbls: array of TLabel;
  const Spins: array of TSpinEdit; CardLeft, CardTop, CardW, CardH: Integer);
const
  HeaderH = 48;
  RowH = 33;
var
  i, RowY, LblW, SpinX, BomX, ExtX: Integer;
begin
  if Card = nil then Exit;
  Card.Tag := Length(Labels);
  Card.SetBounds(CardLeft, CardTop, CardW, CardH);

  SpinX := CardW - 134;
  BomX := CardW - 76;
  ExtX := CardW - 38;
  LblW := Max(90, SpinX - 14);

  for i := 0 to High(Labels) do
  begin
    RowY := HeaderH + i * RowH;
    if Labels[i] <> nil then
    begin
      Labels[i].AutoSize := False;
      Labels[i].Layout := tlCenter;
      Labels[i].SetBounds(12, RowY + 6, LblW, 21);
    end;
    if Spins[i] <> nil then
      Spins[i].SetBounds(SpinX, RowY + 3, 52, 26);
    if BomLbls[i] <> nil then
      BomLbls[i].SetBounds(BomX, RowY + 6, 34, 21);
    if ExtLbls[i] <> nil then
      ExtLbls[i].SetBounds(ExtX, RowY + 6, 32, 21);
  end;
  Card.Invalidate;
end;

procedure TForm1.OrganizarLayoutPericias;
const
  Gap = 12;
  HeaderH = 48;
  RowH = 33;
  BotPad = 12;
var
  AvailW, Cols, CardW: Integer;
  HRow1, HRow2, HMax6, HMax7, HMax4: Integer;
  TopR1, TopR2, TopR3: Integer;
begin
  if ScrollBox1 = nil then Exit;
  AvailW := ScrollBox1.ClientWidth;
  if AvailW < 340 then AvailW := 340;

  HMax6 := HeaderH + 6 * RowH + BotPad;
  HMax7 := HeaderH + 7 * RowH + BotPad;
  HMax4 := HeaderH + 4 * RowH + BotPad;

  if AvailW >= 860 then
    Cols := 3
  else if AvailW >= 540 then
    Cols := 2
  else
    Cols := 1;

  CardW := (AvailW - (Cols + 1) * Gap) div Cols;

  if Cols = 3 then
  begin
    HRow1 := HMax7;
    HRow2 := HMax7;
    TopR1 := Gap;
    TopR2 := TopR1 + HRow1 + Gap;

    LayoutSkillCard(gbCognicao,
      [laInteligencia, laPoder, laPsicologia, laMedicina, laPrimeirosSocorros, laTesteCognicao],
      [lbInteligenciaBom, lbPoderBom, lbPsicologiaBom, lbMedicinaBom, lbPrimeirosSocorrosBom, lbTesteCognicaoBom],
      [lbInteligenciaExtremo, lbPoderExtremo, lbPsicologiaExtremo, lbMedicinaExtremo, lbPrimeirosSocorrosExtremo, lbTesteCognicaoExtremo],
      [seInteligencia, sePoder, sePsicologia, seMedicina, sePrimeirosSocorros, seTesteCognicao],
      Gap, TopR1, CardW, HRow1);

    LayoutSkillCard(gbFisico,
      [laAcrobacia, laArremesso, laAtletismo, laConstituicao, laDestreza, laForca, laTesteFisico],
      [lbAcrobaciaBom, lbArremessoBom, lbAtletismoBom, lbConstituicaoBom, lbDestrezaBom, lbForcaBom, lbTesteFisicoBom],
      [lbAcrobaciaExtremo, lbArremessoExtremo, lbAtletismoExtremo, lbConstituicaoExtremo, lbDestrezaExtremo, lbForcaExtremo, lbTesteFisicoExtremo],
      [seAcrobacia, seArremesso, seAtletismo, seConstituicao, seDestreza, seForca, seTesteFisico],
      Gap * 2 + CardW, TopR1, CardW, HRow1);

    LayoutSkillCard(gbDiligencia,
      [laAvalicao, laEscutar, laEncontrar, laFurtividade, laAvaliarAlvo, laTesteDiligencia],
      [lbAvaliacaoBom, lbEscutarBom, lbEncontrarBom, lbFurtividadeBom, lbAvaliarAlvoBom, lbTesteDiligenciaBom],
      [lbAvaliacaoExtremo, lbEscutarExtremo, lbEncontrarExtremo, lbFurtividadeExtremo, lbAvaliarAlvoExtremo, lbTesteDiligenciaExtremo],
      [seAvaliacao, seEscutar, seEncontrar, seFurtividade, seAvaliarAlvo, seTesteDiligencia],
      Gap * 3 + CardW * 2, TopR1, CardW, HRow1);

    LayoutSkillCard(gbInterpessoal,
      [laAparencia, laIntimidar, laLabia, lbTesteInterpessoal],
      [lbAparenciaBom, lbIntimidarBom, lbLabiaBom, lbTesteInterpessoalBom],
      [lbAparenciaExtremo, lbIntimidarExtremo, lbLabiaExtremo, lbTesteInterpessoalExtremo],
      [seAparencia, seIntimidar, seLabia, seTesteInterpessoal],
      Gap, TopR2, CardW, HRow2);

    LayoutSkillCard(gbBatalha,
      [laAtirarLeves, laAtirarPesadas, laBloqueio, laEsquiva, laLuta, laModoRajada, laTesteBatalha],
      [lbAtirarLevesBom, lbAtirarPesadasBom, lbBloqueioBom, lbEsquivaBom, lbLutaBom, lbModoRajadaBom, lbTesteBatalhaBom],
      [lbAtirarLevesExtremo, lbAtirarPesadasExtremo, lbBloqueioExtremo, lbEsquivaExtremo, lbLutaExtremo, lbModoRajadaExtremo, lbTesteBatalhaExtremo],
      [seAtirarLeves, seAtirarPesadas, seBloqueio, seEsquiva, seLuta, seModoRajada, seTesteBatalha],
      Gap * 2 + CardW, TopR2, CardW, HRow2);

    LayoutSkillCard(gbGeral,
      [laCuriosidades, laMecanica, laSobrevivencia, laSorte, laLinguagem, laTesteGeral],
      [lbCuriosidadesBom, lbMecanicaBom, lbSobrevivenciaBom, lbSorteBom, lbLinguagemBom, lbTesteGeralBom],
      [lbCuriosidadesExtremo, lbMecanicaExtremo, lbSobrevivenciaExtremo, lbSorteExtremo, lbLinguagemExtremo, lbTesteGeralExtremo],
      [seCuriosidades, seMecanica, seSobrevivencia, seSorte, seLinguagem, seTesteGeral],
      Gap * 3 + CardW * 2, TopR2, CardW, HRow2);
  end
  else if Cols = 2 then
  begin
    HRow1 := HMax7;
    HRow2 := HMax6;
    TopR1 := Gap;
    TopR2 := TopR1 + HRow1 + Gap;
    TopR3 := TopR2 + HRow2 + Gap;

    LayoutSkillCard(gbCognicao,
      [laInteligencia, laPoder, laPsicologia, laMedicina, laPrimeirosSocorros, laTesteCognicao],
      [lbInteligenciaBom, lbPoderBom, lbPsicologiaBom, lbMedicinaBom, lbPrimeirosSocorrosBom, lbTesteCognicaoBom],
      [lbInteligenciaExtremo, lbPoderExtremo, lbPsicologiaExtremo, lbMedicinaExtremo, lbPrimeirosSocorrosExtremo, lbTesteCognicaoExtremo],
      [seInteligencia, sePoder, sePsicologia, seMedicina, sePrimeirosSocorros, seTesteCognicao],
      Gap, TopR1, CardW, HRow1);

    LayoutSkillCard(gbFisico,
      [laAcrobacia, laArremesso, laAtletismo, laConstituicao, laDestreza, laForca, laTesteFisico],
      [lbAcrobaciaBom, lbArremessoBom, lbAtletismoBom, lbConstituicaoBom, lbDestrezaBom, lbForcaBom, lbTesteFisicoBom],
      [lbAcrobaciaExtremo, lbArremessoExtremo, lbAtletismoExtremo, lbConstituicaoExtremo, lbDestrezaExtremo, lbForcaExtremo, lbTesteFisicoExtremo],
      [seAcrobacia, seArremesso, seAtletismo, seConstituicao, seDestreza, seForca, seTesteFisico],
      Gap * 2 + CardW, TopR1, CardW, HRow1);

    LayoutSkillCard(gbDiligencia,
      [laAvalicao, laEscutar, laEncontrar, laFurtividade, laAvaliarAlvo, laTesteDiligencia],
      [lbAvaliacaoBom, lbEscutarBom, lbEncontrarBom, lbFurtividadeBom, lbAvaliarAlvoBom, lbTesteDiligenciaBom],
      [lbAvaliacaoExtremo, lbEscutarExtremo, lbEncontrarExtremo, lbFurtividadeExtremo, lbAvaliarAlvoExtremo, lbTesteDiligenciaExtremo],
      [seAvaliacao, seEscutar, seEncontrar, seFurtividade, seAvaliarAlvo, seTesteDiligencia],
      Gap, TopR2, CardW, HRow2);

    LayoutSkillCard(gbInterpessoal,
      [laAparencia, laIntimidar, laLabia, lbTesteInterpessoal],
      [lbAparenciaBom, lbIntimidarBom, lbLabiaBom, lbTesteInterpessoalBom],
      [lbAparenciaExtremo, lbIntimidarExtremo, lbLabiaExtremo, lbTesteInterpessoalExtremo],
      [seAparencia, seIntimidar, seLabia, seTesteInterpessoal],
      Gap * 2 + CardW, TopR2, CardW, HRow2);

    LayoutSkillCard(gbBatalha,
      [laAtirarLeves, laAtirarPesadas, laBloqueio, laEsquiva, laLuta, laModoRajada, laTesteBatalha],
      [lbAtirarLevesBom, lbAtirarPesadasBom, lbBloqueioBom, lbEsquivaBom, lbLutaBom, lbModoRajadaBom, lbTesteBatalhaBom],
      [lbAtirarLevesExtremo, lbAtirarPesadasExtremo, lbBloqueioExtremo, lbEsquivaExtremo, lbLutaExtremo, lbModoRajadaExtremo, lbTesteBatalhaExtremo],
      [seAtirarLeves, seAtirarPesadas, seBloqueio, seEsquiva, seLuta, seModoRajada, seTesteBatalha],
      Gap, TopR3, CardW, HMax7);

    LayoutSkillCard(gbGeral,
      [laCuriosidades, laMecanica, laSobrevivencia, laSorte, laLinguagem, laTesteGeral],
      [lbCuriosidadesBom, lbMecanicaBom, lbSobrevivenciaBom, lbSorteBom, lbLinguagemBom, lbTesteGeralBom],
      [lbCuriosidadesExtremo, lbMecanicaExtremo, lbSobrevivenciaExtremo, lbSorteExtremo, lbLinguagemExtremo, lbTesteGeralExtremo],
      [seCuriosidades, seMecanica, seSobrevivencia, seSorte, seLinguagem, seTesteGeral],
      Gap * 2 + CardW, TopR3, CardW, HMax7);
  end
  else
  begin
    TopR1 := Gap;
    LayoutSkillCard(gbCognicao,
      [laInteligencia, laPoder, laPsicologia, laMedicina, laPrimeirosSocorros, laTesteCognicao],
      [lbInteligenciaBom, lbPoderBom, lbPsicologiaBom, lbMedicinaBom, lbPrimeirosSocorrosBom, lbTesteCognicaoBom],
      [lbInteligenciaExtremo, lbPoderExtremo, lbPsicologiaExtremo, lbMedicinaExtremo, lbPrimeirosSocorrosExtremo, lbTesteCognicaoExtremo],
      [seInteligencia, sePoder, sePsicologia, seMedicina, sePrimeirosSocorros, seTesteCognicao],
      Gap, TopR1, CardW, HMax6);
    Inc(TopR1, HMax6 + Gap);
    LayoutSkillCard(gbFisico,
      [laAcrobacia, laArremesso, laAtletismo, laConstituicao, laDestreza, laForca, laTesteFisico],
      [lbAcrobaciaBom, lbArremessoBom, lbAtletismoBom, lbConstituicaoBom, lbDestrezaBom, lbForcaBom, lbTesteFisicoBom],
      [lbAcrobaciaExtremo, lbArremessoExtremo, lbAtletismoExtremo, lbConstituicaoExtremo, lbDestrezaExtremo, lbForcaExtremo, lbTesteFisicoExtremo],
      [seAcrobacia, seArremesso, seAtletismo, seConstituicao, seDestreza, seForca, seTesteFisico],
      Gap, TopR1, CardW, HMax7);
    Inc(TopR1, HMax7 + Gap);
    LayoutSkillCard(gbDiligencia,
      [laAvalicao, laEscutar, laEncontrar, laFurtividade, laAvaliarAlvo, laTesteDiligencia],
      [lbAvaliacaoBom, lbEscutarBom, lbEncontrarBom, lbFurtividadeBom, lbAvaliarAlvoBom, lbTesteDiligenciaBom],
      [lbAvaliacaoExtremo, lbEscutarExtremo, lbEncontrarExtremo, lbFurtividadeExtremo, lbAvaliarAlvoExtremo, lbTesteDiligenciaExtremo],
      [seAvaliacao, seEscutar, seEncontrar, seFurtividade, seAvaliarAlvo, seTesteDiligencia],
      Gap, TopR1, CardW, HMax6);
    Inc(TopR1, HMax6 + Gap);
    LayoutSkillCard(gbInterpessoal,
      [laAparencia, laIntimidar, laLabia, lbTesteInterpessoal],
      [lbAparenciaBom, lbIntimidarBom, lbLabiaBom, lbTesteInterpessoalBom],
      [lbAparenciaExtremo, lbIntimidarExtremo, lbLabiaExtremo, lbTesteInterpessoalExtremo],
      [seAparencia, seIntimidar, seLabia, seTesteInterpessoal],
      Gap, TopR1, CardW, HMax4);
    Inc(TopR1, HMax4 + Gap);
    LayoutSkillCard(gbBatalha,
      [laAtirarLeves, laAtirarPesadas, laBloqueio, laEsquiva, laLuta, laModoRajada, laTesteBatalha],
      [lbAtirarLevesBom, lbAtirarPesadasBom, lbBloqueioBom, lbEsquivaBom, lbLutaBom, lbModoRajadaBom, lbTesteBatalhaBom],
      [lbAtirarLevesExtremo, lbAtirarPesadasExtremo, lbBloqueioExtremo, lbEsquivaExtremo, lbLutaExtremo, lbModoRajadaExtremo, lbTesteBatalhaExtremo],
      [seAtirarLeves, seAtirarPesadas, seBloqueio, seEsquiva, seLuta, seModoRajada, seTesteBatalha],
      Gap, TopR1, CardW, HMax7);
    Inc(TopR1, HMax7 + Gap);
    LayoutSkillCard(gbGeral,
      [laCuriosidades, laMecanica, laSobrevivencia, laSorte, laLinguagem, laTesteGeral],
      [lbCuriosidadesBom, lbMecanicaBom, lbSobrevivenciaBom, lbSorteBom, lbLinguagemBom, lbTesteGeralBom],
      [lbCuriosidadesExtremo, lbMecanicaExtremo, lbSobrevivenciaExtremo, lbSorteExtremo, lbLinguagemExtremo, lbTesteGeralExtremo],
      [seCuriosidades, seMecanica, seSobrevivencia, seSorte, seLinguagem, seTesteGeral],
      Gap, TopR1, CardW, HMax6);
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  It: TItem;
  Tpl: TPersonagemTemplate;
  i, Sep, TabReq, WReq, HReq, VagaX, VagaY, QtdBal: Integer;
  Arg, Val, MsgBal: string;
  DemoMestre: Boolean;
  DemoArmadura: Boolean;
  CondDemo: TCondicao;
  ListaDemo: TStringList;
  jDemo: Integer;
  MotivoRot: string;
  ItPist, ItEsc: TItem;
begin
  Randomize;
  Self.Font.Name := FonteNome(fpTexto);
  DemoMestre := False;
  DemoArmadura := False;
  FModoArmaduraAtivo := False;
  DeslocamentoX := 0;
  FSincronizandoUI := False;
  ItemSelecionado := nil;
  ItemSegurado := nil;
  ItemAlvoMenu := nil;
  FTabHoverIdx := -1;
  FMaletaHoverCol := -1;
  FMaletaHoverRow := -1;
  FHoverSkillLbl := nil;
  FTemRolagem := False;
  FRetratoHover := False;
  FRetratoCarregadoPath := '';
  FAnimTickAtm := 0;
  FMaletaPulsoNivel := 0;
  FDemoPulsoNivel := -1;
  FDocLuzPasso := 0;
  FUltimaDigitacaoTick := 0;
  DefinirMovimentoReduzido(DetectarFlagMovimentoReduzido);
  OnShow := @FormShowAtm;
  FModoDemoChar := '';
  FModoDemoCaminho := '';
  FModoDevAtivo := False;
  FDevClickCount := 0;
  FDevLastClickTick := 0;
  FLastAnimTick := GetTickCount64;
  FDeslocamentoXFloat := 0;
  FBufVital := TBitmap.Create;
  FBufRetrato := TBitmap.Create;
  FBufMaleta := TBitmap.Create;
  FBufMaletaFundo := TBitmap.Create;
  FMaletaFundoKey := '';
  FTemaAtual := ObterTemaPadraoEfugio;
  FAtmosfera := TAtmosferaPersonagem.Create;
  FAtmosfera.Configurar(FTemaAtual);

  FPicRetratoAtual := TPicture.Create;
  FPicEmblemaIcone := TPicture.Create;
  FPicEmblemaDark := TPicture.Create;
  FPicEmblemaWatermark := TPicture.Create;

  CobaiaPlayer := TCobaia.Create('Cobaia #07', 12, 12);
  CobaiaPlayer.AddItem('Pistola 9mm', 2, 1, 0, 0, RGBToColor(62, 74, 90), 'assets/itens/armas-de-fogo/pistola.png');
  It := CobaiaPlayer.ObterItemNaPosicao(0, 0);
  if It <> nil then
  begin
    It.Equipado := True;
    It.MunicaoAtual := 12;
    It.MunicaoMax := 15;
    It.Descricao := 'Arma leve semiautomática 9mm. Empunhadura tática desgastada.';
  end;
  CobaiaPlayer.AddItem('Kit Cirúrgico', 2, 2, 2, 0, RGBToColor(46, 92, 66), 'assets/itens/cura/kit.png');
  It := CobaiaPlayer.ObterItemNaPosicao(2, 0);
  if It <> nil then
  begin
    It.Quantidade := 2;
    It.Descricao := 'Maleta estéril com gaze hemostática, sutura e analgésico clínico.';
  end;
  CobaiaPlayer.AddItem('Escopeta Tática', 4, 1, 0, 2, RGBToColor(96, 68, 46), 'assets/itens/armas-de-fogo/espingarda.png');
  It := CobaiaPlayer.ObterItemNaPosicao(0, 2);
  if It <> nil then
  begin
    It.MunicaoAtual := 4;
    It.MunicaoMax := 6;
    It.Descricao := 'Calibre 12 de cano curto. Alto impacto à queima-roupa.';
  end;

  CaminhosDocs := TStringList.Create;
  CacheImagensItens := TStringList.Create;

  CarregarAssetsMarca;

  pbRetratoCobaia := TPaintBox.Create(pnlLateral);
  pbRetratoCobaia.Parent := pnlLateral;
  pbRetratoCobaia.Cursor := crHandPoint;
  pbRetratoCobaia.OnPaint := @pbRetratoCobaiaPaint;
  pbRetratoCobaia.OnClick := @pbRetratoCobaiaClick;
  pbRetratoCobaia.OnMouseEnter := @pbRetratoCobaiaMouseEnter;
  pbRetratoCobaia.OnMouseLeave := @pbRetratoCobaiaMouseLeave;
  if pbVital <> nil then
    pbVital.OnMouseDown := @pbVitalMouseDown;
  pnlLateral.OnPaint := @PnlLateralPaint;

  if ScrollBox1 <> nil then
  begin
    ScrollBox1.DoubleBuffered := True;
    ScrollBox1.OnPaint := @ScrollBoxPericiasPaint;
  end;
  if pnlEstadoRoot <> nil then
  begin
    pnlEstadoRoot.DoubleBuffered := True;
    pnlEstadoRoot.OnPaint := @PnlEstadoRootPaint;
  end;
  if pnlDocsRoot <> nil then
  begin
    pnlDocsRoot.DoubleBuffered := True;
    pnlDocsRoot.OnPaint := @PnlDocsRootPaint;
  end;

  ConfigurarCliquesPericias;
  AplicarTemaVisual;

  FCatalogoMesa := TGerenciadorCatalogoMesa.Create;
  PopularCatalogoEfugio(FCatalogoMesa);
  QtdBal := 0;
  MsgBal := '';
  if not CarregarBalanceamentoCatalogo('', FCatalogoMesa, QtdBal, MsgBal) then
    WriteLn('Aviso balanceamento: ', MsgBal);

  FBtnSalvarBaseDev := TSpeedButton.Create(Self);
  FBtnSalvarBaseDev.Parent := pnlRolagem;
  FBtnSalvarBaseDev.Caption := 'Salvar Base [DEV]';
  FBtnSalvarBaseDev.Tag := 1;
  FBtnSalvarBaseDev.Flat := True;
  FBtnSalvarBaseDev.Cursor := crHandPoint;
  FBtnSalvarBaseDev.Font.Color := ColAmber;
  FBtnSalvarBaseDev.Font.Style := [fsBold];
  FBtnSalvarBaseDev.Font.Size := 8;
  FBtnSalvarBaseDev.Hint := 'Salva permanentemente os atributos, armaduras e perícias atuais como base deste personagem em dados/balanceamento.json';
  FBtnSalvarBaseDev.ShowHint := True;
  FBtnSalvarBaseDev.Visible := False;
  FBtnSalvarBaseDev.OnPaint := @TacticalButtonPaint;
  FBtnSalvarBaseDev.OnClick := @BtnSalvarBaseDevClick;

  FtsCatalogo := TTabSheet.Create(PageControl1);
  FtsCatalogo.PageControl := PageControl1;
  FtsCatalogo.Caption := 'Catálogo';
  FtsCatalogo.Color := ColDarkBg;
  FPainelCatalogo := TPanelCatalogoOVS.Create(FtsCatalogo);
  FPainelCatalogo.Parent := FtsCatalogo;
  FPainelCatalogo.Align := alClient;
  FPainelCatalogo.Configurar(FCatalogoMesa, puJogador);
  FPainelCatalogo.DefinirAtmosfera(FAtmosfera);
  FPainelCatalogo.OnFichaInstanciada := @OnCatalogoFichaInstanciada;

  FGerenciadorTestes := TGerenciadorTestesMesa.Create;
  FGerenciadorIniciativa := TGerenciadorIniciativaMesa.Create;
  FTemPedidoAtivo := False;
  FMostrarUltimoRes := False;
  FUltimoResDispensadoId := '';
  InicializarCloudOVS;

  FBtnAbrirArmaduras := TSpeedButton.Create(Self);
  FBtnAbrirArmaduras.Parent := pnlMaletaTopo;
  FBtnAbrirArmaduras.Tag := 1;
  FBtnAbrirArmaduras.Caption := 'Armaduras (6 Zonas)';
  FBtnAbrirArmaduras.Cursor := crHandPoint;
  FBtnAbrirArmaduras.Flat := True;
  FBtnAbrirArmaduras.Transparent := False;
  FBtnAbrirArmaduras.Hint := 'Abrir painel anatômico de armaduras (6 zonas do corpo)';
  FBtnAbrirArmaduras.ShowHint := True;
  FBtnAbrirArmaduras.OnPaint := @TacticalButtonPaint;
  FBtnAbrirArmaduras.OnClick := @BtnAbrirArmadurasClick;

  FPainelArmadura := TPanelArmaduraOVS.Create(pnlInventarioRoot);
  FPainelArmadura.Parent := pnlInventarioRoot;
  FPainelArmadura.Align := alClient;
  FPainelArmadura.Visible := False;
  FPainelArmadura.OnArmaduraAlterada := @OnArmaduraAlterada;
  FPainelArmadura.OnVoltarMaleta := @OnVoltarMaletaClick;
  FPainelArmadura.Configurar(CobaiaPlayer);

  if paArmadura <> nil then
  begin
    paArmadura.Cursor := crHandPoint;
    paArmadura.Hint := 'Clique para abrir Armaduras Anatômicas (6 zonas)';
    paArmadura.ShowHint := True;
    paArmadura.OnClick := @paArmaduraClick;
  end;

  // Remove o bloco "Protocolo Médico" da UI (btnTorniqueteClick mantido no código)
  if gbAcoesMedicas <> nil then
  begin
    gbAcoesMedicas.Visible := False;
    if btnTorniquete <> nil then
      btnTorniquete.Visible := False;
    if (gbDetalhesItem <> nil) and (gbDetalhesItem.Parent <> nil) then
      gbDetalhesItem.Height := Max(240, gbDetalhesItem.Parent.ClientHeight - gbDetalhesItem.Top - 10);
  end;

  // Painel compacto de controle manual de durabilidade (visível SOMENTE no Modo Dev)
  FPnlDurabDev := TPanel.Create(gbDetalhesItem);
  FPnlDurabDev.Parent := gbDetalhesItem;
  FPnlDurabDev.Caption := '';
  FPnlDurabDev.BevelOuter := bvNone;
  FPnlDurabDev.Color := RGBToColor(24, 21, 18);
  FPnlDurabDev.ParentBackground := False;
  FPnlDurabDev.ParentColor := False;
  FPnlDurabDev.Height := 64;
  FPnlDurabDev.Width := Max(220, gbDetalhesItem.ClientWidth - 28);
  FPnlDurabDev.Left := 14;
  FPnlDurabDev.Top := btnUsarItem.Top - 72;
  FPnlDurabDev.Anchors := [akLeft, akRight, akBottom];
  FPnlDurabDev.Visible := False;
  FPnlDurabDev.OnPaint := @CardPanelPaint;

  // O título é desenhado pela faixa de cabeçalho de CardPanelPaint (sem label sobreposto)
  FLbDurabDevTit := TLabel.Create(FPnlDurabDev);
  FLbDurabDevTit.Parent := FPnlDurabDev;
  FLbDurabDevTit.Visible := False;

  FSeItemDurAtual := TSpinEdit.Create(FPnlDurabDev);
  FSeItemDurAtual.Parent := FPnlDurabDev;
  FSeItemDurAtual.MinValue := 0;
  FSeItemDurAtual.MaxValue := 99;
  FSeItemDurAtual.Left := 8;
  FSeItemDurAtual.Top := 33;
  FSeItemDurAtual.Width := 54;
  FSeItemDurAtual.Color := ColWell;
  FSeItemDurAtual.Font.Color := ColTxtPrimary;
  FSeItemDurAtual.OnChange := @SeItemDurAtualChange;

  FSeItemDurMax := TSpinEdit.Create(FPnlDurabDev);
  FSeItemDurMax.Parent := FPnlDurabDev;
  FSeItemDurMax.MinValue := 0;
  FSeItemDurMax.MaxValue := 99;
  FSeItemDurMax.Left := 68;
  FSeItemDurMax.Top := 33;
  FSeItemDurMax.Width := 54;
  FSeItemDurMax.Color := ColWell;
  FSeItemDurMax.Font.Color := ColTxtPrimary;
  FSeItemDurMax.OnChange := @SeItemDurMaxChange;

  FBtnDesgastarDev := TSpeedButton.Create(FPnlDurabDev);
  FBtnDesgastarDev.Parent := FPnlDurabDev;
  FBtnDesgastarDev.Tag := 2;
  FBtnDesgastarDev.Left := 130;
  FBtnDesgastarDev.Top := 33;
  FBtnDesgastarDev.Width := 112;
  FBtnDesgastarDev.Height := 25;
  FBtnDesgastarDev.Caption := '-1 (d100=100)';
  FBtnDesgastarDev.Cursor := crHandPoint;
  FBtnDesgastarDev.Flat := True;
  FBtnDesgastarDev.Transparent := False;
  FBtnDesgastarDev.Hint := 'Simula um 100 natural e reduz 1 de durabilidade da arma';
  FBtnDesgastarDev.ShowHint := True;
  FBtnDesgastarDev.OnPaint := @TacticalButtonPaint;
  FBtnDesgastarDev.OnClick := @BtnDesgastarDevClick;

  FBtnRevelarDurDev := TSpeedButton.Create(FPnlDurabDev);
  FBtnRevelarDurDev.Parent := FPnlDurabDev;
  FBtnRevelarDurDev.Tag := 1;
  FBtnRevelarDurDev.Left := 248;
  FBtnRevelarDurDev.Top := 33;
  FBtnRevelarDurDev.Width := Max(80, FPnlDurabDev.ClientWidth - 256);
  FBtnRevelarDurDev.Height := 25;
  FBtnRevelarDurDev.Anchors := [akTop, akLeft, akRight];
  FBtnRevelarDurDev.Caption := 'Oculta';
  FBtnRevelarDurDev.Cursor := crHandPoint;
  FBtnRevelarDurDev.Flat := True;
  FBtnRevelarDurDev.Transparent := False;
  FBtnRevelarDurDev.Hint := 'Alterna se o jogador pode ver a durabilidade da arma';
  FBtnRevelarDurDev.ShowHint := True;
  FBtnRevelarDurDev.OnPaint := @TacticalButtonPaint;
  FBtnRevelarDurDev.OnClick := @BtnRevelarDurDevClick;

  // Faixa de condicoes ativas e efeitos mecanicos (visivel somente quando houver condicao ativa)
  if (pnlTopNav <> nil) and (pnlTopNav.Parent <> nil) then
  begin
    FPnlFaixaCondicoes := TPanel.Create(Self);
    FPnlFaixaCondicoes.Parent := pnlTopNav.Parent;
    FPnlFaixaCondicoes.Align := alTop;
    FPnlFaixaCondicoes.Top := pnlTopNav.Top + pnlTopNav.Height;
    FPnlFaixaCondicoes.Height := 28;
    FPnlFaixaCondicoes.BevelOuter := bvNone;
    FPnlFaixaCondicoes.Caption := '';
    FPnlFaixaCondicoes.Color := ColSidebar;
    FPnlFaixaCondicoes.ParentBackground := False;
    FPnlFaixaCondicoes.ParentColor := False;
    FPnlFaixaCondicoes.DoubleBuffered := True;
    FPnlFaixaCondicoes.Visible := False;

    FPbFaixaCondicoes := TPaintBox.Create(FPnlFaixaCondicoes);
    FPbFaixaCondicoes.Parent := FPnlFaixaCondicoes;
    FPbFaixaCondicoes.Align := alClient;
    FPbFaixaCondicoes.OnPaint := @PbFaixaCondicoesPaint;

    // Card/faixa persistente TESTE SOLICITADO (nao modal, nao rouba foco, sem pop-up)
    FPnlTesteSolicitado := TPanel.Create(Self);
    FPnlTesteSolicitado.Parent := pnlTopNav.Parent;
    FPnlTesteSolicitado.Align := alTop;
    FPnlTesteSolicitado.Top := FPnlFaixaCondicoes.Top + FPnlFaixaCondicoes.Height + 1;
    FPnlTesteSolicitado.Height := 46;
    FPnlTesteSolicitado.BevelOuter := bvNone;
    FPnlTesteSolicitado.Caption := '';
    FPnlTesteSolicitado.Color := RGBToColor(19, 17, 19);
    FPnlTesteSolicitado.ParentBackground := False;
    FPnlTesteSolicitado.ParentColor := False;
    FPnlTesteSolicitado.DoubleBuffered := True;
    FPnlTesteSolicitado.Visible := False;

    FPbTesteSolicitado := TPaintBox.Create(FPnlTesteSolicitado);
    FPbTesteSolicitado.Parent := FPnlTesteSolicitado;
    FPbTesteSolicitado.Align := alClient;
    FPbTesteSolicitado.Cursor := crHandPoint;
    FPbTesteSolicitado.OnPaint := @PbTesteSolicitadoPaint;
    FPbTesteSolicitado.OnClick := @PbTesteSolicitadoClick;

    FBtnIrPericiaSolicitada := TSpeedButton.Create(FPnlTesteSolicitado);
    FBtnIrPericiaSolicitada.Parent := FPnlTesteSolicitado;
    FBtnIrPericiaSolicitada.Tag := 0;
    FBtnIrPericiaSolicitada.Caption := 'Ir para Perícia';
    FBtnIrPericiaSolicitada.Cursor := crHandPoint;
    FBtnIrPericiaSolicitada.Flat := True;
    FBtnIrPericiaSolicitada.Transparent := False;
    FBtnIrPericiaSolicitada.OnPaint := @TacticalButtonPaint;
    FBtnIrPericiaSolicitada.OnClick := @BtnIrPericiaSolicitadaClick;

    FBtnRolarSolicitado := TSpeedButton.Create(FPnlTesteSolicitado);
    FBtnRolarSolicitado.Parent := FPnlTesteSolicitado;
    FBtnRolarSolicitado.Tag := 1;
    FBtnRolarSolicitado.Caption := 'Rolar Teste';
    FBtnRolarSolicitado.Cursor := crHandPoint;
    FBtnRolarSolicitado.Flat := True;
    FBtnRolarSolicitado.Transparent := False;
    FBtnRolarSolicitado.OnPaint := @TacticalButtonPaint;
    FBtnRolarSolicitado.OnClick := @BtnRolarSolicitadoClick;

    FBtnDispensarResTeste := TSpeedButton.Create(FPnlTesteSolicitado);
    FBtnDispensarResTeste.Parent := FPnlTesteSolicitado;
    FBtnDispensarResTeste.Tag := 0;
    FBtnDispensarResTeste.Caption := '×';
    FBtnDispensarResTeste.Cursor := crHandPoint;
    FBtnDispensarResTeste.Flat := True;
    FBtnDispensarResTeste.Transparent := False;
    FBtnDispensarResTeste.Visible := False;
    FBtnDispensarResTeste.Hint := 'Ocultar este resultado';
    FBtnDispensarResTeste.ShowHint := True;
    FBtnDispensarResTeste.OnPaint := @TacticalButtonPaint;
    FBtnDispensarResTeste.OnClick := @BtnDispensarResTesteClick;

    // Faixa publica de iniciativa (tela do jogador: somente nome/retrato ou ???, rodada e turno atual)
    FPnlFilaIniciativa := TPanel.Create(Self);
    FPnlFilaIniciativa.Parent := pnlTopNav.Parent;
    FPnlFilaIniciativa.Align := alTop;
    FPnlFilaIniciativa.Top := FPnlTesteSolicitado.Top + FPnlTesteSolicitado.Height + 1;
    FPnlFilaIniciativa.Height := 48;
    FPnlFilaIniciativa.BevelOuter := bvNone;
    FPnlFilaIniciativa.Caption := '';
    FPnlFilaIniciativa.Color := RGBToColor(16, 17, 20);
    FPnlFilaIniciativa.ParentBackground := False;
    FPnlFilaIniciativa.ParentColor := False;
    FPnlFilaIniciativa.DoubleBuffered := True;
    FPnlFilaIniciativa.Visible := False;

    FPbFilaIniciativa := TPaintBox.Create(FPnlFilaIniciativa);
    FPbFilaIniciativa.Parent := FPnlFilaIniciativa;
    FPbFilaIniciativa.Align := alClient;
    FPbFilaIniciativa.OnPaint := @PbFilaIniciativaPaint;
  end;

  // Indicador discreto de movimento efetivo no bloco COBAIA quando condicao altera MOV (sem alterar o valor base)
  if gbIdentidade <> nil then
  begin
    FLbMovEfetivo := TLabel.Create(gbIdentidade);
    FLbMovEfetivo.Parent := gbIdentidade;
    FLbMovEfetivo.AutoSize := False;
    FLbMovEfetivo.SetBounds(14, 122, 320, 16);
    FLbMovEfetivo.Font.Name := FonteNome(fpDado);
    FLbMovEfetivo.Font.Height := -9;
    FLbMovEfetivo.Font.Style := [fsBold];
    FLbMovEfetivo.Font.Color := ColAmber;
    FLbMovEfetivo.Alignment := taLeftJustify;
    FLbMovEfetivo.Caption := '';
    FLbMovEfetivo.Visible := False;
  end;

  // Preferencia visual da interface em card proprio (fora de Condicoes e Aflicoes; nao altera regras nem MOV)
  if pnlEstadoRoot <> nil then
  begin
    FPnlPreferenciasUI := TPanel.Create(pnlEstadoRoot);
    FPnlPreferenciasUI.Parent := pnlEstadoRoot;
    FPnlPreferenciasUI.Align := alTop;
    if gbCondicoes <> nil then
      FPnlPreferenciasUI.Top := gbCondicoes.Top + gbCondicoes.Height + 10
    else
      FPnlPreferenciasUI.Top := 250;
    FPnlPreferenciasUI.Height := 68;
    FPnlPreferenciasUI.BorderSpacing.Left := 12;
    FPnlPreferenciasUI.BorderSpacing.Right := 12;
    FPnlPreferenciasUI.BorderSpacing.Top := 10;
    FPnlPreferenciasUI.BevelOuter := bvNone;
    FPnlPreferenciasUI.Caption := '';
    FPnlPreferenciasUI.Color := ColCard;
    FPnlPreferenciasUI.DoubleBuffered := True;
    FPnlPreferenciasUI.OnPaint := @CardPanelPaint;

    FChkMovReduzido := TSpeedButton.Create(FPnlPreferenciasUI);
    FChkMovReduzido.Parent := FPnlPreferenciasUI;
    FChkMovReduzido.Tag := 1;
    FChkMovReduzido.AllowAllUp := True;
    FChkMovReduzido.GroupIndex := 111;
    FChkMovReduzido.Left := 14;
    FChkMovReduzido.Top := 35;
    FChkMovReduzido.Width := 236;
    FChkMovReduzido.Height := 26;
    FChkMovReduzido.Caption := 'Reduzir animações da interface';
    FChkMovReduzido.Cursor := crHandPoint;
    FChkMovReduzido.Flat := True;
    FChkMovReduzido.Transparent := False;
    FChkMovReduzido.Down := MovimentoReduzidoAtivo;
    FChkMovReduzido.Hint := 'Desativa partículas, poeira e pulso decorativo da interface. Não afeta regras, testes nem o movimento do personagem.';
    FChkMovReduzido.ShowHint := True;
    FChkMovReduzido.OnClick := @ChkMovReduzidoClick;
    FChkMovReduzido.OnPaint := @TogglePillPaint;

    FLbPrefDesc := TLabel.Create(FPnlPreferenciasUI);
    FLbPrefDesc.Parent := FPnlPreferenciasUI;
    FLbPrefDesc.AutoSize := False;
    FLbPrefDesc.SetBounds(262, 39, 680, 18);
    FLbPrefDesc.Anchors := [akTop, akLeft, akRight];
    FLbPrefDesc.Font.Name := FonteNome(fpTexto);
    FLbPrefDesc.Font.Height := -10;
    FLbPrefDesc.Font.Color := ColTxtMuted;
    FLbPrefDesc.Caption := 'Preferência visual desta sessão — pausa somente efeitos decorativos, sem afetar regras, MOV ou o save.';
  end;

  SincronizarUIComCobaia;

  ItemSelecionado := CobaiaPlayer.ObterItemPorIndice(0);
  AtualizarDetalhesItemUI;

  // Optional CLI args for testing/previewing specific tabs, themes and window sizes
  for i := 1 to ParamCount do
  begin
    Arg := ParamStr(i);
    if Pos('--tab=', Arg) = 1 then
    begin
      TabReq := StrToIntDef(Copy(Arg, 7, 10), 0);
      if (TabReq >= 0) and (TabReq < PageControl1.PageCount) then
        PageControl1.ActivePageIndex := TabReq;
    end
    else if Pos('--size=', Arg) = 1 then
    begin
      Val := Copy(Arg, 8, 30);
      Sep := Pos('x', LowerCase(Val));
      if Sep > 0 then
      begin
        WReq := StrToIntDef(Copy(Val, 1, Sep - 1), Width);
        HReq := StrToIntDef(Copy(Val, Sep + 1, 20), Height);
        if (WReq >= 800) and (HReq >= 600) then
        begin
          Left := 0;
          Top := 0;
          Width := WReq;
          Height := HReq;
        end;
      end;
    end
    else if Pos('--demo-portrait=', Arg) = 1 then
    begin
      if CobaiaPlayer <> nil then
        CobaiaPlayer.RetratoArquivo := Copy(Arg, 17, 512);
      AtualizarRetratoCobaiaUI(True);
      SincronizarUIComCobaia;
    end
    else if Pos('--demo-char=', Arg) = 1 then
      FModoDemoChar := Trim(Copy(Arg, 13, 80))
    else if Pos('--demo-path=', Arg) = 1 then
      FModoDemoCaminho := Trim(Copy(Arg, 13, 80))
    else if Arg = '--demo-mestre' then
      DemoMestre := True
    else if Arg = '--demo-armadura' then
      DemoArmadura := True
    else if Arg = '--demo-dev' then
    begin
      FModoDevAtivo := True;
      AtualizarDetalhesItemUI;
    end
    else if Arg = '--demo-critico' then
    begin
      if CobaiaPlayer <> nil then
      begin
        CobaiaPlayer.VidaAtual := 1;
        SincronizarUIComCobaia;
      end;
    end
    else if Arg = '--demo-rot' then
    begin
      if CobaiaPlayer <> nil then
      begin
        // Rotaciona item 4x1 (ex.: Escopeta Tatica) para 1x4 para validacao visual
        for VagaX := 0 to CobaiaPlayer.QuantidadeItens - 1 do
        begin
          It := CobaiaPlayer.ObterItemPorIndice(VagaX);
          if (It <> nil) and (It.Largura = 4) and (It.Altura = 1) then
          begin
            It.Largura := 1;
            It.Altura := 4;
            It.SlotX := 4;
            It.SlotY := 1;
            It.Rotacionado := True;
            ItemSelecionado := It;
            Break;
          end;
        end;
      end;
    end
    else if Arg = '--demo-colisao-rot' then
    begin
      if CobaiaPlayer <> nil then
      begin
        // Reproduz cenario exato do Renan: Pistola 9mm de pe (1x2) em (0,0) e Escopeta deitada (4x1) em (1,0)
        ItPist := nil;
        ItEsc := nil;
        for VagaX := 0 to CobaiaPlayer.QuantidadeItens - 1 do
        begin
          It := CobaiaPlayer.ObterItemPorIndice(VagaX);
          if It = nil then Continue;
          if Pos('Pistola', It.Nome) > 0 then
            ItPist := It
          else if Pos('Escopeta', It.Nome) > 0 then
            ItEsc := It
          else
          begin
            It.SlotX := 0;
            It.SlotY := 4;
          end;
        end;
        if ItPist <> nil then
        begin
          ItPist.Largura := 1;
          ItPist.Altura := 2;
          ItPist.SlotX := 0;
          ItPist.SlotY := 0;
          ItPist.Rotacionado := True;
        end;
        if ItEsc <> nil then
        begin
          ItEsc.Largura := 4;
          ItEsc.Altura := 1;
          ItEsc.SlotX := 1;
          ItEsc.SlotY := 0;
          ItEsc.Rotacionado := False;
        end;
        if ItPist <> nil then
        begin
          ItemSelecionado := ItPist;
          if not CobaiaPlayer.TentarRotacionarItem(ItPist, MotivoRot) then
            lbItemFeedback.Caption := Format('Rotação recusada (%s): %s', [ItPist.Nome, MotivoRot]);
          AtualizarDetalhesItemUI;
        end;
      end;
    end
    else if Pos('--demo-cond=', Arg) = 1 then
    begin
      if CobaiaPlayer <> nil then
      begin
        ListaDemo := TStringList.Create;
        try
          ListaDemo.Delimiter := ',';
          ListaDemo.StrictDelimiter := True;
          ListaDemo.DelimitedText := Copy(Arg, 13, 255);
          for jDemo := 0 to ListaDemo.Count - 1 do
            if TextoParaCondicao(Trim(ListaDemo[jDemo]), CondDemo) then
              CobaiaPlayer.DefinirCondicao(CondDemo, True);
        finally
          ListaDemo.Free;
        end;
        AtualizarCondicoesUI;
      end;
    end
    else if Arg = '--demo-tarja' then
    begin
      if CobaiaPlayer <> nil then
      begin
        CobaiaPlayer.LimparDocumentos;
        CobaiaPlayer.AddDocumento('Documento Bloqueado — Exemplo',
          'assets/marca/efugio_emblema.png', True);
        CobaiaPlayer.AddDocumento('Registro Público — Emblema OVS',
          'assets/marca/efugio_emblema.png', False);
        // Bloqueia 6 slots inferiores da maleta (sem revelar conteudo)
        for VagaY := 8 to 9 do
          for VagaX := 2 to 4 do
            CobaiaPlayer.DefinirSlotBloqueado(VagaX, VagaY, True);
      end;
    end
    else if Pos('--demo-pulso-nivel=', Arg) = 1 then
    begin
      FDemoPulsoNivel := EnsureRange(StrToIntDef(Copy(Arg, 20, 4), 0), 0, 2);
      FMaletaPulsoNivel := FDemoPulsoNivel;
    end;
  end;

  if DemoMestre and Assigned(FPainelCloud) then
    FPainelCloud.CarregarDemoMestre;

  AtualizarPermissaoEdicaoAtributos;

  // Selecoes opcionais pos-sincronizacao (validacao visual sem spoiler)
  for i := 1 to ParamCount do
  begin
    Arg := ParamStr(i);
    if Pos('--demo-doc-idx=', Arg) = 1 then
    begin
      VagaX := StrToIntDef(Copy(Arg, 16, 10), -1);
      if (lbDocumentos <> nil) and (VagaX >= 0) and (VagaX < lbDocumentos.Items.Count) then
      begin
        lbDocumentos.ItemIndex := VagaX;
        lbDocumentosClick(nil);
      end;
    end
    else if (Arg = '--demo-cat-oculto') and Assigned(FPainelCatalogo) then
      FPainelCatalogo.SelecionarPrimeiroComHabilidadeOculta
    else if (Pos('--demo-cat-id=', Arg) = 1) and Assigned(FPainelCatalogo) then
      FPainelCatalogo.SelecionarPorId(Copy(Arg, 15, 80))
    else if (Arg = '--demo-teste-solicitado') and Assigned(FGerenciadorTestes) then
    begin
      FGerenciadorTestes.SolicitarTeste(ObterUidJogadorAtual, CobaiaPlayer.Nome, 'Encontrar',
        False, 1, True, 'Inspecionar fresta do armário metálico', True, osManual);
      FGerenciadorTestes.SolicitarTeste(ObterUidJogadorAtual, CobaiaPlayer.Nome, 'Esquiva',
        False, -1, False, 'Contexto privado oculto do Mestre', False, osManual);
      AtualizarBannerTesteSolicitadoUI;
    end
    else if (Arg = '--demo-mestre-log') and Assigned(FPainelCloud) then
      FPainelCloud.CarregarExemploLogDev
    else if (Arg = '--demo-iniciativa-mestre') and Assigned(FPainelCloud) then
    begin
      FDemoIniciativaMestre := True;
      FPainelCloud.CarregarExemploIniciativaDev;
    end
    else if (Arg = '--demo-iniciativa-jogador') and Assigned(FGerenciadorIniciativa) then
    begin
      FGerenciadorIniciativa.LimparTudo;
      FGerenciadorIniciativa.AdicionarParticipante('', 'Presença Oculta', '', True, True, 11.0, 70);
      FGerenciadorIniciativa.AdicionarParticipante('uid-demo-katya', 'Cobaia #12', '', False, False, 10.0, 55);
      FGerenciadorIniciativa.AdicionarParticipante(ObterUidJogadorAtual, CobaiaPlayer.Nome, '', False, False, 9.0, 65);
      FGerenciadorIniciativa.AdicionarParticipante('', 'Guarda do Corredor', '', True, False, 8.0, 50);
      FGerenciadorIniciativa.FecharEOrdenarComDisponiveis;
      FGerenciadorIniciativa.ProximoTurno;
      FFilaIniciativaPublica := FGerenciadorIniciativa.ObterFilaPublicaParaJogador(ObterUidJogadorAtual);
      FGerenciadorIniciativa.LimparTudo;
      FGerenciadorIniciativa.AplicarFilaPublicaRemota(FFilaIniciativaPublica);
      AtualizarFilaIniciativaUI;
    end;
  end;

  if Assigned(FPnlDurabDev) then
    AplicarTemaControle(FPnlDurabDev);
  if Assigned(FPainelArmadura) then
    AplicarTemaControle(FPainelArmadura);
  if Assigned(FPainelCloud) then
    AplicarTemaControle(FPainelCloud);
  if Assigned(FPainelCatalogo) then
    AplicarTemaControle(FPainelCatalogo);

  if DemoArmadura and Assigned(FPainelArmadura) then
  begin
    PageControl1.ActivePageIndex := 1;
    FPainelArmadura.CarregarDemoArmaduras;
    AlternarModoArmadura(True);
  end;

  if FModoDemoChar <> '' then
  begin
    Tpl := FCatalogoMesa.BuscarTemplate(FModoDemoChar);
    if Tpl <> nil then
    begin
      Tpl.AplicarEmCobaia(CobaiaPlayer, 'Demo OVS', '', FModoDemoCaminho, '');
      if CobaiaPlayer.QuantidadeItens = 0 then
      begin
        if CobaiaPlayer.EncontrarVaga(2, 1, VagaX, VagaY) then
        begin
          CobaiaPlayer.AddItem('Pistola 9mm', 2, 1, VagaX, VagaY, RGBToColor(62, 74, 90), 'assets/itens/armas-de-fogo/pistola.png');
          It := CobaiaPlayer.ObterItemNaPosicao(VagaX, VagaY);
          if It <> nil then begin It.Equipado := True; It.MunicaoAtual := 12; It.MunicaoMax := 15; end;
        end;
        if CobaiaPlayer.EncontrarVaga(2, 2, VagaX, VagaY) then
        begin
          CobaiaPlayer.AddItem('Kit Cirúrgico', 2, 2, VagaX, VagaY, RGBToColor(46, 92, 66), 'assets/itens/cura/kit.png');
          It := CobaiaPlayer.ObterItemNaPosicao(VagaX, VagaY);
          if It <> nil then It.Quantidade := 2;
        end;
        if CobaiaPlayer.EncontrarVaga(4, 1, VagaX, VagaY) then
        begin
          CobaiaPlayer.AddItem('Escopeta Tática', 4, 1, VagaX, VagaY, RGBToColor(96, 68, 46), 'assets/itens/armas-de-fogo/espingarda.png');
          It := CobaiaPlayer.ObterItemNaPosicao(VagaX, VagaY);
          if It <> nil then begin It.MunicaoAtual := 4; It.MunicaoMax := 6; end;
        end;
      end;
      AtualizarRetratoCobaiaUI(True);
      SincronizarUIComCobaia;
      ItemSelecionado := CobaiaPlayer.ObterItemPorIndice(0);
      AtualizarDetalhesItemUI;
    end;
  end;

  AplicarTemaPersonagemAtual;

  OrganizarLayoutLateral;
  OrganizarLayoutPericias;
  ReposicionarTopoMaleta;
  CalcularGeometriaMaleta;
  if Assigned(FPainelCatalogo) then
    FPainelCatalogo.AtualizarLayout;

  tmrPulso.Interval := 40;
  tmrPulso.Enabled := True;

  for i := 1 to ParamCount do
    if ParamStr(i) = '--bench-maleta' then
    begin
      ExecutarBenchmarkMaleta;
      Application.Terminate;
      Break;
    end;
end;

procedure TForm1.ExecutarBenchmarkMaleta;
var
  SL: TStringList;
  SR, SRSub: TSearchRec;
  BaseDir, SubDir, Rel: string;
  It: TItem;
  i, Col, Row, PaintsDrag, PrevCol, PrevRow: Integer;
  T0, T1, TAbrir, TPaint100, TDrag100: QWord;
  NeedPaint: Boolean;
begin
  if CobaiaPlayer = nil then Exit;
  SL := TStringList.Create;
  try
    BaseDir := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'assets' + PathDelim + 'itens' + PathDelim;
    if FindFirst(BaseDir + '*', faDirectory, SRSub) = 0 then
    begin
      repeat
        if ((SRSub.Attr and faDirectory) <> 0) and (SRSub.Name <> '.') and (SRSub.Name <> '..') then
        begin
          SubDir := BaseDir + SRSub.Name + PathDelim;
          if FindFirst(SubDir + '*.png', faAnyFile, SR) = 0 then
          begin
            repeat
              Rel := 'assets/itens/' + SRSub.Name + '/' + SR.Name;
              SL.Add(Rel);
            until (FindNext(SR) <> 0) or (SL.Count >= 8);
            FindClose(SR);
          end;
        end;
      until (FindNext(SRSub) <> 0) or (SL.Count >= 8);
      FindClose(SRSub);
    end;

    // Popula maleta com 8 itens genericos (sem spoilers) usando PNGs reais
    while CobaiaPlayer.QuantidadeItens > 0 do
      CobaiaPlayer.RemoverItem(CobaiaPlayer.ObterItemPorIndice(0));
    Col := 0;
    Row := 0;
    for i := 0 to SL.Count - 1 do
    begin
      NeedPaint := False;
      for Row := 0 to CobaiaPlayer.MaletaLinhas - 1 do
      begin
        for Col := 0 to CobaiaPlayer.MaletaColunas - 1 do
          if CobaiaPlayer.EspacoLivre(2, 1, Col, Row, nil) then
          begin
            NeedPaint := True;
            Break;
          end;
        if NeedPaint then Break;
      end;
      if not NeedPaint then Break;
      CobaiaPlayer.AddItem(Format('Item #%d', [i + 1]), 2, 1, Col, Row, TokSangue, SL[i]);
    end;

    // 1. Mede abertura / troca de aba 0 -> 1 + primeiro paint (com carga de PNGs)
    PageControl1.ActivePageIndex := 0;
    Application.ProcessMessages;
    LimparCacheImagens;
    T0 := GetTickCount64;
    PageControl1.ActivePageIndex := 1;
    PageControl1Change(PageControl1);
    pbMaletaPaint(pbMaleta);
    T1 := GetTickCount64;
    TAbrir := T1 - T0;

    // 2. Mede 100 repaints consecutivos da maleta (com cache de imagens aquecido)
    T0 := GetTickCount64;
    for i := 1 to 100 do
      pbMaletaPaint(pbMaleta);
    T1 := GetTickCount64;
    TPaint100 := T1 - T0;

    // 3. Simula 100 movimentos de 1px durante drag horizontal sobre a maleta
    ItemSegurado := CobaiaPlayer.ObterItemPorIndice(0);
    PaintsDrag := 0;
    PrevCol := -1;
    PrevRow := -1;
    T0 := GetTickCount64;
    for i := 0 to 99 do
    begin
      if not PontoParaSlotMaleta(FMaletaOriginX + 8 + i, FMaletaOriginY + 8, Col, Row) then
      begin
        Col := -1; Row := -1;
      end;
      NeedPaint := (Col <> PrevCol) or (Row <> PrevRow);
      PrevCol := Col;
      PrevRow := Row;
      FMaletaHoverCol := Col;
      FMaletaHoverRow := Row;
      if NeedPaint then
      begin
        Inc(PaintsDrag);
        pbMaletaPaint(pbMaleta);
      end;
    end;
    T1 := GetTickCount64;
    TDrag100 := T1 - T0;
    ItemSegurado := nil;

    WriteLn(Format('BENCH_MALETA itens=%d abrir_ms=%d paint100_ms=%d paint_avg_ms=%.2f drag100_paints=%d drag100_ms=%d',
      [CobaiaPlayer.QuantidadeItens, TAbrir, TPaint100, TPaint100 / 100.0, PaintsDrag, TDrag100]));
  finally
    SL.Free;
  end;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  if Assigned(tmrCloudSync) then tmrCloudSync.Enabled := False;
  if Assigned(FCloudCliente) then FCloudCliente.Free;
  if Assigned(FAtmosfera) then FAtmosfera.Free;
  if Assigned(FGerenciadorTestes) then FGerenciadorTestes.Free;
  if Assigned(FGerenciadorIniciativa) then FGerenciadorIniciativa.Free;
  if Assigned(FBufVital) then FBufVital.Free;
  if Assigned(FBufRetrato) then FBufRetrato.Free;
  if Assigned(FBufMaleta) then FBufMaleta.Free;
  if Assigned(FBufMaletaFundo) then FBufMaletaFundo.Free;
  LimparCacheImagens;
  CacheImagensItens.Free;
  if Assigned(FCacheRealceItens) then FCacheRealceItens.Free;
  if Assigned(FCacheDimAlfaItens) then FCacheDimAlfaItens.Free;
  if Assigned(FPicRetratoAtual) then FPicRetratoAtual.Free;
  if Assigned(FPicEmblemaIcone) then FPicEmblemaIcone.Free;
  if Assigned(FPicEmblemaDark) then FPicEmblemaDark.Free;
  if Assigned(FPicEmblemaWatermark) then FPicEmblemaWatermark.Free;
  if Assigned(FCatalogoMesa) then
    FCatalogoMesa.Free;
  if Assigned(CobaiaPlayer) then
    CobaiaPlayer.Free;
  CaminhosDocs.Free;
end;

procedure TForm1.CarregarAssetsMarca;
  procedure CarregarAsset(Pic: TPicture; const Rel: string);
  var
    Cand: string;
  begin
    if Pic = nil then Exit;
    Pic.Clear;
    Cand := '';
    if CobaiaPlayer <> nil then
      Cand := CobaiaPlayer.ResolverCaminhoAsset(Rel);
    if (Cand = '') or (not FileExists(Cand)) then
      Cand := ExtractFilePath(ParamStr(0)) + StringReplace(Rel, '/', PathDelim, [rfReplaceAll]);
    if (Cand = '') or (not FileExists(Cand)) then
      Cand := GetCurrentDir + PathDelim + StringReplace(Rel, '/', PathDelim, [rfReplaceAll]);
    if FileExists(Cand) then
    begin
      try
        Pic.LoadFromFile(Cand);
      except
        Pic.Clear;
      end;
    end;
  end;
begin
  CarregarAsset(FPicEmblemaIcone, 'assets/marca/efugio_emblema_solido.png');
  CarregarAsset(FPicEmblemaDark, 'assets/marca/efugio_emblema_dark.png');
  CarregarAsset(FPicEmblemaWatermark, 'assets/marca/efugio_watermark.png');
end;

procedure TForm1.AtualizarRetratoCobaiaUI(Forcar: Boolean = False);
var
  Caminho, Resolvido: string;
begin
  if FPicRetratoAtual = nil then Exit;
  Caminho := '';
  if CobaiaPlayer <> nil then
    Caminho := Trim(CobaiaPlayer.ObterRetratoEfetivo);

  if (not Forcar) and SameText(Caminho, FRetratoCarregadoPath) then
  begin
    if pbRetratoCobaia <> nil then
      pbRetratoCobaia.Invalidate;
    Exit;
  end;

  FRetratoCarregadoPath := Caminho;
  FPicRetratoAtual.Clear;

  if Caminho <> '' then
  begin
    Resolvido := '';
    if FileExists(Caminho) then
      Resolvido := Caminho
    else if CobaiaPlayer <> nil then
      Resolvido := CobaiaPlayer.ResolverCaminhoAsset(Caminho);
    if (Resolvido = '') or (not FileExists(Resolvido)) then
      Resolvido := ExtractFilePath(ParamStr(0)) + StringReplace(Caminho, '/', PathDelim, [rfReplaceAll]);
    if (Resolvido = '') or (not FileExists(Resolvido)) then
      Resolvido := GetCurrentDir + PathDelim + StringReplace(Caminho, '/', PathDelim, [rfReplaceAll]);

    if FileExists(Resolvido) then
    begin
      try
        FPicRetratoAtual.LoadFromFile(Resolvido);
      except
        FPicRetratoAtual.Clear;
      end;
    end;
  end;

  if pbRetratoCobaia <> nil then
    pbRetratoCobaia.Invalidate;
end;

procedure TForm1.OrganizarLayoutLateral;
begin
  if pnlLateral = nil then Exit;

  if pbRetratoCobaia <> nil then
    pbRetratoCobaia.SetBounds(8, 4, 104, 104);

  pbVital.Align := alNone;
  pbVital.SetBounds(118, 0, Max(120, pnlLateral.ClientWidth - 118), 112);

  Label1.Top := 121;
  pbVida.Top := 121;
  seVidaAtual.Top := 118;
  Label2.Top := 121;
  seVidaMax.Top := 118;

  Label3.Top := 149;
  pbSanidade.Top := 149;
  seSanAtual.Top := 146;
  Label4.Top := 149;
  seSanMax.Top := 146;

  paArmadura.SetBounds(10, 174, 350, 86);
  laCON.Top := 32; seResCON.Top := 52;
  laCRB.Top := 32; seResCRB.Top := 52;
  laFIS.Top := 32; seResFIS.Top := 52;
  laCOR.Top := 32; seResCOR.Top := 52;
  laPER.Top := 32; seResPER.Top := 52;

  gbIdentidade.SetBounds(10, 266, 350, 141);
  laNome.Top := 38; edNome.Top := 34;
  laJogador.Top := 69; edJogador.Top := 65; laTendencia.Top := 69; cbTendencia.Top := 65;
  // Potencial Existente e escala de ameaca do Mestre para criaturas/NPCs (removido da ficha da cobaia)
  if laPotencial <> nil then laPotencial.Visible := False;
  if edPotencial <> nil then
  begin
    edPotencial.Visible := False;
    edPotencial.Enabled := False;
    edPotencial.TabStop := False;
  end;
  laCorpo.Top := 100; seCorpo.Top := 96; laMovimento.Top := 100; seMovimento.Top := 96;

  gbCombate.SetBounds(10, 413, 350, 180);
  laDano.Top := 38; seQtdDano.Top := 34; cbTipoDano.Top := 34;
  btnAplicarDano.Top := 64; btnCurarPV.Top := 64;
  laSanDelta.Top := 108; seQtdSan.Top := 104; cbTipoTrauma.Top := 104;
  btnPerderPS.Top := 134; btnRecuperarPS.Top := 134;

  pnlLateralBotoes.Height := 46;
  btnSalvar.Top := 6;
  btnCarregar.Top := 6;
  btnNovo.Top := 6;
end;

procedure TForm1.PnlLateralPaint(Sender: TObject);
var
  W, H: Integer;
begin
  W := pnlLateral.ClientWidth;
  H := pnlLateral.ClientHeight;
  with pnlLateral.Canvas do
  begin
    Brush.Color := ColSidebar;
    FillRect(0, 0, W, H);

    Brush.Color := RGBToColor(7, 8, 10);
    FillRect(0, 0, W, 112);

    Pen.Color := ColBorder;
    MoveTo(0, 112);
    LineTo(W, 112);
    MoveTo(W - 1, 0);
    LineTo(W - 1, H);
  end;
end;

procedure TForm1.pbRetratoCobaiaPaint(Sender: TObject);
var
  W, H, AreaW, AreaH, DrawW, DrawH, DX, DY, SavedDC: Integer;
  PicUso: TPicture;
  ImgR, TagR: TRect;
  BdrCol, TagTxtCol: TColor;
  EmObito, Critico, TemRetrato: Boolean;
  TagTxt: string;
  TS: TTextStyle;
  Canv: TCanvas;
begin
  if pbRetratoCobaia = nil then Exit;
  W := pbRetratoCobaia.Width;
  H := pbRetratoCobaia.Height;
  if (W <= 4) or (H <= 4) then Exit;

  if Assigned(FBufRetrato) then
  begin
    if (FBufRetrato.Width <> W) or (FBufRetrato.Height <> H) then
      FBufRetrato.SetSize(W, H);
    Canv := FBufRetrato.Canvas;
  end
  else
    Canv := pbRetratoCobaia.Canvas;

  EmObito := (CobaiaPlayer <> nil) and
    (CobaiaPlayer.TemCondicao(condMorto) or ((CobaiaPlayer.VidaAtual <= 0) and (CobaiaPlayer.VidaMax > 0)));
  Critico := (CobaiaPlayer <> nil) and
    ((CobaiaPlayer.VidaAtual <= 1) or CobaiaPlayer.TemCondicao(condMorrendo));

  if FRetratoHover then
    BdrCol := ColCrimsonBright
  else if EmObito or Critico then
    BdrCol := ColCrimson
  else
    BdrCol := ColCrimsonDark;

  TemRetrato := (FPicRetratoAtual <> nil) and (FPicRetratoAtual.Graphic <> nil) and (not FPicRetratoAtual.Graphic.Empty);
  if TemRetrato then
    PicUso := FPicRetratoAtual
  else
    PicUso := FPicEmblemaDark;

  with Canv do
  begin
    Brush.Style := bsSolid;
    Brush.Color := ColWell;
    Pen.Color := BdrCol;
    Rectangle(0, 0, W, H);

    ImgR := Classes.Rect(3, 3, W - 3, H - 18);

    // Partículas desenhadas ATRÁS do retrato com recorte dentro de ImgR
    if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
    begin
      SavedDC := SaveDC(Handle);
      try
        IntersectClipRect(Handle, ImgR.Left, ImgR.Top, ImgR.Right, ImgR.Bottom);
        FAtmosfera.Desenhar(Canv, ImgR, 0.60);
      finally
        RestoreDC(Handle, SavedDC);
      end;
    end;

    if (PicUso <> nil) and (PicUso.Width > 0) and (PicUso.Height > 0) then
    begin
      AreaW := ImgR.Right - ImgR.Left;
      AreaH := ImgR.Bottom - ImgR.Top;
      if (PicUso.Width * AreaH) >= (AreaW * PicUso.Height) then
      begin
        DrawW := AreaW;
        DrawH := Max(1, Round(AreaW * (PicUso.Height / PicUso.Width)));
      end
      else
      begin
        DrawH := AreaH;
        DrawW := Max(1, Round(AreaH * (PicUso.Width / PicUso.Height)));
      end;
      DX := ImgR.Left + (AreaW - DrawW) div 2;
      DY := ImgR.Top + (AreaH - DrawH) div 2;
      StretchDraw(Classes.Rect(DX, DY, DX + DrawW, DY + DrawH), PicUso.Graphic);
    end;

    // Retículas carmim nos cantos internos do portrait
    Pen.Color := ColCrimsonBright;
    MoveTo(3, 9); LineTo(3, 3); LineTo(9, 3);
    MoveTo(W - 9, 3); LineTo(W - 3, 3); LineTo(W - 3, 9);
    MoveTo(3, H - 24); LineTo(3, H - 18); LineTo(9, H - 18);
    MoveTo(W - 9, H - 18); LineTo(W - 3, H - 18); LineTo(W - 3, H - 24);

    TagR := Classes.Rect(2, H - 17, W - 2, H - 2);
    Brush.Style := bsSolid;
    Brush.Color := RGBToColor(10, 10, 13);
    FillRect(TagR);
    Pen.Color := ColCrimson;
    MoveTo(TagR.Left, TagR.Top);
    LineTo(TagR.Right, TagR.Top);

    TagTxtCol := ColCrimsonText;
    if FRetratoHover then
      TagTxt := 'TROCAR RETRATO'
    else if (CobaiaPlayer <> nil) and (Trim(CobaiaPlayer.RetratoEstado) <> '') then
      TagTxt := UTF8UpperCase(Trim(CobaiaPlayer.RetratoEstado))
    else if EmObito then
      TagTxt := 'ÓBITO'
    else if Critico then
      TagTxt := 'CRÍTICO'
    else if (CobaiaPlayer <> nil) and CobaiaPlayer.TemCondicao(condEnlouquecido) then
    begin
      TagTxt := 'ENLOUQUECIDO';
      TagTxtCol := ColSanBlue;
    end
    else if TemRetrato then
    begin
      TagTxt := 'RETRATO // OVS';
      TagTxtCol := ColTxtMuted;
    end
    else
      TagTxt := 'EFÚGIO // OVS';

    Brush.Style := bsClear;
    Font.Name := FonteNome(fpDisplay);
    Font.Height := -9;
    Font.Style := [fsBold];
    Font.Color := TagTxtCol;
    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;
    TextRect(TagR, TagR.Left + 2, TagR.Top, TagTxt, TS);
    Brush.Style := bsSolid;
  end;

  if Assigned(FBufRetrato) then
    pbRetratoCobaia.Canvas.Draw(0, 0, FBufRetrato);
end;

procedure TForm1.pbRetratoCobaiaClick(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  if ExecutarDialogoPortraitOVS(Self, CobaiaPlayer, ExtractFilePath(ParamStr(0)), FPicEmblemaDark) then
  begin
    CobaiaPlayer.RegistrarHistorico('Portrait da cobaia atualizado');
    AtualizarRetratoCobaiaUI(True);
    SincronizarUIComCobaia;
  end;
end;

procedure TForm1.pbRetratoCobaiaMouseEnter(Sender: TObject);
begin
  if not FRetratoHover then
  begin
    FRetratoHover := True;
    if pbRetratoCobaia <> nil then
      pbRetratoCobaia.Invalidate;
  end;
end;

procedure TForm1.pbRetratoCobaiaMouseLeave(Sender: TObject);
begin
  if FRetratoHover then
  begin
    FRetratoHover := False;
    if pbRetratoCobaia <> nil then
      pbRetratoCobaia.Invalidate;
  end;
end;

procedure TForm1.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  NovaLarg, NovaAlt, CandC, CandR: Integer;
  Motivo: string;
begin
  if (ActiveControl <> nil) and (ActiveControl is TCustomEdit) then
    FUltimaDigitacaoTick := GetTickCount64;

  if (Key = VK_R) or (Key = VK_SPACE) then
  begin
    if (ItemSegurado <> nil) and (CobaiaPlayer <> nil) then
    begin
      NovaLarg := FDragAlt;
      NovaAlt := FDragLarg;

      // Valida o footprint girado completo sem deslocar/empurrar sobre outros itens:
      // se o ponteiro ainda esta na celula de origem (ou fora da maleta), testa exatamente (OrigemX, OrigemY).
      if (FMaletaHoverCol < 0) or (FMaletaHoverRow < 0) or
         ((FMaletaHoverCol - FMaletaDragOffCol = OrigemX) and (FMaletaHoverRow - FMaletaDragOffRow = OrigemY)) then
      begin
        CandC := OrigemX;
        CandR := OrigemY;
      end
      else
      begin
        CandC := FMaletaHoverCol - Min(FMaletaDragOffCol, Max(0, NovaLarg - 1));
        CandR := FMaletaHoverRow - Min(FMaletaDragOffRow, Max(0, NovaAlt - 1));
      end;

      if CobaiaPlayer.EspacoLivre(NovaLarg, NovaAlt, CandC, CandR, ItemSegurado) then
      begin
        FDragLarg := NovaLarg;
        FDragAlt := NovaAlt;
        FDragRot := not FDragRot;
      end
      else
        lbItemFeedback.Caption := Format('Não há espaço livre para girar %s nesta posição.', [ItemSegurado.Nome]);

      Key := 0;
      pbMaleta.Invalidate;
    end
    else if (ItemSegurado = nil) and (ItemSelecionado <> nil) and (CobaiaPlayer <> nil) and
            (PageControl1 <> nil) and (PageControl1.ActivePageIndex = 1) and
            (not (ActiveControl is TCustomEdit)) then
    begin
      if CobaiaPlayer.TentarRotacionarItem(ItemSelecionado, Motivo) then
      begin
        lbItemFeedback.Caption := Format('%s girado (%dx%d).',
          [ItemSelecionado.Nome, ItemSelecionado.Largura, ItemSelecionado.Altura]);
        AtualizarDetalhesItemUI;
      end
      else
        lbItemFeedback.Caption := Format('Rotação recusada (%s): %s', [ItemSelecionado.Nome, Motivo]);

      Key := 0;
      pbMaleta.Invalidate;
    end;
  end
  else if (Key = VK_ESCAPE) and (ItemSegurado <> nil) then
  begin
    ItemSegurado := nil;
    AtualizarDetalhesItemUI;
    pbMaleta.Invalidate;
  end;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  OrganizarLayoutLateral;
  OrganizarLayoutPericias;
  ReposicionarTopoMaleta;
  ReposicionarBannerTesteSolicitado;
  CalcularGeometriaMaleta;
  if Assigned(FPainelCatalogo) then
    FPainelCatalogo.AtualizarLayout;
  if Assigned(FPainelArmadura) then
    FPainelArmadura.AtualizarLayout;
  pnlLateral.Invalidate;
  if pbRetratoCobaia <> nil then
    pbRetratoCobaia.Invalidate;
  AtualizarFaixaCondicoesUI;
  pbTopNav.Invalidate;
  pbMaleta.Invalidate;
end;

procedure TForm1.ScrollBox1Resize(Sender: TObject);
begin
  OrganizarLayoutPericias;
end;

procedure TForm1.laResPERChange(Sender: TObject);
begin

end;

procedure TForm1.lbDocumentosClick(Sender: TObject);
var
  IndexClicado: Integer;
  NomeDoArquivo, Resolvido: string;
  Doc: TDocumento;
begin
  IndexClicado := lbDocumentos.ItemIndex;

  if IndexClicado >= 0 then
  begin
    Doc := nil;
    if CobaiaPlayer <> nil then
      Doc := CobaiaPlayer.ObterDocumento(IndexClicado);

    // Spoiler blindado: se bloqueado na visao do jogador, nunca carrega imagem real nem caminho
    if (Doc <> nil) and Doc.Bloqueado and (not PodeEditarAtributos) then
    begin
      FDocSelecionadoBloqueado := True;
      imgDocumento.Picture.Clear;
      imgDocumento.Visible := False;
      pnlDocViewer.Invalidate;
      Exit;
    end;

    FDocSelecionadoBloqueado := False;
    imgDocumento.Visible := True;
    NomeDoArquivo := CaminhosDocs[IndexClicado];
    if CobaiaPlayer <> nil then
      Resolvido := CobaiaPlayer.ResolverCaminhoAsset(NomeDoArquivo)
    else
      Resolvido := '';

    if (Resolvido <> '') and FileExists(Resolvido) then
      imgDocumento.Picture.LoadFromFile(Resolvido)
    else
    begin
      imgDocumento.Picture.Clear;
      ShowMessage('Imagem não encontrada (buscado na pasta do jogo e da ficha): ' + NomeDoArquivo);
    end;
    pnlDocViewer.Invalidate;
  end;
end;

procedure TForm1.miDescartarClick(Sender: TObject);
begin
  if ItemAlvoMenu <> nil then
  begin
    if ItemSelecionado = ItemAlvoMenu then
      ItemSelecionado := nil;
    CobaiaPlayer.RemoverItem(ItemAlvoMenu);

    ItemAlvoMenu := nil;

    AtualizarDetalhesItemUI;
    pbMaleta.Invalidate;
  end;
end;

procedure TForm1.PageControl1Change(Sender: TObject);
begin
  pbTopNav.Invalidate;
  if PageControl1.ActivePageIndex = 0 then
  begin
    OrganizarLayoutPericias;
    AtualizarPermissaoEdicaoAtributos;
  end
  else if PageControl1.ActivePageIndex = 1 then
  begin
    ReposicionarTopoMaleta;
    CalcularGeometriaMaleta;
    pbMaleta.Invalidate;
    if Assigned(FPainelArmadura) and FModoArmaduraAtivo then
    begin
      FPainelArmadura.AtualizarLayout;
      FPainelArmadura.AtualizarDados;
    end;
  end
  else if (PageControl1.ActivePageIndex = 4) and Assigned(FPainelCatalogo) then
    FPainelCatalogo.AtualizarLayout
  else if (PageControl1.ActivePageIndex = 5) and Assigned(FPainelCloud) then
  begin
    FPainelCloud.AplicarTema(FTemaAtual);
    if FCloudCliente.ConectadoNaMesa then
      FPainelCloud.ExecutarSincronizacaoCompleta(True);
  end;
end;

procedure TForm1.pbVitalMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
const
  DEV_MODE_SENHA = 'anastaelsebas';
var
  Agora: QWord;
  Senha: string;
begin
  if Button <> mbLeft then Exit;
  // Gatilho discreto: 3 cliques rápidos na faixa superior "VITAL // OVS"
  if (Y > 24) or (X > 135) then
  begin
    FDevClickCount := 0;
    Exit;
  end;

  Agora := GetTickCount64;
  if (FDevLastClickTick = 0) or ((Agora - FDevLastClickTick) > 650) then
    FDevClickCount := 1
  else
    Inc(FDevClickCount);
  FDevLastClickTick := Agora;

  if FDevClickCount >= 3 then
  begin
    FDevClickCount := 0;
    if FModoDevAtivo then
    begin
      FModoDevAtivo := False;
      if Assigned(FPainelCatalogo) then
        FPainelCatalogo.DefinirModoDev(False);
      if Assigned(FPainelCloud) then
        FPainelCloud.DefinirModoDev(False);
      if Assigned(FBtnSalvarBaseDev) then
        FBtnSalvarBaseDev.Visible := False;
      if pnlRolagem <> nil then
        pnlRolagem.Invalidate;
      if pbVital <> nil then
        pbVital.Invalidate;
      AtualizarDetalhesItemUI;
      AtualizarPermissaoEdicaoAtributos;
      if pbMaleta <> nil then
        pbMaleta.Invalidate;
      ShowMessage('Modo Dev desativado.');
      Exit;
    end;

    Senha := PasswordBox('Acesso Restrito // OVS', 'Digite a senha de desenvolvedor:');
    if Trim(Senha) = DEV_MODE_SENHA then
    begin
      FModoDevAtivo := True;
      if Assigned(FPainelCatalogo) then
        FPainelCatalogo.DefinirModoDev(True);
      if Assigned(FPainelCloud) then
        FPainelCloud.DefinirModoDev(True);
      if Assigned(FBtnSalvarBaseDev) then
        FBtnSalvarBaseDev.Visible := True;
      if pnlRolagem <> nil then
        pnlRolagem.Invalidate;
      if pbVital <> nil then
        pbVital.Invalidate;
      AtualizarDetalhesItemUI;
      AtualizarPermissaoEdicaoAtributos;
      if pbMaleta <> nil then
        pbMaleta.Invalidate;
      ShowMessage('Modo Dev ATIVADO!' + LineEnding +
        'Troca livre de personagens e campos ocultos liberados na aba 05  CATÁLOGO,' + LineEnding +
        'prévia do Painel do Mestre liberada na aba CLOUD,' + LineEnding +
        'controles de durabilidade liberados nos detalhes do item,' + LineEnding +
        'e botão "Salvar Base [DEV]" habilitado na barra de perícias.');
    end
    else if Trim(Senha) <> '' then
      ShowMessage('Senha incorreta.');
  end;
end;

procedure TForm1.BtnSalvarBaseDevClick(Sender: TObject);
var
  Tpl: TPersonagemTemplate;
  MsgErro, ArqPath: string;
begin
  if not FModoDevAtivo then Exit;
  if (CobaiaPlayer = nil) or (Trim(CobaiaPlayer.PersonagemId) = '') then
  begin
    MessageDlg('Balanceamento [DEV]',
      'Selecione primeiro um personagem do catálogo (aba 05  CATÁLOGO) antes de salvar a base permanente.',
      mtInformation, [mbOK], 0);
    Exit;
  end;

  Tpl := FCatalogoMesa.BuscarTemplate(CobaiaPlayer.PersonagemId);
  if Tpl = nil then
  begin
    MessageDlg('Balanceamento [DEV]',
      'Personagem "' + CobaiaPlayer.PersonagemId + '" não encontrado no catálogo atual.',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  ArqPath := CaminhoArquivoBalanceamento;
  if MessageDlg('Salvar Base Permanente [DEV]',
    'Deseja salvar os atributos, armaduras, maleta e perícias atuais de "' + Tpl.NomeExibicao +
    '" como base permanente do sistema?' + LineEnding + LineEnding +
    'Arquivo: ' + ArqPath + LineEnding +
    '(O código-fonte original permanece intacto; basta remover a entrada no JSON para reverter.)',
    mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  AtualizarTemplateComCobaia(Tpl, CobaiaPlayer);
  MsgErro := '';
  if not SalvarBalanceamentoPersonagem(ArqPath, Tpl, MsgErro) then
  begin
    MessageDlg('Erro ao Salvar Balanceamento', MsgErro, mtError, [mbOK], 0);
    Exit;
  end;

  if Assigned(FPainelCatalogo) then
    FPainelCatalogo.AtualizarDados;

  MessageDlg('Balanceamento Salvo',
    'Base permanente de "' + Tpl.NomeExibicao + '" atualizada com sucesso!' + LineEnding +
    'Arquivo: ' + ArqPath,
    mtInformation, [mbOK], 0);
end;

procedure TForm1.tmrPulsoTimer(Sender: TObject);
const
  CicloPulso: array[0..3] of Integer = (0, 1, 2, 1);
var
  Agora: QWord;
  Dt: Double;
  Reduzido, Pausado: Boolean;
  AbaAtiva, NovoNivel: Integer;
begin
  if (WindowState = wsMinimized) or (not Visible) then Exit;

  Agora := GetTickCount64;
  if FLastAnimTick = 0 then
    Dt := 0.040
  else
    Dt := EnsureRange((Agora - FLastAnimTick) / 1000.0, 0.005, 0.08);
  FLastAnimTick := Agora;

  // Mantém a mesma velocidade do batimento (100 px/s) com movimento fluido
  FDeslocamentoXFloat := FDeslocamentoXFloat + 100.0 * Dt;
  if (pbVital <> nil) and (FDeslocamentoXFloat > pbVital.Width) then
    FDeslocamentoXFloat := FDeslocamentoXFloat - pbVital.Width;
  DeslocamentoX := Round(FDeslocamentoXFloat);

  Inc(FAnimTickAtm);
  if tmrPulso.Interval <> 40 then
    tmrPulso.Interval := 40;

  if pbVital <> nil then
    pbVital.Invalidate;

  Reduzido := MovimentoReduzidoAtivo;
  Pausado := AtmosferaPausadaParaEdicaoOuModal;
  if PageControl1 <> nil then
    AbaAtiva := PageControl1.ActivePageIndex
  else
    AbaAtiva := -1;

  if Reduzido then
  begin
    if (FDemoPulsoNivel < 0) and (FMaletaPulsoNivel <> 0) then
    begin
      FMaletaPulsoNivel := 0;
      if (AbaAtiva = 1) and (pbMaleta <> nil) then
        pbMaleta.Invalidate;
    end;
  end
  else if not Pausado then
  begin
    if Assigned(FAtmosfera) then
      FAtmosfera.Avancar(Dt);

    // Retrato e barra de rolagem (animam tambem no tema padrao com poeira discreta)
    if Assigned(FAtmosfera) then
    begin
      if (pbRetratoCobaia <> nil) and ((FAnimTickAtm mod 3) = 0) then
        pbRetratoCobaia.Invalidate;
      if (AbaAtiva = 0) and (pnlRolagem <> nil) and ((FAnimTickAtm mod 2) = 0) then
        pnlRolagem.Invalidate;
    end;

    // 01 Perícias: poeira contida somente no fundo/vãos atrás dos cards (~8 Hz, só na aba ativa)
    if (AbaAtiva = 0) and (ScrollBox1 <> nil) and ((FAnimTickAtm mod 3) = 0) then
      ScrollBox1.Invalidate;

    // 02 Maleta: poeira somente na moldura externa + pulso cacheado no item selecionado (pausa ao arrastar/girar)
    if (AbaAtiva = 1) and (not FModoArmaduraAtivo) and (pbMaleta <> nil) and (ItemSegurado = nil) then
    begin
      if (ItemSelecionado <> nil) and (FDemoPulsoNivel < 0) and ((FAnimTickAtm mod 9) = 0) then
      begin
        NovoNivel := CicloPulso[(FAnimTickAtm div 9) and 3];
        if NovoNivel <> FMaletaPulsoNivel then
        begin
          FMaletaPulsoNivel := NovoNivel;
          pbMaleta.Invalidate;
        end;
      end
      else if (FAnimTickAtm mod 4) = 0 then
        pbMaleta.Invalidate;
    end
    else if (FDemoPulsoNivel < 0) and (FMaletaPulsoNivel <> 0) then
    begin
      FMaletaPulsoNivel := 0;
    end;

    // 03 Documentos: atmosfera contida somente na moldura externa do visor e vãos (~8 Hz, só na aba ativa)
    if (AbaAtiva = 2) and ((FAnimTickAtm mod 3) = 0) then
    begin
      if (FAnimTickAtm mod 6) = 0 then
        FDocLuzPasso := (FDocLuzPasso + 1) mod 8;
      if pnlDocViewer <> nil then pnlDocViewer.Invalidate;
      if pnlDocsRoot <> nil then pnlDocsRoot.Invalidate;
    end;

    // 04 Estado: poeira e scanline sutil contidas somente nas margens/vãos entre os cards (~8 Hz, só na aba ativa)
    if (AbaAtiva = 3) and (pnlEstadoRoot <> nil) and ((FAnimTickAtm mod 3) = 0) then
    begin
      if (FAnimTickAtm mod 6) = 0 then
        FDocLuzPasso := (FDocLuzPasso + 1) mod 8;
      pnlEstadoRoot.Invalidate;
    end;

    // 05 Catálogo: poeira contida somente atrás/entre os cards da grade (~6 Hz, só na aba ativa)
    if (AbaAtiva = 4) and Assigned(FPainelCatalogo) and ((FAnimTickAtm mod 4) = 0) then
      FPainelCatalogo.TickAtmosfera;

    // 06 Cloud: poeira contida somente nas margens/vãos ao redor dos cards (~6 Hz, só na aba ativa)
    if (AbaAtiva = 5) and Assigned(FPainelCloud) and ((FAnimTickAtm mod 4) = 0) then
      FPainelCloud.TickAtmosfera;
  end;

  if Assigned(FPainelCloud) and ((FAnimTickAtm mod 8) = 0) then
    FPainelCloud.ProcessarTickLogin;
end;

procedure TForm1.pbVitalPaint(Sender: TObject);
var
  X, MeioY: Integer;
  W, H: Integer;
  Distancia: Integer;
  EmObito, Critico: Boolean;
  StatusTxt, TelemetriaTxt: string;
  Canv: TCanvas;
begin
  W := pbVital.Width;
  H := pbVital.Height;
  if (W <= 2) or (H <= 2) then Exit;

  if Assigned(FBufVital) then
  begin
    if (FBufVital.Width <> W) or (FBufVital.Height <> H) then
      FBufVital.SetSize(W, H);
    Canv := FBufVital.Canvas;
  end
  else
    Canv := pbVital.Canvas;

  EmObito := (CobaiaPlayer <> nil) and
    (CobaiaPlayer.TemCondicao(condMorto) or ((CobaiaPlayer.VidaAtual <= 0) and (CobaiaPlayer.VidaMax > 0)));
  Critico := (CobaiaPlayer <> nil) and
    ((CobaiaPlayer.VidaAtual <= 1) or CobaiaPlayer.TemCondicao(condMorrendo));

  with Canv do
  begin
    // Fundo e grade (leitura clinica pura — nunca tingido pela cor do personagem)
    Brush.Style := bsSolid;
    Brush.Color := RGBToColor(7, 8, 10);
    FillRect(0, 0, W, H);

    Pen.Color := RGBToColor(20, 22, 26);
    Pen.Width := 1;

    for X := 0 to (W div 20) do
    begin
      MoveTo(X * 20, 0);
      LineTo(X * 20, H);
    end;

    for MeioY := 0 to (H div 20) do
    begin
      MoveTo(0, MeioY * 20);
      LineTo(W, MeioY * 20);
    end;

    if CobaiaPlayer <> nil then
    begin
      MeioY := H div 2 + 6;
      Pen.Width := 4; // Glow clinico fixo (verde normal, vermelho critico, chumbo obito)

      if EmObito then
        Pen.Color := TokVitalMortoGlow
      else if Critico then
        Pen.Color := TokVitalCriticoGlow
      else
        Pen.Color := TokVitalNormalGlow;

      if EmObito then
      begin
        MoveTo(0, MeioY);
        LineTo(W, MeioY);
      end
      else
      begin
        MoveTo(0, MeioY);
        if DeslocamentoX > 0 then
          LineTo(Min(W, DeslocamentoX), MeioY);
        for X := Max(0, DeslocamentoX + 1) to Min(W, DeslocamentoX + 24) do
          LineTo(X, MeioY - Random(38) + 19);
        if DeslocamentoX + 25 <= W then
        begin
          LineTo(DeslocamentoX + 25, MeioY);
          LineTo(W, MeioY);
        end;
      end;

      Pen.Width := 1;
      if EmObito then
        Pen.Color := TokVitalMorto
      else if Critico then
        Pen.Color := TokVitalCritico
      else
        Pen.Color := TokVitalNormal;

      MoveTo(Max(0, DeslocamentoX - 105), MeioY);
      if EmObito then
      begin
        LineTo(Min(W, DeslocamentoX + 105), MeioY);
      end
      else
      begin
        if DeslocamentoX > 0 then
          LineTo(Min(W, DeslocamentoX), MeioY);
        for X := Max(0, DeslocamentoX + 1) to Min(W, DeslocamentoX + 24) do
          LineTo(X, MeioY - Random(38) + 19);
        if DeslocamentoX + 25 <= Min(W, DeslocamentoX + 105) then
        begin
          LineTo(DeslocamentoX + 25, MeioY);
          LineTo(Min(W, DeslocamentoX + 105), MeioY);
        end;
      end;

      Brush.Color := TokOsso;
      Pen.Color := TokOsso;
      FillRect(DeslocamentoX - 2, MeioY - 2, DeslocamentoX + 2, MeioY + 2);
    end;

    // HUD corner telemetry (regiões disjuntas — nunca sobrepõe esquerda/direita)
    if (FPicEmblemaIcone <> nil) and (FPicEmblemaIcone.Graphic <> nil) and (not FPicEmblemaIcone.Graphic.Empty) then
      StretchDraw(Classes.Rect(8, 4, 22, 18), FPicEmblemaIcone.Graphic);

    Brush.Style := bsClear;
    if CobaiaPlayer <> nil then
    begin
      if EmObito then
      begin
        StatusTxt := 'ÓBITO';
        Font.Color := TokVitalCritico;
      end
      else if Critico then
      begin
        StatusTxt := 'CRÍTICO';
        Font.Color := TokVitalCritico;
      end
      else if CobaiaPlayer.TemCondicao(condEnlouquecido) or CobaiaPlayer.TemCondicao(condEnlouquecendo) then
      begin
        StatusTxt := 'COLAPSO PS';
        Font.Color := TokChumbo;
      end
      else if CobaiaPlayer.TemCondicao(condSangrando) then
      begin
        StatusTxt := 'HEMORRAGIA';
        Font.Color := TokAmber;
      end
      else
      begin
        StatusTxt := 'ESTÁVEL';
        Font.Color := TokVitalNormal;
      end;

      Font.Name := FonteNome(fpDado);
      Font.Height := -10;
      Font.Style := [fsBold];
      TelemetriaTxt := Format('%s • PV %d/%d', [StatusTxt, CobaiaPlayer.VidaAtual, CobaiaPlayer.VidaMax]);
      if TextWidth(TelemetriaTxt) > W - 110 then
        TelemetriaTxt := Format('PV %d/%d', [CobaiaPlayer.VidaAtual, CobaiaPlayer.VidaMax]);
      Distancia := W - TextWidth(TelemetriaTxt) - 8;
      if Distancia < 96 then Distancia := 96;
      TextOut(Distancia, 5, TelemetriaTxt);
    end
    else
      Distancia := W - 8;

    // Rótulo esquerdo em fonte Display (condensada) restrito à esquerda de Distancia
    Font.Name := FonteNome(fpDisplay);
    Font.Height := -11;
    Font.Style := [fsBold];
    if FModoDevAtivo then
    begin
      Font.Color := ColAmber;
      StatusTxt := 'VITAL // OVS [DEV]';
      if 26 + TextWidth(StatusTxt) + 8 > Distancia then
        StatusTxt := 'VITAL [DEV]';
    end
    else
    begin
      Font.Color := ColTxtMuted;
      StatusTxt := 'VITAL // OVS';
      if 26 + TextWidth(StatusTxt) + 8 > Distancia then
        StatusTxt := 'VITAL';
    end;
    if Distancia > 34 then
    begin
      TextRect(Classes.Rect(26, 2, Distancia - 6, 20), 26, 4, StatusTxt);
    end;

    // Monitor frame border
    Brush.Style := bsSolid;
    Pen.Width := 1;
    Pen.Color := ColBorder;
    MoveTo(0, H - 1);
    LineTo(W, H - 1);
  end;

  if Assigned(FBufVital) then
    pbVital.Canvas.Draw(0, 0, FBufVital);
end;

procedure TForm1.pbBarraVitalPaint(Sender: TObject);
var
  PB: TPaintBox;
  W, H, Atual, MaxVal, FillW, i, TickX: Integer;
  Frac: Double;
  CorFill, CorDark, CorBorda: TColor;
  Txt: string;
  TS: TTextStyle;
begin
  if not (Sender is TPaintBox) then Exit;
  PB := TPaintBox(Sender);
  W := PB.Width;
  H := PB.Height;
  if (W <= 2) or (H <= 2) then Exit;

  if (PB = pbSanidade) and (CobaiaPlayer <> nil) and (not CobaiaPlayer.UsaSanidade) then
  begin
    with PB.Canvas do
    begin
      Brush.Color := ColWell;
      Pen.Color := ColBorderHi;
      Rectangle(0, 0, W, H);
      Brush.Style := bsClear;
      Font.Name := FonteNome(fpDado);
      Font.Height := -11;
      Font.Style := [fsBold];
      Font.Color := ColTxtMuted;
      TS := TextStyle;
      TS.Alignment := taCenter;
      TS.Layout := tlCenter;
      TextRect(Classes.Rect(0, 0, W, H), 0, 0, 'N/A (SEM SANIDADE)', TS);
      Brush.Style := bsSolid;
    end;
    Exit;
  end;

  Atual := 0;
  MaxVal := 1;
  if CobaiaPlayer <> nil then
  begin
    if PB = pbVida then
    begin
      Atual := CobaiaPlayer.VidaAtual;
      MaxVal := Max(1, CobaiaPlayer.VidaMax);
      CorFill := TokVitalCritico;
      CorDark := TokVitalVidaDark;
    end
    else
    begin
      Atual := CobaiaPlayer.SanidadeAtual;
      MaxVal := Max(1, CobaiaPlayer.SanidadeMax);
      CorFill := TokChumbo;
      CorDark := RGBToColor(42, 46, 52);
    end;
  end
  else
  begin
    CorFill := TokVitalCritico;
    CorDark := TokVitalVidaDark;
  end;

  Frac := EnsureRange(Atual / MaxVal, 0.0, 1.0);
  if Frac <= 0.25 then
    CorBorda := CorFill
  else
    CorBorda := ColBorderHi;

  with PB.Canvas do
  begin
    Brush.Color := ColWell;
    Pen.Color := CorBorda;
    Rectangle(0, 0, W, H);

    FillW := Round((W - 4) * Frac);
    if FillW > 0 then
    begin
      Brush.Color := CorDark;
      FillRect(Classes.Rect(2, 2, 2 + FillW, H - 2));
      Brush.Color := CorFill;
      FillRect(Classes.Rect(2, 2, 2 + FillW, 2 + Max(2, (H - 4) div 2)));
      // Padrao hachurado diagonal na barra de SAN para diferenciar de VIDA sem azul saturado
      if PB = pbSanidade then
      begin
        Pen.Color := RGBToColor(20, 22, 26);
        i := 4;
        while i < FillW + H do
        begin
          MoveTo(Max(2, 2 + i - (H - 4)), Min(H - 3, 2 + i));
          LineTo(Min(2 + FillW - 1, 2 + i), Max(2, 2 + i - FillW + 1));
          Inc(i, 7);
        end;
      end;
    end;

    // Subtle segmented calibration ticks
    Pen.Color := RGBToColor(12, 14, 16);
    for i := 1 to 4 do
    begin
      TickX := Round((W - 4) * (i / 5.0)) + 2;
      MoveTo(TickX, 2);
      LineTo(TickX, H - 2);
    end;

    Brush.Style := bsClear;
    Font.Name := FonteNome(fpDado);
    Font.Height := -11;
    Font.Style := [fsBold];
    Font.Color := ColTxtPrimary;
    Txt := Format('%d / %d', [Atual, MaxVal]);
    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TextRect(Classes.Rect(0, 0, W, H), 0, 0, Txt, TS);
    Brush.Style := bsSolid;
  end;
end;

const
  ORDEM_CONDICOES_UI: array[0..20] of TCondicao = (
    condMorto, condMorrendo, condEnlouquecido, condEnlouquecendo,
    condSangrando, condSufocado, condEnvenenado, condAgarrado,
    condDerrubado, condAtordoado, condAflito, condIncauto,
    condQueimando, condImobilizado, condMedoPanico, condAlucinado,
    condDebilitado, condEnjoado, condCego, condSurdo, condExausto
  );

procedure QuebrarTextoCondicao(Canv: TCanvas; const Texto: string; MaxW: Integer; Linhas: TStringList);
var
  Resto, Palavra, LinhaAtual, Cand: string;
  Esp: Integer;
begin
  Linhas.Clear;
  Resto := Trim(Texto);
  if Resto = '' then Exit;
  if MaxW < 40 then MaxW := 40;

  LinhaAtual := '';
  while Resto <> '' do
  begin
    Esp := Pos(' ', Resto);
    if Esp > 0 then
    begin
      Palavra := Copy(Resto, 1, Esp - 1);
      Resto := TrimLeft(Copy(Resto, Esp + 1, Length(Resto)));
    end
    else
    begin
      Palavra := Resto;
      Resto := '';
    end;

    if LinhaAtual = '' then
      Cand := Palavra
    else
      Cand := LinhaAtual + ' ' + Palavra;

    if (LinhaAtual <> '') and (Canv.TextWidth(Cand) > MaxW) then
    begin
      Linhas.Add(LinhaAtual);
      LinhaAtual := Palavra;
    end
    else
      LinhaAtual := Cand;
  end;
  if LinhaAtual <> '' then
    Linhas.Add(LinhaAtual);
end;

function TForm1.CorDaCondicao(Cond: TCondicao): TColor;
begin
  case Cond of
    condMorto, condMorrendo:
      Result := TokVitalCritico;
    condEnlouquecido, condEnlouquecendo, condAflito:
      Result := ColSanBlue;
    condSangrando, condSufocado, condEnvenenado, condQueimando:
      Result := ColCrimsonBright;
  else
    Result := ColAmber;
  end;
end;

procedure TForm1.AtualizarFaixaCondicoesUI;
var
  Modif: Boolean;
  Efet: Double;
  W, i, TotalH, ChipW, MaxTextW, LineCount, RowH: Integer;
  Efeito, NomeUp: string;
  Linhas: TStringList;
  Canv: TCanvas;
begin
  if CobaiaPlayer = nil then Exit;

  // Atualiza indicador de movimento efetivo no bloco COBAIA sem alterar o valor base salvo
  if FLbMovEfetivo <> nil then
  begin
    Efet := CobaiaPlayer.MovimentoEfetivo(Modif);
    if Modif then
    begin
      FLbMovEfetivo.Caption := Format('Efet.: MOV %s (base %d)',
        [FormatarValorMovimento(Efet), CobaiaPlayer.Movimento]);
      FLbMovEfetivo.Visible := True;
    end
    else
    begin
      FLbMovEfetivo.Caption := '';
      FLbMovEfetivo.Visible := False;
    end;
  end;

  if FPnlFaixaCondicoes = nil then Exit;

  if CobaiaPlayer.ContarCondicoesAtivas = 0 then
  begin
    if FPnlFaixaCondicoes.Visible then
      FPnlFaixaCondicoes.Visible := False;
    Exit;
  end;

  W := FPnlFaixaCondicoes.ClientWidth;
  if (W < 240) and (pnlTopNav <> nil) and (pnlTopNav.Width >= 240) then
    W := pnlTopNav.Width;
  if W < 240 then
    W := 700;

  Canv := Self.Canvas;
  Linhas := TStringList.Create;
  try
    TotalH := 6;
    for i := Low(ORDEM_CONDICOES_UI) to High(ORDEM_CONDICOES_UI) do
    begin
      if not CobaiaPlayer.TemCondicao(ORDEM_CONDICOES_UI[i]) then Continue;

      if ORDEM_CONDICOES_UI[i] = condMedoPanico then
        NomeUp := 'MEDO/PÂNICO'
      else
        NomeUp := UTF8UpperCase(CondicaoParaTexto(ORDEM_CONDICOES_UI[i]));

      Canv.Font.Name := FonteNome(fpDado);
      Canv.Font.Height := -9;
      Canv.Font.Style := [fsBold];
      ChipW := Max(86, Canv.TextWidth(NomeUp) + 14);

      Efeito := CondicaoEfeitoResumo(ORDEM_CONDICOES_UI[i], CobaiaPlayer.Movimento);
      if Efeito <> '' then
      begin
        Canv.Font.Name := FonteNome(fpTexto);
        Canv.Font.Height := -10;
        Canv.Font.Style := [];
        MaxTextW := Max(120, W - (12 + ChipW + 10) - 12);
        QuebrarTextoCondicao(Canv, Efeito, MaxTextW, Linhas);
        LineCount := Max(1, Linhas.Count);
      end
      else
        LineCount := 1;

      RowH := Max(20, LineCount * 15 + 4);
      Inc(TotalH, RowH + 4);
    end;
    Inc(TotalH, 2);
  finally
    Linhas.Free;
  end;

  FPnlFaixaCondicoes.Color := ColSidebar;
  if FPnlFaixaCondicoes.Height <> TotalH then
    FPnlFaixaCondicoes.Height := TotalH;
  if not FPnlFaixaCondicoes.Visible then
    FPnlFaixaCondicoes.Visible := True;
  if FPbFaixaCondicoes <> nil then
    FPbFaixaCondicoes.Invalidate;
end;

procedure TForm1.PbFaixaCondicoesPaint(Sender: TObject);
var
  W, H, i, k, YPos, ChipW, MaxTextW, RowH, XText: Integer;
  C: TCanvas;
  Cond: TCondicao;
  CorCond, CorAcentoBarra: TColor;
  NomeUp, Efeito: string;
  ChipR, TxtR: TRect;
  TS: TTextStyle;
  Linhas: TStringList;
  Primeiro: Boolean;
begin
  if (CobaiaPlayer = nil) or (FPbFaixaCondicoes = nil) then Exit;
  W := FPbFaixaCondicoes.Width;
  H := FPbFaixaCondicoes.Height;
  if (W <= 4) or (H <= 4) then Exit;

  C := FPbFaixaCondicoes.Canvas;
  CorAcentoBarra := ColAmber;
  for i := Low(ORDEM_CONDICOES_UI) to High(ORDEM_CONDICOES_UI) do
    if CobaiaPlayer.TemCondicao(ORDEM_CONDICOES_UI[i]) then
    begin
      CorAcentoBarra := CorDaCondicao(ORDEM_CONDICOES_UI[i]);
      Break;
    end;

  C.Brush.Style := bsSolid;
  C.Brush.Color := ColSidebar;
  C.FillRect(0, 0, W, H);

  // Filete lateral de status e divisor inferior
  C.Brush.Color := CorAcentoBarra;
  C.FillRect(0, 0, 3, H);
  C.Pen.Color := ColBorder;
  C.MoveTo(0, H - 1);
  C.LineTo(W, H - 1);

  TS := C.TextStyle;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;

  Linhas := TStringList.Create;
  try
    YPos := 5;
    Primeiro := True;
    for i := Low(ORDEM_CONDICOES_UI) to High(ORDEM_CONDICOES_UI) do
    begin
      Cond := ORDEM_CONDICOES_UI[i];
      if not CobaiaPlayer.TemCondicao(Cond) then Continue;

      if not Primeiro then
      begin
        C.Pen.Color := MixColor(ColSidebar, ColBorder, 0.55);
        C.MoveTo(10, YPos - 2);
        C.LineTo(W - 10, YPos - 2);
      end;
      Primeiro := False;

      CorCond := CorDaCondicao(Cond);
      if Cond = condMedoPanico then
        NomeUp := 'MEDO/PÂNICO'
      else
        NomeUp := UTF8UpperCase(CondicaoParaTexto(Cond));

      C.Font.Name := FonteNome(fpDado);
      C.Font.Height := -9;
      C.Font.Style := [fsBold];
      ChipW := Max(86, C.TextWidth(NomeUp) + 14);
      ChipR := Classes.Rect(10, YPos + 1, 10 + ChipW, YPos + 19);

      C.Brush.Style := bsSolid;
      C.Brush.Color := ColWell;
      C.Pen.Color := CorCond;
      C.Rectangle(ChipR);

      C.Brush.Style := bsClear;
      C.Font.Color := CorCond;
      TS.Alignment := taCenter;
      TS.Layout := tlCenter;
      C.TextRect(ChipR, ChipR.Left + 2, ChipR.Top, NomeUp, TS);

      Efeito := CondicaoEfeitoResumo(Cond, CobaiaPlayer.Movimento);
      if Efeito <> '' then
      begin
        XText := ChipR.Right + 10;
        MaxTextW := Max(120, W - XText - 12);
        C.Font.Name := FonteNome(fpTexto);
        C.Font.Height := -10;
        C.Font.Style := [];
        C.Font.Color := ColTxtPrimary;
        QuebrarTextoCondicao(C, Efeito, MaxTextW, Linhas);

        TS.Alignment := taLeftJustify;
        TS.Layout := tlCenter;
        for k := 0 to Linhas.Count - 1 do
        begin
          TxtR := Classes.Rect(XText, YPos + 1 + k * 15, W - 10, YPos + 16 + k * 15);
          C.TextRect(TxtR, TxtR.Left, TxtR.Top, Linhas[k], TS);
        end;
        RowH := Max(20, Max(1, Linhas.Count) * 15 + 4);
      end
      else
        RowH := 20;

      Inc(YPos, RowH + 4);
    end;
  finally
    Linhas.Free;
  end;
  C.Brush.Style := bsSolid;
end;

function TForm1.LarguraAbaTopNav: Integer;
var
  W: Integer;
begin
  W := pbTopNav.Width;
  if W >= 960 then
    Result := Min(120, (W - 340) div 6)
  else if W >= 800 then
    Result := Max(96, (W - 220) div 6)
  else
    Result := Max(86, (W - 140) div 6);
end;

procedure TForm1.pbTopNavPaint(Sender: TObject);
const
  TabTitles: array[0..5] of string = (
    '01  PERÍCIAS',
    '02  MALETA',
    '03  DOCUMENTOS',
    '04  ESTADO & LOG',
    '05  CATÁLOGO',
    '06  CLOUD'
  );
  TabTitlesCompact: array[0..5] of string = (
    '01 PERÍCIAS',
    '02 MALETA',
    '03 DOCS',
    '04 ESTADO',
    '05 CATÁLOGO',
    '06 CLOUD'
  );
var
  W, H, i, TabW, X0, X1, ActiveIdx, FontH, RemW, AvailW, QtdCond, MidY: Integer;
  R, InnerR, TopR, BotR: TRect;
  TS: TTextStyle;
  StatusSingle, CondTxt, CondLine, StatsTxt, MovTxt, TxtAba, PrimCond: string;
  StatusCol: TColor;
  MovModif: Boolean;
begin
  W := pbTopNav.Width;
  H := pbTopNav.Height;
  ActiveIdx := PageControl1.ActivePageIndex;
  TabW := LarguraAbaTopNav;

  with pbTopNav.Canvas do
  begin
    Brush.Color := ColSidebar;
    FillRect(0, 0, W, H);

    // Bottom separator line
    Pen.Color := ColBorder;
    MoveTo(0, H - 1);
    LineTo(W, H - 1);

    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;

    if TabW < 118 then
      FontH := -10
    else
      FontH := -11;

    for i := 0 to 5 do
    begin
      X0 := i * TabW;
      X1 := X0 + TabW;
      R := Classes.Rect(X0, 0, X1, H - 1);

      if i = ActiveIdx then
      begin
        Brush.Color := MixColor(ColCard, ColCrimson, 0.12);
        FillRect(R);
        // Accent top bar + active bottom underline
        Brush.Color := ColCrimsonBright;
        FillRect(Classes.Rect(X0, 0, X1, 3));
        Brush.Color := ColCrimson;
        FillRect(Classes.Rect(X0, H - 3, X1, H));
        Font.Color := ColTxtPrimary;
      end
      else if i = FTabHoverIdx then
      begin
        Brush.Color := ColHover;
        FillRect(R);
        Font.Color := ColTxtPrimary;
      end
      else
      begin
        Brush.Color := ColSidebar;
        Font.Color := ColTxtMuted;
      end;

      // Subtle vertical divider between tabs
      Pen.Color := ColBorder;
      MoveTo(X1 - 1, 8);
      LineTo(X1 - 1, H - 8);

      Brush.Style := bsClear;
      Font.Name := FonteNome(fpDisplay);
      Font.Height := FontH;
      Font.Style := [fsBold];
      if TabW < 118 then
        TxtAba := TabTitlesCompact[i]
      else
        TxtAba := TabTitles[i];
      if (i = 0) and Assigned(FGerenciadorTestes) and (FGerenciadorTestes.ContarPedidosPendentesJogador(ObterUidJogadorAtual) > 0) then
      begin
        TextRect(Classes.Rect(X0 + 4, 0, X1 - 24, H - 1), X0 + 4, 0, TxtAba, TS);
        Brush.Style := bsSolid;
        Brush.Color := TokCrimsonBright;
        Pen.Color := TokOsso;
        Rectangle(X1 - 23, (H - 16) div 2, X1 - 5, (H + 16) div 2);
        Brush.Style := bsClear;
        Font.Name := FonteNome(fpDado);
        Font.Height := -9;
        Font.Style := [fsBold];
        Font.Color := TokOsso;
        TextRect(Classes.Rect(X1 - 23, (H - 16) div 2, X1 - 5, (H + 16) div 2), 0, 0,
          IntToStr(FGerenciadorTestes.ContarPedidosPendentesJogador(ObterUidJogadorAtual)), TS);
      end
      else
        TextRect(R, X0 + 4, 0, TxtAba, TS);
      Brush.Style := bsSolid;
    end;

    // Right HUD subject summary & condition pill (nunca invade a aba 06 CLOUD nem corta o nome)
    RemW := W - (6 * TabW);
    if (CobaiaPlayer <> nil) and (RemW >= 92) then
    begin
      QtdCond := CobaiaPlayer.ContarCondicoesAtivas;
      CondTxt := CobaiaPlayer.FormatarCondicoesAtivasResumo;
      StatusCol := ColGreen;
      PrimCond := 'NORMAL';
      for i := Low(ORDEM_CONDICOES_UI) to High(ORDEM_CONDICOES_UI) do
        if CobaiaPlayer.TemCondicao(ORDEM_CONDICOES_UI[i]) then
        begin
          StatusCol := CorDaCondicao(ORDEM_CONDICOES_UI[i]);
          if ORDEM_CONDICOES_UI[i] = condMedoPanico then
            PrimCond := 'MEDO/PÂNICO'
          else
            PrimCond := UTF8UpperCase(CondicaoParaTexto(ORDEM_CONDICOES_UI[i]));
          Break;
        end;

      CobaiaPlayer.MovimentoEfetivo(MovModif);
      MovTxt := CobaiaPlayer.FormatarMovimentoEfetivo;
      StatsTxt := Format('CRP %d • %s', [CobaiaPlayer.Corpo, MovTxt]);
      StatusSingle := CondTxt + ' • ' + StatsTxt;

      R := Classes.Rect(6 * TabW + 8, 5, W - 8, H - 5);
      InnerR := Classes.Rect(R.Left + 6, R.Top + 1, R.Right - 6, R.Bottom - 1);
      AvailW := Max(20, InnerR.Right - InnerR.Left);

      Brush.Color := ColWell;
      Pen.Color := StatusCol;
      Rectangle(R);

      Brush.Style := bsClear;
      Font.Name := FonteNome(fpDado);
      Font.Style := [fsBold];
      Font.Height := -10;
      TS.Alignment := taCenter;
      TS.Layout := tlCenter;
      TS.SingleLine := True;
      TS.Clipping := True;
      TS.EndEllipsis := True;

      if (QtdCond < 2) and (not MovModif) and (TextWidth(StatusSingle) <= AvailW) then
      begin
        Font.Color := StatusCol;
        TextRect(InnerR, InnerR.Left, InnerR.Top, StatusSingle, TS);
      end
      else
      begin
        // Quebra em 2 linhas legiveis dentro da pilula (condicao em cima, CRP/MOV embaixo)
        MidY := (InnerR.Top + InnerR.Bottom) div 2;
        TopR := Classes.Rect(InnerR.Left, InnerR.Top, InnerR.Right, MidY);
        BotR := Classes.Rect(InnerR.Left, MidY, InnerR.Right, InnerR.Bottom);

        CondLine := CondTxt;
        Font.Height := -10;
        if (QtdCond > 1) and (TextWidth(CondLine) > AvailW) then
          CondLine := Format('%s +%d', [PrimCond, QtdCond - 1]);
        if TextWidth(CondLine) > AvailW then
          Font.Height := -9;
        Font.Color := StatusCol;
        TextRect(TopR, TopR.Left, TopR.Top, CondLine, TS);

        Font.Height := -9;
        if MovModif then
          Font.Color := ColAmber
        else
          Font.Color := ColTxtPrimary;
        TextRect(BotR, BotR.Left, BotR.Top, StatsTxt, TS);
      end;
      Brush.Style := bsSolid;
    end;
  end;
end;

procedure TForm1.pbTopNavMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  TabW, Idx: Integer;
begin
  if Button <> mbLeft then Exit;
  TabW := LarguraAbaTopNav;
  Idx := X div TabW;
  if (Idx >= 0) and (Idx <= 5) and (Idx < PageControl1.PageCount) then
  begin
    if (ActiveControl <> nil) and (ActiveControl is TCustomEdit) then
      ActiveControl := nil;
    PageControl1.ActivePageIndex := Idx;
    pbTopNav.Invalidate;
    if Idx = 0 then
      OrganizarLayoutPericias
    else if Idx = 1 then
    begin
      CalcularGeometriaMaleta;
      pbMaleta.Invalidate;
    end
    else if (Idx = 4) and Assigned(FPainelCatalogo) then
    begin
      if CobaiaPlayer <> nil then
        FPainelCatalogo.DefinirNomeJogadorPadrao(CobaiaPlayer.Jogador);
      FPainelCatalogo.AtualizarLayout;
    end
    else if (Idx = 5) and Assigned(FPainelCloud) then
    begin
      FPainelCloud.AplicarTema(FTemaAtual);
      if Assigned(FCloudCliente) and FCloudCliente.ConectadoNaMesa then
        FPainelCloud.ExecutarSincronizacaoCompleta(True);
    end;
  end;
end;

procedure TForm1.pbTopNavMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  TabW, NewHover: Integer;
begin
  TabW := LarguraAbaTopNav;
  NewHover := X div TabW;
  if (NewHover < 0) or (NewHover > 5) then
    NewHover := -1;
  if NewHover <> FTabHoverIdx then
  begin
    FTabHoverIdx := NewHover;
    pbTopNav.Invalidate;
  end;
end;

procedure TForm1.pbTopNavMouseLeave(Sender: TObject);
begin
  if FTabHoverIdx <> -1 then
  begin
    FTabHoverIdx := -1;
    pbTopNav.Invalidate;
  end;
end;

procedure TForm1.CardPanelPaint(Sender: TObject);
var
  P: TPanel;
  W, H, RightLimit: Integer;
  Titulo, RubTxt: string;
  Accent: TColor;
  BCON, BPER, BCOR, BFIS, BCRB: Integer;
  TS: TTextStyle;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  W := P.ClientWidth;
  H := P.ClientHeight;

  Titulo := 'PAINEL';
  Accent := ColCrimson;
  if P = paArmadura then
  begin
    Titulo := 'RESISTÊNCIAS DE ARMADURA';
    Accent := ColSanBlue;
  end
  else if P = gbIdentidade then
  begin
    Titulo := 'COBAIA';
    Accent := ColCrimson;
  end
  else if P = gbCombate then
  begin
    Titulo := 'APLICAÇÃO DE DANOS';
    Accent := ColCrimsonBright;
  end
  else if P = gbDetalhesItem then
  begin
    Titulo := 'EQUIPAMENTOS';
    Accent := ColCrimson;
  end
  else if P = FPnlDurabDev then
  begin
    Titulo := '[DEV] DURABILIDADE (At/Mx)';
    Accent := ColAmber;
  end
  else if P = gbAcoesMedicas then
  begin
    Titulo := 'PROTOCOLO MÉDICO (OVS)';
    Accent := ColGreen;
  end
  else if P = pnlDocsLista then
  begin
    Titulo := 'ARQUIVOS';
    Accent := ColBorderHi;
  end
  else if P = pnlAnotacoes then
  begin
    if (CobaiaPlayer <> nil) and (Trim(CobaiaPlayer.Nome) <> '') then
      Titulo := 'ANOTAÇÕES — ' + UTF8UpperCase(Trim(CobaiaPlayer.Nome))
    else
      Titulo := 'ANOTAÇÕES';
    Accent := ColCrimson;
  end
  else if P = gbCondicoes then
  begin
    Titulo := 'CONDIÇÕES E AFLIÇÕES';
    Accent := ColCrimsonBright;
  end
  else if P = gbHistorico then
  begin
    Titulo := 'LOG DE AÇÕES';
    Accent := ColTxtMuted;
  end
  else if P = FPnlPreferenciasUI then
  begin
    Titulo := 'PREFERÊNCIAS DA INTERFACE';
    Accent := ColBorderHi;
  end;

  with P.Canvas do
  begin
    Brush.Color := ColCard;
    FillRect(0, 0, W, H);

    // Header band
    Brush.Color := ColCardHdr;
    FillRect(1, 1, W - 1, 28);

    // Filete superior de contraste para reforcar hierarquia de secao
    Pen.Color := MixColor(ColBorder, ColBorderHi, 0.35);
    MoveTo(1, 1);
    LineTo(W - 1, 1);

    // Accent bar on left of header
    Brush.Color := Accent;
    FillRect(1, 1, 4, 28);

    // Header bottom rule
    Pen.Color := ColBorder;
    MoveTo(1, 28);
    LineTo(W - 1, 28);

    // Outer frame
    Brush.Style := bsClear;
    Pen.Color := ColBorder;
    Rectangle(0, 0, W, H);

    Font.Name := FonteNome(fpDisplay);
    Font.Height := -12;
    Font.Style := [fsBold];

    RightLimit := W - 10;
    if (P = gbIdentidade) and (CobaiaPlayer <> nil) then
    begin
      // Usa fpTexto (Noto Sans / Segoe UI / DejaVu Sans) que possui o glifo U+20BD (₽)
      Font.Name := FonteNome(fpTexto);
      Font.Height := -11;
      RubTxt := Format('₽ %d', [CobaiaPlayer.Rublos]);
      Font.Color := ColAmber;
      RightLimit := W - TextWidth(RubTxt) - 10;
      TextOut(RightLimit, 7, RubTxt);
      Dec(RightLimit, 8);
    end
    else if (P = paArmadura) and (CobaiaPlayer <> nil) then
    begin
      CobaiaPlayer.CalcularBonusArmadurasCorpo(BCON, BPER, BCOR, BFIS, BCRB);
      if (BCON + BPER + BCOR + BFIS + BCRB) > 0 then
      begin
        Font.Height := -11;
        RubTxt := '+PEÇAS';
        Font.Color := ColGreen;
        RightLimit := W - TextWidth(RubTxt) - 10;
        TextOut(RightLimit, 7, RubTxt);
        Dec(RightLimit, 8);
      end;
    end;

    Font.Name := FonteNome(fpDisplay);
    Font.Height := -12;
    Font.Style := [fsBold];
    if P = FPnlDurabDev then
      Font.Color := ColAmber
    else
      Font.Color := ColTxtPrimary;
    TS := TextStyle;
    TS.Alignment := taLeftJustify;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.EndEllipsis := True;
    if RightLimit > 16 then
      TextRect(Classes.Rect(12, 1, RightLimit, 28), 12, 1, Titulo, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TForm1.SkillCardPaint(Sender: TObject);
const
  HeaderH = 48;
  RowH = 33;
var
  P: TPanel;
  W, H, i, k, NumRows, YRow: Integer;
  SpinX, BomX, ExtX: Integer;
  Titulo: string;
  Accent: TColor;
  RowHovered, RowSolicitada: Boolean;
  TS: TTextStyle;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  W := P.ClientWidth;
  H := P.ClientHeight;
  NumRows := Max(0, P.Tag);

  Titulo := 'PERÍCIAS';
  Accent := ColBorderHi;
  if P = gbCognicao then
    Titulo := '01 // COGNIÇÃO'
  else if P = gbFisico then
    Titulo := '02 // FÍSICO'
  else if P = gbDiligencia then
    Titulo := '03 // DILIGÊNCIA'
  else if P = gbInterpessoal then
    Titulo := '04 // INTERPESSOAL'
  else if P = gbBatalha then
    Titulo := '05 // BATALHA'
  else if P = gbGeral then
    Titulo := '06 // GERAL';

  SpinX := W - 134;
  BomX := W - 76;
  ExtX := W - 38;

  with P.Canvas do
  begin
    Brush.Color := ColCard;
    FillRect(0, 0, W, H);

    // Header band
    Brush.Color := ColCardHdr;
    FillRect(1, 1, W - 1, 28);
    Pen.Color := MixColor(ColBorder, ColBorderHi, 0.35);
    MoveTo(1, 1); LineTo(W - 1, 1);
    Brush.Color := Accent;
    FillRect(1, 1, 4, 28);

    // Subheader bar (28..48)
    Brush.Color := MixColor(ColCard, ColWell, 0.55);
    FillRect(1, 28, W - 1, HeaderH);

    Pen.Color := ColBorder;
    MoveTo(1, 28); LineTo(W - 1, 28);
    MoveTo(1, HeaderH); LineTo(W - 1, HeaderH);

    // Skill rows zebra + hover + pedido ativo + Bom/Extremo recessed pills
    for i := 0 to NumRows - 1 do
    begin
      YRow := HeaderH + i * RowH;
      RowHovered := (FHoverSkillLbl <> nil) and (FHoverSkillLbl.Parent = P) and
                    (Abs(FHoverSkillLbl.Top - (YRow + 8)) <= 10);
      RowSolicitada := False;
      if FTemPedidoAtivo then
      begin
        for k := 0 to P.ControlCount - 1 do
          if (P.Controls[k] is TLabel) and (Abs(P.Controls[k].Top - (YRow + 8)) <= 10) and
             SameText(Trim(TLabel(P.Controls[k]).Caption), Trim(FPedidoAtivoView.Pericia)) then
          begin
            RowSolicitada := True;
            Break;
          end;
      end;

      if RowSolicitada then
      begin
        Brush.Color := MixColor(ColCard, TokSangue, 0.24);
        FillRect(Classes.Rect(4, YRow + 1, W - 4, YRow + RowH - 1));
        Brush.Style := bsClear;
        Pen.Color := TokCrimsonBright;
        Rectangle(Classes.Rect(4, YRow + 1, W - 4, YRow + RowH - 1));
        Brush.Style := bsSolid;
        Brush.Color := TokCrimsonBright;
        FillRect(Classes.Rect(4, YRow + 1, 7, YRow + RowH - 1));
      end
      else if RowHovered then
      begin
        Brush.Color := MixColor(ColCard, ColHover, 0.65);
        FillRect(Classes.Rect(4, YRow + 1, W - 4, YRow + RowH - 1));
      end
      else if i = NumRows - 1 then
      begin
        Pen.Color := MixColor(ColBorder, Accent, 0.45);
        MoveTo(8, YRow + 1);
        LineTo(W - 8, YRow + 1);
        Brush.Color := MixColor(ColCard, ColWell, 0.35);
        FillRect(Classes.Rect(6, YRow + 2, W - 6, YRow + RowH - 2));
      end
      else if (i mod 2) = 1 then
      begin
        Brush.Color := MixColor(ColCard, ColWell, 0.25);
        FillRect(Classes.Rect(6, YRow + 1, W - 6, YRow + RowH - 1));
      end;

      // BASE read-only well (visao do jogador: tokens TokReadOnly*, sem spin/digitacao/scroll)
      if not PodeEditarAtributos then
      begin
        Brush.Color := TokReadOnlyFundo;
        Pen.Color := TokReadOnlyBorda;
        Rectangle(SpinX, YRow + 5, SpinX + 50, YRow + RowH - 5);
        for k := 0 to P.ControlCount - 1 do
          if (P.Controls[k] is TSpinEdit) and (Abs(P.Controls[k].Top - (YRow + 5)) <= 8) then
          begin
            Brush.Style := bsClear;
            Font.Name := FonteNome(fpDado);
            Font.Height := -12;
            Font.Style := [fsBold];
            Font.Color := TokReadOnlyTexto;
            TS := TextStyle;
            TS.Alignment := taCenter;
            TS.Layout := tlCenter;
            TextRect(Classes.Rect(SpinX, YRow + 5, SpinX + 50, YRow + RowH - 5),
              SpinX, YRow + 5, IntToStr(TSpinEdit(P.Controls[k]).Value), TS);
            Brush.Style := bsSolid;
            Break;
          end;
      end;

      // Bom badge well
      Brush.Color := ColWell;
      Pen.Color := ColBorder;
      Rectangle(BomX, YRow + 5, BomX + 34, YRow + RowH - 5);

      // Extremo badge well
      Brush.Color := ColWell;
      Pen.Color := TokLataoEscuro;
      Rectangle(ExtX, YRow + 5, ExtX + 32, YRow + RowH - 5);
    end;

    // Outer frame (realce sutil de borda no hover/foco do card, sem deslocar layout)
    Brush.Style := bsClear;
    if ((FHoverSkillLbl <> nil) and (FHoverSkillLbl.Parent = P)) or
       ((ActiveControl <> nil) and (ActiveControl.Parent = P)) then
      Pen.Color := MixColor(ColBorderHi, ColCrimson, 0.35)
    else
      Pen.Color := ColBorder;
    Rectangle(0, 0, W, H);

    Font.Name := FonteNome(fpDisplay);
    Font.Height := -12;
    Font.Style := [fsBold];
    Font.Color := ColTxtPrimary;
    TextOut(12, 6, Titulo);

    // Column captions
    Font.Height := -10;
    Font.Color := ColTxtDim;
    TextOut(12, 32, 'PERÍCIA');
    TextOut(SpinX + 12, 32, 'BASE');
    Font.Color := ColGreen;
    TextOut(BomX + 8, 32, '1/2');
    Font.Color := ColCyan;
    TextOut(ExtX + 7, 32, '1/5');

    Brush.Style := bsSolid;
  end;
end;

procedure TForm1.pnlRolagemPaint(Sender: TObject);
var
  W, H, TargetRight, TargetW, BtnX, BtnY: Integer;
  Accent: TColor;
  ResBox: TRect;
  MostrarDevBtn: Boolean;
begin
  W := pnlRolagem.ClientWidth;
  H := pnlRolagem.ClientHeight;

  if not FTemRolagem then
    Accent := ColBrass
  else
  begin
    case FUltimaRolagemTipo of
      rtExtremo: Accent := ColCyan;
      rtBom: Accent := ColGreen;
      rtNormal: Accent := ColTxtPrimary;
    else
      Accent := ColCrimson;
    end;
  end;

  MostrarDevBtn := Assigned(FBtnSalvarBaseDev) and FBtnSalvarBaseDev.Visible;
  if MostrarDevBtn then
  begin
    BtnX := W - 150;
    BtnY := (H - 28) div 2;
    if (FBtnSalvarBaseDev.Left <> BtnX) or (FBtnSalvarBaseDev.Top <> BtnY) or
       (FBtnSalvarBaseDev.Width <> 138) or (FBtnSalvarBaseDev.Height <> 28) then
      FBtnSalvarBaseDev.SetBounds(BtnX, BtnY, 138, 28);
    TargetRight := W - 160;
  end
  else
    TargetRight := W - 12;

  TargetW := Max(80, TargetRight - lbResultadoRolagem.Left - 8);
  if (lbResultadoRolagem.Anchors <> [akTop, akLeft]) then
    lbResultadoRolagem.Anchors := [akTop, akLeft];
  if lbResultadoRolagem.Width <> TargetW then
    lbResultadoRolagem.Width := TargetW;

  with pnlRolagem.Canvas do
  begin
    Brush.Color := ColSidebar;
    FillRect(0, 0, W, H);
    if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
      FAtmosfera.Desenhar(pnlRolagem.Canvas, Classes.Rect(0, 0, W, H), 0.70);

    Pen.Color := ColBorder;
    MoveTo(0, H - 1);
    LineTo(W, H - 1);

    // Well around lbResultadoRolagem
    ResBox := Classes.Rect(lbResultadoRolagem.Left - 10, 8, TargetRight, H - 8);
    if ResBox.Right > ResBox.Left + 40 then
    begin
      Brush.Color := ColWell;
      Pen.Color := MixColor(ColBorder, Accent, 0.55);
      Rectangle(ResBox);
      Brush.Color := Accent;
      FillRect(Classes.Rect(ResBox.Left, ResBox.Top, ResBox.Left + 3, ResBox.Bottom));
    end;
  end;
end;

procedure TForm1.DocViewerPaint(Sender: TObject);
const
  LuzCiclo: array[0..7] of Double = (0.20, 0.45, 0.75, 1.00, 0.85, 0.55, 0.30, 0.15);
var
  W, H, Pad, MarcaSize, MarcaX, MarcaY, sy: Integer;
  R: TRect;
  TS: TTextStyle;
  LuzF: Double;
  CorRet: TColor;
begin
  W := pnlDocViewer.ClientWidth;
  H := pnlDocViewer.ClientHeight;
  Pad := 12;
  R := Classes.Rect(Pad, Pad, W - Pad, H - Pad);

  with pnlDocViewer.Canvas do
  begin
    Brush.Color := ColDarkBg;
    FillRect(0, 0, W, H);

    // Atmosfera contida SOMENTE na moldura externa ao redor do visor (nunca sobre documento ou Tarja)
    if (W > Pad * 2 + 8) and (H > Pad * 2 + 8) then
    begin
      // Scanline muito sutil restrita as margens externas da moldura (desloca devagar se animacoes ativas)
      Pen.Color := MixColor(ColDarkBg, ColBorder, 0.34);
      if MovimentoReduzidoAtivo then
        sy := 2
      else
        sy := 2 + (FDocLuzPasso mod 3) * 2;
      while sy < H do
      begin
        MoveTo(1, sy); LineTo(Pad - 2, sy);
        MoveTo(W - Pad + 2, sy); LineTo(W - 1, sy);
        Inc(sy, 6);
      end;

      if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
        FAtmosfera.DesenharPoeiraMoldura(pnlDocViewer.Canvas, Classes.Rect(0, 0, W, H), R,
          ColDarkBg, ColCrimson, 0.72, 0.38);
    end;

    // Superficie interna do visor (100% limpa para leitura do documento e Tarja opaca)
    Brush.Color := RGBToColor(10, 11, 13);
    Pen.Color := ColBorder;
    Rectangle(R);

    // Reticulos de canto com variacao lenta e perceptivel de luminosidade (fixa se animacoes reduzidas)
    if MovimentoReduzidoAtivo then
      LuzF := 0.75
    else
      LuzF := LuzCiclo[FDocLuzPasso and 7];
    CorRet := MixColor(ColCrimsonDark, TokCrimsonBright, 0.30 + 0.70 * LuzF);
    Pen.Color := CorRet;
    MoveTo(R.Left + 8, R.Top + 24); LineTo(R.Left + 8, R.Top + 8); LineTo(R.Left + 24, R.Top + 8);
    MoveTo(R.Right - 24, R.Top + 8); LineTo(R.Right - 8, R.Top + 8); LineTo(R.Right - 8, R.Top + 24);
    MoveTo(R.Left + 8, R.Bottom - 24); LineTo(R.Left + 8, R.Bottom - 8); LineTo(R.Left + 24, R.Bottom - 8);
    MoveTo(R.Right - 24, R.Bottom - 8); LineTo(R.Right - 8, R.Bottom - 8); LineTo(R.Right - 8, R.Bottom - 24);

    if FDocSelecionadoBloqueado and (not PodeEditarAtributos) then
    begin
      DesenharTarjaCensura(pnlDocViewer.Canvas,
        Classes.Rect(R.Left + 22, R.Top + 24, R.Right - 22, R.Bottom - 44),
        '[ DOCUMENTO BLOQUEADO — CENSURADO ]', True, True);

      Brush.Style := bsClear;
      TS := TextStyle;
      TS.Alignment := taCenter;
      TS.Layout := tlCenter;
      TS.SingleLine := True;
      Font.Name := FonteNome(fpTexto);
      Font.Height := -10;
      Font.Style := [];
      Font.Color := ColTxtDim;
      TextRect(Classes.Rect(R.Left + 16, R.Bottom - 36, R.Right - 16, R.Bottom - 10), 0, 0,
        'Conteúdo bloqueado — disponível após descoberta em sessão.', TS);
      Brush.Style := bsSolid;
    end
    else if (imgDocumento.Picture = nil) or (imgDocumento.Picture.Graphic = nil) or imgDocumento.Picture.Graphic.Empty then
    begin
      if (FPicEmblemaWatermark <> nil) and (FPicEmblemaWatermark.Graphic <> nil) and (not FPicEmblemaWatermark.Graphic.Empty) then
      begin
        MarcaSize := Min(220, Min(R.Right - R.Left - 40, R.Bottom - R.Top - 40));
        if MarcaSize > 24 then
        begin
          MarcaX := R.Left + ((R.Right - R.Left) - MarcaSize) div 2;
          MarcaY := R.Top + ((R.Bottom - R.Top) - MarcaSize) div 2;
          StretchDraw(Classes.Rect(MarcaX, MarcaY, MarcaX + MarcaSize, MarcaY + MarcaSize), FPicEmblemaWatermark.Graphic);
        end;
      end;

      Brush.Style := bsClear;
      TS := TextStyle;
      TS.Alignment := taCenter;
      TS.Layout := tlCenter;
      TS.Wordbreak := True;
      TS.SingleLine := False;
      Font.Name := FonteNome(fpDisplay);
      Font.Height := -12;
      Font.Style := [fsBold];
      Font.Color := ColCrimsonText;
      TextRect(Classes.Rect(R.Left + 16, H div 2 - 40, R.Right - 16, H div 2 - 2), 0, 0,
        'EFÚGIO RPG', TS);
      Font.Name := FonteNome(fpTexto);
      Font.Height := -10;
      Font.Style := [];
      Font.Color := ColTxtDim;
      TextRect(Classes.Rect(R.Left + 16, H div 2 + 2, R.Right - 16, H div 2 + 44), 0, 0,
        'Selecione um documento na lista ou use "+ Carregar Documento"', TS);
      Brush.Style := bsSolid;
    end;
  end;
end;

procedure TForm1.TacticalButtonPaint(Sender: TObject);
var
  Btn: TSpeedButton;
  W, H, OffY: Integer;
  IsHover, IsPressed: Boolean;
  BaseFill, Accent, BdrCol, TxtCol: TColor;
  TS: TTextStyle;
  Pt: TPoint;
begin
  if not (Sender is TSpeedButton) then Exit;
  Btn := TSpeedButton(Sender);
  W := Btn.Width;
  H := Btn.Height;
  if (W <= 2) or (H <= 2) then Exit;

  Pt := Btn.ScreenToClient(Mouse.CursorPos);
  IsHover := Btn.Enabled and PtInRect(Btn.ClientRect, Pt);
  IsPressed := Btn.Enabled and (csLButtonDown in Btn.ControlState);

  case Btn.Tag of
    1: Accent := ColBrass;
    2: Accent := ColCrimson;
    3: Accent := ColGreen;
    4: Accent := ColSanBlue;
    5: Accent := RGBToColor(126, 46, 58);
  else
    Accent := ColBorderHi;
  end;

  if not Btn.Enabled then
  begin
    BaseFill := ColWell;
    BdrCol := ColBorder;
    TxtCol := ColTxtDim;
    Accent := ColBorder;
  end
  else
  begin
    if Btn.Tag = 0 then
      BaseFill := ColCardHdr
    else
      BaseFill := MixColor(ColCardHdr, Accent, 0.22);

    if IsPressed then
      BaseFill := MixColor(BaseFill, ColDarkBg, 0.35)
    else if IsHover then
      BaseFill := MixColor(BaseFill, Accent, 0.24);

    if IsHover then
      BdrCol := MixColor(ColBorderHi, Accent, 0.48)
    else if (Btn.Tag >= 1) and (Btn.Tag <= 5) then
      BdrCol := MixColor(ColBorderHi, Accent, 0.28)
    else
      BdrCol := ColBorderHi;

    TxtCol := ColTxtPrimary;
  end;

  OffY := Ord(IsPressed);
  with Btn.Canvas do
  begin
    Brush.Color := BaseFill;
    Pen.Color := BdrCol;
    Rectangle(0, 0, W, H);

    // Subtle top sheen & left accent bar
    if Btn.Enabled then
    begin
      Pen.Color := MixColor(BaseFill, ColTxtPrimary, 0.10);
      MoveTo(2, 1);
      LineTo(W - 2, 1);
      Brush.Color := Accent;
      FillRect(Classes.Rect(1, 1, 4, H - 1));
    end;

    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
    Font.Height := -11;
    Font.Style := [fsBold];
    Font.Color := TxtCol;
    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.EndEllipsis := True;
    TextRect(Classes.Rect(6, OffY, W - 4, H + OffY), 6, OffY, Btn.Caption, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TForm1.TogglePillPaint(Sender: TObject);
var
  Btn: TSpeedButton;
  W, H: Integer;
  IsHover, IsDown: Boolean;
  Accent, FillCol, BdrCol, TxtCol: TColor;
  DotR, TextR: TRect;
  TS: TTextStyle;
  Pt: TPoint;
begin
  if not (Sender is TSpeedButton) then Exit;
  Btn := TSpeedButton(Sender);
  W := Btn.Width;
  H := Btn.Height;
  if (W <= 2) or (H <= 2) then Exit;

  Pt := Btn.ScreenToClient(Mouse.CursorPos);
  IsHover := Btn.Enabled and PtInRect(Btn.ClientRect, Pt);
  IsDown := Btn.Down;

  case Btn.Tag of
    2: Accent := ColCrimson;
    4: Accent := ColSanBlue;
  else
    Accent := ColBrass;
  end;

  if not Btn.Enabled then
  begin
    FillCol := ColWell;
    BdrCol := ColBorder;
    TxtCol := ColTxtDim;
  end
  else if IsDown then
  begin
    FillCol := MixColor(ColCardHdr, Accent, 0.30);
    BdrCol := Accent;
    TxtCol := ColTxtPrimary;
  end
  else
  begin
    FillCol := ColWell;
    if IsHover then
    begin
      FillCol := ColHover;
      BdrCol := ColBorderHi;
      TxtCol := ColTxtPrimary;
    end
    else
    begin
      BdrCol := ColBorder;
      TxtCol := ColTxtMuted;
    end;
  end;

  with Btn.Canvas do
  begin
    Brush.Color := FillCol;
    Pen.Color := BdrCol;
    Rectangle(0, 0, W, H);

    // Status LED square on left
    DotR := Classes.Rect(9, (H - 8) div 2, 17, (H + 8) div 2);
    if IsDown then
    begin
      Brush.Color := Accent;
      Pen.Color := MixColor(Accent, clWhite, 0.35);
    end
    else
    begin
      Brush.Color := ColCard;
      Pen.Color := ColBorderHi;
    end;
    Rectangle(DotR);

    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
    Font.Height := -11;
    if IsDown then
      Font.Style := [fsBold]
    else
      Font.Style := [];
    Font.Color := TxtCol;
    TS := TextStyle;
    TS.Alignment := taLeftJustify;
    TS.Layout := tlCenter;
    TS.EndEllipsis := True;
    TextR := Classes.Rect(23, 0, W - 6, H);
    TextRect(TextR, 23, 0, Btn.Caption, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TForm1.ComboDarkDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
var
  CB: TComboBox;
  TS: TTextStyle;
begin
  if not (Control is TComboBox) then Exit;
  CB := TComboBox(Control);

  with CB.Canvas do
  begin
    if odSelected in State then
      Brush.Color := ColBrassDark
    else
      Brush.Color := ColWell;
    FillRect(ARect);

    if (Index >= 0) and (Index < CB.Items.Count) then
    begin
      Brush.Style := bsClear;
      Font.Name := FonteNome(fpTexto);
      Font.Height := -11;
      Font.Style := [];
      Font.Color := ColTxtPrimary;
      TS := TextStyle;
      TS.Alignment := taLeftJustify;
      TS.Layout := tlCenter;
      TS.EndEllipsis := True;
      TextRect(Classes.Rect(ARect.Left + 6, ARect.Top, ARect.Right - 4, ARect.Bottom),
        ARect.Left + 6, ARect.Top, CB.Items[Index], TS);
      Brush.Style := bsSolid;
    end;
  end;
end;

procedure TForm1.ReposicionarTopoMaleta;
var
  NovaDica: string;
begin
  if Assigned(FBtnAbrirArmaduras) and (pnlMaletaTopo <> nil) then
  begin
    if btnReceberItem <> nil then
      btnReceberItem.SetBounds(14, 10, 146, 32);
    if btnNovoItemManual <> nil then
      btnNovoItemManual.SetBounds(168, 10, 106, 32);
    FBtnAbrirArmaduras.SetBounds(Max(286, pnlMaletaTopo.ClientWidth - 156), 10, 144, 32);
    if laMaletaDica <> nil then
    begin
      laMaletaDica.SetBounds(282, 8, Max(60, FBtnAbrirArmaduras.Left - 290), 36);
      NovaDica := 'Arraste  •  R gira' + LineEnding + 'Dir. descarta';
      if laMaletaDica.Caption <> NovaDica then
        laMaletaDica.Caption := NovaDica;
      laMaletaDica.Visible := laMaletaDica.Width >= 90;
    end;
  end;
end;

procedure TForm1.CalcularGeometriaMaleta;
var
  GridCols, GridRows, W, H, AvailW, AvailH, CaseW, CaseH: Integer;
begin
  if pbMaleta = nil then Exit;
  W := pbMaleta.Width;
  H := pbMaleta.Height;
  if (W < 80) or (H < 80) then Exit;

  if CobaiaPlayer <> nil then
  begin
    GridCols := CobaiaPlayer.MaletaColunas;
    GridRows := CobaiaPlayer.MaletaLinhas;
  end
  else
  begin
    GridCols := 5;
    GridRows := 10;
  end;
  GridCols := EnsureRange(GridCols, 3, 12);
  GridRows := EnsureRange(GridRows, 4, 12);

  AvailW := W - 76;
  AvailH := H - 96;
  FMaletaCellSize := Min(AvailW div GridCols, AvailH div GridRows);
  FMaletaCellSize := EnsureRange(FMaletaCellSize, 32, 66);

  CaseW := FMaletaCellSize * GridCols + 44;
  CaseH := FMaletaCellSize * GridRows + 72;

  FMaletaCaseRect.Left := (W - CaseW) div 2;
  FMaletaCaseRect.Top := (H - CaseH) div 2;
  FMaletaCaseRect.Right := FMaletaCaseRect.Left + CaseW;
  FMaletaCaseRect.Bottom := FMaletaCaseRect.Top + CaseH;

  FMaletaOriginX := FMaletaCaseRect.Left + 26;
  FMaletaOriginY := FMaletaCaseRect.Top + 48;
end;

function TForm1.PontoParaSlotMaleta(X, Y: Integer; out Col, Row: Integer): Boolean;
var
  GridCols, GridRows: Integer;
begin
  CalcularGeometriaMaleta;
  Col := -1;
  Row := -1;
  if FMaletaCellSize <= 0 then Exit(False);
  if (X < FMaletaOriginX) or (Y < FMaletaOriginY) then Exit(False);
  if CobaiaPlayer <> nil then
  begin
    GridCols := CobaiaPlayer.MaletaColunas;
    GridRows := CobaiaPlayer.MaletaLinhas;
  end
  else
  begin
    GridCols := 5;
    GridRows := 10;
  end;
  Col := (X - FMaletaOriginX) div FMaletaCellSize;
  Row := (Y - FMaletaOriginY) div FMaletaCellSize;
  Result := (Col >= 0) and (Col < GridCols) and (Row >= 0) and (Row < GridRows);
end;

procedure TForm1.ObterSlotDrop(HoverCol, HoverRow, Larg, Alt: Integer; out DropCol, DropRow: Integer);
var
  MaxCol, MaxRow, OffC, OffR, GridCols, GridRows: Integer;
begin
  if (Larg < 1) or (Alt < 1) then
  begin
    DropCol := HoverCol;
    DropRow := HoverRow;
    Exit;
  end;
  if CobaiaPlayer <> nil then
  begin
    GridCols := CobaiaPlayer.MaletaColunas;
    GridRows := CobaiaPlayer.MaletaLinhas;
  end
  else
  begin
    GridCols := 5;
    GridRows := 10;
  end;
  MaxCol := Max(0, GridCols - Larg);
  MaxRow := Max(0, GridRows - Alt);
  OffC := Min(FMaletaDragOffCol, Max(0, Larg - 1));
  OffR := Min(FMaletaDragOffRow, Max(0, Alt - 1));
  DropCol := EnsureRange(HoverCol - OffC, 0, MaxCol);
  DropRow := EnsureRange(HoverRow - OffR, 0, MaxRow);
end;

procedure TForm1.DesenharSilhuetaItem(Canv: TCanvas; const R: TRect; const Nome: string; CorBase: TColor);
var
  Up: string;
  CX, CY, Sz, BodyH: Integer;
  LineCol: TColor;
begin
  Up := UpperCase(Nome);
  BodyH := Max(18, (R.Bottom - R.Top) - 18);
  CX := (R.Left + R.Right) div 2;
  CY := R.Top + (BodyH div 2) + 2;
  Sz := Max(6, Min(R.Right - R.Left - 14, BodyH - 12) div 2);
  LineCol := MixColor(CorBase, ColTxtPrimary, 0.30);

  with Canv do
  begin
    Pen.Color := LineCol;
    Brush.Color := MixColor(CorBase, ColTxtPrimary, 0.14);
    Pen.Width := 1;

    if (Pos('KIT', Up) > 0) or (Pos('MED', Up) > 0) or (Pos('CURA', Up) > 0) or (Pos('BAND', Up) > 0) then
    begin
      // Medical cross
      Rectangle(CX - Max(3, Sz div 3), CY - Sz, CX + Max(3, Sz div 3), CY + Sz);
      Rectangle(CX - Sz, CY - Max(3, Sz div 3), CX + Sz, CY + Max(3, Sz div 3));
    end
    else if (Pos('ESCOPETA', Up) > 0) or (Pos('RIFLE', Up) > 0) or (Pos('FUZIL', Up) > 0) then
    begin
      // Long firearm silhouette
      Rectangle(R.Left + 18, CY - 3, R.Right - 16, CY + 2);
      Rectangle(R.Left + 12, CY, R.Left + 28, CY + 6);
      Rectangle(CX - 8, CY + 2, CX + 6, CY + 6);
    end
    else if (Pos('PISTOLA', Up) > 0) or (Pos('REV', Up) > 0) or (Pos('ARMA', Up) > 0) then
    begin
      // Handgun silhouette cleanly above footer
      Rectangle(CX - Sz - 4, CY - 5, CX + Sz + 4, CY);
      Rectangle(CX - Sz - 4, CY - 1, CX - Sz div 3, CY + Sz - 2);
    end
    else
    begin
      // Crate / equipment diamond
      Polygon([Point(CX, CY - Sz), Point(CX + Sz, CY), Point(CX, CY + Sz), Point(CX - Sz, CY)]);
    end;
  end;
end;

procedure TForm1.pbMaletaPaint(Sender: TObject);
var
  GridCols, GridRows, W, H, C, R, i, UsedSlots, RublosVal, CellX, CellY, DropC, DropR: Integer;
  MarcaSize, MarcaX, MarcaY: Integer;
  TrayRect, CellRect, ItemRect, DestRect, BadgeRect, GhostRect, ClipR: TRect;
  Item, ItemHover: TItem;
  Pic: TPicture;
  RealcePng: TPortableNetworkGraphic;
  ImgW, ImgH, VisW, VisH, DispW, DispH, DrawW, DrawH, Pad, EspUsada, PadRealce: Integer;
  BoxH, AreaTop, AreaH, PulsoAtivo: Integer;
  Scale: Double;
  TileCol, BdrCol, GhostCol, GhostFill, CorRealceUso: TColor;
  Txt, SzTag, FundoKey: string;
  TS: TTextStyle;
  FreeOk, Rot90: Boolean;
  Canv, BgCanv: TCanvas;
begin
  if pbMaleta = nil then Exit;
  CalcularGeometriaMaleta;
  W := pbMaleta.Width;
  H := pbMaleta.Height;
  if (W <= 2) or (H <= 2) then Exit;

  if Assigned(FBufMaleta) then
  begin
    if (FBufMaleta.Width <> W) or (FBufMaleta.Height <> H) then
      FBufMaleta.SetSize(W, H);
    Canv := FBufMaleta.Canvas;
  end
  else
    Canv := pbMaleta.Canvas;

  TS := Canv.TextStyle;

  RublosVal := 0;
  if CobaiaPlayer <> nil then
  begin
    GridCols := CobaiaPlayer.MaletaColunas;
    GridRows := CobaiaPlayer.MaletaLinhas;
    RublosVal := CobaiaPlayer.Rublos;
  end
  else
  begin
    GridCols := 5;
    GridRows := 10;
  end;
  GridCols := EnsureRange(GridCols, 3, 12);
  GridRows := EnsureRange(GridRows, 4, 12);

  UsedSlots := 0;
  if CobaiaPlayer <> nil then
    for i := 0 to CobaiaPlayer.QuantidadeItens - 1 do
    begin
      Item := CobaiaPlayer.ObterItemPorIndice(i);
      if Item <> nil then
        Inc(UsedSlots, Item.Largura * Item.Altura);
    end;

  ItemHover := nil;
  if (CobaiaPlayer <> nil) and (ItemSegurado = nil) and (FMaletaHoverCol >= 0) and (FMaletaHoverRow >= 0) then
    ItemHover := CobaiaPlayer.ObterItemNaPosicao(FMaletaHoverCol, FMaletaHoverRow);

  // Camada estatica da maleta (moldura, celulas, coordenadas, marca d'agua, slots bloqueados) cacheada em FBufMaletaFundo
  if CobaiaPlayer <> nil then
    Txt := CobaiaPlayer.ChaveSlotsBloqueados
  else
    Txt := '';
  FundoKey := Format('%dx%d|%dx%d|%d|%d|%d|%d|%d|%d|%d|%s',
    [W, H, GridCols, GridRows, FMaletaOriginX, FMaletaOriginY, FMaletaCellSize,
     ColorToRGB(ColDarkBg), ColorToRGB(ColBorderHi), ColorToRGB(ColCrimsonBright),
     Ord(PodeEditarAtributos), Txt]);
  if Assigned(FBufMaletaFundo) and
     ((FMaletaFundoKey <> FundoKey) or (FBufMaletaFundo.Width <> W) or (FBufMaletaFundo.Height <> H)) then
  begin
    if (FBufMaletaFundo.Width <> W) or (FBufMaletaFundo.Height <> H) then
      FBufMaletaFundo.SetSize(W, H);
    BgCanv := FBufMaletaFundo.Canvas;
    with BgCanv do
    begin
      Brush.Style := bsSolid;
      Brush.Color := ColDarkBg;
      FillRect(0, 0, W, H);

      // Subtle workbench crosshairs
      Pen.Color := RGBToColor(24, 25, 30);
      MoveTo(16, 16); LineTo(42, 16); MoveTo(16, 16); LineTo(16, 42);
      MoveTo(W - 42, 16); LineTo(W - 16, 16); MoveTo(W - 16, 16); LineTo(W - 16, 42);
      MoveTo(16, H - 16); LineTo(42, H - 16); MoveTo(16, H - 42); LineTo(16, H - 16);
      MoveTo(W - 42, H - 16); LineTo(W - 16, H - 16); MoveTo(W - 16, H - 42); LineTo(W - 16, H - 16);

      // Outer attaché case shell
      Brush.Color := RGBToColor(26, 27, 32);
      Pen.Color := ColBorderHi;
      Rectangle(FMaletaCaseRect);

      // Case highlight & shadow bevel
      Pen.Color := RGBToColor(58, 60, 68);
      MoveTo(FMaletaCaseRect.Left + 1, FMaletaCaseRect.Bottom - 2);
      LineTo(FMaletaCaseRect.Left + 1, FMaletaCaseRect.Top + 1);
      LineTo(FMaletaCaseRect.Right - 1, FMaletaCaseRect.Top + 1);
      Pen.Color := RGBToColor(8, 9, 11);
      MoveTo(FMaletaCaseRect.Left + 1, FMaletaCaseRect.Bottom - 1);
      LineTo(FMaletaCaseRect.Right - 1, FMaletaCaseRect.Bottom - 1);
      LineTo(FMaletaCaseRect.Right - 1, FMaletaCaseRect.Top + 1);

      // Metallic corner guards
      Brush.Color := RGBToColor(38, 40, 46);
      Pen.Color := ColBorderHi;
      Rectangle(FMaletaCaseRect.Left, FMaletaCaseRect.Top, FMaletaCaseRect.Left + 14, FMaletaCaseRect.Top + 14);
      Rectangle(FMaletaCaseRect.Right - 14, FMaletaCaseRect.Top, FMaletaCaseRect.Right, FMaletaCaseRect.Top + 14);
      Rectangle(FMaletaCaseRect.Left, FMaletaCaseRect.Bottom - 14, FMaletaCaseRect.Left + 14, FMaletaCaseRect.Bottom);
      Rectangle(FMaletaCaseRect.Right - 14, FMaletaCaseRect.Bottom - 14, FMaletaCaseRect.Right, FMaletaCaseRect.Bottom);

      // Top suitcase clasp latches
      Brush.Color := ColCrimsonDark;
      Pen.Color := ColCrimsonBright;
      Rectangle(FMaletaCaseRect.Left + 62, FMaletaCaseRect.Top - 2, FMaletaCaseRect.Left + 106, FMaletaCaseRect.Top + 7);
      Rectangle(FMaletaCaseRect.Right - 106, FMaletaCaseRect.Top - 2, FMaletaCaseRect.Right - 62, FMaletaCaseRect.Top + 7);

      // Case header stencil (compacto se a maleta for estreita)
      Brush.Style := bsClear;
      Font.Name := FonteNome(fpDisplay);
      Font.Height := -10;
      Font.Style := [fsBold];
      Font.Color := ColCrimsonText;
      if FMaletaCellSize * GridCols < 310 then
        TextOut(FMaletaOriginX, FMaletaCaseRect.Top + 15, 'MALETA // EFÚGIO')
      else
        TextOut(FMaletaOriginX, FMaletaCaseRect.Top + 15, 'MALETA DE CAMPO // EFÚGIO');

      // Column letters A..L
      Font.Height := -9;
      Font.Color := ColTxtDim;
      for C := 0 to GridCols - 1 do
        TextOut(FMaletaOriginX + C * FMaletaCellSize + FMaletaCellSize div 2 - 3, FMaletaOriginY - 13, Chr(Ord('A') + C));

      // Row numbers 1..GridRows
      for R := 0 to GridRows - 1 do
      begin
        Txt := IntToStr(R + 1);
        TextOut(FMaletaOriginX - 15 - (Ord(R >= 9) * 3), FMaletaOriginY + R * FMaletaCellSize + FMaletaCellSize div 2 - 6, Txt);
      end;
      Brush.Style := bsSolid;

      // Inner recessed foam tray
      TrayRect := Classes.Rect(FMaletaOriginX - 2, FMaletaOriginY - 2,
        FMaletaOriginX + FMaletaCellSize * GridCols + 2, FMaletaOriginY + FMaletaCellSize * GridRows + 2);
      Brush.Color := RGBToColor(9, 10, 12);
      Pen.Color := RGBToColor(54, 56, 64);
      Rectangle(TrayRect);

      // Draw all slots
      for R := 0 to GridRows - 1 do
        for C := 0 to GridCols - 1 do
        begin
          CellX := FMaletaOriginX + C * FMaletaCellSize;
          CellY := FMaletaOriginY + R * FMaletaCellSize;
          CellRect := Classes.Rect(CellX + 1, CellY + 1, CellX + FMaletaCellSize - 1, CellY + FMaletaCellSize - 1);

          Brush.Color := RGBToColor(15, 16, 20);
          Pen.Color := RGBToColor(27, 28, 34);
          Rectangle(CellRect);

          // Micro crosshair inside each slot pocket
          Pen.Color := RGBToColor(30, 32, 38);
          MoveTo(CellX + FMaletaCellSize div 2 - 3, CellY + FMaletaCellSize div 2);
          LineTo(CellX + FMaletaCellSize div 2 + 4, CellY + FMaletaCellSize div 2);
          MoveTo(CellX + FMaletaCellSize div 2, CellY + FMaletaCellSize div 2 - 3);
          LineTo(CellX + FMaletaCellSize div 2, CellY + FMaletaCellSize div 2 + 4);
        end;

      // Efúgio watermark in tray background (pre-scaled once into static buffer)
      if (FPicEmblemaWatermark <> nil) and (FPicEmblemaWatermark.Graphic <> nil) and (not FPicEmblemaWatermark.Graphic.Empty) then
      begin
        MarcaSize := Round(Min(TrayRect.Right - TrayRect.Left, TrayRect.Bottom - TrayRect.Top) * 0.72);
        if MarcaSize > 24 then
        begin
          MarcaX := TrayRect.Left + ((TrayRect.Right - TrayRect.Left) - MarcaSize) div 2;
          MarcaY := TrayRect.Top + ((TrayRect.Bottom - TrayRect.Top) - MarcaSize) div 2;
          StretchDraw(Classes.Rect(MarcaX, MarcaY, MarcaX + MarcaSize, MarcaY + MarcaSize), FPicEmblemaWatermark.Graphic);
        end;
      end;

      // Tarja de Censura sobre slots bloqueados (jogador ve tarja opaca; mestre ve marcacao tecnica discreta)
      if CobaiaPlayer <> nil then
      begin
        for R := 0 to GridRows - 1 do
          for C := 0 to GridCols - 1 do
            if CobaiaPlayer.SlotEstaBloqueado(C, R) then
            begin
              CellX := FMaletaOriginX + C * FMaletaCellSize;
              CellY := FMaletaOriginY + R * FMaletaCellSize;
              CellRect := Classes.Rect(CellX + 1, CellY + 1, CellX + FMaletaCellSize - 1, CellY + FMaletaCellSize - 1);
              if not PodeEditarAtributos then
                DesenharTarjaCensura(BgCanv, CellRect, '///', True, False)
              else
              begin
                Brush.Style := bsSolid;
                Brush.Color := RGBToColor(18, 17, 20);
                Pen.Style := psDot;
                Pen.Color := TokAmber;
                Rectangle(CellRect);
                Pen.Style := psSolid;
                Brush.Style := bsClear;
                Font.Name := FonteNome(fpDado);
                Font.Height := -9;
                Font.Style := [fsBold];
                Font.Color := TokAmber;
                TS.Alignment := taCenter;
                TS.Layout := tlCenter;
                TS.SingleLine := True;
                TextRect(CellRect, CellRect.Left, CellRect.Top, 'BLQ', TS);
                Brush.Style := bsSolid;
              end;
            end;
      end;
    end;
    FMaletaFundoKey := FundoKey;
  end;

  with Canv do
  begin
    if Assigned(FBufMaletaFundo) then
      Draw(0, 0, FBufMaletaFundo)
    else
    begin
      Brush.Style := bsSolid;
      Brush.Color := ColDarkBg;
      FillRect(0, 0, W, H);
    end;

    // Poeira contida SOMENTE na bancada externa fora da caixa da maleta (nunca sobre grade ou itens; pausa ao arrastar)
    if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) and (ItemSegurado = nil) then
      FAtmosfera.DesenharPoeiraMoldura(Canv, Classes.Rect(0, 0, W, H), FMaletaCaseRect,
        ColDarkBg, ColCrimson, 0.35, 0.34);

    // Dynamic Rublos/slot counter (fpTexto garante o glifo U+20BD ₽ no Win32 e GTK2)
    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
    Font.Height := -10;
    Font.Style := [fsBold];
    if FMaletaCellSize * GridCols < 310 then
      Txt := Format('₽%d • %d/%d', [RublosVal, UsedSlots, GridCols * GridRows])
    else
      Txt := Format('₽ %d • %d/%d SLOTS', [RublosVal, UsedSlots, GridCols * GridRows]);
    Font.Color := ColTxtMuted;
    TextOut(FMaletaOriginX + FMaletaCellSize * GridCols - TextWidth(Txt), FMaletaCaseRect.Top + 15, Txt);
    Brush.Style := bsSolid;

    // Draw stored items as merged RE4 equipment blocks
    if CobaiaPlayer <> nil then
    begin
      for i := 0 to CobaiaPlayer.QuantidadeItens - 1 do
      begin
        Item := CobaiaPlayer.ObterItemPorIndice(i);
        if Item = nil then Continue;

        if Item = ItemSegurado then
        begin
          // Ghosted original footprint while dragging
          ItemRect := Classes.Rect(
            FMaletaOriginX + OrigemX * FMaletaCellSize + 2,
            FMaletaOriginY + OrigemY * FMaletaCellSize + 2,
            FMaletaOriginX + (OrigemX + OrigemLarg) * FMaletaCellSize - 2,
            FMaletaOriginY + (OrigemY + OrigemAlt) * FMaletaCellSize - 2);
          Brush.Color := RGBToColor(22, 24, 29);
          Pen.Style := psDot;
          Pen.Color := ColBorderHi;
          Rectangle(ItemRect);
          Pen.Style := psSolid;
          Continue;
        end;

        ItemRect := Classes.Rect(
          FMaletaOriginX + Item.SlotX * FMaletaCellSize + 2,
          FMaletaOriginY + Item.SlotY * FMaletaCellSize + 2,
          FMaletaOriginX + (Item.SlotX + Item.Largura) * FMaletaCellSize - 2,
          FMaletaOriginY + (Item.SlotY + Item.Altura) * FMaletaCellSize - 2);

        TileCol := MixColor(RGBToColor(18, 20, 24), ColorToRGB(Item.Cor), 0.14);
        if Item = ItemHover then
          TileCol := MixColor(TileCol, ColTxtPrimary, 0.07);

        PulsoAtivo := 0;
        if (Item = ItemSelecionado) and (ItemSegurado = nil) and (not MovimentoReduzidoAtivo) then
        begin
          if FDemoPulsoNivel >= 0 then
            PulsoAtivo := FDemoPulsoNivel
          else
            PulsoAtivo := FMaletaPulsoNivel;
        end;

        if Item = ItemSelecionado then
          BdrCol := MixColor(ColAmber, TokOsso, PulsoAtivo * 0.22)
        else if Item.Equipado then
          BdrCol := ColCrimsonBright
        else if Item = ItemHover then
          BdrCol := ColTxtMuted
        else
          BdrCol := ColBorderHi;

        Brush.Color := TileCol;
        Pen.Color := BdrCol;
        Rectangle(ItemRect);

        // Top sheen stripe
        Brush.Color := MixColor(TileCol, clWhite, 0.08);
        FillRect(Classes.Rect(ItemRect.Left + 2, ItemRect.Top + 2, ItemRect.Right - 2, ItemRect.Top + 4));

        if Item = ItemSelecionado then
        begin
          Brush.Style := bsClear;
          Pen.Color := BdrCol;
          Rectangle(ItemRect.Left + 1, ItemRect.Top + 1, ItemRect.Right - 1, ItemRect.Bottom - 1);
          Brush.Style := bsSolid;
        end;

        // PNG Sprite com recorte do bounding box alfa + realce de silhueta cacheado (somente na maleta) + rotacao 90°
        Pic := ObterImagemCache(Item.ImagemArquivo);
        if (Pic <> nil) and (Pic.Width > 0) and (Pic.Height > 0) then
        begin
          EspUsada := RealceSilhuetaEspessura;
          CorRealceUso := RealceSilhuetaCor;
          if Item = ItemSelecionado then
          begin
            EspUsada := Min(TOK_REALCE_SILHUETA_ESP_MAX, EspUsada + 1);
            CorRealceUso := CorPulsoSilhuetaSelecionada(PulsoAtivo);
          end;
          // Margem justa para o contorno caber dentro da caixa sem encolher itens longos
          Pad := 2 + EspUsada;
          BoxH := ItemRect.Bottom - ItemRect.Top;
          AreaTop := ItemRect.Top + Pad;
          // Em caixas altas (>= 2 celulas), preserva a faixa do nome no rodape;
          // em caixas de 1 linha (ex.: 4x1), aproveita toda a altura para preencher de ponta a ponta.
          if BoxH >= 96 then
            AreaH := (ItemRect.Bottom - 18) - AreaTop - 2
          else
            AreaH := BoxH - Pad * 2;
          DispW := (ItemRect.Right - ItemRect.Left) - Pad * 2;
          DispH := AreaH;
          if (DispW > 0) and (DispH > 0) then
          begin
            ObterDimensoesVisiveisItem(Item.ImagemArquivo, Pic, VisW, VisH);
            Rot90 := ItemDeveRotacionar90(Item, Pic);
            if Rot90 then
            begin
              ImgW := VisH;
              ImgH := VisW;
            end
            else
            begin
              ImgW := VisW;
              ImgH := VisH;
            end;
            Scale := DispW / ImgW;
            if (DispH / ImgH) < Scale then
              Scale := DispH / ImgH;
            DrawW := Max(1, Round(ImgW * Scale));
            DrawH := Max(1, Round(ImgH * Scale));
            DestRect.Left := ItemRect.Left + ((ItemRect.Right - ItemRect.Left) - DrawW) div 2;
            if BoxH >= 96 then
              DestRect.Top := AreaTop + Max(0, (DispH - DrawH) div 2)
            else if (BoxH >= 32) and (DrawH <= (BoxH - 18 - Pad)) then
              DestRect.Top := ItemRect.Top + Pad + Max(0, ((BoxH - 18 - Pad) - DrawH) div 2)
            else
              DestRect.Top := ItemRect.Top + Pad + Max(0, (DispH - DrawH) div 2);
            DestRect.Right := DestRect.Left + DrawW;
            DestRect.Bottom := DestRect.Top + DrawH;
            RealcePng := ObterSpriteRealceMaleta(Item.ImagemArquivo, DrawW, DrawH,
              CorRealceUso, EspUsada, PadRealce, Rot90);
            if RealcePng <> nil then
              Draw(DestRect.Left - PadRealce, DestRect.Top - PadRealce, RealcePng)
            else
              StretchDraw(DestRect, Pic.Graphic);
          end;
        end
        else
        begin
          DesenharSilhuetaItem(Canv, ItemRect, Item.Nome, TileCol);
        end;

        // Item name footer strip inside merged tile (recorte estrito dentro do proprio item)
        ClipR := Classes.Rect(ItemRect.Left + 2, ItemRect.Bottom - 18, ItemRect.Right - 2, ItemRect.Bottom - 2);
        if (ClipR.Right - ClipR.Left > 26) and (ItemRect.Bottom - ItemRect.Top >= 32) then
        begin
          Brush.Color := MixColor(ColDarkBg, TileCol, 0.25);
          FillRect(ClipR);

          Brush.Style := bsClear;
          Font.Name := FonteNome(fpTexto);
          Font.Height := -10;
          Font.Style := [fsBold];
          Font.Color := ColTxtPrimary;
          TS.Alignment := taLeftJustify;
          TS.Layout := tlCenter;
          TS.SingleLine := True;
          TS.Clipping := True;
          TS.EndEllipsis := True;
          // Leave room for ammo/qty badge if needed
          if Item.MunicaoMax > 0 then
            Dec(ClipR.Right, 38)
          else if Item.Quantidade > 1 then
            Dec(ClipR.Right, 28);
          if ClipR.Right > ClipR.Left + 10 then
            TextRect(Classes.Rect(ClipR.Left + 4, ClipR.Top, ClipR.Right, ClipR.Bottom),
              ClipR.Left + 4, ClipR.Top, Item.Nome, TS);
          Brush.Style := bsSolid;
        end;

        // Dimension stamp top-left (subtle)
        Brush.Style := bsClear;
        Font.Name := FonteNome(fpTexto);
        Font.Height := -9;
        Font.Style := [];
        Font.Color := MixColor(ColTxtMuted, clWhite, 0.25);
        SzTag := Format('%dx%d', [Item.Largura, Item.Altura]);
        TextOut(ItemRect.Left + 5, ItemRect.Top + 4, SzTag);
        Brush.Style := bsSolid;

        // Broken or Equipped badge top-right
        if (CobaiaPlayer <> nil) and CobaiaPlayer.ItemQuebrado(Item) then
        begin
          BadgeRect := Classes.Rect(ItemRect.Right - 58, ItemRect.Top + 4, ItemRect.Right - 4, ItemRect.Top + 17);
          Brush.Color := MixColor(ColWell, ColCrimsonBright, 0.35);
          Pen.Color := ColCrimsonBright;
          Rectangle(BadgeRect);
          Brush.Style := bsClear;
          Font.Height := -8;
          Font.Style := [fsBold];
          Font.Color := MixColor(ColTxtPrimary, ColCrimsonBright, 0.30);
          TS.Alignment := taCenter;
          TS.Layout := tlCenter;
          TextRect(BadgeRect, BadgeRect.Left, BadgeRect.Top, 'QUEBRADA', TS);
          Brush.Style := bsSolid;
        end
        else if Item.Equipado then
        begin
          BadgeRect := Classes.Rect(ItemRect.Right - 32, ItemRect.Top + 4, ItemRect.Right - 4, ItemRect.Top + 17);
          Brush.Color := ColCrimsonBright;
          Pen.Color := MixColor(ColCrimsonBright, clWhite, 0.30);
          Rectangle(BadgeRect);
          Brush.Style := bsClear;
          Font.Height := -9;
          Font.Style := [fsBold];
          Font.Color := ColTxtPrimary;
          TS.Alignment := taCenter;
          TS.Layout := tlCenter;
          TextRect(BadgeRect, BadgeRect.Left, BadgeRect.Top, 'EQP', TS);
          Brush.Style := bsSolid;
        end;

        // Ammo or Stack badge bottom-right
        if Item.MunicaoMax > 0 then
        begin
          Txt := Format('%d/%d', [Item.MunicaoAtual, Item.MunicaoMax]);
          Font.Name := FonteNome(fpDado);
          Font.Height := -10;
          Font.Style := [fsBold];
          BadgeRect := Classes.Rect(ItemRect.Right - TextWidth(Txt) - 10, ItemRect.Bottom - 18,
            ItemRect.Right - 3, ItemRect.Bottom - 3);
          Brush.Color := ColWell;
          if Item.MunicaoAtual <= 0 then
            Pen.Color := ColCrimson
          else
            Pen.Color := ColBrass;
          Rectangle(BadgeRect);
          Brush.Style := bsClear;
          if Item.MunicaoAtual <= 0 then
            Font.Color := ColCrimson
          else
            Font.Color := ColAmber;
          TS.Alignment := taCenter;
          TS.Layout := tlCenter;
          TextRect(BadgeRect, BadgeRect.Left, BadgeRect.Top, Txt, TS);
          Brush.Style := bsSolid;
        end
        else if Item.Quantidade > 1 then
        begin
          Txt := Format('x%d', [Item.Quantidade]);
          Font.Name := FonteNome(fpDado);
          Font.Height := -10;
          Font.Style := [fsBold];
          BadgeRect := Classes.Rect(ItemRect.Right - TextWidth(Txt) - 10, ItemRect.Bottom - 18,
            ItemRect.Right - 3, ItemRect.Bottom - 3);
          Brush.Color := ColWell;
          Pen.Color := ColGreenDark;
          Rectangle(BadgeRect);
          Brush.Style := bsClear;
          Font.Color := ColGreen;
          TS.Alignment := taCenter;
          TS.Layout := tlCenter;
          TextRect(BadgeRect, BadgeRect.Left, BadgeRect.Top, Txt, TS);
          Brush.Style := bsSolid;
        end;
      end;
    end;

    // Live RE4 Drag Placement & Rotation Preview (usa dimensoes temporarias do drag sem mutar o item)
    if (CobaiaPlayer <> nil) and (ItemSegurado <> nil) and (FMaletaHoverCol >= 0) and (FMaletaHoverRow >= 0) then
    begin
      ObterSlotDrop(FMaletaHoverCol, FMaletaHoverRow, FDragLarg, FDragAlt, DropC, DropR);
      FreeOk := CobaiaPlayer.EspacoLivre(FDragLarg, FDragAlt, DropC, DropR, ItemSegurado);
      if FreeOk then
      begin
        GhostCol := ColGreen;
        GhostFill := MixColor(ColWell, ColGreen, 0.32);
      end
      else
      begin
        GhostCol := ColCrimson;
        GhostFill := MixColor(ColWell, ColCrimson, 0.35);
      end;

      GhostRect := Classes.Rect(
        FMaletaOriginX + DropC * FMaletaCellSize + 2,
        FMaletaOriginY + DropR * FMaletaCellSize + 2,
        FMaletaOriginX + (DropC + FDragLarg) * FMaletaCellSize - 2,
        FMaletaOriginY + (DropR + FDragAlt) * FMaletaCellSize - 2);

      Brush.Color := GhostFill;
      Pen.Color := GhostCol;
      Pen.Width := 2;
      Rectangle(GhostRect);
      Pen.Width := 1;

      // Desenha o sprite recortado + rotacionado + realce no preview/ghost durante o arrastar
      Pic := ObterImagemCache(ItemSegurado.ImagemArquivo);
      if (Pic <> nil) and (Pic.Width > 0) and (Pic.Height > 0) then
      begin
        EspUsada := RealceSilhuetaEspessura;
        Pad := 2 + EspUsada;
        DispW := (GhostRect.Right - GhostRect.Left) - Pad * 2;
        DispH := (GhostRect.Bottom - GhostRect.Top) - Pad * 2;
        if (DispW > 0) and (DispH > 0) then
        begin
          ObterDimensoesVisiveisItem(ItemSegurado.ImagemArquivo, Pic, VisW, VisH);
          Rot90 := ItemDeveRotacionar90Dim(FDragLarg, FDragAlt, FDragRot, ItemSegurado.ImagemArquivo, Pic);
          if Rot90 then
          begin
            ImgW := VisH;
            ImgH := VisW;
          end
          else
          begin
            ImgW := VisW;
            ImgH := VisH;
          end;
          Scale := DispW / ImgW;
          if (DispH / ImgH) < Scale then
            Scale := DispH / ImgH;
          DrawW := Max(1, Round(ImgW * Scale));
          DrawH := Max(1, Round(ImgH * Scale));
          DestRect.Left := GhostRect.Left + ((GhostRect.Right - GhostRect.Left) - DrawW) div 2;
          DestRect.Top := GhostRect.Top + ((GhostRect.Bottom - GhostRect.Top) - DrawH) div 2;
          RealcePng := ObterSpriteRealceMaleta(ItemSegurado.ImagemArquivo, DrawW, DrawH,
            RealceSilhuetaCor, EspUsada, PadRealce, Rot90);
          if RealcePng <> nil then
            Draw(DestRect.Left - PadRealce, DestRect.Top - PadRealce, RealcePng);
        end;
      end;

      Brush.Style := bsClear;
      Font.Name := FonteNome(fpTexto);
      Font.Height := -11;
      Font.Style := [fsBold];
      Font.Color := clWhite;
      TS.Alignment := taCenter;
      TS.Layout := tlCenter;
      TS.SingleLine := True;
      TS.Clipping := True;
      TS.EndEllipsis := True;
      TextRect(GhostRect, GhostRect.Left + 4, GhostRect.Top,
        Format('%s (%dx%d)', [ItemSegurado.Nome, FDragLarg, FDragAlt]), TS);
      Brush.Style := bsSolid;
    end;
  end;

  if Assigned(FBufMaleta) then
    pbMaleta.Canvas.Draw(0, 0, FBufMaleta);
end;

procedure TForm1.pbMaletaMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ColunaClicada, LinhaClicada: Integer;
  PontoTela: TPoint;
  Hit: TItem;
begin
  if CobaiaPlayer = nil then Exit;
  // Tira o foco de TEdit/TSpinEdit (ex.: seVidaAtual) ao interagir com a maleta para liberar a tecla R
  if (ActiveControl <> nil) and (ActiveControl is TCustomEdit) then
    ActiveControl := nil;

  if not PontoParaSlotMaleta(X, Y, ColunaClicada, LinhaClicada) then
  begin
    if Button = mbLeft then
    begin
      ItemSelecionado := nil;
      AtualizarDetalhesItemUI;
      pbMaleta.Invalidate;
    end;
    Exit;
  end;

  Hit := CobaiaPlayer.ObterItemNaPosicao(ColunaClicada, LinhaClicada);

  if Button = mbLeft then
  begin
    if FDemoPulsoNivel < 0 then
      FMaletaPulsoNivel := 0;
    ItemSegurado := Hit;
    ItemSelecionado := Hit;
    AtualizarDetalhesItemUI;
    if ItemSegurado <> nil then
    begin
      OrigemX := ItemSegurado.SlotX;
      OrigemY := ItemSegurado.SlotY;
      OrigemLarg := ItemSegurado.Largura;
      OrigemAlt := ItemSegurado.Altura;
      OrigemRot := ItemSegurado.Rotacionado;
      FDragLarg := OrigemLarg;
      FDragAlt := OrigemAlt;
      FDragRot := OrigemRot;
      FMaletaDragOffCol := ColunaClicada - OrigemX;
      FMaletaDragOffRow := LinhaClicada - OrigemY;
      FMaletaHoverCol := ColunaClicada;
      FMaletaHoverRow := LinhaClicada;
    end;
    pbMaleta.Invalidate;
  end
  else if Button = mbRight then
  begin
    ItemAlvoMenu := Hit;
    if ItemAlvoMenu <> nil then
    begin
      ItemSelecionado := ItemAlvoMenu;
      AtualizarDetalhesItemUI;
      pbMaleta.Invalidate;
      PontoTela := pbMaleta.ClientToScreen(Point(X, Y));
      pmInventario.PopUp(PontoTela.X, PontoTela.Y);
    end;
  end;
end;

procedure TForm1.pbMaletaMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  ColHover, RowHover: Integer;
  ItemHover: TItem;
  Dica: string;
  ChangedSlot: Boolean;
begin
  if CobaiaPlayer = nil then Exit;
  if not PontoParaSlotMaleta(X, Y, ColHover, RowHover) then
  begin
    ColHover := -1;
    RowHover := -1;
  end;

  ChangedSlot := (ColHover <> FMaletaHoverCol) or (RowHover <> FMaletaHoverRow);
  FMaletaHoverCol := ColHover;
  FMaletaHoverRow := RowHover;

  if (ColHover >= 0) and (RowHover >= 0) then
    ItemHover := CobaiaPlayer.ObterItemNaPosicao(ColHover, RowHover)
  else
    ItemHover := nil;

  if ItemHover = nil then
  begin
    if pbMaleta.Hint <> '' then
      pbMaleta.Hint := '';
  end
  else
  begin
    Dica := Format('%s (%dx%d)', [ItemHover.Nome, ItemHover.Largura, ItemHover.Altura]);
    if (CobaiaPlayer <> nil) and CobaiaPlayer.ItemQuebrado(ItemHover) then
      Dica := Dica + ' [QUEBRADA]'
    else if ItemHover.Equipado then
      Dica := Dica + ' [Equipado]';
    if (ItemHover.DurabilidadeMax > 0) and (not CobaiaPlayer.ItemQuebrado(ItemHover)) and
       (ItemHover.DurabilidadeVisivel or FModoDevAtivo) then
      Dica := Dica + Format(' | Durab.: %d/%d', [ItemHover.DurabilidadeAtual, ItemHover.DurabilidadeMax]);
    if ItemHover.MunicaoMax > 0 then
      Dica := Dica + Format(' | Munição: %d/%d', [ItemHover.MunicaoAtual, ItemHover.MunicaoMax]);
    if ItemHover.Quantidade > 1 then
      Dica := Dica + Format(' | Qtd: %d', [ItemHover.Quantidade]);
    if ItemHover.Descricao <> '' then
      Dica := Dica + LineEnding + ItemHover.Descricao;
    if pbMaleta.Hint <> Dica then
      pbMaleta.Hint := Dica;
  end;

  if ChangedSlot then
    pbMaleta.Invalidate;
end;

procedure TForm1.pbMaletaMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ColunaSolta, LinhaSolta, DropC, DropR: Integer;
  Valido: Boolean;
begin
  if ItemSegurado = nil then Exit;

  Valido := PontoParaSlotMaleta(X, Y, ColunaSolta, LinhaSolta);
  if Valido then
  begin
    ObterSlotDrop(ColunaSolta, LinhaSolta, FDragLarg, FDragAlt, DropC, DropR);
    Valido := CobaiaPlayer.EspacoLivre(FDragLarg, FDragAlt, DropC, DropR, ItemSegurado);
  end;

  if Valido then
  begin
    ItemSegurado.SlotX := DropC;
    ItemSegurado.SlotY := DropR;
    ItemSegurado.Largura := FDragLarg;
    ItemSegurado.Altura := FDragAlt;
    ItemSegurado.Rotacionado := FDragRot;
    lbItemFeedback.Caption := Format('%s posicionado em (%d, %d) [%dx%d].',
      [ItemSegurado.Nome, DropC + 1, DropR + 1, ItemSegurado.Largura, ItemSegurado.Altura]);
  end
  else
  begin
    // O item real nunca foi mutado durante o drag; mantem exatamente a posicao/orientacao anterior
    lbItemFeedback.Caption := 'Posição inválida ou ocupada — item retornou ao slot original.';
  end;

  AtualizarDetalhesItemUI;
  ItemSegurado := nil;
  pbMaleta.Invalidate;
end;

procedure TForm1.pbMaletaMouseLeave(Sender: TObject);
begin
  if (FMaletaHoverCol <> -1) or (FMaletaHoverRow <> -1) then
  begin
    FMaletaHoverCol := -1;
    FMaletaHoverRow := -1;
    pbMaleta.Invalidate;
  end;
end;

procedure TForm1.pnlLateralClick(Sender: TObject);
begin

end;

procedure TForm1.StringGrid1DrawCell(Sender: TObject; aCol, aRow: Integer;
  aRect: TRect; aState: TGridDrawState);
begin
  // Mantido por compatibilidade; o inventário visual agora é renderizado em pbMaleta.
end;

procedure TForm1.StringGrid1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin

end;

procedure TForm1.StringGrid1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin

end;

procedure TForm1.StringGrid1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin

end;


// pericias

// inteligencia
procedure TForm1.seInteligenciaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seInteligencia.Value;
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Cog.Inteligencia := Valor;
    lbInteligenciaBom.Caption     := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbInteligenciaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// psicologia
procedure TForm1.sePsicologiaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := sePsicologia.Value;
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Cog.Psicologia := Valor;

    lbPsicologiaBom.Caption      := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbPsicologiaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// poder
procedure TForm1.sePoderChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := sePoder.Value;
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Cog.Poder := Valor;

    lbPoderBom.Caption     := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbPoderExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// medicina

procedure TForm1.seMedicinaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seMedicina.Value;
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Cog.Medicina := Valor;

    lbMedicinaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbMedicinaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// primeiros socorros

procedure TForm1.sePrimeirosSocorrosChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := sePrimeirosSocorros.Value;
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Cog.PrimeirosSocorros := Valor;

    lbPrimeirosSocorrosBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbPrimeirosSocorrosExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// cognicao geral

procedure TForm1.seTesteCognicaoChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seTesteCognicao.Value;
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Cog.TesteCognicao := Valor;

    lbTesteCognicaoBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbTesteCognicaoExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// acrobacia
procedure TForm1.seAcrobaciaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seAcrobacia.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Fis.Acrobacia := Valor;

    lbAcrobaciaBom.Caption     := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbAcrobaciaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// arremesso
procedure TForm1.seArremessoChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seArremesso.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Fis.Arremesso := Valor;

    lbArremessoBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbArremessoExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// atletismo
procedure TForm1.seAtletismoChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seAtletismo.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Fis.Atletismo := Valor;

    lbAtletismoBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbAtletismoExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// constituicao

procedure TForm1.seConstituicaoChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seConstituicao.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Fis.Constituicao := Valor;

    lbConstituicaoBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbConstituicaoExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// destreza

procedure TForm1.seDestrezaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seDestreza.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Fis.Destreza := Valor;

    lbDestrezaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbDestrezaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// forca

procedure TForm1.seForcaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seForca.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Fis.Forca := Valor;

    lbForcaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbForcaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// teste fisico

procedure TForm1.seTesteFisicoChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seTesteFisico.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Fis.TesteFisico := Valor;

    lbTesteFisicoBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbTesteFisicoExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// teste geral

procedure TForm1.seTesteGeralChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seTesteGeral.Value;
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Ger.TesteGeral := Valor;

    lbTesteGeralBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbTesteGeralExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// teste interpessoal

procedure TForm1.seTesteInterpessoalChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seTesteInterpessoal.Value;
  if CobaiaPlayer <> nil then
  begin
    CobaiaPlayer.Int.TesteInterpessoal := Valor;

    lbTesteInterpessoalBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbTesteInterpessoalExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// avaliacao

procedure TForm1.seAvaliacaoChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seAvaliacao.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Dil.Avaliacao := Valor;

    lbAvaliacaoBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbAvaliacaoExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// escutar

procedure TForm1.seEscutarChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seEscutar.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Dil.Escutar := Valor;

    lbEscutarBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbEscutarExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// encontrar

procedure TForm1.seEncontrarChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seEncontrar.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Dil.Encontrar := Valor;

    lbEncontrarBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbEncontrarExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// furtividade

procedure TForm1.seFurtividadeChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seFurtividade.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Dil.Furtividade := Valor;

    lbFurtividadeBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbFurtividadeExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// avaliar alvo

procedure TForm1.seAvaliarAlvoChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seAvaliarAlvo.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Dil.AvaliarAlvo := Valor;

    lbAvaliarAlvoBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbAvaliarAlvoExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// teste diligencia

procedure TForm1.seTesteDiligenciaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seTesteDiligencia.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Dil.TesteDiligencia := Valor;

    lbTesteDiligenciaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbTesteDiligenciaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// aparencia

procedure TForm1.seAparenciaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seAparencia.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Int.Aparencia := Valor;

    lbAparenciaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbAparenciaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// intimidar

procedure TForm1.seIntimidarChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seIntimidar.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Int.Intimidar := Valor;

    lbIntimidarBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbIntimidarExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// labia

procedure TForm1.seLabiaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seLabia.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Int.Labia := Valor;

    lbLabiaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbLabiaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// atirar leves

procedure TForm1.seAtirarLevesChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seAtirarLeves.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Bat.AtirarLeves := Valor;

    lbAtirarLevesBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbAtirarLevesExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// atirar pesadas

procedure TForm1.seAtirarPesadasChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seAtirarPesadas.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Bat.AtirarPesadas := Valor;

    lbAtirarPesadasBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbAtirarPesadasExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// batalha

procedure TForm1.seBloqueioChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seBloqueio.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Bat.Bloqueio := Valor;

    lbBloqueioBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbBloqueioExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// esquiva

procedure TForm1.seEsquivaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seEsquiva.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Bat.Esquiva := Valor;

    lbEsquivaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbEsquivaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// luta

procedure TForm1.seLutaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seLuta.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Bat.Luta := Valor;

    lbLutaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbLutaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// modo rajada

procedure TForm1.seModoRajadaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seModoRajada.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Bat.ModoRajada := Valor;

    lbModoRajadaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbModoRajadaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// mecanica

procedure TForm1.seMecanicaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seMecanica.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Ger.Mecanica := Valor;

    lbMecanicaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbMecanicaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// curiosidades

procedure TForm1.seCuriosidadesChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seCuriosidades.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Ger.Curiosidades := Valor;

    lbCuriosidadesBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbCuriosidadesExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// sobrevivencia

procedure TForm1.seSobrevivenciaChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seSobrevivencia.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Ger.Sobrevivencia := Valor;

    lbSobrevivenciaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbSobrevivenciaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// sorte

procedure TForm1.seSorteChange(Sender: TObject);
var Valor: Integer;
begin
  Valor := seSorte.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Ger.Sorte := Valor;

    lbSorteBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbSorteExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// teste batalha

procedure TForm1.seTesteBatalhaChange(Sender: TObject);
var Valor: Integer;
begin
     Valor := seTesteBatalha.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Bat.TesteBatalha := Valor;

    lbTesteBatalhaBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbTesteBatalhaExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

// linguagem

procedure TForm1.seLinguagemChange(Sender: TObject);
var Valor: Integer;
begin
     Valor := seLinguagem.Value;
  if CobaiaPlayer <> nil then
  begin

    CobaiaPlayer.Ger.Linguagem := Valor;

    lbLinguagemBom.Caption := IntToStr(CobaiaPlayer.CalcBom(Valor));
    lbLinguagemExtremo.Caption := IntToStr(CobaiaPlayer.CalcExtremo(Valor));
  end;
end;

procedure TForm1.btnSalvarClick(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;

  if SaveDialog1.Execute then
  begin
    CobaiaPlayer.SalvarEmArquivo(SaveDialog1.FileName);
    ShowMessage('Ficha Salva com sucesso!');
  end;
end;

procedure TForm1.btnCarregarClick(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;

  if OpenDialog1.Execute then
  begin
    try
      CobaiaPlayer.CarregarDeArquivo(OpenDialog1.FileName);
    except
      on E: Exception do
      begin
        ShowMessage('Erro ao carregar ficha: ' + E.Message);
        Exit;
      end;
    end;

    SincronizarUIComCobaia;
    ShowMessage('Ficha carregada!');
  end;
end;

procedure TForm1.btnReceberDocClick(Sender: TObject);
var
  CodigoMestre: string;
  Partes: TStringList;
begin
  CodigoMestre := InputBox('Carregamento de Documento', 'Cole o código do documento:', '');
  if Trim(CodigoMestre) = '' then Exit;

  Partes := TStringList.Create;
  try
    Partes.Delimiter := '|';
    Partes.StrictDelimiter := True;
    Partes.DelimitedText := CodigoMestre;

    if Partes.Count = 2 then
    begin
      if CobaiaPlayer <> nil then
        CobaiaPlayer.AddDocumento(Partes[0], Partes[1]);

      lbDocumentos.Items.Add(Partes[0]);
      CaminhosDocs.Add(Partes[1]);
      lbDocumentos.ItemIndex := lbDocumentos.Items.Count - 1;
      lbDocumentosClick(nil);
      pnlDocViewer.Invalidate;

      ShowMessage('Novo documento recebido: ' + Partes[0]);
    end
    else
      ShowMessage('Código inválido! Formato: Titulo|arquivo.png');
  finally
    Partes.Free;
  end;
end;

procedure TForm1.btnReceberItemClick(Sender: TObject);
var
  CodigoMestre, ItemCriado, MsgErroCloud: string;
  Partes: TStringList;
  NomeItem, ImgItem: string;
  Larg, Alt, VagaX, VagaY: Integer;
  CorItem: TColor;
begin
  if CobaiaPlayer = nil then Exit;

  CodigoMestre := Trim(InputBox('Carregamento de item',
    'Cole o código único OVS-XXXX-XXXX ou Nome|L|A|Cor:', ''));
  if CodigoMestre = '' then Exit;

  if Pos('OVS-', UpperCase(CodigoMestre)) = 1 then
  begin
    if (FCloudCliente = nil) or (not FCloudCliente.ConectadoNaMesa) then
    begin
      ShowMessage('Conecte-se à mesa na aba "06  CLOUD" antes de resgatar códigos únicos OVS-.');
      Exit;
    end;
    if FCloudCliente.ResgatarCodigoItemUnico(FCloudCliente.MesaAtualId, UpperCase(CodigoMestre),
      CobaiaPlayer, ItemCriado, MsgErroCloud) then
    begin
      if CobaiaPlayer.QuantidadeItens > 0 then
        ItemSelecionado := CobaiaPlayer.ObterItemPorIndice(CobaiaPlayer.QuantidadeItens - 1);
      AtualizarDetalhesItemUI;
      pbMaleta.Invalidate;
      AtualizarHistoricoUI;
      lbItemFeedback.Caption := Format('Código resgatado na nuvem: %s!', [ItemCriado]);
    end
    else
      ShowMessage('Não foi possível resgatar o código: ' + MsgErroCloud);
    Exit;
  end;

  Partes := TStringList.Create;
  try
    Partes.Delimiter := '|';
    Partes.StrictDelimiter := True;
    Partes.DelimitedText := CodigoMestre;

    if (Partes.Count = 4) or (Partes.Count = 5) then
    begin
      NomeItem := Partes[0];
      Larg := StrToIntDef(Partes[1], 1);
      Alt := StrToIntDef(Partes[2], 1);
      if (Larg < 1) or (Alt < 1) then
      begin
        ShowMessage('Largura e altura devem ser >= 1.');
        Exit;
      end;
      try
        CorItem := StringToColor(Partes[3]);
      except
        on E: Exception do
        begin
          ShowMessage('Cor inválida no código do item ("' + Partes[3] + '"). Use um nome de cor válido (ex: clRed, clBlue).');
          Exit;
        end;
      end;
      if Partes.Count = 5 then
        ImgItem := Trim(Partes[4])
      else
        ImgItem := '';

      if CobaiaPlayer.EncontrarVaga(Larg, Alt, VagaX, VagaY) then
      begin
        CobaiaPlayer.AddItem(NomeItem, Larg, Alt, VagaX, VagaY, CorItem, ImgItem);
        ItemSelecionado := CobaiaPlayer.ObterItemNaPosicao(VagaX, VagaY);
        AtualizarDetalhesItemUI;
        pbMaleta.Invalidate;
        lbItemFeedback.Caption := NomeItem + ' recebido com sucesso!';
      end
      else
      begin
        ShowMessage('Seu inventário está cheio! Libere espaço primeiro.');
      end;
    end
    else
    begin
      ShowMessage('Código inválido! Use OVS-XXXX-XXXX ou Nome|Largura|Altura|Cor[|assets/itens/item.png]');
    end;
  finally
    Partes.Free;
  end;
end;

procedure TForm1.btnNovoItemManualClick(Sender: TObject);
var
  Entrada, NomeItem: string;
  Partes: TStringList;
  Larg, Alt, VagaX, VagaY: Integer;
begin
  if CobaiaPlayer = nil then Exit;
  Entrada := 'Suprimento|1|1';
  if not InputQuery('Novo Item na Maleta',
    'Informe Nome|Largura|Altura (ex: Lanterna|1|2 ou Rifle|4|1):', Entrada) then
    Exit;
  if Trim(Entrada) = '' then Exit;

  Partes := TStringList.Create;
  try
    Partes.Delimiter := '|';
    Partes.StrictDelimiter := True;
    Partes.DelimitedText := Entrada;

    NomeItem := Trim(Partes[0]);
    if NomeItem = '' then
      NomeItem := 'Item sem nome';

    Larg := 1;
    Alt := 1;
    if Partes.Count >= 2 then
      Larg := EnsureRange(StrToIntDef(Trim(Partes[1]), 1), 1, 5);
    if Partes.Count >= 3 then
      Alt := EnsureRange(StrToIntDef(Trim(Partes[2]), 1), 1, 10);

    if CobaiaPlayer.EncontrarVaga(Larg, Alt, VagaX, VagaY) then
    begin
      CobaiaPlayer.AddItem(NomeItem, Larg, Alt, VagaX, VagaY, RGBToColor(58, 76, 92), '');
      ItemSelecionado := CobaiaPlayer.ObterItemNaPosicao(VagaX, VagaY);
      AtualizarDetalhesItemUI;
      pbMaleta.Invalidate;
      lbItemFeedback.Caption := Format('Item "%s" (%dx%d) adicionado à maleta.', [NomeItem, Larg, Alt]);
    end
    else
      ShowMessage('Não há espaço contíguo suficiente na maleta para esse tamanho!');
  finally
    Partes.Free;
  end;
end;

end.
