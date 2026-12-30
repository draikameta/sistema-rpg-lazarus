unit ucloud_ui;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Math, Types, Controls, Graphics, ExtCtrls, StdCtrls,
  Buttons, Spin, Forms, Dialogs, Clipbrd, LCLType, LCLIntf, LazUTF8,
  Ucore, upersonagens_catalogo, ucloud, utemas_personagem, uitens_data,
  utokens_visual, umesa_fluxo;

type
  { TPanelCloudOVS }

  TPanelCloudOVS = class(TPanel)
  private
    FCliente: TCloudClienteOVS;
    FCobaia: TCobaia;
    FCatalogo: TGerenciadorCatalogoMesa;
    FGerenciadorTestes: TGerenciadorTestesMesa;
    FGerenciadorIniciativa: TGerenciadorIniciativaMesa;
    FTema: TTemaPersonagemOVS;
    FAutoSync: Boolean;
    FLoginEmAndamento: Boolean;
    FUltimoSyncTxt: string;
    FInicializado: Boolean;
    FAtualizandoLayout: Boolean;
    FCaminhosRetratos: TStringList;
    FCaminhosItens: TStringList;
    FHistoricoCodigos: TStringList;
    FCatalogoItens: TItemCatalogoArray;
    FItensFiltradosIdx: array of Integer;
    FItemCorSelecionada: TColor;
    FPicItemPreview: TPicture;
    FCaminhosDocsMestre: TStringList;
    FPicDocPreview: TPicture;
    FFichasMesa: TCloudFichaArray;
    FRolagensMesa: TCloudRolagemArray;
    FLogExibidoMestre: TEntradaLogMestreArray;
    FPedidosPendMestre: TSolicitacaoMestreArray;
    FSelectedLogId: string;
    FSelectedIniIdx: Integer;
    FDragIniFromIdx: Integer;
    FDragIniTargetIdx: Integer;
    FDraggingIni: Boolean;
    FFiltroFeed: Integer;
    FScrollFeedIdx: Integer;
    FSelectedFichaIdx: Integer;
    FHoverFichaIdx: Integer;
    FCardRects: array of TRect;
    FCaminhoImportadoMestre: string;
    FModoDev: Boolean;
    FModoDemoMestre: Boolean;
    FAtmosfera: TAtmosferaPersonagem;
    FBufMonitor: TBitmap;
    FBufFeed: TBitmap;
    FBufIniciativa: TBitmap;

    FOnCobaiaAtualizada: TNotifyEvent;
    FOnConexaoMudou: TNotifyEvent;
    FOnFluxoMesaAlterado: TNotifyEvent;

    FPnlTopo: TPanel;
    FPbStatus: TPaintBox;
    FBtnGoogle: TSpeedButton;
    FLbMesa: TLabel;
    FPnlWrapMesa: TPanel;
    FEdMesaId: TEdit;
    FBtnConectar: TSpeedButton;
    FBtnSincronizar: TSpeedButton;
    FBtnAutoSync: TSpeedButton;

    FSbBody: TScrollBox;
    FPnlBody: TPanel;
    FPnlColEsq: TPanel;
    FPnlColDir: TPanel;

    // Esquerda: Resgate Código
    FPnlCardResgate: TPanel;
    FLbCodigoResgate: TLabel;
    FPnlWrapCodigoResgate: TPanel;
    FEdCodigoResgate: TEdit;
    FBtnResgatarCodigo: TSpeedButton;
    FLbFeedbackResgate: TLabel;

    // Esquerda: Sync Ficha & Portrait
    FPnlCardSync: TPanel;
    FBtnEnviarFicha: TSpeedButton;
    FBtnBuscarPortrait: TSpeedButton;
    FLbStatusFicha: TLabel;
    FLbSyncFeedback: TLabel;

    // Direita (Mestre): Log de Rolagens (exclusivo do Mestre + consequencia manual)
    FPnlCardFeed: TPanel;
    FBtnFeedTodos: TSpeedButton;
    FBtnFeedExtremo: TSpeedButton;
    FBtnFeedBom: TSpeedButton;
    FBtnFeedFracasso: TSpeedButton;
    FPbFeedRolagens: TPaintBox;
    FLbConseqTit: TLabel;
    FPnlWrapConseq: TPanel;
    FEdConseqManual: TEdit;
    FBtnSalvarConseq: TSpeedButton;
    FBtnPublicarConseq: TSpeedButton;
    FLbConseqStatus: TLabel;

    // Direita: Aviso Jogador
    FPnlJogadorTrava: TPanel;
    FLbTravaTitulo: TLabel;
    FLbTravaMsg: TLabel;
    FBtnPreviewMestreDev: TSpeedButton;

    // Direita: Painel do Mestre (Efúgio Cruel)
    FPnlMestreCard: TPanel;
    FPnlMestreBanner: TPanel;
    FPnlMestreConvite: TPanel;
    FLbConvite: TLabel;
    FPnlWrapConvite: TPanel;
    FEdConviteEmail: TEdit;
    FBtnConvidar: TSpeedButton;
    FLbConviteStatus: TLabel;

    FPnlMestreCobaias: TPanel;
    FPbMonitorCobaias: TPaintBox;
    FLbAlvoSelecionado: TLabel;
    FLbAlvoArmaduras: TLabel;
    FLbAlvoArmas: TLabel;
    FLbRetratoMestre: TLabel;
    FCbRetratoMestre: TComboBox;
    FBtnImportarRetratoMestre: TSpeedButton;
    FLbEstadoMestre: TLabel;
    FPnlWrapEstadoMestre: TPanel;
    FEdEstadoMestre: TEdit;
    FBtnPushPortrait: TSpeedButton;
    FBtnAtualizarMonitor: TSpeedButton;
    FBtnMarcarObito: TSpeedButton;
    FLbPortraitMestreStatus: TLabel;

    // Direita (Mestre): Solicitar Teste & Rolagem Direta de NPC
    FPnlMestreTestes: TPanel;
    FLbTesteAlvo: TLabel;
    FCbTesteAlvo: TComboBox;
    FLbNpcNome: TLabel;
    FPnlWrapNpcNome: TPanel;
    FEdNpcNome: TEdit;
    FLbNpcAlvo: TLabel;
    FSeNpcAlvo: TSpinEdit;
    FLbTestePericia: TLabel;
    FCbTestePericia: TComboBox;
    FLbTesteMod: TLabel;
    FCbTesteMod: TComboBox;
    FLbTesteCtx: TLabel;
    FPnlWrapTesteCtx: TPanel;
    FEdTesteContexto: TEdit;
    FChkMostrarCtx: TCheckBox;
    FChkMostrarMod: TCheckBox;
    FBtnSolicitarTeste: TSpeedButton;
    FLbPedidosPend: TLabel;
    FCbPedidosPend: TComboBox;
    FBtnCancelarPedido: TSpeedButton;
    FLbTesteStatus: TLabel;

    // Direita (Mestre): Iniciativa Única Automatizada (Combate)
    FPnlMestreIniciativa: TPanel;
    FLbIniPart: TLabel;
    FCbIniAdicionar: TComboBox;
    FChkIniOculto: TCheckBox;
    FBtnIniAdicionar: TSpeedButton;
    FLbIniNpcNome: TLabel;
    FPnlWrapIniNpcNome: TPanel;
    FEdIniNpcNome: TEdit;
    FLbIniNpcMov: TLabel;
    FSeIniNpcMov: TSpinEdit;
    FLbIniNpcDes: TLabel;
    FSeIniNpcDes: TSpinEdit;
    FBtnIniRolar: TSpeedButton;
    FBtnIniRolarPend: TSpeedButton;
    FBtnIniFechar: TSpeedButton;
    FBtnIniRecalcular: TSpeedButton;
    FBtnIniProximo: TSpeedButton;
    FBtnIniOcultar: TSpeedButton;
    FBtnIniRemover: TSpeedButton;
    FBtnIniEncerrar: TSpeedButton;
    FPbIniciativaMestre: TPaintBox;
    FLbIniStatus: TLabel;

    FPnlMestreCodigo: TPanel;
    FLbItemCat: TLabel;
    FCbItemCat: TComboBox;
    FLbItemPreset: TLabel;
    FCbItemPreset: TComboBox;
    FLbItemNome: TLabel;
    FPnlWrapItemNome: TPanel;
    FEdItemNome: TEdit;
    FLbItemDims: TLabel;
    FSeItemL: TSpinEdit;
    FSeItemA: TSpinEdit;
    FSeItemQtd: TSpinEdit;
    FSeItemMun: TSpinEdit;
    FLbItemDur: TLabel;
    FSeItemDur: TSpinEdit;
    FChkItemDurVisivel: TCheckBox;
    FLbItemImg: TLabel;
    FCbItemImg: TComboBox;
    FPbItemPreview: TPaintBox;
    FLbItemDesc: TLabel;
    FPnlWrapItemDesc: TPanel;
    FEdItemDesc: TEdit;
    FBtnGerarCodigo: TSpeedButton;
    FPnlWrapCodigoGerado: TPanel;
    FEdCodigoGerado: TEdit;
    FBtnCopiarCodigo: TSpeedButton;
    FLbHistoricoCodigos: TLabel;

    FPnlMestreDoc: TPanel;
    FLbDocMestre: TLabel;
    FCbDocMestre: TComboBox;
    FLbDocTitulo: TLabel;
    FPnlWrapDocTitulo: TPanel;
    FEdDocTitulo: TEdit;
    FPbDocPreview: TPaintBox;
    FPnlWrapDocCodigo: TPanel;
    FEdDocCodigo: TEdit;
    FBtnCopiarDoc: TSpeedButton;
    FLbDocStatus: TLabel;

    procedure AbrirNavegadorProc(const Url: string);
    function CriarWrapperEdit(AParent: TWinControl; out Ed: TEdit;
      const Placeholder: string; ReadOnlyFlag: Boolean = False): TPanel;
    function CriarLabelFixo(AParent: TWinControl; const Cap: string;
      Cor: TColor; Negrito: Boolean = False; AlturaFonte: Integer = -11): TLabel;
    function CriarCard(AParent: TWinControl; const Titulo: string; TagAccent: Integer): TPanel;
    procedure CarregarListaRetratosMestre;
    procedure CarregarListaItensMestre;
    procedure CarregarCatalogoItensUI;
    procedure FiltrarPresetsItensMestre;
    procedure CarregarPreviewAsset(APic: TPicture; const RelPath: string);
    procedure CarregarListaDocsMestre;
    procedure AtualizarCodigoDocPreview;
    procedure RegistrarCodigoHistorico(const Cod, NomeItem: string);
    function CobaiaEstaMorta(const F: TCloudFichaResumo): Boolean;
    function CobaiaEstaCritica(const F: TCloudFichaResumo): Boolean;
    function CobaiaEstaInsana(const F: TCloudFichaResumo): Boolean;
    procedure AtualizarLabelAlvoSelecionado;
    procedure PopularAlvosTesteUI;
    procedure AtualizarPedidosPendentesUI;
    procedure AtualizarConsequenciaSelecionadaUI;
    procedure PopularAlvosIniciativaUI;
    procedure PublicarIniciativaPublicaSeConectado;
    function HitTestIniciativaRow(Y: Integer): Integer;
    procedure NotificarFluxoMesaAlterado;
    function ContarRolagensFiltradas: Integer;
    function RolagemPassaFiltro(const R: TEntradaLogMestre): Boolean;
    function HitTestMonitor(X, Y: Integer): Integer;

    procedure PnlTopoPaint(Sender: TObject);
    procedure PnlBodyPaint(Sender: TObject);
    procedure PnlColAtmPaint(Sender: TObject);
    procedure PbStatusPaint(Sender: TObject);
    procedure CardPaint(Sender: TObject);
    procedure WrapperPaint(Sender: TObject);
    procedure BotaoPaint(Sender: TObject);
    procedure MestreBannerPaint(Sender: TObject);
    procedure PbMonitorCobaiasPaint(Sender: TObject);
    procedure PbFeedRolagensPaint(Sender: TObject);
    procedure PbIniciativaMestrePaint(Sender: TObject);
    procedure PbItemPreviewPaint(Sender: TObject);
    procedure PbDocPreviewPaint(Sender: TObject);
    procedure ComboDarkDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);

    procedure PbMonitorMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PbMonitorMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure PbMonitorMouseLeave(Sender: TObject);
    procedure PbFeedMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PbFeedMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure PbIniciativaMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PbIniciativaMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure PbIniciativaMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);

    procedure BtnGoogleClick(Sender: TObject);
    procedure BtnConectarClick(Sender: TObject);
    procedure BtnSincronizarClick(Sender: TObject);
    procedure BtnAutoSyncClick(Sender: TObject);
    procedure BtnResgatarCodigoClick(Sender: TObject);
    procedure BtnEnviarFichaClick(Sender: TObject);
    procedure BtnBuscarPortraitClick(Sender: TObject);
    procedure BtnFiltroFeedClick(Sender: TObject);
    procedure BtnPreviewMestreDevClick(Sender: TObject);
    procedure BtnConvidarClick(Sender: TObject);
    procedure BtnImportarRetratoMestreClick(Sender: TObject);
    procedure BtnPushPortraitClick(Sender: TObject);
    procedure BtnMarcarObitoClick(Sender: TObject);
    procedure CbTesteAlvoChange(Sender: TObject);
    procedure BtnSolicitarTesteClick(Sender: TObject);
    procedure BtnCancelarPedidoClick(Sender: TObject);
    procedure BtnSalvarConseqClick(Sender: TObject);
    procedure BtnPublicarConseqClick(Sender: TObject);
    procedure CbIniAdicionarChange(Sender: TObject);
    procedure BtnIniAdicionarClick(Sender: TObject);
    procedure BtnIniRolarClick(Sender: TObject);
    procedure BtnIniRolarPendClick(Sender: TObject);
    procedure BtnIniFecharClick(Sender: TObject);
    procedure BtnIniRecalcularClick(Sender: TObject);
    procedure BtnIniProximoClick(Sender: TObject);
    procedure BtnIniOcultarClick(Sender: TObject);
    procedure BtnIniRemoverClick(Sender: TObject);
    procedure BtnIniEncerrarClick(Sender: TObject);
    procedure CbItemCatChange(Sender: TObject);
    procedure CbItemPresetChange(Sender: TObject);
    procedure CbItemImgChange(Sender: TObject);
    procedure BtnGerarCodigoClick(Sender: TObject);
    procedure BtnCopiarCodigoClick(Sender: TObject);
    procedure CbDocMestreChange(Sender: TObject);
    procedure EdDocTituloChange(Sender: TObject);
    procedure BtnCopiarDocClick(Sender: TObject);

    procedure AtualizarEstadosBotoes;
    procedure AtualizarLayout;
    procedure SbBodyResize(Sender: TObject);
  protected
    procedure Resize; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Configurar(ACliente: TCloudClienteOVS; ACobaia: TCobaia;
      ACatalogo: TGerenciadorCatalogoMesa);
    procedure DefinirGerenciadorTestes(AGer: TGerenciadorTestesMesa);
    procedure DefinirGerenciadorIniciativa(AGer: TGerenciadorIniciativaMesa);
    procedure AtualizarFluxoTestesUI;
    procedure AtualizarFluxoIniciativaUI;
    procedure DefinirAtmosfera(AAtmosfera: TAtmosferaPersonagem);
    procedure TickAtmosfera;
    procedure AtualizarReferenciaCobaia(ACobaia: TCobaia);
    procedure AplicarTema(const ATema: TTemaPersonagemOVS);
    procedure DefinirModoDev(Ativo: Boolean);
    procedure CarregarDemoMestre;
    procedure CarregarExemploLogDev;
    procedure CarregarExemploIniciativaDev;
    procedure RolarParaIniciativa;
    function ModoMestreAtivo: Boolean;
    procedure ProcessarTickLogin;
    procedure ExecutarSincronizacaoCompleta(Silencioso: Boolean = True);

    property AutoSync: Boolean read FAutoSync;
    property OnCobaiaAtualizada: TNotifyEvent read FOnCobaiaAtualizada write FOnCobaiaAtualizada;
    property OnConexaoMudou: TNotifyEvent read FOnConexaoMudou write FOnConexaoMudou;
    property OnFluxoMesaAlterado: TNotifyEvent read FOnFluxoMesaAlterado write FOnFluxoMesaAlterado;
  end;

implementation

// Paleta padrão do jogador (delegada a utokens_visual)
function ColDarkBgC: TColor; inline; begin Result := TokDarkBg; end;
function ColSidebarC: TColor; inline; begin Result := TokSidebar; end;
function ColCardC: TColor; inline; begin Result := TokCard; end;
function ColCardHdrC: TColor; inline; begin Result := TokCardHdr; end;
function ColWellC: TColor; inline; begin Result := TokWell; end;
function ColHoverC: TColor; inline; begin Result := TokHover; end;
function ColBorderC: TColor; inline; begin Result := TokBorder; end;
function ColBorderHiC: TColor; inline; begin Result := TokBorderHi; end;
function ColTxtPrimC: TColor; inline; begin Result := TokTxtPrimary; end;
function ColTxtMutC: TColor; inline; begin Result := TokTxtMuted; end;
function ColTxtDimC: TColor; inline; begin Result := TokTxtDim; end;
function ColGreenC: TColor; inline; begin Result := TokGreen; end;
function ColAmberC: TColor; inline; begin Result := TokAmber; end;

// Paleta Efúgio Cruel (exclusiva do Painel do Mestre — delegada a utokens_visual)
function ColMestreBg: TColor; inline; begin Result := TokDarkBg; end;
function ColMestreCard: TColor; inline; begin Result := RGBToColor(25, 26, 30); end;
function ColMestreHdr: TColor; inline; begin Result := RGBToColor(34, 24, 26); end;
function ColMestreWell: TColor; inline; begin Result := TokPoco; end;
function ColMestreCrimson: TColor; inline; begin Result := TokSangue; end;
function ColMestreCrimsonVivo: TColor; inline; begin Result := TokCrimsonBright; end;
function ColMestreCrimsonEscuro: TColor; inline; begin Result := TokCrimsonDark; end;
function ColMestreAco: TColor; inline; begin Result := RGBToColor(64, 67, 74); end;
function ColMestreOsso: TColor; inline; begin Result := TokTxtPrimary; end;
function ColMestreSan: TColor; inline; begin Result := TokSanBlue; end;
function ColMestreCyan: TColor; inline; begin Result := TokCyan; end;

{ TPanelCloudOVS }

procedure TPanelCloudOVS.AbrirNavegadorProc(const Url: string);
begin
  OpenURL(Url);
end;

function TPanelCloudOVS.CriarWrapperEdit(AParent: TWinControl; out Ed: TEdit;
  const Placeholder: string; ReadOnlyFlag: Boolean = False): TPanel;
begin
  Result := TPanel.Create(Self);
  Result.Parent := AParent;
  Result.BevelOuter := bvNone;
  Result.Color := ColMestreWell;
  Result.Caption := '';
  Result.Height := 24;
  Result.OnPaint := @WrapperPaint;

  Ed := TEdit.Create(Self);
  Ed.Parent := Result;
  Ed.BorderStyle := bsNone;
  Ed.Color := ColMestreWell;
  Ed.Font.Name := FonteNome(fpTexto);
  Ed.Font.Height := -11;
  Ed.Font.Color := ColMestreOsso;
  Ed.Text := '';
  Ed.TextHint := Placeholder;
  Ed.ReadOnly := ReadOnlyFlag;
  Ed.Align := alClient;
  Ed.BorderSpacing.Left := 6;
  Ed.BorderSpacing.Right := 6;
  Ed.BorderSpacing.Top := 4;
  Ed.BorderSpacing.Bottom := 3;
end;

function TPanelCloudOVS.CriarLabelFixo(AParent: TWinControl; const Cap: string;
  Cor: TColor; Negrito: Boolean = False; AlturaFonte: Integer = -11): TLabel;
begin
  Result := TLabel.Create(Self);
  Result.Parent := AParent;
  Result.AutoSize := False;
  Result.Caption := Cap;
  Result.Font.Name := FonteNome(fpTexto);
  Result.Font.Height := AlturaFonte;
  if Negrito then
    Result.Font.Style := [fsBold]
  else
    Result.Font.Style := [];
  Result.Font.Color := Cor;
end;

function TPanelCloudOVS.CriarCard(AParent: TWinControl; const Titulo: string; TagAccent: Integer): TPanel;
begin
  Result := TPanel.Create(Self);
  Result.Parent := AParent;
  Result.BevelOuter := bvNone;
  if TagAccent = 5 then
    Result.Color := ColMestreCard
  else
    Result.Color := ColCardC;
  Result.Caption := Titulo;
  Result.Tag := TagAccent;
  Result.DoubleBuffered := True;
  Result.OnPaint := @CardPaint;
end;

function TPanelCloudOVS.CobaiaEstaMorta(const F: TCloudFichaResumo): Boolean;
var
  Esc: TEscolhaMesa;
begin
  Result := F.VidaAtual <= 0;
  if (not Result) and (FCatalogo <> nil) and (Trim(F.PersonagemId) <> '') then
  begin
    Esc := FCatalogo.ObterEscolha(F.PersonagemId);
    if (Esc <> nil) and (Esc.Status = emMorto) then
      Result := True;
  end;
end;

function TPanelCloudOVS.CobaiaEstaCritica(const F: TCloudFichaResumo): Boolean;
begin
  Result := (not CobaiaEstaMorta(F)) and (F.VidaMax > 0) and (F.VidaAtual * 100 <= F.VidaMax * 30);
end;

function TPanelCloudOVS.CobaiaEstaInsana(const F: TCloudFichaResumo): Boolean;
begin
  Result := (not CobaiaEstaMorta(F)) and F.UsaSanidade and (F.SanidadeMax > 0) and
    (F.SanidadeAtual * 100 <= F.SanidadeMax * 25);
end;

procedure TPanelCloudOVS.AtualizarLabelAlvoSelecionado;
var
  F: TCloudFichaResumo;
  CondTxt, SanTxt: string;
begin
  if (FSelectedFichaIdx < 0) or (FSelectedFichaIdx > High(FFichasMesa)) then
  begin
    FLbAlvoSelecionado.Font.Color := ColTxtDimC;
    FLbAlvoSelecionado.Caption := 'ALVO: nenhuma cobaia selecionada — clique em um card acima.';
    if Assigned(FLbAlvoArmaduras) then
    begin
      FLbAlvoArmaduras.Font.Color := ColTxtDimC;
      FLbAlvoArmaduras.Caption := 'ARMADURA: —';
    end;
    if Assigned(FLbAlvoArmas) then
    begin
      FLbAlvoArmas.Font.Color := ColTxtDimC;
      FLbAlvoArmas.Caption := 'ARMAS [MESTRE]: —';
    end;
    Exit;
  end;

  F := FFichasMesa[FSelectedFichaIdx];
  if F.UsaSanidade then
    SanTxt := Format('PS %d/%d', [F.SanidadeAtual, F.SanidadeMax])
  else
    SanTxt := 'PS ???';
  CondTxt := Trim(F.Condicoes);
  if CondTxt = '' then CondTxt := Trim(F.RetratoEstado);
  if CondTxt = '' then CondTxt := 'Estável';

  if CobaiaEstaMorta(F) then
    FLbAlvoSelecionado.Font.Color := ColMestreCrimsonVivo
  else if CobaiaEstaCritica(F) then
    FLbAlvoSelecionado.Font.Color := ColMestreCrimsonVivo
  else
    FLbAlvoSelecionado.Font.Color := ColMestreOsso;

  FLbAlvoSelecionado.Caption := Format('ALVO: %s (%s)  •  PV %d/%d  •  %s  •  %s',
    [F.Nome, F.Jogador, F.VidaAtual, F.VidaMax, SanTxt, CondTxt]);

  if Assigned(FLbAlvoArmaduras) then
  begin
    if Trim(F.ResumoArmaduras) <> '' then
    begin
      FLbAlvoArmaduras.Font.Color := ColTxtMutC;
      FLbAlvoArmaduras.Caption := 'ARMADURA: ' + F.ResumoArmaduras;
    end
    else
    begin
      FLbAlvoArmaduras.Font.Color := ColTxtDimC;
      FLbAlvoArmaduras.Caption := 'ARMADURA: nenhuma peça anatômica equipada';
    end;
  end;

  if Assigned(FLbAlvoArmas) then
  begin
    if Trim(F.ResumoArmasDurab) <> '' then
    begin
      if Pos('QUEBRADA', UpperCase(F.ResumoArmasDurab)) > 0 then
        FLbAlvoArmas.Font.Color := ColMestreCrimsonVivo
      else
        FLbAlvoArmas.Font.Color := ColAmberC;
      FLbAlvoArmas.Caption := 'ARMAS [MESTRE]: ' + F.ResumoArmasDurab;
    end
    else
    begin
      FLbAlvoArmas.Font.Color := ColTxtDimC;
      FLbAlvoArmas.Caption := 'ARMAS [MESTRE]: nenhuma arma com desgaste';
    end;
  end;
end;

function TPanelCloudOVS.RolagemPassaFiltro(const R: TEntradaLogMestre): Boolean;
var
  Up: string;
begin
  if FFiltroFeed = 0 then Exit(True);
  Up := UpperCase(R.ResultadoTexto);
  case FFiltroFeed of
    1: Result := Pos('EXTREMO', Up) > 0;
    2: Result := Pos('BOM', Up) > 0;
    3: Result := (Pos('FRACASSO', Up) > 0) or (Pos('DESASTRE', Up) > 0) or (Pos('FALHA', Up) > 0);
  else
    Result := True;
  end;
end;

function TPanelCloudOVS.ContarRolagensFiltradas: Integer;
var
  i: Integer;
begin
  Result := 0;
  if not ModoMestreAtivo then Exit;
  for i := 0 to High(FLogExibidoMestre) do
    if RolagemPassaFiltro(FLogExibidoMestre[i]) then
      Inc(Result);
end;

function TPanelCloudOVS.HitTestMonitor(X, Y: Integer): Integer;
var
  i: Integer;
  Pt: TPoint;
begin
  Result := -1;
  Pt := Point(X, Y);
  for i := 0 to High(FCardRects) do
    if PtInRect(FCardRects[i], Pt) then
      Exit(i);
end;

constructor TPanelCloudOVS.Create(AOwner: TComponent);
var
  i: Integer;
begin
  inherited Create(AOwner);
  BevelOuter := bvNone;
  Caption := '';
  Color := ColDarkBgC;
  DoubleBuffered := True;

  FTema := ObterTemaPadraoEfugio;
  FCaminhosRetratos := TStringList.Create;
  FCaminhosItens := TStringList.Create;
  FHistoricoCodigos := TStringList.Create;
  FCaminhosDocsMestre := TStringList.Create;
  FPicItemPreview := TPicture.Create;
  FPicDocPreview := TPicture.Create;
  FItemCorSelecionada := RGBToColor(110, 48, 52);
  FBufMonitor := TBitmap.Create;
  FBufFeed := TBitmap.Create;
  FBufIniciativa := TBitmap.Create;
  FAutoSync := False;
  FLoginEmAndamento := False;
  FUltimoSyncTxt := '--';
  FCaminhoImportadoMestre := '';
  FModoDev := False;
  FModoDemoMestre := False;
  FFiltroFeed := 0;
  FScrollFeedIdx := 0;
  FSelectedFichaIdx := -1;
  FHoverFichaIdx := -1;
  FSelectedIniIdx := -1;
  FDragIniFromIdx := -1;
  FDragIniTargetIdx := -1;
  FDraggingIni := False;

  // Barra superior Cloud
  FPnlTopo := TPanel.Create(Self);
  FPnlTopo.Parent := Self;
  FPnlTopo.Align := alTop;
  FPnlTopo.Height := 52;
  FPnlTopo.BevelOuter := bvNone;
  FPnlTopo.Color := ColSidebarC;
  FPnlTopo.Caption := '';
  FPnlTopo.DoubleBuffered := True;
  FPnlTopo.OnPaint := @PnlTopoPaint;

  FPbStatus := TPaintBox.Create(Self);
  FPbStatus.Parent := FPnlTopo;
  FPbStatus.OnPaint := @PbStatusPaint;

  FBtnGoogle := TSpeedButton.Create(Self);
  FBtnGoogle.Parent := FPnlTopo;
  FBtnGoogle.Tag := 1;
  FBtnGoogle.Caption := 'Entrar com Google';
  FBtnGoogle.Cursor := crHandPoint;
  FBtnGoogle.Flat := True;
  FBtnGoogle.OnPaint := @BotaoPaint;
  FBtnGoogle.OnClick := @BtnGoogleClick;

  FLbMesa := CriarLabelFixo(FPnlTopo, 'Mesa:', ColTxtMutC, True, -11);
  FPnlWrapMesa := CriarWrapperEdit(FPnlTopo, FEdMesaId, 'efugio-mesa-01');
  FEdMesaId.Text := 'efugio-mesa-01';

  FBtnConectar := TSpeedButton.Create(Self);
  FBtnConectar.Parent := FPnlTopo;
  FBtnConectar.Tag := 0;
  FBtnConectar.Caption := 'Conectar Mesa';
  FBtnConectar.Cursor := crHandPoint;
  FBtnConectar.Flat := True;
  FBtnConectar.OnPaint := @BotaoPaint;
  FBtnConectar.OnClick := @BtnConectarClick;

  FBtnSincronizar := TSpeedButton.Create(Self);
  FBtnSincronizar.Parent := FPnlTopo;
  FBtnSincronizar.Tag := 3;
  FBtnSincronizar.Caption := 'Sincronizar';
  FBtnSincronizar.Cursor := crHandPoint;
  FBtnSincronizar.Flat := True;
  FBtnSincronizar.OnPaint := @BotaoPaint;
  FBtnSincronizar.OnClick := @BtnSincronizarClick;

  FBtnAutoSync := TSpeedButton.Create(Self);
  FBtnAutoSync.Parent := FPnlTopo;
  FBtnAutoSync.Tag := 4;
  FBtnAutoSync.Caption := 'Auto-Sync: OFF';
  FBtnAutoSync.Cursor := crHandPoint;
  FBtnAutoSync.Flat := True;
  FBtnAutoSync.OnPaint := @BotaoPaint;
  FBtnAutoSync.OnClick := @BtnAutoSyncClick;

  // Área rolável principal
  FSbBody := TScrollBox.Create(Self);
  FSbBody.Parent := Self;
  FSbBody.Align := alClient;
  FSbBody.BorderStyle := bsNone;
  FSbBody.Color := ColDarkBgC;
  FSbBody.HorzScrollBar.Visible := False;
  FSbBody.VertScrollBar.Tracking := True;
  FSbBody.OnResize := @SbBodyResize;

  FPnlBody := TPanel.Create(Self);
  FPnlBody.Parent := FSbBody;
  FPnlBody.BevelOuter := bvNone;
  FPnlBody.Color := ColDarkBgC;
  FPnlBody.Caption := '';
  FPnlBody.DoubleBuffered := True;
  FPnlBody.OnPaint := @PnlBodyPaint;

  FPnlColEsq := TPanel.Create(Self);
  FPnlColEsq.Parent := FPnlBody;
  FPnlColEsq.BevelOuter := bvNone;
  FPnlColEsq.Color := ColDarkBgC;
  FPnlColEsq.Caption := '';
  FPnlColEsq.DoubleBuffered := True;
  FPnlColEsq.OnPaint := @PnlColAtmPaint;

  FPnlColDir := TPanel.Create(Self);
  FPnlColDir.Parent := FPnlBody;
  FPnlColDir.BevelOuter := bvNone;
  FPnlColDir.Color := ColDarkBgC;
  FPnlColDir.Caption := '';
  FPnlColDir.DoubleBuffered := True;
  FPnlColDir.OnPaint := @PnlColAtmPaint;

  // --- Coluna Esquerda ---
  FPnlCardResgate := CriarCard(FPnlColEsq, 'RESGATAR CÓDIGO ÚNICO DO MESTRE', 1);
  FLbCodigoResgate := CriarLabelFixo(FPnlCardResgate, 'Código (OVS-XXXX-XXXX):', ColTxtMutC, True, -10);
  FPnlWrapCodigoResgate := CriarWrapperEdit(FPnlCardResgate, FEdCodigoResgate, 'OVS-XXXX-XXXX');
  FBtnResgatarCodigo := TSpeedButton.Create(Self);
  FBtnResgatarCodigo.Parent := FPnlCardResgate;
  FBtnResgatarCodigo.Tag := 1;
  FBtnResgatarCodigo.Caption := 'Resgatar na Maleta';
  FBtnResgatarCodigo.Cursor := crHandPoint;
  FBtnResgatarCodigo.Flat := True;
  FBtnResgatarCodigo.OnPaint := @BotaoPaint;
  FBtnResgatarCodigo.OnClick := @BtnResgatarCodigoClick;
  FLbFeedbackResgate := CriarLabelFixo(FPnlCardResgate, 'Entre com Google e conecte à mesa para resgatar códigos únicos.', ColTxtDimC, False, -10);
  FLbFeedbackResgate.WordWrap := True;

  FPnlCardSync := CriarCard(FPnlColEsq, 'SINCRONIZAÇÃO DA FICHA & PORTRAIT', 2);
  FBtnEnviarFicha := TSpeedButton.Create(Self);
  FBtnEnviarFicha.Parent := FPnlCardSync;
  FBtnEnviarFicha.Tag := 3;
  FBtnEnviarFicha.Caption := 'Enviar Ficha Agora';
  FBtnEnviarFicha.Cursor := crHandPoint;
  FBtnEnviarFicha.Flat := True;
  FBtnEnviarFicha.OnPaint := @BotaoPaint;
  FBtnEnviarFicha.OnClick := @BtnEnviarFichaClick;

  FBtnBuscarPortrait := TSpeedButton.Create(Self);
  FBtnBuscarPortrait.Parent := FPnlCardSync;
  FBtnBuscarPortrait.Tag := 0;
  FBtnBuscarPortrait.Caption := 'Atualizar Portrait';
  FBtnBuscarPortrait.Cursor := crHandPoint;
  FBtnBuscarPortrait.Flat := True;
  FBtnBuscarPortrait.OnPaint := @BotaoPaint;
  FBtnBuscarPortrait.OnClick := @BtnBuscarPortraitClick;

  FLbStatusFicha := CriarLabelFixo(FPnlCardSync, 'Portrait Rev #0  •  Último sync: --', ColTxtPrimC, True, -10);
  FLbSyncFeedback := CriarLabelFixo(FPnlCardSync, 'Offline — ficha local ativa.', ColTxtMutC, False, -10);

  // --- Coluna Direita (Aviso restrito ao Jogador) ---
  FPnlJogadorTrava := CriarCard(FPnlColDir, 'PAINEL DO MESTRE (ACESSO RESTRITO)', 5);
  FLbTravaTitulo := CriarLabelFixo(FPnlJogadorTrava, 'ACESSO EXCLUSIVO DO MESTRE', ColMestreOsso, True, -13);
  FLbTravaMsg := CriarLabelFixo(FPnlJogadorTrava,
    'Painel restrito ao Mestre da mesa — jogadores não possuem acesso a controles administrativos ou segredos.' +
    LineEnding + LineEnding +
    'Para monitorar cobaias, declarar óbitos, enviar alterações ao vivo de portrait ou gerar códigos únicos anti-duplicação, conecte-se como Mestre proprietário da mesa.',
    ColTxtMutC, False, -11);
  FLbTravaMsg.WordWrap := True;

  FBtnPreviewMestreDev := TSpeedButton.Create(Self);
  FBtnPreviewMestreDev.Parent := FPnlJogadorTrava;
  FBtnPreviewMestreDev.Tag := 5;
  FBtnPreviewMestreDev.Caption := 'PRÉVIA PAINEL DO MESTRE [DEV]';
  FBtnPreviewMestreDev.Cursor := crHandPoint;
  FBtnPreviewMestreDev.Flat := True;
  FBtnPreviewMestreDev.Visible := False;
  FBtnPreviewMestreDev.OnPaint := @BotaoPaint;
  FBtnPreviewMestreDev.OnClick := @BtnPreviewMestreDevClick;

  // --- Coluna Direita (Painel do Mestre — Efúgio Cruel) ---
  FPnlMestreCard := TPanel.Create(Self);
  FPnlMestreCard.Parent := FPnlColDir;
  FPnlMestreCard.BevelOuter := bvNone;
  FPnlMestreCard.Color := ColMestreBg;
  FPnlMestreCard.Caption := '';
  FPnlMestreCard.Visible := False;

  FPnlMestreBanner := TPanel.Create(Self);
  FPnlMestreBanner.Parent := FPnlMestreCard;
  FPnlMestreBanner.BevelOuter := bvNone;
  FPnlMestreBanner.Color := ColMestreWell;
  FPnlMestreBanner.Caption := '';
  FPnlMestreBanner.DoubleBuffered := True;
  FPnlMestreBanner.OnPaint := @MestreBannerPaint;

  FPnlMestreConvite := CriarCard(FPnlMestreCard, 'MESTRE // CONVIDAR JOGADOR', 5);
  FLbConvite := CriarLabelFixo(FPnlMestreConvite, 'E-mail Google:', ColTxtMutC, True, -10);
  FPnlWrapConvite := CriarWrapperEdit(FPnlMestreConvite, FEdConviteEmail, 'jogador@gmail.com');
  FBtnConvidar := TSpeedButton.Create(Self);
  FBtnConvidar.Parent := FPnlMestreConvite;
  FBtnConvidar.Tag := 5;
  FBtnConvidar.Caption := 'CONVIDAR';
  FBtnConvidar.Cursor := crHandPoint;
  FBtnConvidar.Flat := True;
  FBtnConvidar.OnPaint := @BotaoPaint;
  FBtnConvidar.OnClick := @BtnConvidarClick;
  FLbConviteStatus := CriarLabelFixo(FPnlMestreConvite, 'Convide o e-mail Google de cada cobaia autorizada na mesa.', ColTxtDimC, False, -10);

  FPnlMestreCobaias := CriarCard(FPnlMestreCard, 'MESTRE // MONITOR DE COBAIAS & AÇÕES DE MESA', 5);
  FPbMonitorCobaias := TPaintBox.Create(Self);
  FPbMonitorCobaias.Parent := FPnlMestreCobaias;
  FPbMonitorCobaias.Cursor := crHandPoint;
  FPbMonitorCobaias.OnPaint := @PbMonitorCobaiasPaint;
  FPbMonitorCobaias.OnMouseDown := @PbMonitorMouseDown;
  FPbMonitorCobaias.OnMouseMove := @PbMonitorMouseMove;
  FPbMonitorCobaias.OnMouseLeave := @PbMonitorMouseLeave;

  FLbAlvoSelecionado := CriarLabelFixo(FPnlMestreCobaias,
    'ALVO: nenhuma cobaia selecionada — clique em um card acima.', ColTxtDimC, True, -10);
  FLbAlvoArmaduras := CriarLabelFixo(FPnlMestreCobaias, 'ARMADURA: —', ColTxtDimC, False, -10);
  FLbAlvoArmas := CriarLabelFixo(FPnlMestreCobaias, 'ARMAS [MESTRE]: —', ColTxtDimC, True, -10);

  FLbRetratoMestre := CriarLabelFixo(FPnlMestreCobaias, 'Retrato:', ColTxtMutC, True, -10);
  FCbRetratoMestre := TComboBox.Create(Self);
  FCbRetratoMestre.Parent := FPnlMestreCobaias;
  FCbRetratoMestre.Style := csOwnerDrawFixed;
  FCbRetratoMestre.Color := ColMestreWell;
  FCbRetratoMestre.Font.Name := FonteNome(fpTexto);
  FCbRetratoMestre.Font.Height := -11;
  FCbRetratoMestre.Font.Color := ColMestreOsso;
  FCbRetratoMestre.ItemHeight := 20;
  FCbRetratoMestre.OnDrawItem := @ComboDarkDrawItem;

  FBtnImportarRetratoMestre := TSpeedButton.Create(Self);
  FBtnImportarRetratoMestre.Parent := FPnlMestreCobaias;
  FBtnImportarRetratoMestre.Tag := 0;
  FBtnImportarRetratoMestre.Caption := 'PNG...';
  FBtnImportarRetratoMestre.Cursor := crHandPoint;
  FBtnImportarRetratoMestre.Flat := True;
  FBtnImportarRetratoMestre.OnPaint := @BotaoPaint;
  FBtnImportarRetratoMestre.OnClick := @BtnImportarRetratoMestreClick;

  FLbEstadoMestre := CriarLabelFixo(FPnlMestreCobaias, 'Estado:', ColTxtMutC, True, -10);
  FPnlWrapEstadoMestre := CriarWrapperEdit(FPnlMestreCobaias, FEdEstadoMestre, 'Ex.: Ferido, Insano, Hemorragia...');

  FBtnPushPortrait := TSpeedButton.Create(Self);
  FBtnPushPortrait.Parent := FPnlMestreCobaias;
  FBtnPushPortrait.Tag := 0;
  FBtnPushPortrait.Caption := 'ATUALIZAR PORTRAIT';
  FBtnPushPortrait.Cursor := crHandPoint;
  FBtnPushPortrait.Flat := True;
  FBtnPushPortrait.OnPaint := @BotaoPaint;
  FBtnPushPortrait.OnClick := @BtnPushPortraitClick;

  FBtnAtualizarMonitor := TSpeedButton.Create(Self);
  FBtnAtualizarMonitor.Parent := FPnlMestreCobaias;
  FBtnAtualizarMonitor.Tag := 3;
  FBtnAtualizarMonitor.Caption := 'ATUALIZAR MONITOR';
  FBtnAtualizarMonitor.Cursor := crHandPoint;
  FBtnAtualizarMonitor.Flat := True;
  FBtnAtualizarMonitor.OnPaint := @BotaoPaint;
  FBtnAtualizarMonitor.OnClick := @BtnSincronizarClick;

  FBtnMarcarObito := TSpeedButton.Create(Self);
  FBtnMarcarObito.Parent := FPnlMestreCobaias;
  FBtnMarcarObito.Tag := 5;
  FBtnMarcarObito.Caption := 'DECLARAR ÓBITO';
  FBtnMarcarObito.Cursor := crHandPoint;
  FBtnMarcarObito.Flat := True;
  FBtnMarcarObito.OnPaint := @BotaoPaint;
  FBtnMarcarObito.OnClick := @BtnMarcarObitoClick;

  FLbPortraitMestreStatus := CriarLabelFixo(FPnlMestreCobaias,
    'Selecione uma cobaia acima para empurrar portrait ou declarar óbito permanente.', ColTxtDimC, False, -10);

  // --- Mestre: Solicitar Teste / Rolagem Direta de NPC ---
  FPnlMestreTestes := CriarCard(FPnlMestreCard, 'MESTRE // SOLICITAR TESTE & ROLAGEM NPC', 5);
  FLbTesteAlvo := CriarLabelFixo(FPnlMestreTestes, 'Alvo:', ColTxtMutC, True, -10);
  FCbTesteAlvo := TComboBox.Create(Self);
  FCbTesteAlvo.Parent := FPnlMestreTestes;
  FCbTesteAlvo.Style := csOwnerDrawFixed;
  FCbTesteAlvo.Color := ColMestreWell;
  FCbTesteAlvo.Font.Name := FonteNome(fpTexto);
  FCbTesteAlvo.Font.Height := -11;
  FCbTesteAlvo.Font.Color := ColMestreOsso;
  FCbTesteAlvo.ItemHeight := 20;
  FCbTesteAlvo.OnDrawItem := @ComboDarkDrawItem;
  FCbTesteAlvo.OnChange := @CbTesteAlvoChange;

  FLbNpcNome := CriarLabelFixo(FPnlMestreTestes, 'NPC/Criatura:', ColTxtMutC, True, -10);
  FPnlWrapNpcNome := CriarWrapperEdit(FPnlMestreTestes, FEdNpcNome, 'Ex.: Guarda do Corredor');
  FLbNpcAlvo := CriarLabelFixo(FPnlMestreTestes, 'Alvo:', ColTxtMutC, True, -10);
  FSeNpcAlvo := TSpinEdit.Create(Self);
  FSeNpcAlvo.Parent := FPnlMestreTestes;
  FSeNpcAlvo.MinValue := 1;
  FSeNpcAlvo.MaxValue := 100;
  FSeNpcAlvo.Value := 50;
  FSeNpcAlvo.Color := ColMestreWell;
  FSeNpcAlvo.Font.Name := FonteNome(fpDado);
  FSeNpcAlvo.Font.Height := -11;
  FSeNpcAlvo.Font.Color := ColMestreOsso;

  FLbTestePericia := CriarLabelFixo(FPnlMestreTestes, 'Perícia:', ColTxtMutC, True, -10);
  FCbTestePericia := TComboBox.Create(Self);
  FCbTestePericia.Parent := FPnlMestreTestes;
  FCbTestePericia.Style := csOwnerDrawFixed;
  FCbTestePericia.Color := ColMestreWell;
  FCbTestePericia.Font.Name := FonteNome(fpTexto);
  FCbTestePericia.Font.Height := -11;
  FCbTestePericia.Font.Color := ColMestreOsso;
  FCbTestePericia.ItemHeight := 20;
  FCbTestePericia.OnDrawItem := @ComboDarkDrawItem;

  FLbTesteMod := CriarLabelFixo(FPnlMestreTestes, 'Mod.:', ColTxtMutC, True, -10);
  FCbTesteMod := TComboBox.Create(Self);
  FCbTesteMod.Parent := FPnlMestreTestes;
  FCbTesteMod.Style := csOwnerDrawFixed;
  FCbTesteMod.Color := ColMestreWell;
  FCbTesteMod.Font.Name := FonteNome(fpTexto);
  FCbTesteMod.Font.Height := -11;
  FCbTesteMod.Font.Color := ColMestreOsso;
  FCbTesteMod.ItemHeight := 20;
  FCbTesteMod.OnDrawItem := @ComboDarkDrawItem;
  FCbTesteMod.Items.Add('0 (Normal)');
  FCbTesteMod.Items.Add('+1 dado (Vantagem)');
  FCbTesteMod.Items.Add('-1 dado (Desvantagem)');
  FCbTesteMod.Items.Add('-2 dados (Desvantagem x2)');
  FCbTesteMod.ItemIndex := 0;

  FLbTesteCtx := CriarLabelFixo(FPnlMestreTestes, 'Contexto:', ColTxtMutC, True, -10);
  FPnlWrapTesteCtx := CriarWrapperEdit(FPnlMestreTestes, FEdTesteContexto, 'Opcional — ex.: ouvir passos atrás da porta');

  FChkMostrarCtx := TCheckBox.Create(Self);
  FChkMostrarCtx.Parent := FPnlMestreTestes;
  FChkMostrarCtx.Caption := 'Mostrar contexto ao jogador';
  FChkMostrarCtx.Checked := True;
  FChkMostrarCtx.Font.Name := FonteNome(fpTexto);
  FChkMostrarCtx.Font.Height := -10;
  FChkMostrarCtx.Font.Color := ColTxtMutC;

  FChkMostrarMod := TCheckBox.Create(Self);
  FChkMostrarMod.Parent := FPnlMestreTestes;
  FChkMostrarMod.Caption := 'Mostrar modificador';
  FChkMostrarMod.Checked := True;
  FChkMostrarMod.Font.Name := FonteNome(fpTexto);
  FChkMostrarMod.Font.Height := -10;
  FChkMostrarMod.Font.Color := ColTxtMutC;

  FBtnSolicitarTeste := TSpeedButton.Create(Self);
  FBtnSolicitarTeste.Parent := FPnlMestreTestes;
  FBtnSolicitarTeste.Tag := 5;
  FBtnSolicitarTeste.Caption := 'SOLICITAR TESTE';
  FBtnSolicitarTeste.Cursor := crHandPoint;
  FBtnSolicitarTeste.Flat := True;
  FBtnSolicitarTeste.OnPaint := @BotaoPaint;
  FBtnSolicitarTeste.OnClick := @BtnSolicitarTesteClick;

  FLbPedidosPend := CriarLabelFixo(FPnlMestreTestes, 'Pendentes:', ColTxtMutC, True, -10);
  FCbPedidosPend := TComboBox.Create(Self);
  FCbPedidosPend.Parent := FPnlMestreTestes;
  FCbPedidosPend.Style := csOwnerDrawFixed;
  FCbPedidosPend.Color := ColMestreWell;
  FCbPedidosPend.Font.Name := FonteNome(fpTexto);
  FCbPedidosPend.Font.Height := -10;
  FCbPedidosPend.Font.Color := ColMestreOsso;
  FCbPedidosPend.ItemHeight := 20;
  FCbPedidosPend.OnDrawItem := @ComboDarkDrawItem;

  FBtnCancelarPedido := TSpeedButton.Create(Self);
  FBtnCancelarPedido.Parent := FPnlMestreTestes;
  FBtnCancelarPedido.Tag := 0;
  FBtnCancelarPedido.Caption := 'Cancelar';
  FBtnCancelarPedido.Cursor := crHandPoint;
  FBtnCancelarPedido.Flat := True;
  FBtnCancelarPedido.OnPaint := @BotaoPaint;
  FBtnCancelarPedido.OnClick := @BtnCancelarPedidoClick;

  FLbTesteStatus := CriarLabelFixo(FPnlMestreTestes,
    'Escolha um jogador para enviar pedido à fila ou selecione NPC/Criatura para rolar direto.', ColTxtDimC, False, -10);

  // --- Mestre: Iniciativa Única Automatizada (Teste de Destreza -> MOV -> DES) ---
  FPnlMestreIniciativa := CriarCard(FPnlMestreCard, 'MESTRE // INICIATIVA (COMBATE)', 5);
  FLbIniPart := CriarLabelFixo(FPnlMestreIniciativa, 'Particip.:', ColTxtMutC, True, -10);
  FCbIniAdicionar := TComboBox.Create(Self);
  FCbIniAdicionar.Parent := FPnlMestreIniciativa;
  FCbIniAdicionar.Style := csOwnerDrawFixed;
  FCbIniAdicionar.Color := ColMestreWell;
  FCbIniAdicionar.Font.Name := FonteNome(fpTexto);
  FCbIniAdicionar.Font.Height := -11;
  FCbIniAdicionar.Font.Color := ColMestreOsso;
  FCbIniAdicionar.ItemHeight := 20;
  FCbIniAdicionar.OnDrawItem := @ComboDarkDrawItem;
  FCbIniAdicionar.OnChange := @CbIniAdicionarChange;

  FChkIniOculto := TCheckBox.Create(Self);
  FChkIniOculto.Parent := FPnlMestreIniciativa;
  FChkIniOculto.Caption := 'Oculto (???)';
  FChkIniOculto.Checked := False;
  FChkIniOculto.Font.Name := FonteNome(fpTexto);
  FChkIniOculto.Font.Height := -10;
  FChkIniOculto.Font.Color := ColTxtMutC;

  FBtnIniAdicionar := TSpeedButton.Create(Self);
  FBtnIniAdicionar.Parent := FPnlMestreIniciativa;
  FBtnIniAdicionar.Tag := 0;
  FBtnIniAdicionar.Caption := '+ ADICIONAR';
  FBtnIniAdicionar.Cursor := crHandPoint;
  FBtnIniAdicionar.Flat := True;
  FBtnIniAdicionar.OnPaint := @BotaoPaint;
  FBtnIniAdicionar.OnClick := @BtnIniAdicionarClick;

  FLbIniNpcNome := CriarLabelFixo(FPnlMestreIniciativa, 'NPC/Criat.:', ColTxtMutC, True, -10);
  FPnlWrapIniNpcNome := CriarWrapperEdit(FPnlMestreIniciativa, FEdIniNpcNome, 'Ex.: Criatura do Corredor');
  FLbIniNpcMov := CriarLabelFixo(FPnlMestreIniciativa, 'MOV:', ColTxtMutC, True, -10);
  FSeIniNpcMov := TSpinEdit.Create(Self);
  FSeIniNpcMov.Parent := FPnlMestreIniciativa;
  FSeIniNpcMov.MinValue := 0;
  FSeIniNpcMov.MaxValue := 99;
  FSeIniNpcMov.Value := 9;
  FSeIniNpcMov.Color := ColMestreWell;
  FSeIniNpcMov.Font.Color := ColMestreOsso;

  FLbIniNpcDes := CriarLabelFixo(FPnlMestreIniciativa, 'DES:', ColTxtMutC, True, -10);
  FSeIniNpcDes := TSpinEdit.Create(Self);
  FSeIniNpcDes.Parent := FPnlMestreIniciativa;
  FSeIniNpcDes.MinValue := 1;
  FSeIniNpcDes.MaxValue := 100;
  FSeIniNpcDes.Value := 50;
  FSeIniNpcDes.Color := ColMestreWell;
  FSeIniNpcDes.Font.Color := ColMestreOsso;

  FBtnIniRolar := TSpeedButton.Create(Self);
  FBtnIniRolar.Parent := FPnlMestreIniciativa;
  FBtnIniRolar.Tag := 5;
  FBtnIniRolar.Caption := 'ROLAR INICIATIVA';
  FBtnIniRolar.Cursor := crHandPoint;
  FBtnIniRolar.Flat := True;
  FBtnIniRolar.OnPaint := @BotaoPaint;
  FBtnIniRolar.OnClick := @BtnIniRolarClick;

  FBtnIniRolarPend := TSpeedButton.Create(Self);
  FBtnIniRolarPend.Parent := FPnlMestreIniciativa;
  FBtnIniRolarPend.Tag := 0;
  FBtnIniRolarPend.Caption := 'ROLAR PENDENTE';
  FBtnIniRolarPend.Cursor := crHandPoint;
  FBtnIniRolarPend.Flat := True;
  FBtnIniRolarPend.OnPaint := @BotaoPaint;
  FBtnIniRolarPend.OnClick := @BtnIniRolarPendClick;

  FBtnIniFechar := TSpeedButton.Create(Self);
  FBtnIniFechar.Parent := FPnlMestreIniciativa;
  FBtnIniFechar.Tag := 0;
  FBtnIniFechar.Caption := 'ORDENAR / FECHAR';
  FBtnIniFechar.Cursor := crHandPoint;
  FBtnIniFechar.Flat := True;
  FBtnIniFechar.OnPaint := @BotaoPaint;
  FBtnIniFechar.OnClick := @BtnIniFecharClick;

  FBtnIniRecalcular := TSpeedButton.Create(Self);
  FBtnIniRecalcular.Parent := FPnlMestreIniciativa;
  FBtnIniRecalcular.Tag := 0;
  FBtnIniRecalcular.Caption := 'RECALCULAR';
  FBtnIniRecalcular.Cursor := crHandPoint;
  FBtnIniRecalcular.Flat := True;
  FBtnIniRecalcular.OnPaint := @BotaoPaint;
  FBtnIniRecalcular.OnClick := @BtnIniRecalcularClick;

  FBtnIniProximo := TSpeedButton.Create(Self);
  FBtnIniProximo.Parent := FPnlMestreIniciativa;
  FBtnIniProximo.Tag := 5;
  FBtnIniProximo.Caption := 'PRÓXIMO TURNO';
  FBtnIniProximo.Cursor := crHandPoint;
  FBtnIniProximo.Flat := True;
  FBtnIniProximo.OnPaint := @BotaoPaint;
  FBtnIniProximo.OnClick := @BtnIniProximoClick;

  FBtnIniOcultar := TSpeedButton.Create(Self);
  FBtnIniOcultar.Parent := FPnlMestreIniciativa;
  FBtnIniOcultar.Tag := 0;
  FBtnIniOcultar.Caption := 'OCULTAR / REVELAR';
  FBtnIniOcultar.Cursor := crHandPoint;
  FBtnIniOcultar.Flat := True;
  FBtnIniOcultar.OnPaint := @BotaoPaint;
  FBtnIniOcultar.OnClick := @BtnIniOcultarClick;

  FBtnIniRemover := TSpeedButton.Create(Self);
  FBtnIniRemover.Parent := FPnlMestreIniciativa;
  FBtnIniRemover.Tag := 0;
  FBtnIniRemover.Caption := 'REMOVER';
  FBtnIniRemover.Cursor := crHandPoint;
  FBtnIniRemover.Flat := True;
  FBtnIniRemover.OnPaint := @BotaoPaint;
  FBtnIniRemover.OnClick := @BtnIniRemoverClick;

  FBtnIniEncerrar := TSpeedButton.Create(Self);
  FBtnIniEncerrar.Parent := FPnlMestreIniciativa;
  FBtnIniEncerrar.Tag := 0;
  FBtnIniEncerrar.Caption := 'ENCERRAR COMBATE';
  FBtnIniEncerrar.Cursor := crHandPoint;
  FBtnIniEncerrar.Flat := True;
  FBtnIniEncerrar.OnPaint := @BotaoPaint;
  FBtnIniEncerrar.OnClick := @BtnIniEncerrarClick;

  FPbIniciativaMestre := TPaintBox.Create(Self);
  FPbIniciativaMestre.Parent := FPnlMestreIniciativa;
  FPbIniciativaMestre.Cursor := crHandPoint;
  FPbIniciativaMestre.OnPaint := @PbIniciativaMestrePaint;
  FPbIniciativaMestre.OnMouseDown := @PbIniciativaMouseDown;
  FPbIniciativaMestre.OnMouseMove := @PbIniciativaMouseMove;
  FPbIniciativaMestre.OnMouseUp := @PbIniciativaMouseUp;

  FLbIniStatus := CriarLabelFixo(FPnlMestreIniciativa,
    'Ordem: Teste de Destreza -> MOV efetivo -> Destreza. Arraste linhas para ajuste manual.',
    ColTxtDimC, False, -10);

  // --- Mestre: Log de Rolagens (EXCLUSIVO DO MESTRE) + Consequência Manual ---
  FPnlCardFeed := CriarCard(FPnlMestreCard, 'MESTRE // LOG DE ROLAGENS DA MESA', 5);
  FBtnFeedTodos := TSpeedButton.Create(Self);
  FBtnFeedTodos.Parent := FPnlCardFeed;
  FBtnFeedTodos.Tag := 10;
  FBtnFeedTodos.Caption := 'TODOS';
  FBtnFeedTodos.Cursor := crHandPoint;
  FBtnFeedTodos.Flat := True;
  FBtnFeedTodos.OnPaint := @BotaoPaint;
  FBtnFeedTodos.OnClick := @BtnFiltroFeedClick;

  FBtnFeedExtremo := TSpeedButton.Create(Self);
  FBtnFeedExtremo.Parent := FPnlCardFeed;
  FBtnFeedExtremo.Tag := 11;
  FBtnFeedExtremo.Caption := 'EXTREMO';
  FBtnFeedExtremo.Cursor := crHandPoint;
  FBtnFeedExtremo.Flat := True;
  FBtnFeedExtremo.OnPaint := @BotaoPaint;
  FBtnFeedExtremo.OnClick := @BtnFiltroFeedClick;

  FBtnFeedBom := TSpeedButton.Create(Self);
  FBtnFeedBom.Parent := FPnlCardFeed;
  FBtnFeedBom.Tag := 12;
  FBtnFeedBom.Caption := 'BOM';
  FBtnFeedBom.Cursor := crHandPoint;
  FBtnFeedBom.Flat := True;
  FBtnFeedBom.OnPaint := @BotaoPaint;
  FBtnFeedBom.OnClick := @BtnFiltroFeedClick;

  FBtnFeedFracasso := TSpeedButton.Create(Self);
  FBtnFeedFracasso.Parent := FPnlCardFeed;
  FBtnFeedFracasso.Tag := 13;
  FBtnFeedFracasso.Caption := 'FRACASSO';
  FBtnFeedFracasso.Cursor := crHandPoint;
  FBtnFeedFracasso.Flat := True;
  FBtnFeedFracasso.OnPaint := @BotaoPaint;
  FBtnFeedFracasso.OnClick := @BtnFiltroFeedClick;

  FPbFeedRolagens := TPaintBox.Create(Self);
  FPbFeedRolagens.Parent := FPnlCardFeed;
  FPbFeedRolagens.Cursor := crHandPoint;
  FPbFeedRolagens.OnPaint := @PbFeedRolagensPaint;
  FPbFeedRolagens.OnMouseDown := @PbFeedMouseDown;
  FPbFeedRolagens.OnMouseWheel := @PbFeedMouseWheel;

  FLbConseqTit := CriarLabelFixo(FPnlCardFeed, 'Consequência (manual — privada por padrão):', ColTxtMutC, True, -10);
  FPnlWrapConseq := CriarWrapperEdit(FPnlCardFeed, FEdConseqManual, 'Clique em uma rolagem acima para anotar consequência manual...');
  FBtnSalvarConseq := TSpeedButton.Create(Self);
  FBtnSalvarConseq.Parent := FPnlCardFeed;
  FBtnSalvarConseq.Tag := 0;
  FBtnSalvarConseq.Caption := 'Salvar';
  FBtnSalvarConseq.Cursor := crHandPoint;
  FBtnSalvarConseq.Flat := True;
  FBtnSalvarConseq.OnPaint := @BotaoPaint;
  FBtnSalvarConseq.OnClick := @BtnSalvarConseqClick;

  FBtnPublicarConseq := TSpeedButton.Create(Self);
  FBtnPublicarConseq.Parent := FPnlCardFeed;
  FBtnPublicarConseq.Tag := 5;
  FBtnPublicarConseq.Caption := 'Revelar ao Jogador';
  FBtnPublicarConseq.Cursor := crHandPoint;
  FBtnPublicarConseq.Flat := True;
  FBtnPublicarConseq.OnPaint := @BotaoPaint;
  FBtnPublicarConseq.OnClick := @BtnPublicarConseqClick;

  FLbConseqStatus := CriarLabelFixo(FPnlCardFeed, 'Nenhuma rolagem selecionada.', ColTxtDimC, False, -10);

  FPnlMestreCodigo := CriarCard(FPnlMestreCard, 'MESTRE // GERADOR DE CÓDIGO ÚNICO (ITEM)', 5);
  FLbItemCat := CriarLabelFixo(FPnlMestreCodigo, 'Categ.:', ColTxtMutC, True, -10);
  FCbItemCat := TComboBox.Create(Self);
  FCbItemCat.Parent := FPnlMestreCodigo;
  FCbItemCat.Style := csOwnerDrawFixed;
  FCbItemCat.Color := ColMestreWell;
  FCbItemCat.Font.Name := FonteNome(fpTexto);
  FCbItemCat.Font.Height := -11;
  FCbItemCat.Font.Color := ColMestreOsso;
  FCbItemCat.ItemHeight := 20;
  FCbItemCat.OnDrawItem := @ComboDarkDrawItem;
  FCbItemCat.OnChange := @CbItemCatChange;

  FLbItemPreset := CriarLabelFixo(FPnlMestreCodigo, 'Item:', ColTxtMutC, True, -10);
  FCbItemPreset := TComboBox.Create(Self);
  FCbItemPreset.Parent := FPnlMestreCodigo;
  FCbItemPreset.Style := csOwnerDrawFixed;
  FCbItemPreset.Color := ColMestreWell;
  FCbItemPreset.Font.Name := FonteNome(fpTexto);
  FCbItemPreset.Font.Height := -11;
  FCbItemPreset.Font.Color := ColMestreOsso;
  FCbItemPreset.ItemHeight := 20;
  FCbItemPreset.OnDrawItem := @ComboDarkDrawItem;
  FCbItemPreset.OnChange := @CbItemPresetChange;

  FLbItemNome := CriarLabelFixo(FPnlMestreCodigo, 'Nome:', ColTxtMutC, True, -10);
  FPnlWrapItemNome := CriarWrapperEdit(FPnlMestreCodigo, FEdItemNome, 'Nome do item na maleta...');
  FLbItemDims := CriarLabelFixo(FPnlMestreCodigo, 'L / A / Qtd / Mun:', ColTxtMutC, True, -10);

  FSeItemL := TSpinEdit.Create(Self); FSeItemL.Parent := FPnlMestreCodigo; FSeItemL.MinValue := 1; FSeItemL.MaxValue := 12; FSeItemL.Value := 2;
  FSeItemA := TSpinEdit.Create(Self); FSeItemA.Parent := FPnlMestreCodigo; FSeItemA.MinValue := 1; FSeItemA.MaxValue := 12; FSeItemA.Value := 1;
  FSeItemQtd := TSpinEdit.Create(Self); FSeItemQtd.Parent := FPnlMestreCodigo; FSeItemQtd.MinValue := 1; FSeItemQtd.MaxValue := 99; FSeItemQtd.Value := 1;
  FSeItemMun := TSpinEdit.Create(Self); FSeItemMun.Parent := FPnlMestreCodigo; FSeItemMun.MinValue := 0; FSeItemMun.MaxValue := 99; FSeItemMun.Value := 0;

  FSeItemL.Color := ColMestreWell; FSeItemL.Font.Color := ColMestreOsso;
  FSeItemA.Color := ColMestreWell; FSeItemA.Font.Color := ColMestreOsso;
  FSeItemQtd.Color := ColMestreWell; FSeItemQtd.Font.Color := ColMestreOsso;
  FSeItemMun.Color := ColMestreWell; FSeItemMun.Font.Color := ColMestreOsso;

  FLbItemDur := CriarLabelFixo(FPnlMestreCodigo, 'Durab. (0=sem):', ColTxtMutC, True, -10);
  FSeItemDur := TSpinEdit.Create(Self);
  FSeItemDur.Parent := FPnlMestreCodigo;
  FSeItemDur.MinValue := 0;
  FSeItemDur.MaxValue := 99;
  FSeItemDur.Value := 0;
  FSeItemDur.Color := ColMestreWell;
  FSeItemDur.Font.Color := ColMestreOsso;

  FChkItemDurVisivel := TCheckBox.Create(Self);
  FChkItemDurVisivel.Parent := FPnlMestreCodigo;
  FChkItemDurVisivel.Caption := 'Visível p/ jogador';
  FChkItemDurVisivel.Checked := False;
  FChkItemDurVisivel.Font.Name := FonteNome(fpTexto);
  FChkItemDurVisivel.Font.Height := -10;
  FChkItemDurVisivel.Font.Color := ColMestreOsso;

  FLbItemImg := CriarLabelFixo(FPnlMestreCodigo, 'Imagem:', ColTxtMutC, True, -10);
  FCbItemImg := TComboBox.Create(Self);
  FCbItemImg.Parent := FPnlMestreCodigo;
  FCbItemImg.Style := csOwnerDrawFixed;
  FCbItemImg.Color := ColMestreWell;
  FCbItemImg.Font.Name := FonteNome(fpTexto);
  FCbItemImg.Font.Height := -11;
  FCbItemImg.Font.Color := ColMestreOsso;
  FCbItemImg.ItemHeight := 20;
  FCbItemImg.OnDrawItem := @ComboDarkDrawItem;
  FCbItemImg.OnChange := @CbItemImgChange;

  FPbItemPreview := TPaintBox.Create(Self);
  FPbItemPreview.Parent := FPnlMestreCodigo;
  FPbItemPreview.OnPaint := @PbItemPreviewPaint;

  FLbItemDesc := CriarLabelFixo(FPnlMestreCodigo, 'Descrição:', ColTxtMutC, True, -10);
  FPnlWrapItemDesc := CriarWrapperEdit(FPnlMestreCodigo, FEdItemDesc, 'Descrição clínica/tática do equipamento...');

  FBtnGerarCodigo := TSpeedButton.Create(Self);
  FBtnGerarCodigo.Parent := FPnlMestreCodigo;
  FBtnGerarCodigo.Tag := 5;
  FBtnGerarCodigo.Caption := 'GERAR CÓDIGO';
  FBtnGerarCodigo.Cursor := crHandPoint;
  FBtnGerarCodigo.Flat := True;
  FBtnGerarCodigo.OnPaint := @BotaoPaint;
  FBtnGerarCodigo.OnClick := @BtnGerarCodigoClick;

  FPnlWrapCodigoGerado := CriarWrapperEdit(FPnlMestreCodigo, FEdCodigoGerado, 'OVS-XXXX-XXXX', True);
  FEdCodigoGerado.Font.Style := [fsBold];
  FEdCodigoGerado.Font.Color := ColAmberC;

  FBtnCopiarCodigo := TSpeedButton.Create(Self);
  FBtnCopiarCodigo.Parent := FPnlMestreCodigo;
  FBtnCopiarCodigo.Tag := 0;
  FBtnCopiarCodigo.Caption := 'COPIAR';
  FBtnCopiarCodigo.Cursor := crHandPoint;
  FBtnCopiarCodigo.Flat := True;
  FBtnCopiarCodigo.OnPaint := @BotaoPaint;
  FBtnCopiarCodigo.OnClick := @BtnCopiarCodigoClick;

  FLbHistoricoCodigos := CriarLabelFixo(FPnlMestreCodigo,
    'Últimos códigos da sessão: nenhum gerado ainda.', ColTxtDimC, False, -10);

  // --- Card Exclusivo do Mestre: Envio de Documentos (Lore) ---
  FPnlMestreDoc := CriarCard(FPnlMestreCard, 'MESTRE // ENVIAR DOCUMENTO (LORE)', 5);
  FLbDocMestre := CriarLabelFixo(FPnlMestreDoc, 'Arquivo:', ColTxtMutC, True, -10);
  FCbDocMestre := TComboBox.Create(Self);
  FCbDocMestre.Parent := FPnlMestreDoc;
  FCbDocMestre.Style := csOwnerDrawFixed;
  FCbDocMestre.Color := ColMestreWell;
  FCbDocMestre.Font.Name := FonteNome(fpTexto);
  FCbDocMestre.Font.Height := -11;
  FCbDocMestre.Font.Color := ColMestreOsso;
  FCbDocMestre.ItemHeight := 20;
  FCbDocMestre.OnDrawItem := @ComboDarkDrawItem;
  FCbDocMestre.OnChange := @CbDocMestreChange;

  FLbDocTitulo := CriarLabelFixo(FPnlMestreDoc, 'Título:', ColTxtMutC, True, -10);
  FPnlWrapDocTitulo := CriarWrapperEdit(FPnlMestreDoc, FEdDocTitulo, 'Título exibido ao jogador...');
  FEdDocTitulo.OnChange := @EdDocTituloChange;

  FPbDocPreview := TPaintBox.Create(Self);
  FPbDocPreview.Parent := FPnlMestreDoc;
  FPbDocPreview.OnPaint := @PbDocPreviewPaint;

  FPnlWrapDocCodigo := CriarWrapperEdit(FPnlMestreDoc, FEdDocCodigo, 'Titulo|assets/documentos/arquivo.jpg', True);
  FEdDocCodigo.Font.Color := ColAmberC;

  FBtnCopiarDoc := TSpeedButton.Create(Self);
  FBtnCopiarDoc.Parent := FPnlMestreDoc;
  FBtnCopiarDoc.Tag := 5;
  FBtnCopiarDoc.Caption := 'COPIAR CÓDIGO DOC';
  FBtnCopiarDoc.Cursor := crHandPoint;
  FBtnCopiarDoc.Flat := True;
  FBtnCopiarDoc.OnPaint := @BotaoPaint;
  FBtnCopiarDoc.OnClick := @BtnCopiarDocClick;

  FLbDocStatus := CriarLabelFixo(FPnlMestreDoc,
    'Cole o código acima em "03 DOCUMENTOS" do jogador. Material exclusivo do Mestre.',
    ColTxtDimC, False, -10);

  CarregarListaRetratosMestre;
  CarregarListaItensMestre;
  CarregarCatalogoItensUI;
  CarregarListaDocsMestre;
  FCbTestePericia.Items.BeginUpdate;
  try
    FCbTestePericia.Items.Clear;
    for i := 0 to High(ListarNomesPericiasEAtributosEfugio) do
      FCbTestePericia.Items.Add(ListarNomesPericiasEAtributosEfugio[i]);
    if FCbTestePericia.Items.Count > 0 then
      FCbTestePericia.ItemIndex := 0;
  finally
    FCbTestePericia.Items.EndUpdate;
  end;
  FSelectedLogId := '';
  PopularAlvosTesteUI;
  PopularAlvosIniciativaUI;
  FInicializado := True;
  AtualizarEstadosBotoes;
  AtualizarLayout;
end;

destructor TPanelCloudOVS.Destroy;
begin
  FPicDocPreview.Free;
  FPicItemPreview.Free;
  FCaminhosDocsMestre.Free;
  FBufIniciativa.Free;
  FBufFeed.Free;
  FBufMonitor.Free;
  FHistoricoCodigos.Free;
  FCaminhosItens.Free;
  FCaminhosRetratos.Free;
  inherited Destroy;
end;

procedure TPanelCloudOVS.CarregarListaRetratosMestre;
var
  Dir: string;
  SR: TSearchRec;
  Lista: TStringList;
  i: Integer;
begin
  FCbRetratoMestre.Items.BeginUpdate;
  Lista := TStringList.Create;
  try
    FCbRetratoMestre.Items.Clear;
    FCaminhosRetratos.Clear;
    Dir := ExtractFilePath(ParamStr(0)) + 'assets' + PathDelim + 'retratos';
    if not DirectoryExists(Dir) then
      Dir := GetCurrentDir + PathDelim + 'assets' + PathDelim + 'retratos';
    if DirectoryExists(Dir) then
    begin
      if FindFirst(IncludeTrailingPathDelimiter(Dir) + '*.png', faAnyFile, SR) = 0 then
      begin
        try
          repeat
            if (SR.Attr and faDirectory) = 0 then
              Lista.Add(SR.Name);
          until FindNext(SR) <> 0;
        finally
          FindClose(SR);
        end;
      end;
      Lista.Sort;
      for i := 0 to Lista.Count - 1 do
      begin
        FCbRetratoMestre.Items.Add(ChangeFileExt(Lista[i], ''));
        FCaminhosRetratos.Add('assets/retratos/' + Lista[i]);
      end;
    end;
    if FCbRetratoMestre.Items.Count > 0 then
      FCbRetratoMestre.ItemIndex := 0;
  finally
    Lista.Free;
    FCbRetratoMestre.Items.EndUpdate;
  end;
end;

procedure TPanelCloudOVS.CarregarListaItensMestre;
var
  BaseDir: string;
  Lista: TStringList;
  i: Integer;

  procedure EscanearPasta(const PastaAbs, RelPrefixo: string);
  var
    SR: TSearchRec;
    Ext: string;
  begin
    if FindFirst(IncludeTrailingPathDelimiter(PastaAbs) + '*', faAnyFile, SR) = 0 then
    begin
      try
        repeat
          if (SR.Name = '.') or (SR.Name = '..') then Continue;
          if (SR.Attr and faDirectory) <> 0 then
            EscanearPasta(IncludeTrailingPathDelimiter(PastaAbs) + SR.Name,
              RelPrefixo + SR.Name + '/')
          else
          begin
            Ext := LowerCase(ExtractFileExt(SR.Name));
            if (Ext = '.png') or (Ext = '.jpg') or (Ext = '.jpeg') then
              Lista.Add(RelPrefixo + SR.Name);
          end;
        until FindNext(SR) <> 0;
      finally
        FindClose(SR);
      end;
    end;
  end;

begin
  FCbItemImg.Items.BeginUpdate;
  Lista := TStringList.Create;
  try
    FCbItemImg.Items.Clear;
    FCaminhosItens.Clear;
    FCbItemImg.Items.Add('(Sem imagem)');
    FCaminhosItens.Add('');

    BaseDir := ExtractFilePath(ParamStr(0)) + 'assets' + PathDelim + 'itens';
    if not DirectoryExists(BaseDir) then
      BaseDir := GetCurrentDir + PathDelim + 'assets' + PathDelim + 'itens';
    if DirectoryExists(BaseDir) then
    begin
      EscanearPasta(BaseDir, '');
      Lista.Sort;
      for i := 0 to Lista.Count - 1 do
      begin
        FCbItemImg.Items.Add(ChangeFileExt(Lista[i], ''));
        FCaminhosItens.Add('assets/itens/' + Lista[i]);
      end;
    end;
    FCbItemImg.ItemIndex := 0;
  finally
    Lista.Free;
    FCbItemImg.Items.EndUpdate;
  end;
end;

procedure TPanelCloudOVS.CarregarCatalogoItensUI;
var
  Counts: array[TCategoriaItemOVS] of Integer;
  Cat: TCategoriaItemOVS;
  i: Integer;
begin
  FCatalogoItens := ObterCatalogoItensMestre;
  for Cat := Low(TCategoriaItemOVS) to High(TCategoriaItemOVS) do
    Counts[Cat] := 0;
  for i := 0 to High(FCatalogoItens) do
    Inc(Counts[FCatalogoItens[i].Categoria]);

  FCbItemCat.Items.BeginUpdate;
  try
    FCbItemCat.Items.Clear;
    FCbItemCat.Items.Add(Format('Todas (%d)', [Length(FCatalogoItens)]));
    for Cat := Low(TCategoriaItemOVS) to High(TCategoriaItemOVS) do
      FCbItemCat.Items.Add(Format('%s (%d)', [CategoriaItemParaTexto(Cat), Counts[Cat]]));
    FCbItemCat.ItemIndex := 0;
  finally
    FCbItemCat.Items.EndUpdate;
  end;
  FiltrarPresetsItensMestre;
end;

procedure TPanelCloudOVS.FiltrarPresetsItensMestre;
var
  i, CatIdx, N: Integer;
  FiltrarCat: Boolean;
  CatAlvo: TCategoriaItemOVS;
begin
  CatIdx := FCbItemCat.ItemIndex;
  FiltrarCat := CatIdx > 0;
  CatAlvo := Low(TCategoriaItemOVS);
  if FiltrarCat then
    CatAlvo := TCategoriaItemOVS(EnsureRange(CatIdx - 1, Ord(Low(TCategoriaItemOVS)), Ord(High(TCategoriaItemOVS))));

  FCbItemPreset.Items.BeginUpdate;
  try
    FCbItemPreset.Items.Clear;
    FCbItemPreset.Items.Add('(Personalizado)');
    SetLength(FItensFiltradosIdx, Length(FCatalogoItens));
    N := 0;
    for i := 0 to High(FCatalogoItens) do
    begin
      if FiltrarCat and (FCatalogoItens[i].Categoria <> CatAlvo) then Continue;
      FItensFiltradosIdx[N] := i;
      Inc(N);
      FCbItemPreset.Items.Add(Format('%s (%dx%d)',
        [FCatalogoItens[i].Nome, FCatalogoItens[i].Largura, FCatalogoItens[i].Altura]));
    end;
    SetLength(FItensFiltradosIdx, N);
    FCbItemPreset.ItemIndex := 0;
  finally
    FCbItemPreset.Items.EndUpdate;
  end;
end;

procedure TPanelCloudOVS.CarregarPreviewAsset(APic: TPicture; const RelPath: string);
var
  Resolvido, Norm: string;
begin
  if APic = nil then Exit;
  APic.Clear;
  if Trim(RelPath) = '' then Exit;

  Resolvido := '';
  if FCobaia <> nil then
    Resolvido := FCobaia.ResolverCaminhoAsset(RelPath);
  if (Resolvido = '') or (not FileExists(Resolvido)) then
  begin
    Norm := SetDirSeparators(Trim(RelPath));
    if FileExists(Norm) then
      Resolvido := Norm
    else if FileExists(IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + Norm) then
      Resolvido := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + Norm
    else if FileExists(IncludeTrailingPathDelimiter(GetCurrentDir) + Norm) then
      Resolvido := IncludeTrailingPathDelimiter(GetCurrentDir) + Norm;
  end;

  if (Resolvido <> '') and FileExists(Resolvido) then
  begin
    try
      APic.LoadFromFile(Resolvido);
    except
      APic.Clear;
    end;
  end;
end;

procedure TPanelCloudOVS.CarregarListaDocsMestre;
var
  Dir, Ext: string;
  SR: TSearchRec;
  Lista: TStringList;
  i: Integer;
begin
  FCbDocMestre.Items.BeginUpdate;
  Lista := TStringList.Create;
  try
    FCbDocMestre.Items.Clear;
    FCaminhosDocsMestre.Clear;

    Dir := ExtractFilePath(ParamStr(0)) + 'assets' + PathDelim + 'documentos';
    if not DirectoryExists(Dir) then
      Dir := GetCurrentDir + PathDelim + 'assets' + PathDelim + 'documentos';
    if DirectoryExists(Dir) then
    begin
      if FindFirst(IncludeTrailingPathDelimiter(Dir) + '*', faAnyFile, SR) = 0 then
      begin
        try
          repeat
            if (SR.Attr and faDirectory) = 0 then
            begin
              Ext := LowerCase(ExtractFileExt(SR.Name));
              if (Ext = '.jpg') or (Ext = '.jpeg') or (Ext = '.png') then
                Lista.Add(SR.Name);
            end;
          until FindNext(SR) <> 0;
        finally
          FindClose(SR);
        end;
      end;
      Lista.Sort;
      for i := 0 to Lista.Count - 1 do
      begin
        FCaminhosDocsMestre.Add('assets/documentos/' + Lista[i]);
        FCbDocMestre.Items.Add(FormatarTituloDocumentoAsset(Lista[i]));
      end;
    end;

    if FCbDocMestre.Items.Count > 0 then
    begin
      FCbDocMestre.ItemIndex := 0;
      FEdDocTitulo.Text := FCbDocMestre.Items[0];
      CarregarPreviewAsset(FPicDocPreview, FCaminhosDocsMestre[0]);
      AtualizarCodigoDocPreview;
    end
    else
    begin
      FEdDocTitulo.Text := '';
      FEdDocCodigo.Text := '';
      FPicDocPreview.Clear;
    end;
  finally
    Lista.Free;
    FCbDocMestre.Items.EndUpdate;
  end;
end;

procedure TPanelCloudOVS.AtualizarCodigoDocPreview;
var
  Idx: Integer;
  Tit, Arq: string;
begin
  Idx := FCbDocMestre.ItemIndex;
  if (Idx < 0) or (Idx >= FCaminhosDocsMestre.Count) then
  begin
    FEdDocCodigo.Text := '';
    Exit;
  end;
  Arq := FCaminhosDocsMestre[Idx];
  Tit := Trim(FEdDocTitulo.Text);
  if Tit = '' then
    Tit := FormatarTituloDocumentoAsset(Arq);
  FEdDocCodigo.Text := Tit + '|' + Arq;
end;

procedure TPanelCloudOVS.RegistrarCodigoHistorico(const Cod, NomeItem: string);
var
  i: Integer;
  Resumo: string;
begin
  FHistoricoCodigos.Insert(0, Format('%s (%s)', [Cod, Trim(NomeItem)]));
  while FHistoricoCodigos.Count > 4 do
    FHistoricoCodigos.Delete(FHistoricoCodigos.Count - 1);

  Resumo := 'Últimos: ';
  for i := 0 to FHistoricoCodigos.Count - 1 do
  begin
    if i > 0 then Resumo := Resumo + '  |  ';
    Resumo := Resumo + FHistoricoCodigos[i];
  end;
  FLbHistoricoCodigos.Font.Color := ColTxtMutC;
  FLbHistoricoCodigos.Caption := Resumo;
end;

procedure TPanelCloudOVS.Configurar(ACliente: TCloudClienteOVS; ACobaia: TCobaia;
  ACatalogo: TGerenciadorCatalogoMesa);
begin
  FCliente := ACliente;
  FCobaia := ACobaia;
  FCatalogo := ACatalogo;
  if FCliente <> nil then
    FCliente.OnAbrirNavegador := @AbrirNavegadorProc;
  AtualizarEstadosBotoes;
end;

procedure TPanelCloudOVS.DefinirAtmosfera(AAtmosfera: TAtmosferaPersonagem);
begin
  FAtmosfera := AAtmosfera;
end;

procedure TPanelCloudOVS.TickAtmosfera;
begin
  if not Visible then Exit;
  if FPnlBody <> nil then FPnlBody.Invalidate;
  if FPnlColEsq <> nil then FPnlColEsq.Invalidate;
  if FPnlColDir <> nil then FPnlColDir.Invalidate;
  if FPnlTopo <> nil then FPnlTopo.Invalidate;
end;

procedure TPanelCloudOVS.AtualizarReferenciaCobaia(ACobaia: TCobaia);
begin
  FCobaia := ACobaia;
  if FCobaia <> nil then
    FLbStatusFicha.Caption := Format('Portrait Rev #%d  •  Último sync: %s', [FCobaia.RetratoRevisao, FUltimoSyncTxt]);
end;

procedure TPanelCloudOVS.AplicarTema(const ATema: TTemaPersonagemOVS);
begin
  FTema := ATema;
  Color := MisturarCorTema(ColDarkBgC, FTema.CorFundoTinta, FTema.IntensidadeFundo);
  FSbBody.Color := Color;
  FPnlBody.Color := Color;
  FPnlColEsq.Color := Color;
  FPnlColDir.Color := Color;
  FPnlMestreCard.Color := Color;
  Invalidate;
  FPnlTopo.Invalidate;
  FPbStatus.Invalidate;
  FPnlCardResgate.Invalidate;
  FPnlCardSync.Invalidate;
  FPnlCardFeed.Invalidate;
  FPbFeedRolagens.Invalidate;
  FPnlJogadorTrava.Invalidate;
  FPnlMestreBanner.Invalidate;
  FPnlMestreConvite.Invalidate;
  FPnlMestreCobaias.Invalidate;
  FPnlMestreTestes.Invalidate;
  FPnlMestreIniciativa.Invalidate;
  FPbIniciativaMestre.Invalidate;
  FPbMonitorCobaias.Invalidate;
  FPnlMestreCodigo.Invalidate;
  FPnlMestreDoc.Invalidate;
  FPbItemPreview.Invalidate;
  FPbDocPreview.Invalidate;
end;

procedure TPanelCloudOVS.DefinirGerenciadorTestes(AGer: TGerenciadorTestesMesa);
begin
  FGerenciadorTestes := AGer;
  AtualizarFluxoTestesUI;
end;

procedure TPanelCloudOVS.DefinirGerenciadorIniciativa(AGer: TGerenciadorIniciativaMesa);
begin
  FGerenciadorIniciativa := AGer;
  AtualizarFluxoIniciativaUI;
end;

procedure TPanelCloudOVS.PopularAlvosIniciativaUI;
var
  i, PrevIdx: Integer;
begin
  if FCbIniAdicionar = nil then Exit;
  PrevIdx := FCbIniAdicionar.ItemIndex;
  FCbIniAdicionar.Items.BeginUpdate;
  try
    FCbIniAdicionar.Items.Clear;
    for i := 0 to High(FFichasMesa) do
    begin
      if Trim(FFichasMesa[i].Jogador) <> '' then
        FCbIniAdicionar.Items.Add(Format('%s (%s) • MOV %s / DES %d',
          [FFichasMesa[i].Nome, FFichasMesa[i].Jogador,
           FormatarMovimentoCurto(FFichasMesa[i].MovimentoEfetivo), FFichasMesa[i].Destreza]))
      else
        FCbIniAdicionar.Items.Add(Format('%s • MOV %s / DES %d',
          [FFichasMesa[i].Nome, FormatarMovimentoCurto(FFichasMesa[i].MovimentoEfetivo),
           FFichasMesa[i].Destreza]));
    end;
    if (Length(FFichasMesa) = 0) and (FCobaia <> nil) then
      FCbIniAdicionar.Items.Add(Format('%s (Local) • MOV %d / DES %d',
        [FCobaia.Nome, FCobaia.Movimento, FCobaia.Fis.Destreza]));
    FCbIniAdicionar.Items.Add('[+ NPC / Criatura manual]');
    if (PrevIdx >= 0) and (PrevIdx < FCbIniAdicionar.Items.Count) then
      FCbIniAdicionar.ItemIndex := PrevIdx
    else
      FCbIniAdicionar.ItemIndex := 0;
  finally
    FCbIniAdicionar.Items.EndUpdate;
  end;
  CbIniAdicionarChange(nil);
end;

procedure TPanelCloudOVS.PublicarIniciativaPublicaSeConectado;
var
  Fila: TFilaPublicaIniciativa;
  MsgErr: string;
begin
  if (FGerenciadorIniciativa = nil) or (FCliente = nil) then Exit;
  if not (FCliente.ConectadoNaMesa and FCliente.EhMestre) then Exit;
  Fila := FGerenciadorIniciativa.ObterFilaPublicaParaJogador('');
  FCliente.PublicarIniciativaPublicaNuvem(FCliente.MesaAtualId, Fila, MsgErr);
end;

procedure TPanelCloudOVS.AtualizarFluxoIniciativaUI;
var
  Est: TEstadoIniciativaMestre;
  TemPart, TemSel: Boolean;
begin
  if FGerenciadorIniciativa = nil then Exit;
  Est := FGerenciadorIniciativa.ObterEstadoMestre(ModoMestreAtivo);
  TemPart := Length(Est.Participantes) > 0;
  if not TemPart then
    FSelectedIniIdx := -1
  else if (FSelectedIniIdx < 0) or (FSelectedIniIdx > High(Est.Participantes)) then
    FSelectedIniIdx := 0;
  TemSel := (FSelectedIniIdx >= 0) and (FSelectedIniIdx <= High(Est.Participantes));

  if FBtnIniRolar <> nil then
  begin
    FBtnIniRolar.Enabled := ModoMestreAtivo and TemPart;
    FBtnIniRolar.Invalidate;
  end;
  if FBtnIniRolarPend <> nil then
  begin
    FBtnIniRolarPend.Enabled := ModoMestreAtivo and TemPart and (FGerenciadorIniciativa.ContarPendentes > 0);
    FBtnIniRolarPend.Invalidate;
  end;
  if FBtnIniFechar <> nil then
  begin
    FBtnIniFechar.Enabled := ModoMestreAtivo and TemPart;
    FBtnIniFechar.Invalidate;
  end;
  if FBtnIniRecalcular <> nil then
  begin
    FBtnIniRecalcular.Enabled := ModoMestreAtivo and TemPart;
    FBtnIniRecalcular.Invalidate;
  end;
  if FBtnIniProximo <> nil then
  begin
    FBtnIniProximo.Enabled := ModoMestreAtivo and Est.FilaPublicaAtiva and TemPart;
    FBtnIniProximo.Invalidate;
  end;
  if FBtnIniOcultar <> nil then
  begin
    FBtnIniOcultar.Enabled := ModoMestreAtivo and TemSel;
    FBtnIniOcultar.Invalidate;
  end;
  if FBtnIniRemover <> nil then
  begin
    FBtnIniRemover.Enabled := ModoMestreAtivo and TemSel;
    FBtnIniRemover.Invalidate;
  end;
  if FBtnIniEncerrar <> nil then
  begin
    FBtnIniEncerrar.Enabled := ModoMestreAtivo and (Est.CombateAtivo or Est.FilaPublicaAtiva);
    FBtnIniEncerrar.Invalidate;
  end;

  if FPbIniciativaMestre <> nil then
    FPbIniciativaMestre.Invalidate;
end;

procedure TPanelCloudOVS.NotificarFluxoMesaAlterado;
begin
  if Assigned(FOnFluxoMesaAlterado) then
    FOnFluxoMesaAlterado(Self);
end;

procedure TPanelCloudOVS.PopularAlvosTesteUI;
var
  i, PrevIdx: Integer;
begin
  if FCbTesteAlvo = nil then Exit;
  PrevIdx := FCbTesteAlvo.ItemIndex;
  FCbTesteAlvo.Items.BeginUpdate;
  try
    FCbTesteAlvo.Items.Clear;
    for i := 0 to High(FFichasMesa) do
    begin
      if Trim(FFichasMesa[i].Jogador) <> '' then
        FCbTesteAlvo.Items.Add(Format('%s (%s)', [FFichasMesa[i].Nome, FFichasMesa[i].Jogador]))
      else
        FCbTesteAlvo.Items.Add(FFichasMesa[i].Nome);
    end;
    if (Length(FFichasMesa) = 0) and (FCobaia <> nil) then
      FCbTesteAlvo.Items.Add(Format('%s (Local)', [FCobaia.Nome]));
    FCbTesteAlvo.Items.Add('[NPC / Criatura — Rolar Direto]');
    if (PrevIdx >= 0) and (PrevIdx < FCbTesteAlvo.Items.Count) then
      FCbTesteAlvo.ItemIndex := PrevIdx
    else
      FCbTesteAlvo.ItemIndex := 0;
  finally
    FCbTesteAlvo.Items.EndUpdate;
  end;
  CbTesteAlvoChange(nil);
end;

procedure TPanelCloudOVS.AtualizarPedidosPendentesUI;
var
  i: Integer;
  S: TSolicitacaoTesteMestre;
  TagMod, TagCtx: string;
begin
  SetLength(FPedidosPendMestre, 0);
  if (FGerenciadorTestes <> nil) and ModoMestreAtivo then
    FPedidosPendMestre := FGerenciadorTestes.ListarPedidosPendentesMestre;

  if FCbPedidosPend = nil then Exit;
  FCbPedidosPend.Items.BeginUpdate;
  try
    FCbPedidosPend.Items.Clear;
    if Length(FPedidosPendMestre) = 0 then
    begin
      FCbPedidosPend.Items.Add('(Nenhum pedido pendente)');
      FCbPedidosPend.ItemIndex := 0;
    end
    else
    begin
      for i := 0 to High(FPedidosPendMestre) do
      begin
        S := FPedidosPendMestre[i];
        if S.MostrarModificador then TagMod := Format('mod %+d', [S.ModificadorReal]) else TagMod := 'mod oculto';
        if S.MostrarContexto then TagCtx := 'ctx visível' else TagCtx := 'ctx oculto';
        FCbPedidosPend.Items.Add(Format('%s • %s (%s, %s)', [S.TargetNome, S.Pericia, TagMod, TagCtx]));
      end;
      FCbPedidosPend.ItemIndex := 0;
    end;
  finally
    FCbPedidosPend.Items.EndUpdate;
  end;
  if FBtnCancelarPedido <> nil then
  begin
    FBtnCancelarPedido.Enabled := ModoMestreAtivo and (Length(FPedidosPendMestre) > 0);
    FBtnCancelarPedido.Invalidate;
  end;
end;

procedure TPanelCloudOVS.AtualizarConsequenciaSelecionadaUI;
var
  Ent: TEntradaLogMestre;
  Achou: Boolean;
begin
  if (FEdConseqManual = nil) or (FLbConseqStatus = nil) then Exit;
  Achou := (FGerenciadorTestes <> nil) and (FSelectedLogId <> '') and
           FGerenciadorTestes.ObterEntradaLogMestre(ModoMestreAtivo, FSelectedLogId, Ent);
  if not Achou then
  begin
    FEdConseqManual.Text := '';
    FEdConseqManual.Enabled := False;
    FBtnSalvarConseq.Enabled := False;
    FBtnPublicarConseq.Enabled := False;
    FBtnPublicarConseq.Caption := 'Revelar ao Jogador';
    FLbConseqStatus.Font.Color := ColTxtDimC;
    FLbConseqStatus.Caption := 'Clique em uma rolagem no log acima para anotar consequência manual.';
  end
  else
  begin
    FEdConseqManual.Enabled := True;
    FEdConseqManual.Text := Ent.ConsequenciaManual;
    FBtnSalvarConseq.Enabled := True;
    FBtnPublicarConseq.Enabled := (not Ent.EhNPC) and (Ent.SolicitacaoId <> '');
    if Ent.ConsequenciaPublicada then
    begin
      FBtnPublicarConseq.Caption := 'Ocultar do Jogador';
      FLbConseqStatus.Font.Color := ColGreenC;
      FLbConseqStatus.Caption := Format('[PUBLICADA] %s • %s — visível para o jogador.', [Ent.ParticipanteNome, Ent.Pericia]);
    end
    else
    begin
      FBtnPublicarConseq.Caption := 'Revelar ao Jogador';
      FLbConseqStatus.Font.Color := ColAmberC;
      if Ent.EhNPC then
        FLbConseqStatus.Caption := Format('[MESTRE / NPC] %s • %s — anotação interna do Mestre.', [Ent.ParticipanteNome, Ent.Pericia])
      else
        FLbConseqStatus.Caption := Format('[OCULTA] %s • %s — privada no log do Mestre.', [Ent.ParticipanteNome, Ent.Pericia]);
    end;
  end;
  FBtnSalvarConseq.Invalidate;
  FBtnPublicarConseq.Invalidate;
end;

procedure TPanelCloudOVS.AtualizarFluxoTestesUI;
var
  i: Integer;
  AchouSel: Boolean;
begin
  if (FGerenciadorTestes <> nil) and ModoMestreAtivo then
    FLogExibidoMestre := FGerenciadorTestes.ObterLogMestre(True)
  else
    SetLength(FLogExibidoMestre, 0);

  AchouSel := False;
  for i := 0 to High(FLogExibidoMestre) do
    if SameText(FLogExibidoMestre[i].Id, FSelectedLogId) then
    begin
      AchouSel := True;
      Break;
    end;
  if not AchouSel then
  begin
    if Length(FLogExibidoMestre) > 0 then
      FSelectedLogId := FLogExibidoMestre[0].Id
    else
      FSelectedLogId := '';
  end;

  AtualizarPedidosPendentesUI;
  AtualizarConsequenciaSelecionadaUI;
  if FPbFeedRolagens <> nil then
    FPbFeedRolagens.Invalidate;
end;

procedure TPanelCloudOVS.DefinirModoDev(Ativo: Boolean);
begin
  FModoDev := Ativo;
  if not Ativo then
    FModoDemoMestre := False;
  AtualizarEstadosBotoes;
  AtualizarFluxoTestesUI;
  AtualizarFluxoIniciativaUI;
  AtualizarLayout;
end;

function TPanelCloudOVS.ModoMestreAtivo: Boolean;
begin
  Result := FModoDemoMestre or
    ((FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre);
end;

procedure TPanelCloudOVS.CarregarDemoMestre;
var
  i: Integer;
begin
  FModoDemoMestre := True;
  SetLength(FFichasMesa, 4);

  FFichasMesa[0].DocId := 'demo-alan';
  FFichasMesa[0].OwnerId := 'uid-demo-alan';
  FFichasMesa[0].PersonagemId := 'alan-batista';
  FFichasMesa[0].Nome := 'Alan Batista';
  FFichasMesa[0].Jogador := 'Renan';
  FFichasMesa[0].VidaAtual := 14;
  FFichasMesa[0].VidaMax := 16;
  FFichasMesa[0].SanidadeAtual := 22;
  FFichasMesa[0].SanidadeMax := 28;
  FFichasMesa[0].UsaSanidade := True;
  FFichasMesa[0].Rublos := 140;
  FFichasMesa[0].Condicoes := '';
  FFichasMesa[0].RetratoEstado := 'Estável';
  FFichasMesa[0].RetratoRevisao := 2;
  FFichasMesa[0].ResumoArmaduras := 'Tronco: Colete Leve (OK)';
  FFichasMesa[0].ResumoArmasDurab := 'Faca Tática [1/2 • EQP]';
  FFichasMesa[0].MovimentoBase := 9;
  FFichasMesa[0].MovimentoEfetivo := 9.0;
  FFichasMesa[0].Destreza := 55;

  FFichasMesa[1].DocId := 'demo-katya';
  FFichasMesa[1].OwnerId := 'uid-demo-katya';
  FFichasMesa[1].PersonagemId := 'katya-ivanev';
  FFichasMesa[1].Nome := 'Katya Ivanev';
  FFichasMesa[1].Jogador := 'Lívia';
  FFichasMesa[1].VidaAtual := 3;
  FFichasMesa[1].VidaMax := 12;
  FFichasMesa[1].SanidadeAtual := 5;
  FFichasMesa[1].SanidadeMax := 20;
  FFichasMesa[1].UsaSanidade := True;
  FFichasMesa[1].Rublos := 65;
  FFichasMesa[1].Condicoes := 'Sangrando, Aflito';
  FFichasMesa[1].RetratoEstado := 'Ferida';
  FFichasMesa[1].RetratoRevisao := 4;
  FFichasMesa[1].ResumoArmaduras := 'Tronco: Jaqueta Reforçada (DAN 50%) • Braço Esq: Braçadeira (DESTR)';
  FFichasMesa[1].ResumoArmasDurab := 'Cano [0/1 • QUEBRADA]';
  FFichasMesa[1].MovimentoBase := 10;
  FFichasMesa[1].MovimentoEfetivo := 10.0;
  FFichasMesa[1].Destreza := 65;

  FFichasMesa[2].DocId := 'demo-colombiano';
  FFichasMesa[2].OwnerId := 'uid-demo-col';
  FFichasMesa[2].PersonagemId := 'colombiano';
  FFichasMesa[2].Nome := 'Colombiano';
  FFichasMesa[2].Jogador := 'Bruno';
  FFichasMesa[2].VidaAtual := 7;
  FFichasMesa[2].VidaMax := 9;
  FFichasMesa[2].SanidadeAtual := 0;
  FFichasMesa[2].SanidadeMax := 0;
  FFichasMesa[2].UsaSanidade := False;
  FFichasMesa[2].Rublos := 0;
  FFichasMesa[2].Condicoes := 'Incontrolável';
  FFichasMesa[2].RetratoEstado := 'Fúria';
  FFichasMesa[2].RetratoRevisao := 1;
  FFichasMesa[2].ResumoArmaduras := '';
  FFichasMesa[2].ResumoArmasDurab := 'Facão [2/2 • EQP]';
  FFichasMesa[2].MovimentoBase := 9;
  FFichasMesa[2].MovimentoEfetivo := 9.0;
  FFichasMesa[2].Destreza := 50;

  FFichasMesa[3].DocId := 'demo-aiden';
  FFichasMesa[3].OwnerId := 'uid-demo-aiden';
  FFichasMesa[3].PersonagemId := 'aiden';
  FFichasMesa[3].Nome := 'Aiden';
  FFichasMesa[3].Jogador := 'Rafael';
  FFichasMesa[3].VidaAtual := 0;
  FFichasMesa[3].VidaMax := 10;
  FFichasMesa[3].SanidadeAtual := 0;
  FFichasMesa[3].SanidadeMax := 30;
  FFichasMesa[3].UsaSanidade := True;
  FFichasMesa[3].Rublos := 210;
  FFichasMesa[3].Condicoes := 'Óbito';
  FFichasMesa[3].RetratoEstado := 'Morto';
  FFichasMesa[3].RetratoRevisao := 3;
  FFichasMesa[3].ResumoArmaduras := 'Cabeça: Máscara de Gás (DESTR)';
  FFichasMesa[3].ResumoArmasDurab := '';
  FFichasMesa[3].MovimentoBase := 8;
  FFichasMesa[3].MovimentoEfetivo := 8.0;
  FFichasMesa[3].Destreza := 45;

  // Sem entradas filler no log do Mestre: comeca limpo ate haver rolagens reais
  SetLength(FRolagensMesa, 0);
  if FGerenciadorTestes <> nil then
    FGerenciadorTestes.LimparLogMestre;

  FSelectedFichaIdx := 1;
  FHoverFichaIdx := -1;
  FFiltroFeed := 0;
  FScrollFeedIdx := 0;
  FSelectedLogId := '';
  FUltimoSyncTxt := 'PRÉVIA';
  FLbSyncFeedback.Caption := 'Modo prévia do Painel do Mestre ativo [DEV] — sem rolagens inventadas.';
  FLbPortraitMestreStatus.Font.Color := ColMestreCrimsonVivo;
  FLbPortraitMestreStatus.Caption := 'PRÉVIA [DEV] — ações abaixo afetam apenas esta simulação.';

  PopularAlvosTesteUI;
  PopularAlvosIniciativaUI;
  AtualizarLabelAlvoSelecionado;
  AtualizarEstadosBotoes;
  AtualizarFluxoTestesUI;
  AtualizarFluxoIniciativaUI;
  if FCbItemPreset.Items.Count > 1 then
  begin
    FCbItemPreset.ItemIndex := 0;
    for i := 1 to FCbItemPreset.Items.Count - 1 do
      if Pos('Pistola', FCbItemPreset.Items[i]) > 0 then
      begin
        FCbItemPreset.ItemIndex := i;
        Break;
      end;
    CbItemPresetChange(nil);
  end;
  AtualizarLayout;
  FPnlMestreBanner.Invalidate;
  FPbMonitorCobaias.Invalidate;
  FPbFeedRolagens.Invalidate;
  FPbIniciativaMestre.Invalidate;
  FPbItemPreview.Invalidate;
  FPbDocPreview.Invalidate;
end;

procedure TPanelCloudOVS.CarregarExemploLogDev;
var
  S: TSolicitacaoTesteMestre;
  Reg: TRolagemRegistro;
  Ent1, EntNpc: TEntradaLogMestre;
  ViewJog: TSolicitacaoTesteJogadorView;
begin
  // Exclusivo para validacao visual [DEV] (acionado somente por flag --demo-mestre-log)
  if FGerenciadorTestes = nil then Exit;
  if not FModoDemoMestre then
    CarregarDemoMestre;

  FGerenciadorTestes.LimparTudo;
  S := FGerenciadorTestes.SolicitarTeste('local-player', 'Cobaia #07', 'Encontrar',
    False, 0, True, '[DEV] Inspecionar gaveta da mesa', True, osManual);
  FGerenciadorTestes.ResolverPedidoJogador(S.Id, 'local-player', FCobaia, 65, Reg, Ent1, ViewJog, 11);
  FGerenciadorTestes.DefinirConsequenciaManual(Ent1.Id, '[DEV] Nota manual do Mestre (privada até revelar).');

  EntNpc := FGerenciadorTestes.RolarDiretoNPC('[DEV] Sentinela (NPC)', 'Escutar', 50, 0, '', osManual, 72);
  FSelectedLogId := Ent1.Id;
  AtualizarFluxoTestesUI;
  NotificarFluxoMesaAlterado;
end;

procedure TPanelCloudOVS.CarregarExemploIniciativaDev;
var
  P1, P2, P3, P4: TParticipanteIniciativaMestre;
  EntLog: TEntradaLogMestre;
begin
  // Exclusivo para validacao visual [DEV] (acionado somente por flag --demo-iniciativa-mestre)
  if (FGerenciadorIniciativa = nil) or (FGerenciadorTestes = nil) then Exit;
  if not FModoDemoMestre then
    CarregarDemoMestre;

  FGerenciadorTestes.LimparTudo;
  FGerenciadorIniciativa.LimparTudo;

  P1 := FGerenciadorIniciativa.AdicionarParticipante('local-player', 'Cobaia #07', '', False, False, 9.0, 65);
  P2 := FGerenciadorIniciativa.AdicionarParticipante('uid-demo-katya', 'Cobaia #12', '', False, False, 10.0, 55);
  P3 := FGerenciadorIniciativa.AdicionarParticipante('', 'Guarda do Corredor', '', True, False, 8.0, 50);
  P4 := FGerenciadorIniciativa.AdicionarParticipante('', 'Presença Oculta', '', True, True, 11.0, 70);

  FGerenciadorIniciativa.IniciarRolagemIniciativa(FGerenciadorTestes, False);
  // 1) P1: Bom (28 vs 65), MOV 9, DES 65
  FGerenciadorIniciativa.RolarParticipantePeloMestre(P1.Id, FGerenciadorTestes, EntLog, 28);
  // 2) P2: Bom (22 vs 55), MOV 10, DES 55 -> vence desempate por MOV 10 > 9!
  FGerenciadorIniciativa.RolarParticipantePeloMestre(P2.Id, FGerenciadorTestes, EntLog, 22);
  // 3) P4 (Oculto -> ???): Extremo (08 vs 70) -> 1o lugar
  FGerenciadorIniciativa.RolarParticipantePeloMestre(P4.Id, FGerenciadorTestes, EntLog, 8);
  // 4) P3: Fracasso (81 vs 50) -> ultimo lugar
  FGerenciadorIniciativa.RolarParticipantePeloMestre(P3.Id, FGerenciadorTestes, EntLog, 81);

  FSelectedIniIdx := 0;
  AtualizarFluxoTestesUI;
  AtualizarFluxoIniciativaUI;
  AtualizarLayout;
  if FSbBody <> nil then
    FSbBody.VertScrollBar.Position := Max(0, FPnlMestreIniciativa.Top - 16);
  NotificarFluxoMesaAlterado;
end;

procedure TPanelCloudOVS.RolarParaIniciativa;
begin
  AtualizarLayout;
  if (FSbBody <> nil) and (FPnlMestreIniciativa <> nil) then
    FSbBody.VertScrollBar.Position := Max(0, FPnlMestreIniciativa.Top - 12);
end;

procedure TPanelCloudOVS.AtualizarEstadosBotoes;
var
  Logado, NaMesa, EhMestre, MostrarMestre: Boolean;
begin
  Logado := (FCliente <> nil) and FCliente.Sessao.Logado;
  NaMesa := (FCliente <> nil) and FCliente.ConectadoNaMesa;
  EhMestre := (FCliente <> nil) and FCliente.EhMestre and NaMesa;
  MostrarMestre := EhMestre or FModoDemoMestre;

  if Logado then
    FBtnGoogle.Caption := 'Sair'
  else if FLoginEmAndamento then
    FBtnGoogle.Caption := 'Aguardando...'
  else
    FBtnGoogle.Caption := 'Entrar com Google';

  FBtnConectar.Enabled := Logado;
  FBtnSincronizar.Enabled := NaMesa;
  FBtnAutoSync.Enabled := NaMesa;
  FBtnResgatarCodigo.Enabled := NaMesa;
  FBtnEnviarFicha.Enabled := NaMesa;
  FBtnBuscarPortrait.Enabled := NaMesa;
  FBtnAtualizarMonitor.Enabled := NaMesa;
  FBtnMarcarObito.Enabled := MostrarMestre and (Length(FFichasMesa) > 0);
  FBtnPushPortrait.Enabled := MostrarMestre and (Length(FFichasMesa) > 0);
  if FBtnSolicitarTeste <> nil then
    FBtnSolicitarTeste.Enabled := MostrarMestre;

  if FAutoSync then
    FBtnAutoSync.Caption := 'Auto-Sync: ON'
  else
    FBtnAutoSync.Caption := 'Auto-Sync: OFF';

  FPnlMestreCard.Visible := MostrarMestre;
  FPnlJogadorTrava.Visible := not MostrarMestre;
  FBtnPreviewMestreDev.Visible := FModoDev and (not MostrarMestre);

  if FCobaia <> nil then
    FLbStatusFicha.Caption := Format('Portrait Rev #%d  •  Último sync: %s', [FCobaia.RetratoRevisao, FUltimoSyncTxt]);

  FPbStatus.Invalidate;
  FPnlTopo.Invalidate;
  FPnlMestreBanner.Invalidate;
end;

procedure TPanelCloudOVS.ProcessarTickLogin;
var
  Finalizou, Sucesso: Boolean;
  MsgErr: string;
begin
  if (not FLoginEmAndamento) or (FCliente = nil) then Exit;
  if FCliente.FinalizarLoginGoogleSePronto(Finalizou, Sucesso, MsgErr) and Finalizou then
  begin
    FLoginEmAndamento := False;
    if not Sucesso then
      FLbSyncFeedback.Caption := 'Falha no login Google: ' + MsgErr
    else
      FLbSyncFeedback.Caption := 'Conectado como ' + FCliente.Sessao.Email;
    AtualizarEstadosBotoes;
    if Assigned(FOnConexaoMudou) then
      FOnConexaoMudou(Self);
  end;
end;

procedure TPanelCloudOVS.ExecutarSincronizacaoCompleta(Silencioso: Boolean = True);
var
  AtualizouPortrait, MudouIniciativa: Boolean;
  MsgErr: string;
  Rolagens: TCloudRolagemArray;
  Fichas: TCloudFichaArray;
  Solicitacoes: TSolicitacaoMestreArray;
  FilaPub: TFilaPublicaIniciativa;
  RegIni: TRolagemRegistro;
  MovAtual: Double;
  DesAtual, i, j: Integer;
  Ent: TEntradaLogMestre;
begin
  if (FCliente = nil) or (not FCliente.ConectadoNaMesa) then Exit;

  AtualizouPortrait := False;
  MudouIniciativa := False;
  SetLength(Solicitacoes, 0);
  if FCobaia <> nil then
  begin
    if not FCliente.SincronizarFichaParaNuvem(FCliente.MesaAtualId, FCobaia, AtualizouPortrait, '', MsgErr) then
    begin
      if not Silencioso then
        FLbSyncFeedback.Caption := 'Erro sync: ' + MsgErr;
      Exit;
    end;
  end;

  if FCatalogo <> nil then
    FCliente.SincronizarCatalogoMesa(FCliente.MesaAtualId, FCatalogo, MsgErr);

  // Solicitacoes de teste: Mestre ve todas; Jogador recebe SOMENTE as direcionadas ao proprio UID
  if (FGerenciadorTestes <> nil) and
     FCliente.ListarSolicitacoesTesteNuvem(FCliente.MesaAtualId, Solicitacoes, MsgErr) then
  begin
    for i := 0 to High(Solicitacoes) do
      FGerenciadorTestes.UpsertSolicitacaoRemota(Solicitacoes[i]);
  end;

  if FCliente.EhMestre then
  begin
    // Log completo de rolagens e carregado SOMENTE para o Mestre
    if FCliente.ListarRolagensMesa(FCliente.MesaAtualId, Rolagens, MsgErr) then
    begin
      FRolagensMesa := Rolagens;
      if FGerenciadorTestes <> nil then
      begin
        FGerenciadorTestes.LimparLogMestre;
        for i := 0 to High(Rolagens) do
        begin
          FillChar(Ent, SizeOf(Ent), 0);
          Ent.Id := Rolagens[i].DocId;
          Ent.SolicitacaoId := Rolagens[i].SolicitacaoId;
          Ent.OwnerUid := Rolagens[i].OwnerId;
          Ent.ParticipanteNome := Rolagens[i].PersonagemNome;
          Ent.JogadorNome := Rolagens[i].JogadorNome;
          Ent.EhNPC := Rolagens[i].EhNPC;
          Ent.Origem := TextoParaOrigemSolicitacao(Rolagens[i].Origem);
          Ent.Pericia := Rolagens[i].Pericia;
          Ent.ValorAlvo := Rolagens[i].ValorPericia;
          Ent.ModificadorAplicado := Rolagens[i].Modificador;
          Ent.RolagemFinal := Rolagens[i].RolagemFinal;
          Ent.Resultado := TextoParaResultadoTeste(Rolagens[i].Resultado);
          Ent.ResultadoTexto := ResultadoTesteParaTexto(Ent.Resultado);
          Ent.ResumoMecanico := Rolagens[i].Resumo;
          Ent.ContextoMestre := Rolagens[i].ContextoMestre;
          Ent.ConsequenciaManual := Rolagens[i].ConsequenciaManual;
          Ent.ConsequenciaPublicada := Rolagens[i].ConsequenciaPublicada;
          Ent.CriadoEm := Rolagens[i].CreatedAt;
          FGerenciadorTestes.UpsertLogRemoto(Ent);
        end;
      end;
      FScrollFeedIdx := 0;
    end;

    if FCliente.ListarFichasMesa(FCliente.MesaAtualId, Fichas, MsgErr) then
    begin
      FModoDemoMestre := False;
      FFichasMesa := Fichas;
      if Length(FFichasMesa) = 0 then
        FSelectedFichaIdx := -1
      else if (FSelectedFichaIdx < 0) or (FSelectedFichaIdx > High(FFichasMesa)) then
        FSelectedFichaIdx := 0;
      PopularAlvosTesteUI;
      PopularAlvosIniciativaUI;
      AtualizarLabelAlvoSelecionado;
      AtualizarEstadosBotoes;
      AtualizarLayout;
      FPbMonitorCobaias.Invalidate;
      FPnlMestreBanner.Invalidate;
    end;

    // Alimenta automaticamente o motor de iniciativa quando jogadores resolvem pedidos de Destreza
    if FGerenciadorIniciativa <> nil then
    begin
      for i := 0 to High(Solicitacoes) do
      begin
        if (Solicitacoes[i].Origem = osIniciativa) and (Solicitacoes[i].Status = stResolvido) then
        begin
          FillChar(RegIni, SizeOf(RegIni), 0);
          RegIni.NomePericia := Solicitacoes[i].Pericia;
          RegIni.ValorAlvo := Solicitacoes[i].ValorAlvo;
          RegIni.DadoEscolhido := Solicitacoes[i].RolagemFinal;
          RegIni.Resultado := Solicitacoes[i].Resultado;
          MovAtual := -1.0;
          DesAtual := -1;
          for j := 0 to High(FFichasMesa) do
            if SameText(FFichasMesa[j].OwnerId, Solicitacoes[i].TargetUid) then
            begin
              MovAtual := FFichasMesa[j].MovimentoEfetivo;
              DesAtual := FFichasMesa[j].Destreza;
              Break;
            end;
          if FGerenciadorIniciativa.RegistrarResultadoSolicitacao(
            Solicitacoes[i].Id, RegIni, MovAtual, DesAtual) then
            MudouIniciativa := True;
        end;
      end;
      if MudouIniciativa then
        PublicarIniciativaPublicaSeConectado;
    end;
  end
  else
  begin
    // Cliente do jogador nunca mantem log da mesa em memoria
    SetLength(FRolagensMesa, 0);
    if FGerenciadorTestes <> nil then
      FGerenciadorTestes.LimparLogMestre;
    // Jogador sincroniza SOMENTE a fila publica de iniciativa (sem valores de desempate)
    if (FGerenciadorIniciativa <> nil) and
       FCliente.ObterIniciativaPublicaNuvem(FCliente.MesaAtualId, FCliente.Sessao.Uid, FilaPub, MsgErr) then
      FGerenciadorIniciativa.AplicarFilaPublicaRemota(FilaPub);
  end;

  AtualizarFluxoTestesUI;
  AtualizarFluxoIniciativaUI;
  NotificarFluxoMesaAlterado;

  FUltimoSyncTxt := FormatDateTime('hh:nn:ss', Now);
  FLbStatusFicha.Caption := Format('Portrait Rev #%d  •  Último sync: %s',
    [IfThen(FCobaia <> nil, FCobaia.RetratoRevisao, 0), FUltimoSyncTxt]);
  if AtualizouPortrait then
  begin
    FLbSyncFeedback.Caption := 'Novo portrait enviado pelo Mestre aplicado!';
    if Assigned(FOnCobaiaAtualizada) then
      FOnCobaiaAtualizada(Self);
  end
  else if not Silencioso then
    FLbSyncFeedback.Caption := 'Sincronização concluída.';
end;

procedure TPanelCloudOVS.CbTesteAlvoChange(Sender: TObject);
var
  EhNpc: Boolean;
  SelTxt: string;
begin
  if FCbTesteAlvo = nil then Exit;
  SelTxt := '';
  if (FCbTesteAlvo.ItemIndex >= 0) and (FCbTesteAlvo.ItemIndex < FCbTesteAlvo.Items.Count) then
    SelTxt := FCbTesteAlvo.Items[FCbTesteAlvo.ItemIndex];
  EhNpc := Pos('[NPC / Criatura', SelTxt) = 1;
  if FLbNpcNome <> nil then FLbNpcNome.Enabled := EhNpc;
  if FEdNpcNome <> nil then FEdNpcNome.Enabled := EhNpc;
  if FLbNpcAlvo <> nil then FLbNpcAlvo.Enabled := EhNpc;
  if FSeNpcAlvo <> nil then FSeNpcAlvo.Enabled := EhNpc;
  if FChkMostrarCtx <> nil then FChkMostrarCtx.Enabled := not EhNpc;
  if FChkMostrarMod <> nil then FChkMostrarMod.Enabled := not EhNpc;
  if FBtnSolicitarTeste <> nil then
  begin
    if EhNpc then
      FBtnSolicitarTeste.Caption := 'ROLAR NPC DIRETO'
    else
      FBtnSolicitarTeste.Caption := 'SOLICITAR TESTE';
    FBtnSolicitarTeste.Invalidate;
  end;
end;

procedure TPanelCloudOVS.BtnSolicitarTesteClick(Sender: TObject);
var
  EhNpc, EhAttr: Boolean;
  Idx, ModVal: Integer;
  PerNome, TargetUid, TargetNome, NpcNome, MsgErr, SelTxt: string;
  S: TSolicitacaoTesteMestre;
  EntNpc: TEntradaLogMestre;
begin
  if (FGerenciadorTestes = nil) or (not ModoMestreAtivo) then Exit;
  PerNome := '';
  if (FCbTestePericia.ItemIndex >= 0) and (FCbTestePericia.ItemIndex < FCbTestePericia.Items.Count) then
    PerNome := Trim(FCbTestePericia.Items[FCbTestePericia.ItemIndex]);
  if PerNome = '' then Exit;

  case FCbTesteMod.ItemIndex of
    1: ModVal := 1;
    2: ModVal := -1;
    3: ModVal := -2;
  else
    ModVal := 0;
  end;

  SelTxt := '';
  if (FCbTesteAlvo.ItemIndex >= 0) and (FCbTesteAlvo.ItemIndex < FCbTesteAlvo.Items.Count) then
    SelTxt := FCbTesteAlvo.Items[FCbTesteAlvo.ItemIndex];
  EhNpc := Pos('[NPC / Criatura', SelTxt) = 1;
  if EhNpc then
  begin
    NpcNome := Trim(FEdNpcNome.Text);
    if NpcNome = '' then NpcNome := 'NPC / Criatura';
    EntNpc := FGerenciadorTestes.RolarDiretoNPC(NpcNome, PerNome, FSeNpcAlvo.Value, ModVal,
      Trim(FEdTesteContexto.Text), osManual);
    if (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
      FCliente.PublicarRolagemNPC(FCliente.MesaAtualId, EntNpc, MsgErr);
    FSelectedLogId := EntNpc.Id;
    FLbTesteStatus.Font.Color := ColGreenC;
    FLbTesteStatus.Caption := Format('NPC rolado no log: %s • %s -> %d (%s).',
      [EntNpc.ParticipanteNome, EntNpc.Pericia, EntNpc.RolagemFinal, EntNpc.ResultadoTexto]);
    AtualizarFluxoTestesUI;
    Exit;
  end;

  Idx := FCbTesteAlvo.ItemIndex;
  if (Idx >= 0) and (Idx <= High(FFichasMesa)) then
  begin
    TargetUid := FFichasMesa[Idx].OwnerId;
    TargetNome := FFichasMesa[Idx].Nome;
  end
  else
  begin
    if (FCliente <> nil) and (FCliente.Sessao.Uid <> '') then
      TargetUid := FCliente.Sessao.Uid
    else
      TargetUid := 'local-player';
    if FCobaia <> nil then TargetNome := FCobaia.Nome else TargetNome := 'Cobaia';
  end;

  ObterValorPericiaOuAtributoCobaia(FCobaia, PerNome, EhAttr);
  S := FGerenciadorTestes.SolicitarTeste(TargetUid, TargetNome, PerNome, EhAttr,
    ModVal, FChkMostrarMod.Checked, Trim(FEdTesteContexto.Text), FChkMostrarCtx.Checked, osManual);

  if (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
  begin
    if not FCliente.CriarSolicitacaoTesteNuvem(FCliente.MesaAtualId, S, MsgErr) then
    begin
      FLbTesteStatus.Font.Color := ColMestreCrimsonVivo;
      FLbTesteStatus.Caption := 'Pedido local criado; falha ao enviar à nuvem: ' + Copy(MsgErr, 1, 60);
    end
    else
    begin
      FLbTesteStatus.Font.Color := ColGreenC;
      FLbTesteStatus.Caption := Format('Pedido enviado para %s (%s).', [TargetNome, PerNome]);
    end;
  end
  else
  begin
    FLbTesteStatus.Font.Color := ColGreenC;
    FLbTesteStatus.Caption := Format('Pedido enfileirado para %s (%s).', [TargetNome, PerNome]);
  end;

  AtualizarFluxoTestesUI;
  NotificarFluxoMesaAlterado;
end;

procedure TPanelCloudOVS.BtnCancelarPedidoClick(Sender: TObject);
var
  Idx: Integer;
  S: TSolicitacaoTesteMestre;
  MsgErr: string;
begin
  if (FGerenciadorTestes = nil) or (not ModoMestreAtivo) then Exit;
  Idx := FCbPedidosPend.ItemIndex;
  if (Idx < 0) or (Idx > High(FPedidosPendMestre)) then Exit;
  S := FPedidosPendMestre[Idx];
  if FGerenciadorTestes.CancelarPedido(S.Id) then
  begin
    if (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
      FCliente.CancelarSolicitacaoTesteNuvem(FCliente.MesaAtualId, S.Id, MsgErr);
    FLbTesteStatus.Font.Color := ColAmberC;
    FLbTesteStatus.Caption := Format('Pedido cancelado sem gerar rolagem: %s (%s).', [S.TargetNome, S.Pericia]);
    AtualizarFluxoTestesUI;
    NotificarFluxoMesaAlterado;
  end;
end;

procedure TPanelCloudOVS.PbFeedMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  RowH, RowIdx, SkipCount, i: Integer;
begin
  if (Button <> mbLeft) or (not ModoMestreAtivo) then Exit;
  RowH := 52;
  RowIdx := (Y - 2) div RowH;
  if RowIdx < 0 then Exit;

  SkipCount := FScrollFeedIdx + RowIdx;
  for i := 0 to High(FLogExibidoMestre) do
  begin
    if not RolagemPassaFiltro(FLogExibidoMestre[i]) then Continue;
    if SkipCount = 0 then
    begin
      FSelectedLogId := FLogExibidoMestre[i].Id;
      AtualizarConsequenciaSelecionadaUI;
      FPbFeedRolagens.Invalidate;
      Exit;
    end;
    Dec(SkipCount);
  end;
end;

procedure TPanelCloudOVS.BtnSalvarConseqClick(Sender: TObject);
var
  Ent: TEntradaLogMestre;
  MsgErr: string;
begin
  if (FGerenciadorTestes = nil) or (not ModoMestreAtivo) or (FSelectedLogId = '') then Exit;
  if FGerenciadorTestes.DefinirConsequenciaManual(FSelectedLogId, FEdConseqManual.Text) then
  begin
    if FGerenciadorTestes.ObterEntradaLogMestre(True, FSelectedLogId, Ent) and
       (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
      FCliente.AtualizarConsequenciaRolagemNuvem(FCliente.MesaAtualId, Ent.Id, Ent.SolicitacaoId,
        Ent.ConsequenciaManual, Ent.ConsequenciaPublicada, MsgErr);
    AtualizarFluxoTestesUI;
    NotificarFluxoMesaAlterado;
  end;
end;

procedure TPanelCloudOVS.BtnPublicarConseqClick(Sender: TObject);
var
  Ent: TEntradaLogMestre;
  NovoPub: Boolean;
  MsgErr: string;
begin
  if (FGerenciadorTestes = nil) or (not ModoMestreAtivo) or (FSelectedLogId = '') then Exit;
  if not FGerenciadorTestes.ObterEntradaLogMestre(True, FSelectedLogId, Ent) then Exit;
  // Salva texto atual antes de alternar publicacao
  FGerenciadorTestes.DefinirConsequenciaManual(FSelectedLogId, FEdConseqManual.Text);
  NovoPub := not Ent.ConsequenciaPublicada;
  if FGerenciadorTestes.DefinirPublicacaoConsequencia(FSelectedLogId, NovoPub) then
  begin
    if FGerenciadorTestes.ObterEntradaLogMestre(True, FSelectedLogId, Ent) and
       (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
      FCliente.AtualizarConsequenciaRolagemNuvem(FCliente.MesaAtualId, Ent.Id, Ent.SolicitacaoId,
        Ent.ConsequenciaManual, Ent.ConsequenciaPublicada, MsgErr);
    AtualizarFluxoTestesUI;
    NotificarFluxoMesaAlterado;
  end;
end;

procedure TPanelCloudOVS.CbIniAdicionarChange(Sender: TObject);
var
  SelTxt: string;
  EhNpc: Boolean;
begin
  if FCbIniAdicionar = nil then Exit;
  SelTxt := '';
  if (FCbIniAdicionar.ItemIndex >= 0) and (FCbIniAdicionar.ItemIndex < FCbIniAdicionar.Items.Count) then
    SelTxt := FCbIniAdicionar.Items[FCbIniAdicionar.ItemIndex];
  EhNpc := Pos('[+ NPC / Criatura', SelTxt) = 1;
  if FLbIniNpcNome <> nil then FLbIniNpcNome.Enabled := EhNpc;
  if FEdIniNpcNome <> nil then FEdIniNpcNome.Enabled := EhNpc;
  if FLbIniNpcMov <> nil then FLbIniNpcMov.Enabled := EhNpc;
  if FSeIniNpcMov <> nil then FSeIniNpcMov.Enabled := EhNpc;
  if FLbIniNpcDes <> nil then FLbIniNpcDes.Enabled := EhNpc;
  if FSeIniNpcDes <> nil then FSeIniNpcDes.Enabled := EhNpc;
end;

procedure TPanelCloudOVS.BtnIniAdicionarClick(Sender: TObject);
var
  SelTxt, NomePart, UidPart, RetPart: string;
  EhNpc, MovMod: Boolean;
  Idx, DesVal: Integer;
  MovVal: Double;
begin
  if (FGerenciadorIniciativa = nil) or (not ModoMestreAtivo) then Exit;
  SelTxt := '';
  if (FCbIniAdicionar.ItemIndex >= 0) and (FCbIniAdicionar.ItemIndex < FCbIniAdicionar.Items.Count) then
    SelTxt := FCbIniAdicionar.Items[FCbIniAdicionar.ItemIndex];
  EhNpc := Pos('[+ NPC / Criatura', SelTxt) = 1;

  if EhNpc then
  begin
    NomePart := Trim(FEdIniNpcNome.Text);
    if NomePart = '' then NomePart := 'NPC / Criatura';
    MovVal := FSeIniNpcMov.Value;
    DesVal := FSeIniNpcDes.Value;
    FGerenciadorIniciativa.AdicionarParticipante('', NomePart, '', True,
      FChkIniOculto.Checked, MovVal, DesVal);
    FEdIniNpcNome.Text := '';
  end
  else
  begin
    Idx := FCbIniAdicionar.ItemIndex;
    if (Idx >= 0) and (Idx <= High(FFichasMesa)) then
    begin
      UidPart := FFichasMesa[Idx].OwnerId;
      NomePart := FFichasMesa[Idx].Nome;
      RetPart := FFichasMesa[Idx].RetratoAsset;
      MovVal := FFichasMesa[Idx].MovimentoEfetivo;
      DesVal := FFichasMesa[Idx].Destreza;
    end
    else
    begin
      if (FCliente <> nil) and (FCliente.Sessao.Uid <> '') then
        UidPart := FCliente.Sessao.Uid
      else
        UidPart := 'local-player';
      if FCobaia <> nil then
      begin
        NomePart := FCobaia.Nome;
        RetPart := FCobaia.RetratoArquivo;
        MovVal := FCobaia.MovimentoEfetivo(MovMod);
        DesVal := FCobaia.Fis.Destreza;
      end
      else
      begin
        NomePart := 'Cobaia';
        RetPart := '';
        MovVal := 9.0;
        DesVal := 50;
      end;
    end;
    FGerenciadorIniciativa.AdicionarParticipante(UidPart, NomePart, RetPart, False,
      FChkIniOculto.Checked, MovVal, DesVal);
  end;

  FSelectedIniIdx := FGerenciadorIniciativa.QuantidadeParticipantes - 1;
  FLbIniStatus.Font.Color := ColGreenC;
  FLbIniStatus.Caption := Format('Participante "%s" adicionado à iniciativa.', [NomePart]);
  PublicarIniciativaPublicaSeConectado;
  AtualizarFluxoIniciativaUI;
  NotificarFluxoMesaAlterado;
end;

procedure TPanelCloudOVS.BtnIniRolarClick(Sender: TObject);
var
  Est: TEstadoIniciativaMestre;
  S: TSolicitacaoTesteMestre;
  Logs: TEntradaLogMestreArray;
  i: Integer;
  MsgErr: string;
begin
  if (FGerenciadorIniciativa = nil) or (FGerenciadorTestes = nil) or (not ModoMestreAtivo) then Exit;
  if FGerenciadorIniciativa.QuantidadeParticipantes = 0 then Exit;

  FGerenciadorIniciativa.IniciarRolagemIniciativa(FGerenciadorTestes, True);
  Est := FGerenciadorIniciativa.ObterEstadoMestre(True);

  // Envia pedidos de teste de Destreza aos jogadores na nuvem (mesmo card da Parte B)
  if (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
  begin
    for i := 0 to High(Est.Participantes) do
    begin
      if (not Est.Participantes[i].EhNPC) and (Est.Participantes[i].SolicitacaoId <> '') then
      begin
        if FGerenciadorTestes.ObterSolicitacaoMestrePorId(Est.Participantes[i].SolicitacaoId, S) then
          FCliente.CriarSolicitacaoTesteNuvem(FCliente.MesaAtualId, S, MsgErr);
      end;
    end;
    // Publica rolagens dos NPCs rolados agora no log exclusivo do Mestre
    Logs := FGerenciadorTestes.ObterLogMestre(True);
    for i := 0 to Min(High(Logs), High(Est.Participantes)) do
      if Logs[i].EhNPC and (Logs[i].Origem = osIniciativa) then
        FCliente.PublicarRolagemNPC(FCliente.MesaAtualId, Logs[i], MsgErr);
    PublicarIniciativaPublicaSeConectado;
  end;

  if Est.FilaPublicaAtiva then
  begin
    FLbIniStatus.Font.Color := ColGreenC;
    FLbIniStatus.Caption := Format('Iniciativa fechada — Rodada %d pronta.', [Est.Rodada]);
  end
  else
  begin
    FLbIniStatus.Font.Color := ColAmberC;
    FLbIniStatus.Caption := Format('Pedidos de Destreza enviados (%d rolado(s), %d pendente(s)).',
      [FGerenciadorIniciativa.ContarRolados, FGerenciadorIniciativa.ContarPendentes]);
  end;

  AtualizarFluxoTestesUI;
  AtualizarFluxoIniciativaUI;
  NotificarFluxoMesaAlterado;
end;

procedure TPanelCloudOVS.BtnIniRolarPendClick(Sender: TObject);
var
  Est: TEstadoIniciativaMestre;
  AlvoIdx, i: Integer;
  OldSolicId, MsgErr: string;
  EntLog: TEntradaLogMestre;
begin
  if (FGerenciadorIniciativa = nil) or (FGerenciadorTestes = nil) or (not ModoMestreAtivo) then Exit;
  Est := FGerenciadorIniciativa.ObterEstadoMestre(True);
  if Length(Est.Participantes) = 0 then Exit;

  AlvoIdx := -1;
  if (FSelectedIniIdx >= 0) and (FSelectedIniIdx <= High(Est.Participantes)) and
     (not Est.Participantes[FSelectedIniIdx].Rolou) then
    AlvoIdx := FSelectedIniIdx
  else
  begin
    for i := 0 to High(Est.Participantes) do
      if not Est.Participantes[i].Rolou then
      begin
        AlvoIdx := i;
        Break;
      end;
  end;
  if AlvoIdx < 0 then Exit;

  OldSolicId := Est.Participantes[AlvoIdx].SolicitacaoId;
  if FGerenciadorIniciativa.RolarParticipantePeloMestre(Est.Participantes[AlvoIdx].Id,
     FGerenciadorTestes, EntLog) then
  begin
    if (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
    begin
      if OldSolicId <> '' then
        FCliente.CancelarSolicitacaoTesteNuvem(FCliente.MesaAtualId, OldSolicId, MsgErr);
      if EntLog.Id <> '' then
        FCliente.PublicarRolagemNPC(FCliente.MesaAtualId, EntLog, MsgErr);
      PublicarIniciativaPublicaSeConectado;
    end;
    FLbIniStatus.Font.Color := ColGreenC;
    FLbIniStatus.Caption := Format('Mestre rolou iniciativa de %s: %d (%s).',
      [Est.Participantes[AlvoIdx].Nome, EntLog.RolagemFinal, EntLog.ResultadoTexto]);
    AtualizarFluxoTestesUI;
    AtualizarFluxoIniciativaUI;
    NotificarFluxoMesaAlterado;
  end;
end;

procedure TPanelCloudOVS.BtnIniFecharClick(Sender: TObject);
begin
  if (FGerenciadorIniciativa = nil) or (not ModoMestreAtivo) then Exit;
  FGerenciadorIniciativa.FecharEOrdenarComDisponiveis;
  PublicarIniciativaPublicaSeConectado;
  FLbIniStatus.Font.Color := ColGreenC;
  FLbIniStatus.Caption := 'Iniciativa fechada e publicada aos jogadores com os resultados disponíveis.';
  AtualizarFluxoIniciativaUI;
  NotificarFluxoMesaAlterado;
end;

procedure TPanelCloudOVS.BtnIniRecalcularClick(Sender: TObject);
begin
  if (FGerenciadorIniciativa = nil) or (not ModoMestreAtivo) then Exit;
  FGerenciadorIniciativa.RecalcularOrdem;
  PublicarIniciativaPublicaSeConectado;
  FLbIniStatus.Font.Color := ColAmberC;
  FLbIniStatus.Caption := 'Ordem recalculada automaticamente (Grau -> MOV efetivo -> Destreza).';
  AtualizarFluxoIniciativaUI;
  NotificarFluxoMesaAlterado;
end;

procedure TPanelCloudOVS.BtnIniProximoClick(Sender: TObject);
var
  Est: TEstadoIniciativaMestre;
begin
  if (FGerenciadorIniciativa = nil) or (not ModoMestreAtivo) then Exit;
  if FGerenciadorIniciativa.ProximoTurno then
  begin
    Est := FGerenciadorIniciativa.ObterEstadoMestre(True);
    PublicarIniciativaPublicaSeConectado;
    FLbIniStatus.Font.Color := ColGreenC;
    if (Est.IndiceTurnoAtual >= 0) and (Est.IndiceTurnoAtual <= High(Est.Participantes)) then
      FLbIniStatus.Caption := Format('Rodada %d — vez de %s.',
        [Est.Rodada, Est.Participantes[Est.IndiceTurnoAtual].Nome]);
    AtualizarFluxoIniciativaUI;
    NotificarFluxoMesaAlterado;
  end;
end;

procedure TPanelCloudOVS.BtnIniOcultarClick(Sender: TObject);
var
  Est: TEstadoIniciativaMestre;
  NovoOculto: Boolean;
begin
  if (FGerenciadorIniciativa = nil) or (not ModoMestreAtivo) then Exit;
  Est := FGerenciadorIniciativa.ObterEstadoMestre(True);
  if (FSelectedIniIdx < 0) or (FSelectedIniIdx > High(Est.Participantes)) then Exit;
  NovoOculto := not Est.Participantes[FSelectedIniIdx].Oculto;
  if FGerenciadorIniciativa.DefinirOculto(Est.Participantes[FSelectedIniIdx].Id, NovoOculto) then
  begin
    PublicarIniciativaPublicaSeConectado;
    FLbIniStatus.Font.Color := ColAmberC;
    if NovoOculto then
      FLbIniStatus.Caption := Format('"%s" ocultado como ??? na fila pública.', [Est.Participantes[FSelectedIniIdx].Nome])
    else
      FLbIniStatus.Caption := Format('"%s" revelado na fila pública.', [Est.Participantes[FSelectedIniIdx].Nome]);
    AtualizarFluxoIniciativaUI;
    NotificarFluxoMesaAlterado;
  end;
end;

procedure TPanelCloudOVS.BtnIniRemoverClick(Sender: TObject);
var
  Est: TEstadoIniciativaMestre;
  OldSolicId, NomeRem, MsgErr: string;
begin
  if (FGerenciadorIniciativa = nil) or (not ModoMestreAtivo) then Exit;
  Est := FGerenciadorIniciativa.ObterEstadoMestre(True);
  if (FSelectedIniIdx < 0) or (FSelectedIniIdx > High(Est.Participantes)) then Exit;
  OldSolicId := Est.Participantes[FSelectedIniIdx].SolicitacaoId;
  NomeRem := Est.Participantes[FSelectedIniIdx].Nome;
  if FGerenciadorIniciativa.RemoverParticipante(Est.Participantes[FSelectedIniIdx].Id, FGerenciadorTestes) then
  begin
    if (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
    begin
      if OldSolicId <> '' then
        FCliente.CancelarSolicitacaoTesteNuvem(FCliente.MesaAtualId, OldSolicId, MsgErr);
      PublicarIniciativaPublicaSeConectado;
    end;
    FLbIniStatus.Font.Color := ColTxtMutC;
    FLbIniStatus.Caption := Format('Participante "%s" removido da iniciativa.', [NomeRem]);
    AtualizarFluxoTestesUI;
    AtualizarFluxoIniciativaUI;
    NotificarFluxoMesaAlterado;
  end;
end;

procedure TPanelCloudOVS.BtnIniEncerrarClick(Sender: TObject);
var
  Est: TEstadoIniciativaMestre;
  i: Integer;
  MsgErr: string;
begin
  if (FGerenciadorIniciativa = nil) or (not ModoMestreAtivo) then Exit;
  Est := FGerenciadorIniciativa.ObterEstadoMestre(True);
  if (FCliente <> nil) and FCliente.ConectadoNaMesa and FCliente.EhMestre then
  begin
    for i := 0 to High(Est.Participantes) do
      if Est.Participantes[i].SolicitacaoId <> '' then
        FCliente.CancelarSolicitacaoTesteNuvem(FCliente.MesaAtualId, Est.Participantes[i].SolicitacaoId, MsgErr);
  end;
  FGerenciadorIniciativa.EncerrarCombate(FGerenciadorTestes);
  PublicarIniciativaPublicaSeConectado;
  FLbIniStatus.Font.Color := ColAmberC;
  FLbIniStatus.Caption := 'Combate encerrado — fila pública limpa (log do Mestre preservado).';
  AtualizarFluxoTestesUI;
  AtualizarFluxoIniciativaUI;
  NotificarFluxoMesaAlterado;
end;

function TPanelCloudOVS.HitTestIniciativaRow(Y: Integer): Integer;
const
  HdrH = 26;
  RowH = 34;
begin
  if Y < HdrH then Exit(-1);
  Result := (Y - HdrH) div RowH;
end;

procedure TPanelCloudOVS.PbIniciativaMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Est: TEstadoIniciativaMestre;
  Idx: Integer;
begin
  if (Button <> mbLeft) or (FGerenciadorIniciativa = nil) or (not ModoMestreAtivo) then Exit;
  Est := FGerenciadorIniciativa.ObterEstadoMestre(True);
  Idx := HitTestIniciativaRow(Y);
  if (Idx >= 0) and (Idx <= High(Est.Participantes)) then
  begin
    FSelectedIniIdx := Idx;
    FDraggingIni := True;
    FDragIniFromIdx := Idx;
    FDragIniTargetIdx := Idx;
    AtualizarFluxoIniciativaUI;
  end;
end;

procedure TPanelCloudOVS.PbIniciativaMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  Est: TEstadoIniciativaMestre;
  Idx: Integer;
begin
  if (not FDraggingIni) or (FGerenciadorIniciativa = nil) then Exit;
  Est := FGerenciadorIniciativa.ObterEstadoMestre(True);
  if Length(Est.Participantes) = 0 then Exit;
  Idx := HitTestIniciativaRow(Y);
  if Idx < 0 then Idx := 0;
  if Idx > High(Est.Participantes) then Idx := High(Est.Participantes);
  if Idx <> FDragIniTargetIdx then
  begin
    FDragIniTargetIdx := Idx;
    if FPbIniciativaMestre <> nil then
      FPbIniciativaMestre.Invalidate;
  end;
end;

procedure TPanelCloudOVS.PbIniciativaMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  DeIdx, ParaIdx: Integer;
begin
  if not FDraggingIni then Exit;
  DeIdx := FDragIniFromIdx;
  ParaIdx := FDragIniTargetIdx;
  FDraggingIni := False;
  FDragIniFromIdx := -1;
  FDragIniTargetIdx := -1;

  if (FGerenciadorIniciativa <> nil) and ModoMestreAtivo and (DeIdx >= 0) and (ParaIdx >= 0) and (DeIdx <> ParaIdx) then
  begin
    if FGerenciadorIniciativa.MoverParticipanteManual(DeIdx, ParaIdx) then
    begin
      FSelectedIniIdx := ParaIdx;
      PublicarIniciativaPublicaSeConectado;
      FLbIniStatus.Font.Color := ColAmberC;
      FLbIniStatus.Caption := 'Ordem ajustada manualmente (prevalece até nova rolagem ou Recalcular).';
      AtualizarFluxoIniciativaUI;
      NotificarFluxoMesaAlterado;
      Exit;
    end;
  end;
  if FPbIniciativaMestre <> nil then
    FPbIniciativaMestre.Invalidate;
end;

procedure TPanelCloudOVS.BtnGoogleClick(Sender: TObject);
var
  Url, MsgErr: string;
begin
  if FCliente = nil then Exit;
  if FCliente.Sessao.Logado then
  begin
    FCliente.Desconectar;
    FAutoSync := False;
    FLoginEmAndamento := False;
    FLbSyncFeedback.Caption := 'Sessão encerrada.';
    AtualizarEstadosBotoes;
    if Assigned(FOnConexaoMudou) then FOnConexaoMudou(Self);
    Exit;
  end;

  if FCliente.IniciarLoginGoogle(Url, MsgErr) then
  begin
    FLoginEmAndamento := True;
    FLbSyncFeedback.Caption := 'Conclua o login no navegador (' + Url + ').';
    AtualizarEstadosBotoes;
  end
  else
    FLbSyncFeedback.Caption := MsgErr;
end;

procedure TPanelCloudOVS.BtnConectarClick(Sender: TObject);
var
  EhM: Boolean;
  MsgErr: string;
begin
  if FCliente = nil then Exit;
  if FCliente.CriarOuConectarMesa(FEdMesaId.Text, 'Mesa ' + Trim(FEdMesaId.Text), EhM, MsgErr) then
  begin
    if EhM then
      FLbSyncFeedback.Caption := 'Conectado à mesa ' + FCliente.MesaAtualId + ' como Mestre.'
    else
      FLbSyncFeedback.Caption := 'Conectado à mesa ' + FCliente.MesaAtualId + ' como Jogador.';
    AtualizarEstadosBotoes;
    ExecutarSincronizacaoCompleta(False);
    if Assigned(FOnConexaoMudou) then FOnConexaoMudou(Self);
  end
  else
    FLbSyncFeedback.Caption := MsgErr;
end;

procedure TPanelCloudOVS.BtnSincronizarClick(Sender: TObject);
begin
  ExecutarSincronizacaoCompleta(False);
end;

procedure TPanelCloudOVS.BtnAutoSyncClick(Sender: TObject);
begin
  FAutoSync := not FAutoSync;
  AtualizarEstadosBotoes;
  if Assigned(FOnConexaoMudou) then FOnConexaoMudou(Self);
end;

procedure TPanelCloudOVS.BtnResgatarCodigoClick(Sender: TObject);
var
  NomeIt, MsgErr: string;
begin
  if (FCliente = nil) or (FCobaia = nil) then Exit;
  if FCliente.ResgatarCodigoItemUnico(FCliente.MesaAtualId, FEdCodigoResgate.Text, FCobaia, NomeIt, MsgErr) then
  begin
    FLbFeedbackResgate.Font.Color := ColGreenC;
    FLbFeedbackResgate.Caption := 'Item resgatado na maleta: ' + NomeIt;
    FEdCodigoResgate.Text := '';
    if Assigned(FOnCobaiaAtualizada) then FOnCobaiaAtualizada(Self);
    ExecutarSincronizacaoCompleta(True);
  end
  else
  begin
    FLbFeedbackResgate.Font.Color := FTema.CorAcentoTexto;
    FLbFeedbackResgate.Caption := MsgErr;
  end;
end;

procedure TPanelCloudOVS.BtnEnviarFichaClick(Sender: TObject);
var
  UpdPort: Boolean;
  MsgErr: string;
begin
  if (FCliente = nil) or (FCobaia = nil) then Exit;
  if FCliente.SincronizarFichaParaNuvem(FCliente.MesaAtualId, FCobaia, UpdPort, '', MsgErr) then
  begin
    FUltimoSyncTxt := FormatDateTime('hh:nn:ss', Now);
    FLbSyncFeedback.Caption := 'Ficha enviada com sucesso.';
    if UpdPort and Assigned(FOnCobaiaAtualizada) then FOnCobaiaAtualizada(Self);
    AtualizarEstadosBotoes;
  end
  else
    FLbSyncFeedback.Caption := MsgErr;
end;

procedure TPanelCloudOVS.BtnBuscarPortraitClick(Sender: TObject);
var
  Atualizou: Boolean;
  MsgErr: string;
begin
  if (FCliente = nil) or (FCobaia = nil) then Exit;
  if FCliente.BuscarAtualizacaoPortrait(FCliente.MesaAtualId, FCliente.Sessao.Uid, FCobaia, '', Atualizou, MsgErr) then
  begin
    if Atualizou then
    begin
      FLbSyncFeedback.Caption := 'Portrait atualizado pelo Mestre (Rev #' + IntToStr(FCobaia.RetratoRevisao) + ')!';
      AtualizarEstadosBotoes;
      if Assigned(FOnCobaiaAtualizada) then FOnCobaiaAtualizada(Self);
    end
    else
      FLbSyncFeedback.Caption := 'Portrait já está na última revisão.';
  end
  else
    FLbSyncFeedback.Caption := MsgErr;
end;

procedure TPanelCloudOVS.BtnFiltroFeedClick(Sender: TObject);
begin
  if not (Sender is TSpeedButton) then Exit;
  FFiltroFeed := TSpeedButton(Sender).Tag - 10;
  FScrollFeedIdx := 0;
  FBtnFeedTodos.Invalidate;
  FBtnFeedExtremo.Invalidate;
  FBtnFeedBom.Invalidate;
  FBtnFeedFracasso.Invalidate;
  FPbFeedRolagens.Invalidate;
end;

procedure TPanelCloudOVS.BtnPreviewMestreDevClick(Sender: TObject);
begin
  if not FModoDev then Exit;
  CarregarDemoMestre;
end;

procedure TPanelCloudOVS.BtnConvidarClick(Sender: TObject);
var
  MsgErr: string;
begin
  if FModoDemoMestre and ((FCliente = nil) or (not FCliente.ConectadoNaMesa)) then
  begin
    FLbConviteStatus.Font.Color := ColAmberC;
    FLbConviteStatus.Caption := 'PRÉVIA [DEV]: convite simulado para ' + LowerCase(Trim(FEdConviteEmail.Text));
    Exit;
  end;
  if FCliente = nil then Exit;
  if FCliente.ConvidarEmailMesa(FCliente.MesaAtualId, FEdConviteEmail.Text, MsgErr) then
  begin
    FLbConviteStatus.Font.Color := ColGreenC;
    FLbConviteStatus.Caption := 'Convidado: ' + LowerCase(Trim(FEdConviteEmail.Text));
    FEdConviteEmail.Text := '';
  end
  else
  begin
    FLbConviteStatus.Font.Color := ColMestreCrimsonVivo;
    FLbConviteStatus.Caption := MsgErr;
  end;
end;

procedure TPanelCloudOVS.BtnImportarRetratoMestreClick(Sender: TObject);
var
  Dlg: TOpenDialog;
begin
  Dlg := TOpenDialog.Create(Self);
  try
    Dlg.Title := 'Selecionar PNG/JPG (máx. 110 KB) para push ao vivo';
    Dlg.Filter := 'Imagens (*.png;*.jpg;*.jpeg)|*.png;*.jpg;*.jpeg';
    if Dlg.Execute then
    begin
      FCaminhoImportadoMestre := Dlg.FileName;
      FLbPortraitMestreStatus.Font.Color := ColMestreOsso;
      FLbPortraitMestreStatus.Caption := 'Arquivo pronto: ' + ExtractFileName(FCaminhoImportadoMestre);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TPanelCloudOVS.BtnPushPortraitClick(Sender: TObject);
var
  AlvoUid, Cam, MsgErr: string;
begin
  if (FSelectedFichaIdx < 0) or (FSelectedFichaIdx > High(FFichasMesa)) then
  begin
    FLbPortraitMestreStatus.Font.Color := ColMestreCrimsonVivo;
    FLbPortraitMestreStatus.Caption := 'Selecione uma cobaia clicando no card acima.';
    Exit;
  end;

  if FModoDemoMestre and ((FCliente = nil) or (not FCliente.ConectadoNaMesa)) then
  begin
    if Trim(FEdEstadoMestre.Text) <> '' then
      FFichasMesa[FSelectedFichaIdx].RetratoEstado := Trim(FEdEstadoMestre.Text);
    Inc(FFichasMesa[FSelectedFichaIdx].RetratoRevisao);
    FLbPortraitMestreStatus.Font.Color := ColGreenC;
    FLbPortraitMestreStatus.Caption := Format('PRÉVIA [DEV]: portrait Rev#%d simulado para %s.',
      [FFichasMesa[FSelectedFichaIdx].RetratoRevisao, FFichasMesa[FSelectedFichaIdx].Nome]);
    AtualizarLabelAlvoSelecionado;
    FPbMonitorCobaias.Invalidate;
    Exit;
  end;

  if FCliente = nil then Exit;
  AlvoUid := FFichasMesa[FSelectedFichaIdx].OwnerId;

  if Trim(FCaminhoImportadoMestre) <> '' then
    Cam := FCaminhoImportadoMestre
  else if (FCbRetratoMestre.ItemIndex >= 0) and (FCbRetratoMestre.ItemIndex < FCaminhosRetratos.Count) then
    Cam := FCaminhosRetratos[FCbRetratoMestre.ItemIndex]
  else
    Cam := '';

  if FCliente.EnviarPortraitPeloMestre(FCliente.MesaAtualId, AlvoUid, Cam, FEdEstadoMestre.Text, MsgErr) then
  begin
    FCaminhoImportadoMestre := '';
    FLbPortraitMestreStatus.Font.Color := ColGreenC;
    FLbPortraitMestreStatus.Caption := 'Portrait enviado ao vivo para ' + FFichasMesa[FSelectedFichaIdx].Nome + '!';
    ExecutarSincronizacaoCompleta(True);
  end
  else
  begin
    FLbPortraitMestreStatus.Font.Color := ColMestreCrimsonVivo;
    FLbPortraitMestreStatus.Caption := MsgErr;
  end;
end;

procedure TPanelCloudOVS.BtnMarcarObitoClick(Sender: TObject);
var
  Alvo: TCloudFichaResumo;
  MsgErr: string;
begin
  if (FSelectedFichaIdx < 0) or (FSelectedFichaIdx > High(FFichasMesa)) then
  begin
    FLbPortraitMestreStatus.Font.Color := ColMestreCrimsonVivo;
    FLbPortraitMestreStatus.Caption := 'Selecione uma cobaia antes de declarar óbito.';
    Exit;
  end;

  Alvo := FFichasMesa[FSelectedFichaIdx];
  if Trim(Alvo.PersonagemId) = '' then
  begin
    FLbPortraitMestreStatus.Font.Color := ColMestreCrimsonVivo;
    FLbPortraitMestreStatus.Caption := 'Cobaia selecionada não possui ID de personagem vinculado.';
    Exit;
  end;

  if MessageDlg('Declarar Óbito Permanente',
    'Confirmar MORTE PERMANENTE de "' + Alvo.Nome + '" (' + Alvo.Jogador + ')?' + LineEnding +
    'O personagem será bloqueado definitivamente na mesa.',
    mtWarning, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  if FModoDemoMestre and ((FCliente = nil) or (not FCliente.ConectadoNaMesa)) then
  begin
    FFichasMesa[FSelectedFichaIdx].VidaAtual := 0;
    FFichasMesa[FSelectedFichaIdx].RetratoEstado := 'Morto';
    if Pos('Óbito', FFichasMesa[FSelectedFichaIdx].Condicoes) = 0 then
    begin
      if Trim(FFichasMesa[FSelectedFichaIdx].Condicoes) <> '' then
        FFichasMesa[FSelectedFichaIdx].Condicoes := FFichasMesa[FSelectedFichaIdx].Condicoes + ', Óbito'
      else
        FFichasMesa[FSelectedFichaIdx].Condicoes := 'Óbito';
    end;
    FLbPortraitMestreStatus.Font.Color := ColMestreCrimsonVivo;
    FLbPortraitMestreStatus.Caption := 'PRÉVIA [DEV]: óbito registrado para ' + Alvo.Nome + '.';
    AtualizarLabelAlvoSelecionado;
    FPbMonitorCobaias.Invalidate;
    FPnlMestreBanner.Invalidate;
    Exit;
  end;

  if FCliente = nil then Exit;
  if FCliente.MarcarMortePermanenteNuvem(FCliente.MesaAtualId, Alvo.PersonagemId, MsgErr) then
  begin
    if FCatalogo <> nil then
      FCatalogo.MarcarMortePermanente(Alvo.PersonagemId);
    FLbPortraitMestreStatus.Font.Color := ColMestreCrimsonVivo;
    FLbPortraitMestreStatus.Caption := 'ÓBITO CONFIRMADO — ' + Alvo.Nome + ' bloqueado na mesa.';
    ExecutarSincronizacaoCompleta(True);
  end
  else
  begin
    FLbPortraitMestreStatus.Font.Color := ColMestreCrimsonVivo;
    FLbPortraitMestreStatus.Caption := MsgErr;
  end;
end;

procedure TPanelCloudOVS.CbItemCatChange(Sender: TObject);
begin
  FiltrarPresetsItensMestre;
  FItemCorSelecionada := RGBToColor(110, 48, 52);
  FPicItemPreview.Clear;
  FPbItemPreview.Invalidate;
end;

procedure TPanelCloudOVS.CbItemPresetChange(Sender: TObject);
var
  IdxLista, CatIdx, i: Integer;
  Item: TItemCatalogoOVS;
begin
  IdxLista := FCbItemPreset.ItemIndex - 1;
  if (IdxLista < 0) or (IdxLista >= Length(FItensFiltradosIdx)) then
  begin
    FItemCorSelecionada := RGBToColor(110, 48, 52);
    Exit;
  end;

  CatIdx := FItensFiltradosIdx[IdxLista];
  if (CatIdx < 0) or (CatIdx >= Length(FCatalogoItens)) then Exit;
  Item := FCatalogoItens[CatIdx];

  FEdItemNome.Text := Item.Nome;
  FSeItemL.Value := Item.Largura;
  FSeItemA.Value := Item.Altura;
  FSeItemQtd.Value := 1;
  FSeItemMun.Value := Item.MunicaoPadrao;
  if Item.Categoria = ciArmasBrancas then
    FSeItemDur.Value := 2
  else
    FSeItemDur.Value := 0;
  FChkItemDurVisivel.Checked := False;
  FEdItemDesc.Text := Item.Descricao;
  FItemCorSelecionada := Item.Cor;

  FCbItemImg.ItemIndex := 0;
  for i := 0 to FCaminhosItens.Count - 1 do
  begin
    if SameText(FCaminhosItens[i], Item.ImagemArquivo) then
    begin
      FCbItemImg.ItemIndex := i;
      Break;
    end;
  end;

  CarregarPreviewAsset(FPicItemPreview, Item.ImagemArquivo);
  FPbItemPreview.Invalidate;
end;

procedure TPanelCloudOVS.CbItemImgChange(Sender: TObject);
var
  Idx: Integer;
begin
  Idx := FCbItemImg.ItemIndex;
  if (Idx >= 0) and (Idx < FCaminhosItens.Count) then
    CarregarPreviewAsset(FPicItemPreview, FCaminhosItens[Idx])
  else
    FPicItemPreview.Clear;
  FPbItemPreview.Invalidate;
end;

procedure TPanelCloudOVS.BtnGerarCodigoClick(Sender: TObject);
var
  Cod, MsgErr, ImgArq: string;
begin
  if Trim(FEdItemNome.Text) = '' then
  begin
    FEdCodigoGerado.Text := 'Informe o nome do item';
    Exit;
  end;

  ImgArq := '';
  if (FCbItemImg.ItemIndex >= 0) and (FCbItemImg.ItemIndex < FCaminhosItens.Count) then
    ImgArq := FCaminhosItens[FCbItemImg.ItemIndex];

  if FModoDemoMestre and ((FCliente = nil) or (not FCliente.ConectadoNaMesa)) then
  begin
    Cod := GerarCodigoAleatorioOVS;
    FEdCodigoGerado.Text := Cod;
    RegistrarCodigoHistorico(Cod, FEdItemNome.Text);
    Exit;
  end;
  if FCliente = nil then Exit;
  if FCliente.GerarCodigoItemUnico(FCliente.MesaAtualId, FEdItemNome.Text, FEdItemDesc.Text, ImgArq,
    FSeItemL.Value, FSeItemA.Value, FSeItemQtd.Value, FSeItemMun.Value, FSeItemMun.Value,
    Integer(FItemCorSelecionada), Cod, MsgErr, FSeItemDur.Value, FChkItemDurVisivel.Checked) then
  begin
    FEdCodigoGerado.Text := Cod;
    RegistrarCodigoHistorico(Cod, FEdItemNome.Text);
  end
  else
    FEdCodigoGerado.Text := 'Erro: ' + Copy(MsgErr, 1, 40);
end;

procedure TPanelCloudOVS.BtnCopiarCodigoClick(Sender: TObject);
var
  Cod: string;
begin
  Cod := Trim(FEdCodigoGerado.Text);
  if (Cod = '') or (Pos('OVS-', Cod) <> 1) then
  begin
    FLbHistoricoCodigos.Font.Color := ColMestreCrimsonVivo;
    FLbHistoricoCodigos.Caption := 'Gere um código válido (OVS-...) antes de copiar.';
    Exit;
  end;
  Clipboard.AsText := Cod;
  FLbHistoricoCodigos.Font.Color := ColGreenC;
  FLbHistoricoCodigos.Caption := 'Copiado para a área de transferência: ' + Cod;
end;

procedure TPanelCloudOVS.CbDocMestreChange(Sender: TObject);
var
  Idx: Integer;
begin
  Idx := FCbDocMestre.ItemIndex;
  if (Idx < 0) or (Idx >= FCaminhosDocsMestre.Count) then
  begin
    FEdDocTitulo.Text := '';
    FEdDocCodigo.Text := '';
    FPicDocPreview.Clear;
    FPbDocPreview.Invalidate;
    Exit;
  end;
  FEdDocTitulo.Text := FormatarTituloDocumentoAsset(FCaminhosDocsMestre[Idx]);
  CarregarPreviewAsset(FPicDocPreview, FCaminhosDocsMestre[Idx]);
  AtualizarCodigoDocPreview;
  FPbDocPreview.Invalidate;
  FLbDocStatus.Font.Color := ColTxtDimC;
  FLbDocStatus.Caption := 'Cole o código acima em "03 DOCUMENTOS" do jogador. Material exclusivo do Mestre.';
end;

procedure TPanelCloudOVS.EdDocTituloChange(Sender: TObject);
begin
  AtualizarCodigoDocPreview;
end;

procedure TPanelCloudOVS.BtnCopiarDocClick(Sender: TObject);
var
  Cod: string;
begin
  Cod := Trim(FEdDocCodigo.Text);
  if (Cod = '') or (Pos('|', Cod) <= 1) then
  begin
    FLbDocStatus.Font.Color := ColMestreCrimsonVivo;
    FLbDocStatus.Caption := 'Selecione um documento válido antes de copiar o código.';
    Exit;
  end;
  Clipboard.AsText := Cod;
  FLbDocStatus.Font.Color := ColGreenC;
  FLbDocStatus.Caption := 'Código copiado! Cole em "03 DOCUMENTOS" do jogador.';
end;

procedure TPanelCloudOVS.PbMonitorMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Idx: Integer;
begin
  if Button <> mbLeft then Exit;
  Idx := HitTestMonitor(X, Y);
  if (Idx >= 0) and (Idx <= High(FFichasMesa)) then
  begin
    FSelectedFichaIdx := Idx;
    AtualizarLabelAlvoSelecionado;
    FPbMonitorCobaias.Invalidate;
  end;
end;

procedure TPanelCloudOVS.PbMonitorMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  Idx: Integer;
begin
  Idx := HitTestMonitor(X, Y);
  if Idx <> FHoverFichaIdx then
  begin
    FHoverFichaIdx := Idx;
    FPbMonitorCobaias.Invalidate;
  end;
end;

procedure TPanelCloudOVS.PbMonitorMouseLeave(Sender: TObject);
begin
  if FHoverFichaIdx <> -1 then
  begin
    FHoverFichaIdx := -1;
    FPbMonitorCobaias.Invalidate;
  end;
end;

procedure TPanelCloudOVS.PbFeedMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
var
  Total, Visiveis, MaxScroll: Integer;
begin
  Total := ContarRolagensFiltradas;
  Visiveis := Max(1, FPbFeedRolagens.Height div 52);
  MaxScroll := Max(0, Total - Visiveis);
  if WheelDelta < 0 then
    Inc(FScrollFeedIdx)
  else if WheelDelta > 0 then
    Dec(FScrollFeedIdx);
  FScrollFeedIdx := EnsureRange(FScrollFeedIdx, 0, MaxScroll);
  FPbFeedRolagens.Invalidate;
  Handled := True;
end;

procedure TPanelCloudOVS.AtualizarLayout;
var
  Compacto: Boolean;
  AvailW, ColW, ColEsqH, ColDirH, BodyH, Gap: Integer;
  CardW, MonitorCols, MonitorRows, MonitorH, CobaiasH, BtnW3, BtnW4, FilterW: Integer;
  TestesTop, TestesH, IniTop, IniH, FeedTop, FeedH, YCur, CodTop, CodH, DocTop, DocH: Integer;
  PrevItemSz, PrevDocSz, LeftItemW, LeftDocW, HalfW: Integer;
begin
  if (not FInicializado) or FAtualizandoLayout then Exit;
  FAtualizandoLayout := True;
  try
    Compacto := Width < 1040;
    if Compacto then
    begin
      if FPnlTopo.Height <> 84 then FPnlTopo.Height := 84;
      FPbStatus.SetBounds(10, 8, Max(160, Width - 284), 30);
      FBtnGoogle.SetBounds(Max(178, Width - 266), 8, 142, 30);
      FBtnAutoSync.SetBounds(Max(326, Width - 118), 8, 108, 30);

      FLbMesa.SetBounds(10, 50, 42, 20);
      FPnlWrapMesa.SetBounds(54, 46, Max(120, Width - 298), 26);
      FBtnConectar.SetBounds(Max(182, Width - 236), 46, 112, 26);
      FBtnSincronizar.SetBounds(Max(300, Width - 118), 46, 108, 26);
    end
    else
    begin
      if FPnlTopo.Height <> 52 then FPnlTopo.Height := 52;
      FPbStatus.SetBounds(12, 11, Max(180, Width - 694), 30);
      FBtnGoogle.SetBounds(Width - 672, 11, 138, 30);
      FLbMesa.SetBounds(Width - 526, 16, 40, 20);
      FPnlWrapMesa.SetBounds(Width - 482, 13, 142, 26);
      FBtnConectar.SetBounds(Width - 334, 11, 110, 30);
      FBtnSincronizar.SetBounds(Width - 218, 11, 92, 30);
      FBtnAutoSync.SetBounds(Width - 120, 11, 108, 30);
    end;

    AvailW := Max(620, FSbBody.ClientWidth);
    Gap := 12;
    ColW := (AvailW - 3 * Gap) div 2;
    CardW := Max(280, ColW);

    // Coluna Esquerda (Jogador — sem log completo da mesa)
    FPnlCardResgate.SetBounds(0, 0, CardW, 126);
    FLbCodigoResgate.SetBounds(12, 36, CardW - 24, 16);
    FPnlWrapCodigoResgate.SetBounds(12, 54, Max(120, CardW - 168), 24);
    FBtnResgatarCodigo.SetBounds(CardW - 148, 52, 136, 28);
    FLbFeedbackResgate.SetBounds(12, 86, CardW - 24, 32);

    FPnlCardSync.SetBounds(0, 138, CardW, 126);
    FBtnEnviarFicha.SetBounds(12, 38, (CardW - 32) div 2, 30);
    FBtnBuscarPortrait.SetBounds(20 + (CardW - 32) div 2, 38, (CardW - 32) div 2, 30);
    FLbStatusFicha.SetBounds(12, 76, CardW - 24, 16);
    FLbSyncFeedback.SetBounds(12, 96, CardW - 24, 22);
    ColEsqH := 274;

    // Coluna Direita — Aviso Jogador
    FPnlJogadorTrava.SetBounds(0, 0, CardW, 250);
    FLbTravaTitulo.SetBounds(14, 42, CardW - 28, 22);
    FLbTravaMsg.SetBounds(14, 72, CardW - 28, 122);
    FBtnPreviewMestreDev.SetBounds(14, 202, CardW - 28, 32);

    // Coluna Direita — Painel do Mestre
    FPnlMestreBanner.SetBounds(0, 0, CardW, 50);
    FPnlMestreConvite.SetBounds(0, 60, CardW, 92);
    FLbConvite.SetBounds(12, 36, 86, 18);
    FPnlWrapConvite.SetBounds(102, 34, Max(90, CardW - 204), 24);
    FBtnConvidar.SetBounds(CardW - 94, 32, 82, 28);
    FLbConviteStatus.SetBounds(12, 64, CardW - 24, 20);

    // Monitor dinâmico de cobaias
    if (CardW - 20) >= 440 then
      MonitorCols := 2
    else
      MonitorCols := 1;
    if Length(FFichasMesa) = 0 then
      MonitorRows := 1
    else
      MonitorRows := (Length(FFichasMesa) + MonitorCols - 1) div MonitorCols;
    MonitorH := EnsureRange(MonitorRows * 102 + 34, 136, 340);
    CobaiasH := MonitorH + 216;

    FPnlMestreCobaias.SetBounds(0, 162, CardW, CobaiasH);
    FPbMonitorCobaias.SetBounds(10, 34, CardW - 20, MonitorH);
    YCur := 34 + MonitorH + 8;
    FLbAlvoSelecionado.SetBounds(12, YCur, CardW - 24, 18);
    Inc(YCur, 19);
    FLbAlvoArmaduras.SetBounds(12, YCur, CardW - 24, 18);
    Inc(YCur, 19);
    FLbAlvoArmas.SetBounds(12, YCur, CardW - 24, 18);
    Inc(YCur, 24);
    FLbRetratoMestre.SetBounds(12, YCur + 2, 52, 18);
    FCbRetratoMestre.SetBounds(68, YCur, Max(90, CardW - 144), FCbRetratoMestre.Height);
    FBtnImportarRetratoMestre.SetBounds(CardW - 68, YCur, 56, 24);
    Inc(YCur, 30);
    FLbEstadoMestre.SetBounds(12, YCur + 2, 52, 18);
    FPnlWrapEstadoMestre.SetBounds(68, YCur, CardW - 80, 24);
    Inc(YCur, 30);
    BtnW3 := (CardW - 24 - 16) div 3;
    FBtnPushPortrait.SetBounds(12, YCur, BtnW3, 28);
    FBtnAtualizarMonitor.SetBounds(12 + BtnW3 + 8, YCur, BtnW3, 28);
    FBtnMarcarObito.SetBounds(12 + (BtnW3 + 8) * 2, YCur, CardW - 12 - (12 + (BtnW3 + 8) * 2), 28);
    Inc(YCur, 34);
    FLbPortraitMestreStatus.SetBounds(12, YCur, CardW - 24, 18);

    // Mestre: Solicitar Teste & Rolagem Direta NPC
    TestesTop := 162 + CobaiasH + 12;
    TestesH := 252;
    HalfW := (CardW - 32) div 2;
    FPnlMestreTestes.SetBounds(0, TestesTop, CardW, TestesH);
    FLbTesteAlvo.SetBounds(12, 37, 40, 18);
    FCbTesteAlvo.SetBounds(56, 35, CardW - 68, FCbTesteAlvo.Height);

    FLbNpcNome.SetBounds(12, 67, 82, 18);
    FPnlWrapNpcNome.SetBounds(98, 65, Max(90, CardW - 216), 24);
    FLbNpcAlvo.SetBounds(CardW - 110, 67, 36, 18);
    FSeNpcAlvo.SetBounds(CardW - 70, 64, 58, FSeNpcAlvo.Height);

    FLbTestePericia.SetBounds(12, 97, 48, 18);
    FCbTestePericia.SetBounds(64, 95, Max(90, HalfW - 44), FCbTestePericia.Height);
    FLbTesteMod.SetBounds(20 + HalfW, 97, 36, 18);
    FCbTesteMod.SetBounds(60 + HalfW, 95, Max(90, CardW - (72 + HalfW)), FCbTesteMod.Height);

    FLbTesteCtx.SetBounds(12, 127, 60, 18);
    FPnlWrapTesteCtx.SetBounds(76, 125, CardW - 88, 24);

    FChkMostrarCtx.Left := 12;
    FChkMostrarCtx.Top := 156;
    FChkMostrarMod.Left := Max(210, CardW - 270);
    FChkMostrarMod.Top := 156;
    FBtnSolicitarTeste.SetBounds(CardW - 134, 152, 122, 28);

    FLbPedidosPend.SetBounds(12, 190, 68, 18);
    FCbPedidosPend.SetBounds(84, 188, Max(90, CardW - 186), FCbPedidosPend.Height);
    FBtnCancelarPedido.SetBounds(CardW - 94, 186, 82, 26);

    FLbTesteStatus.SetBounds(12, 222, CardW - 24, 20);

    // Mestre: Iniciativa Única Automatizada (Teste de Destreza -> MOV efetivo -> DES)
    IniTop := TestesTop + TestesH + 12;
    IniH := 384;
    FPnlMestreIniciativa.SetBounds(0, IniTop, CardW, IniH);
    FLbIniPart.SetBounds(12, 37, 52, 18);
    FCbIniAdicionar.SetBounds(68, 35, Max(90, CardW - 260), FCbIniAdicionar.Height);
    FChkIniOculto.Left := CardW - 186;
    FChkIniOculto.Top := 38;
    FBtnIniAdicionar.SetBounds(CardW - 96, 34, 84, 26);

    FLbIniNpcNome.SetBounds(12, 67, 62, 18);
    FPnlWrapIniNpcNome.SetBounds(78, 65, Max(80, CardW - 280), 24);
    FLbIniNpcMov.SetBounds(CardW - 196, 67, 32, 18);
    FSeIniNpcMov.SetBounds(CardW - 162, 64, 52, FSeIniNpcMov.Height);
    FLbIniNpcDes.SetBounds(CardW - 104, 67, 30, 18);
    FSeIniNpcDes.SetBounds(CardW - 72, 64, 60, FSeIniNpcDes.Height);

    BtnW4 := (CardW - 24 - 18) div 4;
    FBtnIniRolar.SetBounds(12, 96, BtnW4, 26);
    FBtnIniRolarPend.SetBounds(12 + (BtnW4 + 6), 96, BtnW4, 26);
    FBtnIniFechar.SetBounds(12 + (BtnW4 + 6) * 2, 96, BtnW4, 26);
    FBtnIniRecalcular.SetBounds(12 + (BtnW4 + 6) * 3, 96, CardW - 12 - (12 + (BtnW4 + 6) * 3), 26);

    FBtnIniProximo.SetBounds(12, 126, BtnW4, 26);
    FBtnIniOcultar.SetBounds(12 + (BtnW4 + 6), 126, BtnW4, 26);
    FBtnIniRemover.SetBounds(12 + (BtnW4 + 6) * 2, 126, BtnW4, 26);
    FBtnIniEncerrar.SetBounds(12 + (BtnW4 + 6) * 3, 126, CardW - 12 - (12 + (BtnW4 + 6) * 3), 26);

    FPbIniciativaMestre.SetBounds(10, 158, CardW - 20, 198);
    FLbIniStatus.SetBounds(12, 360, CardW - 24, 18);

    // Mestre: Log de Rolagens (exclusivo do Mestre) + Consequência Manual
    FeedTop := IniTop + IniH + 12;
    FeedH := 366;
    FPnlCardFeed.SetBounds(0, FeedTop, CardW, FeedH);
    FilterW := (CardW - 20 - 18) div 4;
    FBtnFeedTodos.SetBounds(10, 34, FilterW, 24);
    FBtnFeedExtremo.SetBounds(10 + (FilterW + 6), 34, FilterW, 24);
    FBtnFeedBom.SetBounds(10 + (FilterW + 6) * 2, 34, FilterW, 24);
    FBtnFeedFracasso.SetBounds(10 + (FilterW + 6) * 3, 34, CardW - 10 - (10 + (FilterW + 6) * 3), 24);
    FPbFeedRolagens.SetBounds(10, 64, CardW - 20, 196);

    FLbConseqTit.SetBounds(10, 268, CardW - 20, 16);
    FPnlWrapConseq.SetBounds(10, 286, CardW - 20, 24);
    FBtnSalvarConseq.SetBounds(10, 314, 92, 26);
    FBtnPublicarConseq.SetBounds(108, 314, 156, 26);
    FLbConseqStatus.SetBounds(10, 344, CardW - 20, 16);

    CodTop := FeedTop + FeedH + 12;
    CodH := 316;
    PrevItemSz := 80;
    LeftItemW := Max(160, CardW - 24 - PrevItemSz - 10);

    FPnlMestreCodigo.SetBounds(0, CodTop, CardW, CodH);
    FLbItemCat.SetBounds(12, 36, 48, 18);
    FCbItemCat.SetBounds(64, 34, Max(90, LeftItemW - 52), FCbItemCat.Height);
    FLbItemPreset.SetBounds(12, 66, 48, 18);
    FCbItemPreset.SetBounds(64, 64, Max(90, LeftItemW - 52), FCbItemPreset.Height);
    FLbItemNome.SetBounds(12, 96, 48, 18);
    FPnlWrapItemNome.SetBounds(64, 94, Max(90, LeftItemW - 52), 24);
    FPbItemPreview.SetBounds(CardW - 12 - PrevItemSz, 36, PrevItemSz, PrevItemSz);

    FLbItemDims.SetBounds(12, 127, 96, 18);
    FSeItemL.SetBounds(112, 124, 46, FSeItemL.Height);
    FSeItemA.SetBounds(162, 124, 46, FSeItemA.Height);
    FSeItemQtd.SetBounds(212, 124, 48, FSeItemQtd.Height);
    FSeItemMun.SetBounds(264, 124, 48, FSeItemMun.Height);
    FLbItemDur.SetBounds(12, 157, 96, 18);
    FSeItemDur.SetBounds(112, 154, 52, FSeItemDur.Height);
    FChkItemDurVisivel.Left := 174;
    FChkItemDurVisivel.Top := 156;
    FLbItemImg.SetBounds(12, 186, 52, 18);
    FCbItemImg.SetBounds(68, 184, CardW - 80, FCbItemImg.Height);
    FLbItemDesc.SetBounds(12, 216, 62, 18);
    FPnlWrapItemDesc.SetBounds(78, 214, CardW - 90, 24);
    FBtnGerarCodigo.SetBounds(12, 248, 124, 30);
    FPnlWrapCodigoGerado.SetBounds(144, 251, Max(90, CardW - 232), 24);
    FBtnCopiarCodigo.SetBounds(CardW - 80, 248, 68, 30);
    FLbHistoricoCodigos.SetBounds(12, 286, CardW - 24, 20);

    DocTop := CodTop + CodH + 12;
    DocH := 182;
    PrevDocSz := 80;
    LeftDocW := Max(160, CardW - 24 - PrevDocSz - 10);

    FPnlMestreDoc.SetBounds(0, DocTop, CardW, DocH);
    FLbDocMestre.SetBounds(12, 40, 48, 18);
    FCbDocMestre.SetBounds(64, 38, Max(90, LeftDocW - 52), FCbDocMestre.Height);
    FLbDocTitulo.SetBounds(12, 74, 48, 18);
    FPnlWrapDocTitulo.SetBounds(64, 72, Max(90, LeftDocW - 52), 24);
    FPbDocPreview.SetBounds(CardW - 12 - PrevDocSz, 34, PrevDocSz, PrevDocSz);
    FPnlWrapDocCodigo.SetBounds(12, 124, Max(120, CardW - 184), 24);
    FBtnCopiarDoc.SetBounds(CardW - 164, 122, 152, 28);
    FLbDocStatus.SetBounds(12, 156, CardW - 24, 18);

    FPnlMestreCard.SetBounds(0, 0, CardW, DocTop + DocH);

    if FPnlMestreCard.Visible then
      ColDirH := DocTop + DocH
    else
      ColDirH := 250;

    BodyH := Max(Max(ColEsqH, ColDirH) + 24, FSbBody.ClientHeight);
    if (FPnlBody.Width <> AvailW) or (FPnlBody.Height <> BodyH) then
      FPnlBody.SetBounds(0, 0, AvailW, BodyH);
    FPnlColEsq.SetBounds(Gap, 10, CardW, ColEsqH);
    FPnlColDir.SetBounds(Gap * 2 + CardW, 10, CardW, ColDirH);
  finally
    FAtualizandoLayout := False;
  end;
end;

procedure TPanelCloudOVS.Resize;
begin
  inherited Resize;
  if FInicializado then
    AtualizarLayout;
end;

procedure TPanelCloudOVS.SbBodyResize(Sender: TObject);
begin
  if FInicializado then
    AtualizarLayout;
end;

procedure TPanelCloudOVS.PnlTopoPaint(Sender: TObject);
var
  C: TCanvas;
  Excl: array of TRect;
  i, Count: Integer;
  Ctrl: TControl;
begin
  C := FPnlTopo.Canvas;
  C.Brush.Color := ColSidebarC;
  C.FillRect(0, 0, FPnlTopo.Width, FPnlTopo.Height);
  if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
  begin
    SetLength(Excl, FPnlTopo.ControlCount);
    Count := 0;
    for i := 0 to FPnlTopo.ControlCount - 1 do
    begin
      Ctrl := FPnlTopo.Controls[i];
      if (Ctrl <> nil) and Ctrl.Visible then
      begin
        Excl[Count] := Ctrl.BoundsRect;
        Inc(Count);
      end;
    end;
    SetLength(Excl, Count);
    FAtmosfera.DesenharPoeiraContida(C, FPnlTopo.ClientRect,
      ColSidebarC, FTema.CorAcento, 0.50, 0.30, Excl);
  end;
  C.Pen.Color := ColBorderC;
  C.MoveTo(0, FPnlTopo.Height - 1);
  C.LineTo(FPnlTopo.Width, FPnlTopo.Height - 1);
end;

procedure TPanelCloudOVS.PnlBodyPaint(Sender: TObject);
var
  Excl: array[0..1] of TRect;
  BgCol: TColor;
begin
  if FPnlBody = nil then Exit;
  BgCol := FPnlBody.Color;
  FPnlBody.Canvas.Brush.Color := BgCol;
  FPnlBody.Canvas.FillRect(FPnlBody.ClientRect);

  if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
  begin
    if (FPnlColEsq <> nil) and FPnlColEsq.Visible then
      Excl[0] := FPnlColEsq.BoundsRect
    else
      Excl[0] := Classes.Rect(0, 0, 0, 0);
    if (FPnlColDir <> nil) and FPnlColDir.Visible then
      Excl[1] := FPnlColDir.BoundsRect
    else
      Excl[1] := Classes.Rect(0, 0, 0, 0);
    FAtmosfera.DesenharPoeiraContida(FPnlBody.Canvas, FPnlBody.ClientRect,
      BgCol, FTema.CorAcento, 0.65, 0.36, Excl);
  end;
end;

procedure TPanelCloudOVS.PnlColAtmPaint(Sender: TObject);
var
  P: TPanel;
  Excl: array of TRect;
  i, Count: Integer;
  Ctrl: TControl;
  BgCol: TColor;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  BgCol := P.Color;
  P.Canvas.Brush.Color := BgCol;
  P.Canvas.FillRect(P.ClientRect);

  if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
  begin
    SetLength(Excl, P.ControlCount);
    Count := 0;
    for i := 0 to P.ControlCount - 1 do
    begin
      Ctrl := P.Controls[i];
      if (Ctrl <> nil) and Ctrl.Visible then
      begin
        Excl[Count] := Ctrl.BoundsRect;
        Inc(Count);
      end;
    end;
    SetLength(Excl, Count);
    FAtmosfera.DesenharPoeiraContida(P.Canvas, P.ClientRect,
      BgCol, FTema.CorAcento, 0.55, 0.34, Excl);
  end;
end;

procedure TPanelCloudOVS.PbStatusPaint(Sender: TObject);
var
  W, H: Integer;
  Txt: string;
  ColBdr, ColTxt: TColor;
  TS: TTextStyle;
  C: TCanvas;
begin
  W := FPbStatus.Width;
  H := FPbStatus.Height;
  if (FCliente <> nil) and FCliente.ConectadoNaMesa then
  begin
    if FCliente.EhMestre then
      Txt := Format('CLOUD: MESA %s (MESTRE) • %s', [FCliente.MesaAtualId, FCliente.Sessao.Email])
    else
      Txt := Format('CLOUD: MESA %s (JOGADOR) • %s', [FCliente.MesaAtualId, FCliente.Sessao.Email]);
    ColBdr := ColGreenC;
    ColTxt := ColGreenC;
  end
  else if FModoDemoMestre then
  begin
    Txt := 'MESTRE // PRÉVIA [DEV] — EFÚGIO CRUEL';
    ColBdr := ColMestreCrimsonVivo;
    ColTxt := ColMestreCrimsonVivo;
  end
  else if (FCliente <> nil) and FCliente.Sessao.Logado then
  begin
    Txt := 'AUTENTICADO: ' + FCliente.Sessao.Email + ' (escolha uma mesa)';
    ColBdr := ColAmberC;
    ColTxt := ColAmberC;
  end
  else
  begin
    Txt := 'CLOUD: OFFLINE — Entre com sua conta Google';
    ColBdr := FTema.CorAcento;
    ColTxt := FTema.CorAcentoTexto;
  end;

  C := FPbStatus.Canvas;
  C.Brush.Color := ColWellC;
  C.Pen.Color := ColBdr;
  C.Rectangle(0, 0, W, H);
  C.Brush.Color := ColBdr;
  C.FillRect(Classes.Rect(1, 1, 4, H - 1));
  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpTexto);
  C.Font.Height := -11;
  C.Font.Style := [fsBold];
  C.Font.Color := ColTxt;
  TS := C.TextStyle;
  TS.Alignment := taLeftJustify;
  TS.Layout := tlCenter;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;
  C.TextRect(Classes.Rect(10, 0, W - 6, H), 10, 0, Txt, TS);
  C.Brush.Style := bsSolid;
end;

procedure TPanelCloudOVS.MestreBannerPaint(Sender: TObject);
var
  C: TCanvas;
  W, H, i, Ativos, Criticos, Mortos, XBadge: Integer;
  SubTxt: string;
  TS: TTextStyle;

  procedure DrawBadge(const Cap: string; CorFundo, CorBorda, CorTexto: TColor; Larg: Integer);
  var
    R: TRect;
    BTS: TTextStyle;
  begin
    Dec(XBadge, Larg + 6);
    R := Classes.Rect(XBadge, (H - 22) div 2, XBadge + Larg, (H + 22) div 2);
    C.Brush.Color := CorFundo;
    C.Pen.Color := CorBorda;
    C.Rectangle(R);
    C.Brush.Style := bsClear;
    C.Font.Height := -9;
    C.Font.Style := [fsBold];
    C.Font.Color := CorTexto;
    BTS := C.TextStyle;
    BTS.Alignment := taCenter;
    BTS.Layout := tlCenter;
    BTS.SingleLine := True;
    BTS.Clipping := True;
    C.TextRect(R, R.Left, R.Top, Cap, BTS);
    C.Brush.Style := bsSolid;
  end;

begin
  W := FPnlMestreBanner.ClientWidth;
  H := FPnlMestreBanner.ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;

  Ativos := 0;
  Criticos := 0;
  Mortos := 0;
  for i := 0 to High(FFichasMesa) do
  begin
    if CobaiaEstaMorta(FFichasMesa[i]) then
      Inc(Mortos)
    else if CobaiaEstaCritica(FFichasMesa[i]) then
      Inc(Criticos)
    else
      Inc(Ativos);
  end;

  C := FPnlMestreBanner.Canvas;
  C.Brush.Color := ColMestreCard;
  C.FillRect(0, 0, W, H);
  // Subtle dark iron header strip
  C.Brush.Color := ColMestreHdr;
  C.FillRect(1, 1, W - 1, 24);
  // Matte steel top bevel & left coagulated blood stripe
  C.Brush.Color := RGBToColor(54, 57, 64);
  C.FillRect(1, 1, W - 1, 2);
  C.Brush.Color := ColMestreCrimson;
  C.FillRect(0, 0, 4, H);
  // Outer steel border
  C.Brush.Style := bsClear;
  C.Pen.Color := ColMestreAco;
  C.Rectangle(0, 0, W, H);

  // Title & subtitle
  TS := C.TextStyle;
  TS.Alignment := taLeftJustify;
  TS.Layout := tlCenter;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;

  C.Font.Name := FonteNome(fpDisplay);
  C.Font.Height := -13;
  C.Font.Style := [fsBold];
  C.Font.Color := TokOsso;
  C.TextRect(Classes.Rect(12, 4, Max(120, W - 208), 24), 12, 4,
    'PAINEL DO MESTRE // OVS', TS);

  if FModoDemoMestre and ((FCliente = nil) or (not FCliente.ConectadoNaMesa)) then
    SubTxt := 'PRÉVIA OFFLINE [DEV]'
  else
    SubTxt := 'TEMPO REAL';

  C.Font.Name := FonteNome(fpDado);
  C.Font.Height := -9;
  C.Font.Style := [fsBold];
  C.Font.Color := TokVitalCritico;
  C.TextRect(Classes.Rect(12, 26, Max(120, W - 208), 44), 12, 26, SubTxt, TS);
  C.Brush.Style := bsSolid;

  if W >= 400 then
  begin
    XBadge := W - 6;
    DrawBadge(Format('ROL %d', [Length(FRolagensMesa)]), ColMestreWell, ColMestreAco, TokChumbo, 50);
    DrawBadge(Format('CRÍT/ÓB %d', [Criticos + Mortos]), TokVitalVidaDark, TokVitalCritico, TokOsso, 72);
    DrawBadge(Format('ATIVAS %d', [Ativos]), TokVitalNormalGlow, TokVitalNormal, TokVitalNormal, 62);
  end;
end;

procedure TPanelCloudOVS.PbMonitorCobaiasPaint(Sender: TObject);
const
  HeaderVisorH = 22;
var
  W, H, i, Cols, Pad, Gap, CardW, CardH, ColIdx, RowIdx, X0, Y0: Integer;
  TrackL, TrackR, TrackW, FillW: Integer;
  C: TCanvas;
  R, PillR: TRect;
  F: TCloudFichaResumo;
  EhMorto, EhCritico, EhInsano, EhSel, EhHover: Boolean;
  BdrCol, FillCol, BarCol, StatusCol, StatusFill, StatusBdr, TrackBg, PvBarCol, PsBarCol: TColor;
  StatusTxt, CondTxt, SanTxt, PvTxt: string;
  Pct: Double;
  TS: TTextStyle;
begin
  W := FPbMonitorCobaias.Width;
  H := FPbMonitorCobaias.Height;
  if (W <= 0) or (H <= 0) then Exit;

  if (FBufMonitor.Width <> W) or (FBufMonitor.Height <> H) then
    FBufMonitor.SetSize(W, H);

  C := FBufMonitor.Canvas;
  // Monitor clinico escuro exclusivo da visao do Mestre (diferenciado por faixa MESTRE + borda vermelha)
  C.Brush.Style := bsSolid;
  C.Brush.Color := ColMestreWell;
  C.FillRect(0, 0, W, H);

  // Faixa tecnica superior escura do monitor do Mestre
  C.Brush.Color := ColMestreHdr;
  C.FillRect(1, 1, W - 1, HeaderVisorH);
  C.Brush.Color := TokSangue;
  C.FillRect(1, 1, 4, HeaderVisorH);
  C.Pen.Color := TokSangue;
  C.MoveTo(1, HeaderVisorH);
  C.LineTo(W - 1, HeaderVisorH);

  TS := C.TextStyle;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;
  TS.Layout := tlCenter;

  // Tag "MESTRE" (fundo escuro com borda vermelha e texto Osso — sem fundo bege)
  PillR := Classes.Rect(8, 3, 62, HeaderVisorH - 3);
  C.Brush.Color := TokVitalVidaDark;
  C.Pen.Color := TokSangue;
  C.Rectangle(PillR);
  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpDado);
  C.Font.Height := -9;
  C.Font.Style := [fsBold];
  C.Font.Color := TokOsso;
  TS.Alignment := taCenter;
  C.TextRect(PillR, PillR.Left, PillR.Top, 'MESTRE', TS);

  C.Font.Name := FonteNome(fpDisplay);
  C.Font.Height := -10;
  C.Font.Style := [fsBold];
  C.Font.Color := TokOsso;
  TS.Alignment := taLeftJustify;
  C.TextRect(Classes.Rect(68, 1, W - 84, HeaderVisorH), 68, 1,
    'MONITOR CLÍNICO DE COBAIAS // OVS', TS);

  C.Font.Name := FonteNome(fpDado);
  C.Font.Height := -9;
  C.Font.Style := [fsBold];
  C.Font.Color := TokVitalCritico;
  TS.Alignment := taRightJustify;
  C.TextRect(Classes.Rect(W - 84, 1, W - 8, HeaderVisorH), W - 84, 1,
    Format('%d COBAIAS', [Length(FFichasMesa)]), TS);
  C.Brush.Style := bsSolid;

  // Borda externa vermelha diferenciando o monitor do Mestre
  C.Pen.Color := TokSangue;
  C.Brush.Style := bsClear;
  C.Rectangle(0, 0, W, H);
  C.Brush.Style := bsSolid;

  if Length(FFichasMesa) = 0 then
  begin
    SetLength(FCardRects, 0);
    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -11;
    C.Font.Style := [fsBold];
    C.Font.Color := ColTxtDimC;
    TS.Alignment := taCenter;
    C.TextRect(Classes.Rect(10, HeaderVisorH, W - 10, H), 10, HeaderVisorH,
      'NENHUMA COBAIA DETECTADA NA MESA — AGUARDANDO SINCRONIZAÇÃO', TS);
    C.Brush.Style := bsSolid;
    FPbMonitorCobaias.Canvas.Draw(0, 0, FBufMonitor);
    Exit;
  end;

  Pad := 8;
  Gap := 8;
  if W >= 440 then Cols := 2 else Cols := 1;
  CardW := (W - 2 * Pad - (Cols - 1) * Gap) div Cols;
  CardH := 94;
  SetLength(FCardRects, Length(FFichasMesa));
  TrackBg := ColMestreWell;

  for i := 0 to High(FFichasMesa) do
  begin
    F := FFichasMesa[i];
    ColIdx := i mod Cols;
    RowIdx := i div Cols;
    X0 := Pad + ColIdx * (CardW + Gap);
    Y0 := HeaderVisorH + Pad + RowIdx * (CardH + Gap);
    R := Classes.Rect(X0, Y0, X0 + CardW, Y0 + CardH);
    FCardRects[i] := R;

    if (R.Top >= H) or (R.Bottom <= HeaderVisorH) then Continue;

    EhMorto := CobaiaEstaMorta(F);
    EhCritico := CobaiaEstaCritica(F);
    EhInsano := CobaiaEstaInsana(F);
    EhSel := (i = FSelectedFichaIdx);
    EhHover := (i = FHoverFichaIdx);

    // Cores clinicas fixas sobre metal escuro (verde normal, Sangue Arterial critico, Chumbo obito — nunca cor do personagem)
    if EhMorto then
    begin
      FillCol := RGBToColor(15, 16, 18);
      StatusTxt := 'ÓBITO';
      StatusCol := TokVitalMorto;
      StatusFill := TokVitalMortoGlow;
      StatusBdr := TokVitalMorto;
      BarCol := TokVitalMorto;
      PvBarCol := TokVitalMorto;
    end
    else if EhCritico then
    begin
      FillCol := MixColorVis(ColMestreCard, TokVitalVidaDark, 0.45);
      StatusTxt := 'CRÍTICO';
      StatusCol := TokOsso;
      StatusFill := TokSangue;
      StatusBdr := TokVitalCritico;
      BarCol := TokVitalCritico;
      PvBarCol := TokVitalCritico;
    end
    else if EhInsano then
    begin
      FillCol := MixColorVis(ColMestreCard, TokVitalMortoGlow, 0.45);
      StatusTxt := 'INSANO';
      StatusCol := TokOsso;
      StatusFill := TokVitalVidaDark;
      StatusBdr := TokVitalCritico;
      BarCol := TokChumbo;
      PvBarCol := TokVitalNormal;
    end
    else
    begin
      FillCol := ColMestreCard;
      StatusTxt := 'ATIVO';
      StatusCol := TokVitalNormal;
      StatusFill := TokVitalNormalGlow;
      StatusBdr := TokVitalNormal;
      BarCol := TokVitalNormal;
      PvBarCol := TokVitalNormal;
    end;

    if EhSel then
    begin
      FillCol := MixColorVis(FillCol, TokVitalVidaDark, 0.28);
      BdrCol := TokVitalCritico;
    end
    else if EhHover then
      BdrCol := TokSangue
    else if EhCritico then
      BdrCol := TokSangue
    else
      BdrCol := ColMestreAco;

    // Card surface + clinical left stripe + crisp flat border
    C.Brush.Color := FillCol;
    C.FillRect(R);
    C.Brush.Color := BarCol;
    C.FillRect(Classes.Rect(R.Left, R.Top, R.Left + 4, R.Bottom));
    C.Brush.Style := bsClear;
    C.Pen.Color := BdrCol;
    C.Rectangle(R);
    if EhSel then
      C.Rectangle(R.Left + 1, R.Top + 1, R.Right - 1, R.Bottom - 1);
    C.Brush.Style := bsSolid;

    // Row 1: Name (Player) + Status pill
    PillR := Classes.Rect(R.Right - 62, R.Top + 6, R.Right - 7, R.Top + 22);
    C.Brush.Color := StatusFill;
    C.Pen.Color := StatusBdr;
    C.Rectangle(PillR);
    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -9;
    C.Font.Style := [fsBold];
    C.Font.Color := StatusCol;
    TS.Alignment := taCenter;
    C.TextRect(PillR, PillR.Left, PillR.Top, StatusTxt, TS);

    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -11;
    C.Font.Style := [fsBold];
    if EhMorto then
      C.Font.Color := ColTxtMutC
    else
      C.Font.Color := TokOsso;
    TS.Alignment := taLeftJustify;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 4, PillR.Left - 6, R.Top + 23),
      R.Left + 10, R.Top + 4, Format('%s (%s)', [F.Nome, F.Jogador]), TS);
    C.Brush.Style := bsSolid;

    // Row 2: PV Bar (cores clinicas fixas)
    TrackL := R.Left + 74;
    TrackR := R.Right - 8;
    TrackW := Max(24, TrackR - TrackL);
    PvTxt := Format('PV %d/%d', [F.VidaAtual, F.VidaMax]);

    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -10;
    C.Font.Style := [fsBold];
    if EhCritico then
      C.Font.Color := TokVitalCritico
    else if EhMorto then
      C.Font.Color := TokVitalMorto
    else
      C.Font.Color := TokOsso;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 26, TrackL - 4, R.Top + 41),
      R.Left + 10, R.Top + 26, PvTxt, TS);
    C.Brush.Style := bsSolid;

    C.Brush.Color := TrackBg;
    C.Pen.Color := ColMestreAco;
    C.Rectangle(TrackL, R.Top + 29, TrackR, R.Top + 39);
    if F.VidaMax > 0 then
      Pct := EnsureRange(F.VidaAtual / F.VidaMax, 0.0, 1.0)
    else
      Pct := 0.0;
    FillW := Round((TrackW - 2) * Pct);
    if FillW > 0 then
    begin
      C.Brush.Color := PvBarCol;
      C.FillRect(Classes.Rect(TrackL + 1, R.Top + 30, TrackL + 1 + FillW, R.Top + 38));
    end;

    // Row 3: PS Bar (Chumbo clinico; Sangue se insano)
    if F.UsaSanidade then
    begin
      SanTxt := Format('PS %d/%d', [F.SanidadeAtual, F.SanidadeMax]);
      C.Brush.Style := bsClear;
      C.Font.Name := FonteNome(fpDado);
      C.Font.Height := -10;
      C.Font.Style := [fsBold];
      if EhInsano then
        C.Font.Color := TokVitalCritico
      else
        C.Font.Color := ColTxtMutC;
      C.TextRect(Classes.Rect(R.Left + 10, R.Top + 46, TrackL - 4, R.Top + 61),
        R.Left + 10, R.Top + 46, SanTxt, TS);
      C.Brush.Style := bsSolid;

      C.Brush.Color := TrackBg;
      C.Pen.Color := ColMestreAco;
      C.Rectangle(TrackL, R.Top + 49, TrackR, R.Top + 59);
      if F.SanidadeMax > 0 then
        Pct := EnsureRange(F.SanidadeAtual / F.SanidadeMax, 0.0, 1.0)
      else
        Pct := 0.0;
      FillW := Round((TrackW - 2) * Pct);
      if FillW > 0 then
      begin
        if EhInsano then
          PsBarCol := TokVitalCritico
        else
          PsBarCol := TokChumbo;
        C.Brush.Color := PsBarCol;
        C.FillRect(Classes.Rect(TrackL + 1, R.Top + 50, TrackL + 1 + FillW, R.Top + 58));
      end;
    end
    else
    begin
      C.Brush.Color := TokVitalVidaDark;
      C.Pen.Color := TokSangue;
      C.Rectangle(R.Left + 10, R.Top + 47, TrackR, R.Top + 61);
      C.Brush.Style := bsClear;
      C.Font.Name := FonteNome(fpDado);
      C.Font.Height := -9;
      C.Font.Style := [fsBold];
      C.Font.Color := TokOsso;
      TS.Alignment := taCenter;
      C.TextRect(Classes.Rect(R.Left + 12, R.Top + 47, TrackR - 2, R.Top + 61),
        R.Left + 12, R.Top + 47, 'PS N/A // SEM SANIDADE', TS);
      TS.Alignment := taLeftJustify;
      C.Brush.Style := bsSolid;
    end;

    // Row 4: Conditions / State + Rev/Rublos
    CondTxt := Trim(F.Condicoes);
    if CondTxt = '' then CondTxt := Trim(F.RetratoEstado);
    if CondTxt = '' then CondTxt := 'Estável';

    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -9;
    C.Font.Style := [fsBold];
    if (Trim(F.Condicoes) <> '') or EhCritico then
      C.Font.Color := TokVitalCritico
    else if EhMorto then
      C.Font.Color := TokVitalMorto
    else
      C.Font.Color := ColTxtDimC;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 68, R.Right - 92, R.Top + 86),
      R.Left + 10, R.Top + 68, CondTxt, TS);

    C.Font.Name := FonteNome(fpTexto);
    C.Font.Style := [];
    C.Font.Color := ColTxtDimC;
    TS.Alignment := taRightJustify;
    C.TextRect(Classes.Rect(R.Right - 92, R.Top + 68, R.Right - 7, R.Top + 86),
      R.Right - 92, R.Top + 68, Format('Rev#%d • ₽%d', [F.RetratoRevisao, F.Rublos]), TS);
    TS.Alignment := taLeftJustify;
    C.Brush.Style := bsSolid;
  end;

  FPbMonitorCobaias.Canvas.Draw(0, 0, FBufMonitor);
end;

procedure TPanelCloudOVS.PbFeedRolagensPaint(Sender: TObject);
var
  W, H, i, RowH, Y, VisCount, Total, SkipCount, Drawn: Integer;
  C: TCanvas;
  R: TRect;
  Item: TEntradaLogMestre;
  OutcomeCol, RowBg: TColor;
  UpRes, BadgeTxt, TitTxt, ConseqTxt: string;
  IsSel: Boolean;
  TS: TTextStyle;
begin
  W := FPbFeedRolagens.Width;
  H := FPbFeedRolagens.Height;
  if (W <= 0) or (H <= 0) then Exit;

  if (FBufFeed.Width <> W) or (FBufFeed.Height <> H) then
    FBufFeed.SetSize(W, H);

  C := FBufFeed.Canvas;
  C.Brush.Color := ColMestreWell;
  C.FillRect(0, 0, W, H);
  C.Brush.Style := bsClear;
  C.Pen.Color := ColBorderC;
  C.Rectangle(0, 0, W, H);
  C.Brush.Style := bsSolid;

  // Seguranca de UI: nunca renderiza log completo fora do modo Mestre
  if not ModoMestreAtivo then
  begin
    FPbFeedRolagens.Canvas.Draw(0, 0, FBufFeed);
    Exit;
  end;

  TS := C.TextStyle;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;
  TS.Layout := tlCenter;

  Total := ContarRolagensFiltradas;
  if Total = 0 then
  begin
    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -11;
    C.Font.Style := [];
    C.Font.Color := ColTxtDimC;
    TS.Alignment := taCenter;
    if Length(FLogExibidoMestre) = 0 then
      C.TextRect(Classes.Rect(10, 0, W - 10, H), 10, 0, 'Nenhuma rolagem registrada nesta mesa.', TS)
    else
      C.TextRect(Classes.Rect(10, 0, W - 10, H), 10, 0, 'Nenhuma rolagem para este filtro.', TS);
    C.Brush.Style := bsSolid;
    FPbFeedRolagens.Canvas.Draw(0, 0, FBufFeed);
    Exit;
  end;

  RowH := 52;
  VisCount := Max(1, (H - 4) div RowH);
  FScrollFeedIdx := EnsureRange(FScrollFeedIdx, 0, Max(0, Total - VisCount));
  SkipCount := FScrollFeedIdx;
  Drawn := 0;
  Y := 2;

  for i := 0 to High(FLogExibidoMestre) do
  begin
    if not RolagemPassaFiltro(FLogExibidoMestre[i]) then Continue;
    if SkipCount > 0 then
    begin
      Dec(SkipCount);
      Continue;
    end;
    if Y + RowH > H - 1 then Break;

    Item := FLogExibidoMestre[i];
    IsSel := SameText(Item.Id, FSelectedLogId);
    UpRes := UpperCase(Item.ResultadoTexto);
    if Pos('EXTREMO', UpRes) > 0 then
      OutcomeCol := ColMestreCyan
    else if Pos('BOM', UpRes) > 0 then
      OutcomeCol := ColGreenC
    else if (Pos('FRACASSO', UpRes) > 0) or (Pos('DESASTRE', UpRes) > 0) or (Pos('FALHA', UpRes) > 0) then
      OutcomeCol := ColMestreCrimsonVivo
    else
      OutcomeCol := ColMestreOsso;

    if IsSel then
      RowBg := MisturarCorTema(ColMestreCard, ColMestreCrimson, 0.22)
    else if (Drawn mod 2) = 0 then
      RowBg := ColMestreWell
    else
      RowBg := RGBToColor(14, 14, 17);

    R := Classes.Rect(2, Y, W - 2, Y + RowH - 2);
    C.Brush.Color := RowBg;
    C.FillRect(R);
    if IsSel then
    begin
      C.Brush.Style := bsClear;
      C.Pen.Color := ColMestreCrimsonVivo;
      C.Rectangle(R);
      C.Brush.Style := bsSolid;
    end;
    C.Brush.Color := OutcomeCol;
    C.FillRect(Classes.Rect(R.Left, R.Top, R.Left + 3, R.Bottom));

    BadgeTxt := Format('[%s • %.2d]', [UpRes, Item.RolagemFinal]);

    TitTxt := Item.ParticipanteNome;
    if Item.EhNPC then
      TitTxt := '[NPC] ' + TitTxt;
    TitTxt := TitTxt + ' • ' + Item.Pericia;
    if Item.Origem = osIniciativa then
      TitTxt := TitTxt + ' (INIT)';

    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -10;
    C.Font.Style := [fsBold];
    C.Font.Color := OutcomeCol;
    TS.Alignment := taRightJustify;
    C.TextRect(Classes.Rect(R.Right - 118, R.Top + 2, R.Right - 6, R.Top + 17),
      R.Right - 118, R.Top + 2, BadgeTxt, TS);

    C.Font.Color := ColMestreOsso;
    TS.Alignment := taLeftJustify;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 2, R.Right - 122, R.Top + 17),
      R.Left + 10, R.Top + 2, TitTxt, TS);

    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -9;
    C.Font.Style := [];
    C.Font.Color := ColTxtMutC;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 18, R.Right - 8, R.Top + 32),
      R.Left + 10, R.Top + 18, Item.ResumoMecanico, TS);

    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -9;
    if Trim(Item.ConsequenciaManual) <> '' then
    begin
      if Item.ConsequenciaPublicada then
      begin
        C.Font.Color := ColGreenC;
        ConseqTxt := '[PUBLICADA] ' + Item.ConsequenciaManual;
      end
      else
      begin
        C.Font.Color := ColAmberC;
        ConseqTxt := '[OCULTA] ' + Item.ConsequenciaManual;
      end;
    end
    else
    begin
      C.Font.Color := ColTxtDimC;
      ConseqTxt := 'Sem consequência anotada — clique para editar.';
    end;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 33, R.Right - 8, R.Top + 48),
      R.Left + 10, R.Top + 33, ConseqTxt, TS);
    C.Brush.Style := bsSolid;

    Inc(Y, RowH);
    Inc(Drawn);
  end;

  FPbFeedRolagens.Canvas.Draw(0, 0, FBufFeed);
end;

procedure TPanelCloudOVS.PbIniciativaMestrePaint(Sender: TObject);
const
  HdrH = 26;
  RowH = 34;
var
  W, H, i, Y, MaxRows: Integer;
  C: TCanvas;
  Est: TEstadoIniciativaMestre;
  P: TParticipanteIniciativaMestre;
  R: TRect;
  TS: TTextStyle;
  HdrTxt, NomeTxt, StatusTxt, DesempTxt: string;
  StatusCol: TColor;
  EhTurno, EhSel: Boolean;
begin
  W := FPbIniciativaMestre.Width;
  H := FPbIniciativaMestre.Height;
  if (W <= 10) or (H <= 10) then Exit;

  if (FBufIniciativa.Width <> W) or (FBufIniciativa.Height <> H) then
    FBufIniciativa.SetSize(W, H);

  C := FBufIniciativa.Canvas;
  C.Brush.Style := bsSolid;
  C.Brush.Color := ColMestreWell;
  C.FillRect(0, 0, W, H);
  C.Pen.Color := ColBorderC;
  C.Rectangle(0, 0, W, H);

  TS := C.TextStyle;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;
  TS.Layout := tlCenter;

  FillChar(Est, SizeOf(Est), 0);
  if FGerenciadorIniciativa <> nil then
    Est := FGerenciadorIniciativa.ObterEstadoMestre(ModoMestreAtivo);

  // Cabeçalho interno da lista de iniciativa
  C.Brush.Color := ColMestreHdr;
  C.FillRect(1, 1, W - 1, HdrH);
  C.Pen.Color := ColBorderC;
  C.MoveTo(1, HdrH);
  C.LineTo(W - 1, HdrH);

  if Length(Est.Participantes) = 0 then
    HdrTxt := 'INICIATIVA • ADICIONE PARTICIPANTES ACIMA'
  else if Est.FilaPublicaAtiva then
  begin
    if (Est.IndiceTurnoAtual >= 0) and (Est.IndiceTurnoAtual <= High(Est.Participantes)) then
      HdrTxt := Format('COMBATE ATIVO • RODADA %d • VEZ: %s',
        [Est.Rodada, Est.Participantes[Est.IndiceTurnoAtual].Nome])
    else
      HdrTxt := Format('COMBATE ATIVO • RODADA %d', [Est.Rodada]);
  end
  else if Est.AguardandoRolagens then
    HdrTxt := Format('AGUARDANDO DESTREZA • %d ROLADO(S) / %d PENDENTE(S)',
      [FGerenciadorIniciativa.ContarRolados, FGerenciadorIniciativa.ContarPendentes])
  else
    HdrTxt := Format('LISTA PREPARADA • %d PARTICIPANTE(S)', [Length(Est.Participantes)]);

  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpDisplay);
  C.Font.Height := -11;
  C.Font.Style := [fsBold];
  C.Font.Color := ColMestreOsso;
  TS.Alignment := taLeftJustify;
  C.TextRect(Classes.Rect(8, 1, W - 114, HdrH), 8, 1, HdrTxt, TS);

  if Est.OrdemManualAtiva then
  begin
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -9;
    C.Font.Color := ColAmberC;
    TS.Alignment := taRightJustify;
    C.TextRect(Classes.Rect(W - 112, 1, W - 8, HdrH), W - 112, 1, '[ORDEM MANUAL]', TS);
  end;
  C.Brush.Style := bsSolid;

  if Length(Est.Participantes) = 0 then
  begin
    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -10;
    C.Font.Style := [];
    C.Font.Color := ColTxtDimC;
    TS.Alignment := taCenter;
    C.TextRect(Classes.Rect(10, HdrH + 8, W - 10, H - 8), 10, HdrH + 8,
      'Nenhum participante na iniciativa. Adicione jogadores ou NPCs/criaturas.', TS);
    C.Brush.Style := bsSolid;
    FPbIniciativaMestre.Canvas.Draw(0, 0, FBufIniciativa);
    Exit;
  end;

  MaxRows := Max(1, (H - HdrH - 4) div RowH);
  Y := HdrH + 2;
  for i := 0 to Min(High(Est.Participantes), MaxRows - 1) do
  begin
    P := Est.Participantes[i];
    R := Classes.Rect(4, Y, W - 4, Y + RowH - 3);
    EhTurno := Est.FilaPublicaAtiva and (i = Est.IndiceTurnoAtual);
    EhSel := (i = FSelectedIniIdx);

    if EhTurno then
      C.Brush.Color := RGBToColor(32, 22, 24)
    else if EhSel then
      C.Brush.Color := RGBToColor(28, 30, 34)
    else
      C.Brush.Color := ColMestreCard;
    C.FillRect(R);

    if EhTurno then
      C.Pen.Color := ColMestreCrimsonVivo
    else if EhSel then
      C.Pen.Color := ColAmberC
    else
      C.Pen.Color := ColBorderC;
    C.Rectangle(R);

    if EhTurno then
    begin
      C.Brush.Color := ColMestreCrimsonVivo;
      C.FillRect(R.Left + 1, R.Top + 1, R.Left + 5, R.Bottom - 1);
    end
    else if P.Oculto then
    begin
      C.Brush.Color := ColAmberC;
      C.FillRect(R.Left + 1, R.Top + 1, R.Left + 4, R.Bottom - 1);
    end;

    NomeTxt := Format('≡ #%d  %s', [i + 1, P.Nome]);
    if EhTurno then NomeTxt := '▸ ' + NomeTxt;
    if P.EhNPC then NomeTxt := NomeTxt + ' [NPC]';
    if P.Oculto then NomeTxt := NomeTxt + ' [OCULTO → ???]';

    if P.Rolou then
    begin
      case P.Resultado of
        rtExtremo: begin StatusTxt := Format('EXTREMO • %0.2d', [P.RolagemFinal]); StatusCol := ColAmberC; end;
        rtBom:     begin StatusTxt := Format('BOM • %0.2d', [P.RolagemFinal]);     StatusCol := ColGreenC; end;
        rtNormal:  begin StatusTxt := Format('NORMAL • %0.2d', [P.RolagemFinal]);  StatusCol := ColMestreOsso; end;
      else
        begin StatusTxt := Format('FALHA • %0.2d', [P.RolagemFinal]); StatusCol := ColMestreCrimsonVivo; end;
      end;
    end
    else
    begin
      StatusTxt := 'PENDENTE';
      StatusCol := ColAmberC;
    end;

    DesempTxt := Format('MOV %s • DES %d', [FormatarMovimentoCurto(P.MovimentoEfetivo), P.DestrezaBase]);

    C.Brush.Style := bsClear;
    // Nome à esquerda
    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -10;
    if EhTurno then C.Font.Style := [fsBold] else C.Font.Style := [];
    C.Font.Color := ColMestreOsso;
    TS.Alignment := taLeftJustify;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 2, Max(R.Left + 60, R.Right - 226), R.Bottom - 2),
      R.Left + 10, R.Top + 2, NomeTxt, TS);

    // Grau / status do teste de Destreza
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -9;
    C.Font.Style := [fsBold];
    C.Font.Color := StatusCol;
    TS.Alignment := taRightJustify;
    C.TextRect(Classes.Rect(R.Right - 224, R.Top + 2, R.Right - 118, R.Bottom - 2),
      R.Right - 224, R.Top + 2, StatusTxt, TS);

    // Desempate (exclusivo do Mestre): MOV efetivo e Destreza
    C.Font.Name := FonteNome(fpDado);
    C.Font.Height := -9;
    C.Font.Style := [];
    C.Font.Color := ColTxtMutC;
    C.TextRect(Classes.Rect(R.Right - 116, R.Top + 2, R.Right - 8, R.Bottom - 2),
      R.Right - 116, R.Top + 2, DesempTxt, TS);
    C.Brush.Style := bsSolid;

    // Indicador visual de drop ao arrastar
    if FDraggingIni and (i = FDragIniTargetIdx) and (FDragIniTargetIdx <> FDragIniFromIdx) then
    begin
      C.Pen.Color := ColMestreCrimsonVivo;
      C.Pen.Width := 2;
      if FDragIniTargetIdx < FDragIniFromIdx then
      begin
        C.MoveTo(R.Left, R.Top);
        C.LineTo(R.Right, R.Top);
      end
      else
      begin
        C.MoveTo(R.Left, R.Bottom);
        C.LineTo(R.Right, R.Bottom);
      end;
      C.Pen.Width := 1;
    end;

    Inc(Y, RowH);
  end;

  FPbIniciativaMestre.Canvas.Draw(0, 0, FBufIniciativa);
end;

procedure DesenharPreviewWell(C: TCanvas; W, H: Integer; APic: TPicture;
  const FallbackTxt: string; CorFundo, CorBorda, CorTxt: TColor);
var
  Pad, MaxW, MaxH, DrawW, DrawH, Ox, Oy: Integer;
  Escala: Double;
  TS: TTextStyle;
begin
  if (W <= 0) or (H <= 0) then Exit;
  C.Brush.Color := CorFundo;
  C.Pen.Color := CorBorda;
  C.Rectangle(0, 0, W, H);

  if (APic <> nil) and (APic.Width > 0) and (APic.Height > 0) then
  begin
    Pad := 5;
    MaxW := Max(1, W - Pad * 2);
    MaxH := Max(1, H - Pad * 2);
    Escala := Min(MaxW / APic.Width, MaxH / APic.Height);
    DrawW := Max(1, Round(APic.Width * Escala));
    DrawH := Max(1, Round(APic.Height * Escala));
    Ox := (W - DrawW) div 2;
    Oy := (H - DrawH) div 2;
    C.StretchDraw(Classes.Rect(Ox, Oy, Ox + DrawW, Oy + DrawH), APic.Graphic);
  end
  else
  begin
    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -9;
    C.Font.Style := [fsBold];
    C.Font.Color := CorTxt;
    TS := C.TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.Wordbreak := True;
    TS.SingleLine := False;
    C.TextRect(Classes.Rect(4, 4, W - 4, H - 4), 4, 4, FallbackTxt, TS);
    C.Brush.Style := bsSolid;
  end;
end;

procedure TPanelCloudOVS.PbItemPreviewPaint(Sender: TObject);
begin
  DesenharPreviewWell(FPbItemPreview.Canvas, FPbItemPreview.Width, FPbItemPreview.Height,
    FPicItemPreview, 'SEM' + LineEnding + 'ITEM', ColMestreWell, ColMestreAco, ColTxtDimC);
end;

procedure TPanelCloudOVS.PbDocPreviewPaint(Sender: TObject);
begin
  DesenharPreviewWell(FPbDocPreview.Canvas, FPbDocPreview.Width, FPbDocPreview.Height,
    FPicDocPreview, 'SEM' + LineEnding + 'DOC', ColMestreWell, ColMestreAco, ColTxtDimC);
end;

procedure TPanelCloudOVS.CardPaint(Sender: TObject);
var
  P: TPanel;
  W, H: Integer;
  Accent, BodyCol, HdrCol, BdrCol, TitleCol: TColor;
  C: TCanvas;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  W := P.ClientWidth;
  H := P.ClientHeight;

  if P.Tag = 5 then
  begin
    BodyCol := ColMestreCard;
    HdrCol := ColMestreHdr;
    Accent := ColMestreCrimson;
    BdrCol := ColMestreAco;
    TitleCol := ColMestreOsso;
  end
  else
  begin
    BodyCol := ColCardC;
    HdrCol := ColCardHdrC;
    BdrCol := ColBorderC;
    TitleCol := ColTxtPrimC;
    case P.Tag of
      1: Accent := FTema.CorAcento;
      2: Accent := ColAmberC;
    else
      Accent := ColBorderHiC;
    end;
  end;

  C := P.Canvas;
  C.Brush.Color := BodyCol;
  C.FillRect(0, 0, W, H);
  C.Brush.Color := HdrCol;
  C.FillRect(1, 1, W - 1, 26);
  // Subtle 1px brushed steel top bevel
  C.Pen.Color := RGBToColor(48, 51, 58);
  C.MoveTo(1, 1);
  C.LineTo(W - 1, 1);
  C.Brush.Color := Accent;
  C.FillRect(1, 1, 4, 26);
  C.Pen.Color := BdrCol;
  C.MoveTo(1, 26);
  C.LineTo(W - 1, 26);
  C.Brush.Style := bsClear;
  C.Rectangle(0, 0, W, H);
  C.Font.Name := FonteNome(fpDisplay);
  C.Font.Height := -12;
  C.Font.Style := [fsBold];
  C.Font.Color := TitleCol;
  C.TextOut(10, 5, P.Caption);
  C.Brush.Style := bsSolid;
end;

procedure TPanelCloudOVS.WrapperPaint(Sender: TObject);
var
  P: TPanel;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  DesenharMolduraPoco(P.Canvas, P.Width, P.Height, False);
end;

procedure TPanelCloudOVS.BotaoPaint(Sender: TObject);
var
  Btn: TSpeedButton;
  IsHover, IsAtivo, IsFilterAtivo: Boolean;
  FillCol, BdrCol, TxtCol: TColor;
  TS: TTextStyle;
  Pt: TPoint;
  C: TCanvas;
begin
  if not (Sender is TSpeedButton) then Exit;
  Btn := TSpeedButton(Sender);
  Pt := Btn.ScreenToClient(Mouse.CursorPos);
  IsHover := Btn.Enabled and PtInRect(Btn.ClientRect, Pt);
  IsAtivo := (Btn.Tag = 4) and FAutoSync;
  IsFilterAtivo := (Btn.Tag >= 10) and (Btn.Tag <= 13) and ((Btn.Tag - 10) = FFiltroFeed);

  if not Btn.Enabled then
  begin
    FillCol := ColMestreWell;
    BdrCol := ColBorderC;
    TxtCol := ColTxtDimC;
  end
  else if Btn.Tag = 5 then
  begin
    if IsHover then
      FillCol := RGBToColor(126, 22, 28)
    else
      FillCol := RGBToColor(96, 16, 20);
    BdrCol := RGBToColor(156, 28, 34);
    TxtCol := ColMestreOsso;
  end
  else if (Btn.Tag >= 10) and (Btn.Tag <= 13) then
  begin
    if IsFilterAtivo then
    begin
      FillCol := MisturarCorTema(ColMestreCrimsonEscuro, ColMestreCrimson, 0.35);
      BdrCol := MisturarCorTema(ColMestreAco, ColMestreCrimson, 0.65);
      TxtCol := ColMestreOsso;
    end
    else
    begin
      if IsHover then FillCol := ColHoverC else FillCol := ColMestreCard;
      BdrCol := ColMestreAco;
      TxtCol := ColTxtMutC;
    end;
  end
  else if (Btn.Tag = 1) or IsAtivo then
  begin
    if IsHover then
      FillCol := MisturarCorTema(FTema.CorAcentoEscuro, FTema.CorAcento, 0.40)
    else
      FillCol := MisturarCorTema(FTema.CorAcentoEscuro, FTema.CorAcento, 0.22);
    BdrCol := MisturarCorTema(ColMestreAco, FTema.CorAcento, 0.45);
    TxtCol := ColTxtPrimC;
  end
  else if Btn.Tag = 3 then
  begin
    if IsHover then
      FillCol := MisturarCorTema(ColCardHdrC, ColGreenC, 0.28)
    else
      FillCol := MisturarCorTema(ColCardHdrC, ColGreenC, 0.14);
    BdrCol := MisturarCorTema(ColMestreAco, ColGreenC, 0.45);
    TxtCol := ColTxtPrimC;
  end
  else
  begin
    if IsHover then FillCol := ColHoverC else FillCol := ColCardHdrC;
    BdrCol := ColBorderHiC;
    TxtCol := ColTxtPrimC;
  end;

  C := Btn.Canvas;
  C.Brush.Color := FillCol;
  C.Pen.Color := BdrCol;
  C.Rectangle(0, 0, Btn.Width, Btn.Height);
  if Btn.Enabled then
  begin
    C.Pen.Color := MisturarCorTema(FillCol, ColMestreOsso, 0.10);
    C.MoveTo(2, 1);
    C.LineTo(Btn.Width - 2, 1);
  end;
  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpTexto);
  if (Btn.Tag >= 10) and (Btn.Tag <= 13) then
    C.Font.Height := -9
  else
    C.Font.Height := -11;
  C.Font.Style := [fsBold];
  C.Font.Color := TxtCol;
  TS := C.TextStyle;
  TS.Alignment := taCenter;
  TS.Layout := tlCenter;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;
  C.TextRect(Classes.Rect(4, 0, Btn.Width - 4, Btn.Height), 4, 0, Btn.Caption, TS);
  C.Brush.Style := bsSolid;
end;

procedure TPanelCloudOVS.ComboDarkDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  CB: TComboBox;
  TS: TTextStyle;
  C: TCanvas;
begin
  if not (Control is TComboBox) then Exit;
  CB := TComboBox(Control);
  C := CB.Canvas;
  if odSelected in State then
    C.Brush.Color := MisturarCorTema(ColMestreHdr, ColMestreCrimson, 0.45)
  else
    C.Brush.Color := ColMestreWell;
  C.FillRect(ARect);
  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpTexto);
  C.Font.Height := -11;
  C.Font.Style := [];
  C.Font.Color := ColMestreOsso;
  TS := C.TextStyle;
  TS.Alignment := taLeftJustify;
  TS.Layout := tlCenter;
  TS.SingleLine := True;
  TS.Clipping := True;
  if (Index >= 0) and (Index < CB.Items.Count) then
    C.TextRect(ARect, ARect.Left + 6, ARect.Top, CB.Items[Index], TS);
  C.Brush.Style := bsSolid;
end;

end.
