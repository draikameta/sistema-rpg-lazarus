unit ucloud_ui;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Math, Types, Controls, Graphics, ExtCtrls, StdCtrls,
  Buttons, Spin, Forms, Dialogs, LCLType, LCLIntf, LazUTF8,
  Ucore, upersonagens_catalogo, ucloud, utemas_personagem;

type
  { TPanelCloudOVS }

  TPanelCloudOVS = class(TPanel)
  private
    FCliente: TCloudClienteOVS;
    FCobaia: TCobaia;
    FCatalogo: TGerenciadorCatalogoMesa;
    FTema: TTemaPersonagemOVS;
    FAutoSync: Boolean;
    FLoginEmAndamento: Boolean;
    FUltimoSyncTxt: string;
    FInicializado: Boolean;
    FAtualizandoLayout: Boolean;
    FCaminhosRetratos: TStringList;
    FFichasMesa: TCloudFichaArray;
    FCaminhoImportadoMestre: string;

    FOnCobaiaAtualizada: TNotifyEvent;
    FOnConexaoMudou: TNotifyEvent;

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

    // Esquerda: Feed Rolagens
    FPnlCardFeed: TPanel;
    FMmFeedRolagens: TMemo;

    // Direita: Aviso Jogador
    FPnlJogadorTrava: TPanel;
    FLbTravaTitulo: TLabel;
    FLbTravaMsg: TLabel;

    // Direita: Painel do Mestre
    FPnlMestreCard: TPanel;
    FPnlMestreConvite: TPanel;
    FLbConvite: TLabel;
    FPnlWrapConvite: TPanel;
    FEdConviteEmail: TEdit;
    FBtnConvidar: TSpeedButton;
    FLbConviteStatus: TLabel;

    FPnlMestreCobaias: TPanel;
    FLbListaCobaias: TListBox;
    FLbRetratoMestre: TLabel;
    FCbRetratoMestre: TComboBox;
    FBtnImportarRetratoMestre: TSpeedButton;
    FLbEstadoMestre: TLabel;
    FPnlWrapEstadoMestre: TPanel;
    FEdEstadoMestre: TEdit;
    FBtnPushPortrait: TSpeedButton;
    FLbPortraitMestreStatus: TLabel;

    FPnlMestreCodigo: TPanel;
    FLbItemNome: TLabel;
    FPnlWrapItemNome: TPanel;
    FEdItemNome: TEdit;
    FLbItemDims: TLabel;
    FSeItemL: TSpinEdit;
    FSeItemA: TSpinEdit;
    FSeItemQtd: TSpinEdit;
    FSeItemMun: TSpinEdit;
    FLbItemDesc: TLabel;
    FPnlWrapItemDesc: TPanel;
    FEdItemDesc: TEdit;
    FBtnGerarCodigo: TSpeedButton;
    FPnlWrapCodigoGerado: TPanel;
    FEdCodigoGerado: TEdit;

    procedure AbrirNavegadorProc(const Url: string);
    function CriarWrapperEdit(AParent: TWinControl; out Ed: TEdit;
      const Placeholder: string; ReadOnlyFlag: Boolean = False): TPanel;
    function CriarLabelFixo(AParent: TWinControl; const Cap: string;
      Cor: TColor; Negrito: Boolean = False; AlturaFonte: Integer = -11): TLabel;
    function CriarCard(AParent: TWinControl; const Titulo: string; TagAccent: Integer): TPanel;
    procedure CarregarListaRetratosMestre;

    procedure PnlTopoPaint(Sender: TObject);
    procedure PbStatusPaint(Sender: TObject);
    procedure CardPaint(Sender: TObject);
    procedure WrapperPaint(Sender: TObject);
    procedure BotaoPaint(Sender: TObject);
    procedure ComboDarkDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);

    procedure BtnGoogleClick(Sender: TObject);
    procedure BtnConectarClick(Sender: TObject);
    procedure BtnSincronizarClick(Sender: TObject);
    procedure BtnAutoSyncClick(Sender: TObject);
    procedure BtnResgatarCodigoClick(Sender: TObject);
    procedure BtnEnviarFichaClick(Sender: TObject);
    procedure BtnBuscarPortraitClick(Sender: TObject);
    procedure BtnConvidarClick(Sender: TObject);
    procedure BtnImportarRetratoMestreClick(Sender: TObject);
    procedure BtnPushPortraitClick(Sender: TObject);
    procedure BtnGerarCodigoClick(Sender: TObject);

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
    procedure AtualizarReferenciaCobaia(ACobaia: TCobaia);
    procedure AplicarTema(const ATema: TTemaPersonagemOVS);
    procedure ProcessarTickLogin;
    procedure ExecutarSincronizacaoCompleta(Silencioso: Boolean = True);

    property AutoSync: Boolean read FAutoSync;
    property OnCobaiaAtualizada: TNotifyEvent read FOnCobaiaAtualizada write FOnCobaiaAtualizada;
    property OnConexaoMudou: TNotifyEvent read FOnConexaoMudou write FOnConexaoMudou;
  end;

implementation

function ColDarkBgC: TColor; inline; begin Result := RGBToColor(10, 11, 13); end;
function ColSidebarC: TColor; inline; begin Result := RGBToColor(15, 16, 19); end;
function ColCardC: TColor; inline; begin Result := RGBToColor(22, 23, 27); end;
function ColCardHdrC: TColor; inline; begin Result := RGBToColor(30, 31, 36); end;
function ColWellC: TColor; inline; begin Result := RGBToColor(11, 12, 14); end;
function ColHoverC: TColor; inline; begin Result := RGBToColor(39, 40, 46); end;
function ColBorderC: TColor; inline; begin Result := RGBToColor(46, 47, 54); end;
function ColBorderHiC: TColor; inline; begin Result := RGBToColor(78, 80, 88); end;
function ColTxtPrimC: TColor; inline; begin Result := RGBToColor(235, 232, 226); end;
function ColTxtMutC: TColor; inline; begin Result := RGBToColor(152, 150, 156); end;
function ColTxtDimC: TColor; inline; begin Result := RGBToColor(100, 99, 106); end;
function ColGreenC: TColor; inline; begin Result := RGBToColor(68, 184, 120); end;
function ColAmberC: TColor; inline; begin Result := RGBToColor(214, 146, 56); end;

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
  Result.Color := ColWellC;
  Result.Caption := '';
  Result.Height := 24;
  Result.OnPaint := @WrapperPaint;

  Ed := TEdit.Create(Self);
  Ed.Parent := Result;
  Ed.BorderStyle := bsNone;
  Ed.Color := ColWellC;
  Ed.Font.Name := 'Segoe UI';
  Ed.Font.Height := -11;
  Ed.Font.Color := ColTxtPrimC;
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
  Result.Font.Name := 'Segoe UI';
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
  Result.Color := ColCardC;
  Result.Caption := Titulo;
  Result.Tag := TagAccent;
  Result.DoubleBuffered := True;
  Result.OnPaint := @CardPaint;
end;

constructor TPanelCloudOVS.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  BevelOuter := bvNone;
  Caption := '';
  Color := ColDarkBgC;
  DoubleBuffered := True;

  FTema := ObterTemaPadraoEfugio;
  FCaminhosRetratos := TStringList.Create;
  FAutoSync := False;
  FLoginEmAndamento := False;
  FUltimoSyncTxt := '--';
  FCaminhoImportadoMestre := '';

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

  FPnlColEsq := TPanel.Create(Self);
  FPnlColEsq.Parent := FPnlBody;
  FPnlColEsq.BevelOuter := bvNone;
  FPnlColEsq.Color := ColDarkBgC;
  FPnlColEsq.Caption := '';

  FPnlColDir := TPanel.Create(Self);
  FPnlColDir.Parent := FPnlBody;
  FPnlColDir.BevelOuter := bvNone;
  FPnlColDir.Color := ColDarkBgC;
  FPnlColDir.Caption := '';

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

  FPnlCardFeed := CriarCard(FPnlColEsq, 'FEED DE ROLAGENS DA MESA', 0);
  FMmFeedRolagens := TMemo.Create(Self);
  FMmFeedRolagens.Parent := FPnlCardFeed;
  FMmFeedRolagens.ReadOnly := True;
  FMmFeedRolagens.ScrollBars := ssVertical;
  FMmFeedRolagens.BorderStyle := bsNone;
  FMmFeedRolagens.Color := ColWellC;
  FMmFeedRolagens.Font.Name := 'Consolas';
  FMmFeedRolagens.Font.Height := -11;
  FMmFeedRolagens.Font.Color := ColTxtPrimC;
  FMmFeedRolagens.Lines.Text := 'Aguardando conexão com a mesa para listar rolagens em tempo real...';

  // --- Coluna Direita (Aviso restrito ao Jogador) ---
  FPnlJogadorTrava := CriarCard(FPnlColDir, 'PAINEL DO MESTRE (ACESSO RESTRITO)', 1);
  FLbTravaTitulo := CriarLabelFixo(FPnlJogadorTrava, 'ACESSO EXCLUSIVO DO MESTRE', ColTxtPrimC, True, -13);
  FLbTravaMsg := CriarLabelFixo(FPnlJogadorTrava,
    'Painel restrito ao Mestre da mesa — jogadores não possuem acesso a controles administrativos ou segredos.' +
    LineEnding + LineEnding +
    'Para monitorar cobaias, enviar alterações ao vivo de portrait ou gerar códigos únicos anti-duplicação, conecte-se como Mestre proprietário da mesa.',
    ColTxtMutC, False, -11);
  FLbTravaMsg.WordWrap := True;

  // --- Coluna Direita (Painel do Mestre) ---
  FPnlMestreCard := TPanel.Create(Self);
  FPnlMestreCard.Parent := FPnlColDir;
  FPnlMestreCard.BevelOuter := bvNone;
  FPnlMestreCard.Color := ColDarkBgC;
  FPnlMestreCard.Caption := '';
  FPnlMestreCard.Visible := False;

  FPnlMestreConvite := CriarCard(FPnlMestreCard, 'MESTRE // CONVIDAR JOGADOR', 1);
  FLbConvite := CriarLabelFixo(FPnlMestreConvite, 'E-mail Google:', ColTxtMutC, True, -10);
  FPnlWrapConvite := CriarWrapperEdit(FPnlMestreConvite, FEdConviteEmail, 'jogador@gmail.com');
  FBtnConvidar := TSpeedButton.Create(Self);
  FBtnConvidar.Parent := FPnlMestreConvite;
  FBtnConvidar.Tag := 0;
  FBtnConvidar.Caption := 'Convidar';
  FBtnConvidar.Cursor := crHandPoint;
  FBtnConvidar.Flat := True;
  FBtnConvidar.OnPaint := @BotaoPaint;
  FBtnConvidar.OnClick := @BtnConvidarClick;
  FLbConviteStatus := CriarLabelFixo(FPnlMestreConvite, 'Convide o e-mail Google de cada jogador autorizado na mesa.', ColTxtDimC, False, -10);

  FPnlMestreCobaias := CriarCard(FPnlMestreCard, 'MESTRE // MONITOR DE COBAIAS & PORTRAIT AO VIVO', 1);
  FLbListaCobaias := TListBox.Create(Self);
  FLbListaCobaias.Parent := FPnlMestreCobaias;
  FLbListaCobaias.Color := ColWellC;
  FLbListaCobaias.Font.Name := 'Consolas';
  FLbListaCobaias.Font.Height := -11;
  FLbListaCobaias.Font.Color := ColTxtPrimC;

  FLbRetratoMestre := CriarLabelFixo(FPnlMestreCobaias, 'Retrato:', ColTxtMutC, True, -10);
  FCbRetratoMestre := TComboBox.Create(Self);
  FCbRetratoMestre.Parent := FPnlMestreCobaias;
  FCbRetratoMestre.Style := csOwnerDrawFixed;
  FCbRetratoMestre.Color := ColWellC;
  FCbRetratoMestre.Font.Name := 'Segoe UI';
  FCbRetratoMestre.Font.Height := -11;
  FCbRetratoMestre.Font.Color := ColTxtPrimC;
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
  FPnlWrapEstadoMestre := CriarWrapperEdit(FPnlMestreCobaias, FEdEstadoMestre, 'Ex.: Ferido, Insano, Ira...');

  FBtnPushPortrait := TSpeedButton.Create(Self);
  FBtnPushPortrait.Parent := FPnlMestreCobaias;
  FBtnPushPortrait.Tag := 1;
  FBtnPushPortrait.Caption := 'ATUALIZAR PORTRAIT DO JOGADOR';
  FBtnPushPortrait.Cursor := crHandPoint;
  FBtnPushPortrait.Flat := True;
  FBtnPushPortrait.OnPaint := @BotaoPaint;
  FBtnPushPortrait.OnClick := @BtnPushPortraitClick;
  FLbPortraitMestreStatus := CriarLabelFixo(FPnlMestreCobaias, 'Selecione uma cobaia acima para empurrar novo portrait na hora.', ColTxtDimC, False, -10);

  FPnlMestreCodigo := CriarCard(FPnlMestreCard, 'MESTRE // GERADOR DE CÓDIGO ÚNICO (ITEM)', 2);
  FLbItemNome := CriarLabelFixo(FPnlMestreCodigo, 'Item:', ColTxtMutC, True, -10);
  FPnlWrapItemNome := CriarWrapperEdit(FPnlMestreCodigo, FEdItemNome, 'Ex.: Soro Hemostático, Escopeta');
  FLbItemDims := CriarLabelFixo(FPnlMestreCodigo, 'L / A / Qtd / Mun:', ColTxtMutC, True, -10);

  FSeItemL := TSpinEdit.Create(Self); FSeItemL.Parent := FPnlMestreCodigo; FSeItemL.MinValue := 1; FSeItemL.MaxValue := 12; FSeItemL.Value := 2;
  FSeItemA := TSpinEdit.Create(Self); FSeItemA.Parent := FPnlMestreCodigo; FSeItemA.MinValue := 1; FSeItemA.MaxValue := 12; FSeItemA.Value := 1;
  FSeItemQtd := TSpinEdit.Create(Self); FSeItemQtd.Parent := FPnlMestreCodigo; FSeItemQtd.MinValue := 1; FSeItemQtd.MaxValue := 99; FSeItemQtd.Value := 1;
  FSeItemMun := TSpinEdit.Create(Self); FSeItemMun.Parent := FPnlMestreCodigo; FSeItemMun.MinValue := 0; FSeItemMun.MaxValue := 99; FSeItemMun.Value := 0;

  FSeItemL.Color := ColWellC; FSeItemL.Font.Color := ColTxtPrimC;
  FSeItemA.Color := ColWellC; FSeItemA.Font.Color := ColTxtPrimC;
  FSeItemQtd.Color := ColWellC; FSeItemQtd.Font.Color := ColTxtPrimC;
  FSeItemMun.Color := ColWellC; FSeItemMun.Font.Color := ColTxtPrimC;

  FLbItemDesc := CriarLabelFixo(FPnlMestreCodigo, 'Descrição:', ColTxtMutC, True, -10);
  FPnlWrapItemDesc := CriarWrapperEdit(FPnlMestreCodigo, FEdItemDesc, 'Descrição clínica/tática do equipamento...');

  FBtnGerarCodigo := TSpeedButton.Create(Self);
  FBtnGerarCodigo.Parent := FPnlMestreCodigo;
  FBtnGerarCodigo.Tag := 1;
  FBtnGerarCodigo.Caption := 'GERAR CÓDIGO ÚNICO';
  FBtnGerarCodigo.Cursor := crHandPoint;
  FBtnGerarCodigo.Flat := True;
  FBtnGerarCodigo.OnPaint := @BotaoPaint;
  FBtnGerarCodigo.OnClick := @BtnGerarCodigoClick;

  FPnlWrapCodigoGerado := CriarWrapperEdit(FPnlMestreCodigo, FEdCodigoGerado, 'OVS-XXXX-XXXX', True);
  FEdCodigoGerado.Font.Style := [fsBold];
  FEdCodigoGerado.Font.Color := ColAmberC;

  CarregarListaRetratosMestre;
  FInicializado := True;
  AtualizarEstadosBotoes;
  AtualizarLayout;
end;

destructor TPanelCloudOVS.Destroy;
begin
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
  Invalidate;
  FPnlTopo.Invalidate;
  FPbStatus.Invalidate;
  FPnlCardResgate.Invalidate;
  FPnlCardSync.Invalidate;
  FPnlCardFeed.Invalidate;
  FPnlJogadorTrava.Invalidate;
  FPnlMestreConvite.Invalidate;
  FPnlMestreCobaias.Invalidate;
  FPnlMestreCodigo.Invalidate;
end;

procedure TPanelCloudOVS.AtualizarEstadosBotoes;
var
  Logado, NaMesa, EhMestre: Boolean;
begin
  Logado := (FCliente <> nil) and FCliente.Sessao.Logado;
  NaMesa := (FCliente <> nil) and FCliente.ConectadoNaMesa;
  EhMestre := (FCliente <> nil) and FCliente.EhMestre and NaMesa;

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

  if FAutoSync then
    FBtnAutoSync.Caption := 'Auto-Sync: ON'
  else
    FBtnAutoSync.Caption := 'Auto-Sync: OFF';

  FPnlMestreCard.Visible := EhMestre;
  FPnlJogadorTrava.Visible := not EhMestre;

  if FCobaia <> nil then
    FLbStatusFicha.Caption := Format('Portrait Rev #%d  •  Último sync: %s', [FCobaia.RetratoRevisao, FUltimoSyncTxt]);

  FPbStatus.Invalidate;
  FPnlTopo.Invalidate;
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
  AtualizouPortrait: Boolean;
  MsgErr: string;
  Rolagens: TCloudRolagemArray;
  Fichas: TCloudFichaArray;
  i, SelIdx: Integer;
  SL: TStringList;
begin
  if (FCliente = nil) or (not FCliente.ConectadoNaMesa) then Exit;

  AtualizouPortrait := False;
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

  if FCliente.ListarRolagensMesa(FCliente.MesaAtualId, Rolagens, MsgErr) then
  begin
    SL := TStringList.Create;
    try
      if Length(Rolagens) = 0 then
        SL.Add('Nenhuma rolagem registrada nesta mesa ainda.')
      else
        for i := 0 to High(Rolagens) do
          SL.Add(Rolagens[i].Resumo);
      FMmFeedRolagens.Lines.Assign(SL);
    finally
      SL.Free;
    end;
  end;

  if FCliente.EhMestre then
  begin
    if FCliente.ListarFichasMesa(FCliente.MesaAtualId, Fichas, MsgErr) then
    begin
      SelIdx := FLbListaCobaias.ItemIndex;
      FFichasMesa := Fichas;
      FLbListaCobaias.Items.BeginUpdate;
      try
        FLbListaCobaias.Items.Clear;
        for i := 0 to High(FFichasMesa) do
          FLbListaCobaias.Items.Add(Format('%s (%s) | PV %d/%d | PS %d/%d | Rev#%d',
            [FFichasMesa[i].Nome, FFichasMesa[i].Jogador, FFichasMesa[i].VidaAtual,
             FFichasMesa[i].VidaMax, FFichasMesa[i].SanidadeAtual, FFichasMesa[i].SanidadeMax,
             FFichasMesa[i].RetratoRevisao]));
        if (SelIdx >= 0) and (SelIdx < FLbListaCobaias.Items.Count) then
          FLbListaCobaias.ItemIndex := SelIdx
        else if FLbListaCobaias.Items.Count > 0 then
          FLbListaCobaias.ItemIndex := 0;
      finally
        FLbListaCobaias.Items.EndUpdate;
      end;
    end;
  end;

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

procedure TPanelCloudOVS.BtnConvidarClick(Sender: TObject);
var
  MsgErr: string;
begin
  if FCliente = nil then Exit;
  if FCliente.ConvidarEmailMesa(FCliente.MesaAtualId, FEdConviteEmail.Text, MsgErr) then
  begin
    FLbConviteStatus.Font.Color := ColGreenC;
    FLbConviteStatus.Caption := 'Convidado: ' + LowerCase(Trim(FEdConviteEmail.Text));
    FEdConviteEmail.Text := '';
  end
  else
  begin
    FLbConviteStatus.Font.Color := FTema.CorAcentoTexto;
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
      FLbPortraitMestreStatus.Caption := 'Arquivo pronto: ' + ExtractFileName(FCaminhoImportadoMestre);
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TPanelCloudOVS.BtnPushPortraitClick(Sender: TObject);
var
  Idx: Integer;
  AlvoUid, Cam, MsgErr: string;
begin
  if FCliente = nil then Exit;
  Idx := FLbListaCobaias.ItemIndex;
  if (Idx < 0) or (Idx > High(FFichasMesa)) then
  begin
    FLbPortraitMestreStatus.Caption := 'Selecione uma cobaia na lista.';
    Exit;
  end;
  AlvoUid := FFichasMesa[Idx].OwnerId;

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
    FLbPortraitMestreStatus.Caption := 'Portrait enviado ao vivo para ' + FFichasMesa[Idx].Nome + '!';
    ExecutarSincronizacaoCompleta(True);
  end
  else
  begin
    FLbPortraitMestreStatus.Font.Color := FTema.CorAcentoTexto;
    FLbPortraitMestreStatus.Caption := MsgErr;
  end;
end;

procedure TPanelCloudOVS.BtnGerarCodigoClick(Sender: TObject);
var
  Cod, MsgErr: string;
begin
  if FCliente = nil then Exit;
  if Trim(FEdItemNome.Text) = '' then
  begin
    FEdCodigoGerado.Text := 'Informe o nome do item';
    Exit;
  end;
  if FCliente.GerarCodigoItemUnico(FCliente.MesaAtualId, FEdItemNome.Text, FEdItemDesc.Text, '',
    FSeItemL.Value, FSeItemA.Value, FSeItemQtd.Value, FSeItemMun.Value, FSeItemMun.Value,
    Integer(RGBToColor(110, 48, 52)), Cod, MsgErr) then
    FEdCodigoGerado.Text := Cod
  else
    FEdCodigoGerado.Text := 'Erro: ' + Copy(MsgErr, 1, 40);
end;

procedure TPanelCloudOVS.AtualizarLayout;
var
  Compacto: Boolean;
  AvailW, ColW, ColEsqH, ColDirH, BodyH, Gap: Integer;
  CardW: Integer;
begin
  if (not FInicializado) or FAtualizandoLayout then Exit;
  FAtualizandoLayout := True;
  try
    Compacto := Width < 920;
    if Compacto then
    begin
      if FPnlTopo.Height <> 84 then FPnlTopo.Height := 84;
      FPbStatus.SetBounds(10, 8, Max(140, Width - 280), 30);
      FBtnGoogle.SetBounds(Max(160, Width - 262), 8, 142, 30);
      FBtnAutoSync.SetBounds(Max(310, Width - 114), 8, 104, 30);

      FLbMesa.SetBounds(10, 50, 42, 20);
      FPnlWrapMesa.SetBounds(54, 46, Max(120, Width - 294), 26);
      FBtnConectar.SetBounds(Max(182, Width - 232), 46, 112, 26);
      FBtnSincronizar.SetBounds(Max(298, Width - 114), 46, 104, 26);
    end
    else if Width >= 1000 then
    begin
      if FPnlTopo.Height <> 52 then FPnlTopo.Height := 52;
      FPbStatus.SetBounds(12, 11, Max(180, Width - 694), 30);
      FBtnGoogle.SetBounds(Width - 672, 11, 138, 30);
      FLbMesa.SetBounds(Width - 526, 16, 40, 20);
      FPnlWrapMesa.SetBounds(Width - 482, 13, 142, 26);
      FBtnConectar.SetBounds(Width - 334, 11, 110, 30);
      FBtnSincronizar.SetBounds(Width - 218, 11, 92, 30);
      FBtnAutoSync.SetBounds(Width - 120, 11, 108, 30);
    end
    else
    begin
      if FPnlTopo.Height <> 52 then FPnlTopo.Height := 52;
      FPbStatus.SetBounds(12, 11, Max(180, Width - 624), 30);
      FBtnGoogle.SetBounds(Max(200, Width - 604), 11, 138, 30);
      FLbMesa.SetBounds(Max(340, Width - 458), 16, 42, 20);
      FPnlWrapMesa.SetBounds(Max(384, Width - 414), 13, 140, 26);
      FBtnConectar.SetBounds(Max(530, Width - 268), 11, 108, 30);
      FBtnSincronizar.SetBounds(Max(644, Width - 154), 11, 76, 30);
      FBtnAutoSync.SetBounds(Max(724, Width - 74), 11, 64, 30);
    end;

    AvailW := Max(620, FSbBody.ClientWidth);
    Gap := 12;
    ColW := (AvailW - 3 * Gap) div 2;
    CardW := Max(280, ColW);

    // Coluna Esquerda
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

    FPnlCardFeed.SetBounds(0, 276, CardW, 240);
    FMmFeedRolagens.SetBounds(10, 36, CardW - 20, 194);
    ColEsqH := 526;

    // Coluna Direita
    FPnlJogadorTrava.SetBounds(0, 0, CardW, 220);
    FLbTravaTitulo.SetBounds(14, 42, CardW - 28, 22);
    FLbTravaMsg.SetBounds(14, 72, CardW - 28, 132);

    FPnlMestreCard.SetBounds(0, 0, CardW, 526);
    FPnlMestreConvite.SetBounds(0, 0, CardW, 96);
    FLbConvite.SetBounds(12, 36, 86, 18);
    FPnlWrapConvite.SetBounds(102, 34, Max(90, CardW - 202), 24);
    FBtnConvidar.SetBounds(CardW - 92, 32, 80, 28);
    FLbConviteStatus.SetBounds(12, 66, CardW - 24, 20);

    FPnlMestreCobaias.SetBounds(0, 108, CardW, 232);
    FLbListaCobaias.SetBounds(10, 34, CardW - 20, 82);
    FLbRetratoMestre.SetBounds(12, 124, 52, 18);
    FCbRetratoMestre.SetBounds(68, 122, Max(90, CardW - 144), 24);
    FBtnImportarRetratoMestre.SetBounds(CardW - 68, 122, 56, 24);
    FLbEstadoMestre.SetBounds(12, 154, 52, 18);
    FPnlWrapEstadoMestre.SetBounds(68, 152, CardW - 80, 24);
    FBtnPushPortrait.SetBounds(12, 182, CardW - 24, 28);
    FLbPortraitMestreStatus.SetBounds(12, 212, CardW - 24, 16);

    FPnlMestreCodigo.SetBounds(0, 352, CardW, 174);
    FLbItemNome.SetBounds(12, 36, 36, 18);
    FPnlWrapItemNome.SetBounds(52, 34, CardW - 64, 24);
    FLbItemDims.SetBounds(12, 66, 96, 18);
    FSeItemL.SetBounds(112, 63, 44, 24);
    FSeItemA.SetBounds(160, 63, 44, 24);
    FSeItemQtd.SetBounds(208, 63, 46, 24);
    FSeItemMun.SetBounds(258, 63, 46, 24);
    FLbItemDesc.SetBounds(12, 95, 62, 18);
    FPnlWrapItemDesc.SetBounds(78, 93, CardW - 90, 24);
    FBtnGerarCodigo.SetBounds(12, 128, (CardW - 32) div 2, 30);
    FPnlWrapCodigoGerado.SetBounds(20 + (CardW - 32) div 2, 131, (CardW - 32) div 2, 24);

    if FPnlMestreCard.Visible then
      ColDirH := 526
    else
      ColDirH := 230;

    BodyH := Max(Max(ColEsqH, ColDirH) + 20, FSbBody.ClientHeight);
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
begin
  with FPnlTopo.Canvas do
  begin
    Brush.Color := ColSidebarC;
    FillRect(0, 0, FPnlTopo.Width, FPnlTopo.Height);
    Pen.Color := ColBorderC;
    MoveTo(0, FPnlTopo.Height - 1);
    LineTo(FPnlTopo.Width, FPnlTopo.Height - 1);
  end;
end;

procedure TPanelCloudOVS.PbStatusPaint(Sender: TObject);
var
  W, H: Integer;
  Txt: string;
  ColBdr, ColTxt: TColor;
  TS: TTextStyle;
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

  with FPbStatus.Canvas do
  begin
    Brush.Color := ColWellC;
    Pen.Color := ColBdr;
    Rectangle(0, 0, W, H);
    Brush.Color := ColBdr;
    FillRect(Classes.Rect(1, 1, 4, H - 1));
    Brush.Style := bsClear;
    Font.Name := 'Segoe UI';
    Font.Height := -11;
    Font.Style := [fsBold];
    Font.Color := ColTxt;
    TS := TextStyle;
    TS.Alignment := taLeftJustify;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;
    TextRect(Classes.Rect(10, 0, W - 6, H), 10, 0, Txt, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TPanelCloudOVS.CardPaint(Sender: TObject);
var
  P: TPanel;
  W, H: Integer;
  Accent: TColor;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  W := P.ClientWidth;
  H := P.ClientHeight;
  case P.Tag of
    1: Accent := FTema.CorAcentoVivo;
    2: Accent := ColAmberC;
  else
    Accent := ColBorderHiC;
  end;

  with P.Canvas do
  begin
    Brush.Color := ColCardC;
    FillRect(0, 0, W, H);
    Brush.Color := ColCardHdrC;
    FillRect(1, 1, W - 1, 26);
    Brush.Color := Accent;
    FillRect(1, 1, 4, 26);
    Pen.Color := ColBorderC;
    MoveTo(1, 26);
    LineTo(W - 1, 26);
    Brush.Style := bsClear;
    Rectangle(0, 0, W, H);
    Font.Name := 'Segoe UI';
    Font.Height := -11;
    Font.Style := [fsBold];
    Font.Color := ColTxtPrimC;
    TextOut(10, 6, P.Caption);
    Brush.Style := bsSolid;
  end;
end;

procedure TPanelCloudOVS.WrapperPaint(Sender: TObject);
var
  P: TPanel;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  with P.Canvas do
  begin
    Brush.Color := ColWellC;
    Pen.Color := ColBorderHiC;
    Rectangle(0, 0, P.Width, P.Height);
  end;
end;

procedure TPanelCloudOVS.BotaoPaint(Sender: TObject);
var
  Btn: TSpeedButton;
  IsHover, IsAtivo: Boolean;
  FillCol, BdrCol, TxtCol: TColor;
  TS: TTextStyle;
  Pt: TPoint;
begin
  if not (Sender is TSpeedButton) then Exit;
  Btn := TSpeedButton(Sender);
  Pt := Btn.ScreenToClient(Mouse.CursorPos);
  IsHover := Btn.Enabled and PtInRect(Btn.ClientRect, Pt);
  IsAtivo := (Btn.Tag = 4) and FAutoSync;

  if not Btn.Enabled then
  begin
    FillCol := ColWellC;
    BdrCol := ColBorderC;
    TxtCol := ColTxtDimC;
  end
  else if (Btn.Tag = 1) or IsAtivo then
  begin
    if IsHover then
      FillCol := MisturarCorTema(FTema.CorAcentoEscuro, FTema.CorAcento, 0.45)
    else
      FillCol := MisturarCorTema(FTema.CorAcentoEscuro, FTema.CorAcento, 0.25);
    BdrCol := FTema.CorAcentoVivo;
    TxtCol := ColTxtPrimC;
  end
  else if Btn.Tag = 3 then
  begin
    if IsHover then
      FillCol := MisturarCorTema(ColCardHdrC, ColGreenC, 0.30)
    else
      FillCol := MisturarCorTema(ColCardHdrC, ColGreenC, 0.16);
    BdrCol := ColGreenC;
    TxtCol := ColTxtPrimC;
  end
  else
  begin
    if IsHover then FillCol := ColHoverC else FillCol := ColCardHdrC;
    BdrCol := ColBorderHiC;
    TxtCol := ColTxtPrimC;
  end;

  with Btn.Canvas do
  begin
    Brush.Color := FillCol;
    Pen.Color := BdrCol;
    Rectangle(0, 0, Btn.Width, Btn.Height);
    Brush.Style := bsClear;
    Font.Name := 'Segoe UI';
    Font.Height := -11;
    Font.Style := [fsBold];
    Font.Color := TxtCol;
    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;
    TextRect(Classes.Rect(4, 0, Btn.Width - 4, Btn.Height), 4, 0, Btn.Caption, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TPanelCloudOVS.ComboDarkDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  CB: TComboBox;
  TS: TTextStyle;
begin
  if not (Control is TComboBox) then Exit;
  CB := TComboBox(Control);
  with CB.Canvas do
  begin
    if odSelected in State then
      Brush.Color := MisturarCorTema(ColCardHdrC, FTema.CorAcento, 0.35)
    else
      Brush.Color := ColWellC;
    FillRect(ARect);
    Brush.Style := bsClear;
    Font.Name := 'Segoe UI';
    Font.Height := -11;
    Font.Style := [];
    Font.Color := ColTxtPrimC;
    TS := TextStyle;
    TS.Alignment := taLeftJustify;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    if (Index >= 0) and (Index < CB.Items.Count) then
      TextRect(ARect, ARect.Left + 6, ARect.Top, CB.Items[Index], TS);
    Brush.Style := bsSolid;
  end;
end;

end.
