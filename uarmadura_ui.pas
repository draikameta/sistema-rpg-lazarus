unit uarmadura_ui;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Types, Math, Controls, ExtCtrls, StdCtrls, Spin, Buttons,
  Graphics, LCLType, LCLIntf, LazUTF8, Ucore, utemas_personagem, utokens_visual;

type
  TPresetPecaArmadura = record
    Nome: string;
    CON, PER, COR, FIS, CRB: Integer;
    Obs: string;
  end;

  { TPanelArmaduraOVS }

  TPanelArmaduraOVS = class(TPanel)
  private
    FCobaia: TCobaia;
    FTema: TTemaPersonagemOVS;
    FInicializado: Boolean;
    FAtualizandoLayout: Boolean;
    FSincronizandoEditor: Boolean;

    FZonaSel: TZonaArmadura;
    FZonaHover: Integer; // -1 = nenhuma, 0..5 = Ord(TZonaArmadura)
    FEstadoPending: TEstadoArmadura;
    FPresetsAtuais: array of TPresetPecaArmadura;

    FSlotRects: array[TZonaArmadura] of TRect;
    FBodyRects: array[TZonaArmadura] of TRect;
    FBufCorpo: TBitmap;

    FPnlTopo: TPanel;
    FBtnVoltarMaleta: TSpeedButton;
    FLbTituloTopo: TLabel;
    FLbLegendaTopo: TLabel;

    FPnlCorpoArea: TPanel;
    FPbCorpo: TPaintBox;

    FPnlEditor: TPanel;
    FPnlCardEditor: TPanel;
    FLbEstado: TLabel;
    FBtnEstIntacta: TSpeedButton;
    FBtnEstDanificada: TSpeedButton;
    FBtnEstDestruida: TSpeedButton;
    FLbPreset: TLabel;
    FCbPreset: TComboBox;
    FLbNome: TLabel;
    FPnlWrapNome: TPanel;
    FEdNome: TEdit;
    FLbBonus: TLabel;
    FLbSeCON, FLbSePER, FLbSeCOR, FLbSeFIS, FLbSeCRB: TLabel;
    FSeCON, FSePER, FSeCOR, FSeFIS, FSeCRB: TSpinEdit;
    FLbEfetivo: TLabel;
    FLbObs: TLabel;
    FPnlWrapObs: TPanel;
    FEdObs: TEdit;
    FBtnAplicar: TSpeedButton;
    FBtnRemover: TSpeedButton;
    FLbStatusEditor: TLabel;

    FPnlCardRegras: TPanel;
    FLbRegrasTxt: TLabel;

    FOnArmaduraAlterada: TNotifyEvent;
    FOnVoltarMaleta: TNotifyEvent;

    function CriarWrapperEdit(AParent: TWinControl; out Ed: TEdit;
      const Placeholder: string): TPanel;
    function CriarLabelFixo(AParent: TWinControl; const Cap: string;
      Cor: TColor; Negrito: Boolean = False; AlturaFonte: Integer = -10): TLabel;
    function CriarCard(AParent: TWinControl; TagAccent: Integer): TPanel;
    function CriarSpinBonus(AParent: TWinControl): TSpinEdit;

    procedure CarregarPresetsZona(Zona: TZonaArmadura);
    procedure CarregarEditorDaZona;
    procedure AtualizarLabelEfetivo;
    procedure NotificarAlteracao;
    function HitTestZona(X, Y: Integer): Integer;

    procedure PnlTopoPaint(Sender: TObject);
    procedure CardPaint(Sender: TObject);
    procedure WrapperPaint(Sender: TObject);
    procedure BotaoPaint(Sender: TObject);
    procedure ComboDarkDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure PbCorpoPaint(Sender: TObject);
    procedure PbCorpoMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PbCorpoMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure PbCorpoMouseLeave(Sender: TObject);

    procedure BtnVoltarMaletaClick(Sender: TObject);
    procedure BtnEstadoClick(Sender: TObject);
    procedure CbPresetChange(Sender: TObject);
    procedure SpinBonusChange(Sender: TObject);
    procedure BtnAplicarClick(Sender: TObject);
    procedure BtnRemoverClick(Sender: TObject);
  protected
    procedure Resize; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Configurar(ACobaia: TCobaia);
    procedure AtualizarDados;
    procedure AplicarTema(const ATema: TTemaPersonagemOVS);
    procedure AtualizarLayout;
    procedure CarregarDemoArmaduras;

    property OnArmaduraAlterada: TNotifyEvent read FOnArmaduraAlterada write FOnArmaduraAlterada;
    property OnVoltarMaleta: TNotifyEvent read FOnVoltarMaleta write FOnVoltarMaleta;
  end;

implementation

const
  ColBgArm       = $000E0C0B; // RGB(11,12,14)
  ColWellArm     = $000D0B0A; // RGB(10,11,13)
  ColCardArm     = $00171514; // RGB(20,21,23)
  ColCardHdrArm  = $00201C1B; // RGB(27,28,32)
  ColAcoArm      = $003C3734; // RGB(52,55,60)
  ColAcoClaro    = $005A534F; // RGB(79,83,90)
  ColOsso        = $00E0E4E8; // RGB(232,228,224)
  ColTxtMut      = $00A8A3A0; // RGB(160,163,168)
  ColTxtDim      = $007C7672; // RGB(114,118,124)

  ColCrim        = $00221C8E; // RGB(142,28,34)
  ColCrimVivo    = $002E24BC; // RGB(188,36,46)
  ColCrimEscuro  = $00141054; // RGB(84,16,20)

  ColIntactaFill = $002C3E1C; // RGB(28,62,44)
  ColIntactaBdr  = $006C9A4A; // RGB(74,154,108)
  ColDanifFill   = $0014344A; // RGB(74,52,20)
  ColDanifBdr    = $00348EC4; // RGB(196,142,52)
  ColDestrFill   = $0016124C; // RGB(76,18,22)
  ColDestrBdr    = $002E28BA; // RGB(186,40,46)
  ColVazioFill   = $00221C1A; // RGB(26,28,34)
  ColVazioBdr    = $00443A36; // RGB(54,58,68)

  ColSanAzul     = $00BA9668; // RGB(104,150,186)

function TPanelArmaduraOVS.CriarWrapperEdit(AParent: TWinControl; out Ed: TEdit;
  const Placeholder: string): TPanel;
begin
  Result := TPanel.Create(Self);
  Result.Parent := AParent;
  Result.BevelOuter := bvNone;
  Result.Color := ColWellArm;
  Result.Caption := '';
  Result.DoubleBuffered := True;
  Result.OnPaint := @WrapperPaint;

  Ed := TEdit.Create(Self);
  Ed.Parent := Result;
  Ed.BorderStyle := bsNone;
  Ed.Color := ColWellArm;
  Ed.Font.Name := FonteNome(fpTexto);
  Ed.Font.Height := -11;
  Ed.Font.Color := ColOsso;
  Ed.TextHint := Placeholder;
  Ed.Align := alClient;
  Ed.BorderSpacing.Around := 4;
end;

function TPanelArmaduraOVS.CriarLabelFixo(AParent: TWinControl; const Cap: string;
  Cor: TColor; Negrito: Boolean = False; AlturaFonte: Integer = -10): TLabel;
begin
  Result := TLabel.Create(Self);
  Result.Parent := AParent;
  Result.AutoSize := False;
  Result.Transparent := True;
  Result.Caption := Cap;
  Result.Font.Name := FonteNome(fpTexto);
  Result.Font.Height := AlturaFonte;
  Result.Font.Color := Cor;
  if Negrito then
    Result.Font.Style := [fsBold]
  else
    Result.Font.Style := [];
  Result.Layout := tlCenter;
end;

function TPanelArmaduraOVS.CriarCard(AParent: TWinControl; TagAccent: Integer): TPanel;
begin
  Result := TPanel.Create(Self);
  Result.Parent := AParent;
  Result.BevelOuter := bvNone;
  Result.Caption := '';
  Result.Color := ColCardArm;
  Result.DoubleBuffered := True;
  Result.Tag := TagAccent;
  Result.OnPaint := @CardPaint;
end;

function TPanelArmaduraOVS.CriarSpinBonus(AParent: TWinControl): TSpinEdit;
begin
  Result := TSpinEdit.Create(Self);
  Result.Parent := AParent;
  Result.MinValue := 0;
  Result.MaxValue := 15;
  Result.Value := 0;
  Result.Color := ColWellArm;
  Result.Font.Name := FonteNome(fpTexto);
  Result.Font.Height := -11;
  Result.Font.Color := ColOsso;
  Result.OnChange := @SpinBonusChange;
end;

constructor TPanelArmaduraOVS.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  BevelOuter := bvNone;
  Caption := '';
  Color := ColBgArm;
  DoubleBuffered := True;

  FTema := ObterTemaPadraoEfugio;
  FZonaSel := zaTronco;
  FZonaHover := -1;
  FEstadoPending := eaIntacta;
  FPresetsAtuais := nil;
  FBufCorpo := TBitmap.Create;

  // Barra superior
  FPnlTopo := TPanel.Create(Self);
  FPnlTopo.Parent := Self;
  FPnlTopo.Align := alTop;
  FPnlTopo.Height := 46;
  FPnlTopo.BevelOuter := bvNone;
  FPnlTopo.Caption := '';
  FPnlTopo.Color := ColCardHdrArm;
  FPnlTopo.DoubleBuffered := True;
  FPnlTopo.OnPaint := @PnlTopoPaint;

  FBtnVoltarMaleta := TSpeedButton.Create(Self);
  FBtnVoltarMaleta.Parent := FPnlTopo;
  FBtnVoltarMaleta.Tag := 0;
  FBtnVoltarMaleta.Caption := '← VOLTAR À MALETA';
  FBtnVoltarMaleta.Cursor := crHandPoint;
  FBtnVoltarMaleta.Flat := True;
  FBtnVoltarMaleta.OnPaint := @BotaoPaint;
  FBtnVoltarMaleta.OnClick := @BtnVoltarMaletaClick;

  FLbTituloTopo := CriarLabelFixo(FPnlTopo,
    'SISTEMA DE ARMADURAS ANATÔMICAS // 6 ZONAS (OVS)', ColOsso, True, -11);

  FLbLegendaTopo := CriarLabelFixo(FPnlTopo,
    'INTACTA 100%  •  DANIFICADA 50%  •  DESTRUÍDA 0%', ColTxtMut, True, -9);
  FLbLegendaTopo.Alignment := taRightJustify;

  // Área do blueprint anatômico (esquerda/centro)
  FPnlCorpoArea := TPanel.Create(Self);
  FPnlCorpoArea.Parent := Self;
  FPnlCorpoArea.BevelOuter := bvNone;
  FPnlCorpoArea.Caption := '';
  FPnlCorpoArea.Color := ColBgArm;
  FPnlCorpoArea.DoubleBuffered := True;

  FPbCorpo := TPaintBox.Create(Self);
  FPbCorpo.Parent := FPnlCorpoArea;
  FPbCorpo.Align := alClient;
  FPbCorpo.Cursor := crHandPoint;
  FPbCorpo.OnPaint := @PbCorpoPaint;
  FPbCorpo.OnMouseDown := @PbCorpoMouseDown;
  FPbCorpo.OnMouseMove := @PbCorpoMouseMove;
  FPbCorpo.OnMouseLeave := @PbCorpoMouseLeave;

  // Painel direito — Inspetor de Zona
  FPnlEditor := TPanel.Create(Self);
  FPnlEditor.Parent := Self;
  FPnlEditor.BevelOuter := bvNone;
  FPnlEditor.Caption := '';
  FPnlEditor.Color := ColBgArm;
  FPnlEditor.DoubleBuffered := True;

  FPnlCardEditor := CriarCard(FPnlEditor, 1);

  FLbEstado := CriarLabelFixo(FPnlCardEditor, 'ESTADO DA PEÇA:', ColTxtMut, True, -10);

  FBtnEstIntacta := TSpeedButton.Create(Self);
  FBtnEstIntacta.Parent := FPnlCardEditor;
  FBtnEstIntacta.Tag := 10;
  FBtnEstIntacta.Caption := 'INTACTA';
  FBtnEstIntacta.Cursor := crHandPoint;
  FBtnEstIntacta.Flat := True;
  FBtnEstIntacta.OnPaint := @BotaoPaint;
  FBtnEstIntacta.OnClick := @BtnEstadoClick;

  FBtnEstDanificada := TSpeedButton.Create(Self);
  FBtnEstDanificada.Parent := FPnlCardEditor;
  FBtnEstDanificada.Tag := 11;
  FBtnEstDanificada.Caption := 'DANIFICADA';
  FBtnEstDanificada.Cursor := crHandPoint;
  FBtnEstDanificada.Flat := True;
  FBtnEstDanificada.OnPaint := @BotaoPaint;
  FBtnEstDanificada.OnClick := @BtnEstadoClick;

  FBtnEstDestruida := TSpeedButton.Create(Self);
  FBtnEstDestruida.Parent := FPnlCardEditor;
  FBtnEstDestruida.Tag := 12;
  FBtnEstDestruida.Caption := 'DESTRUÍDA';
  FBtnEstDestruida.Cursor := crHandPoint;
  FBtnEstDestruida.Flat := True;
  FBtnEstDestruida.OnPaint := @BotaoPaint;
  FBtnEstDestruida.OnClick := @BtnEstadoClick;

  FLbPreset := CriarLabelFixo(FPnlCardEditor, 'PRESET RÁPIDO:', ColTxtMut, True, -10);
  FCbPreset := TComboBox.Create(Self);
  FCbPreset.Parent := FPnlCardEditor;
  FCbPreset.Style := csOwnerDrawFixed;
  FCbPreset.Color := ColWellArm;
  FCbPreset.Font.Name := FonteNome(fpTexto);
  FCbPreset.Font.Height := -11;
  FCbPreset.Font.Color := ColOsso;
  FCbPreset.ItemHeight := 20;
  FCbPreset.OnDrawItem := @ComboDarkDrawItem;
  FCbPreset.OnChange := @CbPresetChange;

  FLbNome := CriarLabelFixo(FPnlCardEditor, 'NOME DA PEÇA:', ColTxtMut, True, -10);
  FPnlWrapNome := CriarWrapperEdit(FPnlCardEditor, FEdNome, 'Ex: Colete Balístico, Sobretudo...');

  FLbBonus := CriarLabelFixo(FPnlCardEditor, 'BÔNUS DA PEÇA (QUANDO INTACTA):', ColTxtMut, True, -10);
  FLbSeCON := CriarLabelFixo(FPnlCardEditor, 'CON', ColOsso, True, -9); FLbSeCON.Alignment := taCenter;
  FLbSePER := CriarLabelFixo(FPnlCardEditor, 'PER', ColOsso, True, -9); FLbSePER.Alignment := taCenter;
  FLbSeCOR := CriarLabelFixo(FPnlCardEditor, 'COR', ColOsso, True, -9); FLbSeCOR.Alignment := taCenter;
  FLbSeFIS := CriarLabelFixo(FPnlCardEditor, 'FIS', ColOsso, True, -9); FLbSeFIS.Alignment := taCenter;
  FLbSeCRB := CriarLabelFixo(FPnlCardEditor, 'CRB', ColSanAzul, True, -9); FLbSeCRB.Alignment := taCenter;

  FSeCON := CriarSpinBonus(FPnlCardEditor);
  FSePER := CriarSpinBonus(FPnlCardEditor);
  FSeCOR := CriarSpinBonus(FPnlCardEditor);
  FSeFIS := CriarSpinBonus(FPnlCardEditor);
  FSeCRB := CriarSpinBonus(FPnlCardEditor);

  FLbEfetivo := CriarLabelFixo(FPnlCardEditor, 'Efetivo: sem bônus ativo.', ColIntactaBdr, True, -10);

  FLbObs := CriarLabelFixo(FPnlCardEditor, 'OBSERVAÇÃO / PROCEDÊNCIA:', ColTxtMut, True, -10);
  FPnlWrapObs := CriarWrapperEdit(FPnlCardEditor, FEdObs, 'Origem, remendos ou dano narrativo...');

  FBtnAplicar := TSpeedButton.Create(Self);
  FBtnAplicar.Parent := FPnlCardEditor;
  FBtnAplicar.Tag := 5;
  FBtnAplicar.Caption := 'APLICAR NA ZONA';
  FBtnAplicar.Cursor := crHandPoint;
  FBtnAplicar.Flat := True;
  FBtnAplicar.OnPaint := @BotaoPaint;
  FBtnAplicar.OnClick := @BtnAplicarClick;

  FBtnRemover := TSpeedButton.Create(Self);
  FBtnRemover.Parent := FPnlCardEditor;
  FBtnRemover.Tag := 0;
  FBtnRemover.Caption := 'REMOVER PEÇA';
  FBtnRemover.Cursor := crHandPoint;
  FBtnRemover.Flat := True;
  FBtnRemover.OnPaint := @BotaoPaint;
  FBtnRemover.OnClick := @BtnRemoverClick;

  FLbStatusEditor := CriarLabelFixo(FPnlCardEditor,
    'Clique no boneco ou nos cartões à esquerda para alternar zonas.', ColTxtDim, False, -9);
  FLbStatusEditor.WordWrap := True;

  // Card 2 — Regras
  FPnlCardRegras := CriarCard(FPnlEditor, 2);
  FLbRegrasTxt := CriarLabelFixo(FPnlCardRegras,
    '• INTACTA: concede 100% dos bônus da peça.' + LineEnding +
    '• DANIFICADA: concede 50% (arredondado p/ baixo).' + LineEnding +
    '• DESTRUÍDA: concede 0% — requer reparo ou troca.' + LineEnding +
    '• Os bônus somam automaticamente à Armadura Base' + LineEnding +
    '  ao aplicar dano no painel "TRAUMA CLÍNICO".' + LineEnding +
    '• Desgaste de armas brancas (d100 = 100) fica p/ próxima etapa.',
    ColTxtMut, False, -10);
  FLbRegrasTxt.WordWrap := True;
  FLbRegrasTxt.Layout := tlTop;

  CarregarPresetsZona(FZonaSel);
  FInicializado := True;
  AtualizarLayout;
  AtualizarDados;
end;

destructor TPanelArmaduraOVS.Destroy;
begin
  FBufCorpo.Free;
  inherited Destroy;
end;

procedure TPanelArmaduraOVS.Configurar(ACobaia: TCobaia);
begin
  FCobaia := ACobaia;
  AtualizarDados;
end;

procedure TPanelArmaduraOVS.AplicarTema(const ATema: TTemaPersonagemOVS);
begin
  FTema := ATema;
  Color := MisturarCorTema(ColBgArm, FTema.CorFundoTinta, FTema.IntensidadeFundo);
  FPnlCorpoArea.Color := Color;
  FPnlEditor.Color := Color;
  Invalidate;
  FPnlTopo.Invalidate;
  FPbCorpo.Invalidate;
  FPnlCardEditor.Invalidate;
  FPnlCardRegras.Invalidate;
end;

procedure TPanelArmaduraOVS.CarregarPresetsZona(Zona: TZonaArmadura);

  procedure AddP(const ANome: string; ACON, APER, ACOR, AFIS, ACRB: Integer; const AObs: string);
  var
    N: Integer;
  begin
    N := Length(FPresetsAtuais);
    SetLength(FPresetsAtuais, N + 1);
    FPresetsAtuais[N].Nome := ANome;
    FPresetsAtuais[N].CON := ACON;
    FPresetsAtuais[N].PER := APER;
    FPresetsAtuais[N].COR := ACOR;
    FPresetsAtuais[N].FIS := AFIS;
    FPresetsAtuais[N].CRB := ACRB;
    FPresetsAtuais[N].Obs := AObs;
  end;

var
  i: Integer;
begin
  FPresetsAtuais := nil;
  case Zona of
    zaCabeca:
      begin
        AddP('Máscara de Gás', 1, 1, 0, 2, 0, 'Vedação facial e filtro respiratório.');
        AddP('Capacete Militar', 3, 2, 2, 0, 0, 'Casco de aço estampado OVS.');
        AddP('Gorro Grosso', 1, 0, 0, 1, 0, 'Proteção térmica básica.');
      end;
    zaTronco:
      begin
        AddP('Colete Balístico', 2, 4, 2, 0, 0, 'Placas frontais desgastadas.');
        AddP('Sobretudo Russo', 1, 1, 2, 1, 0, 'Tecido pesado contra frio e lâminas.');
        AddP('Jaqueta de Couro', 1, 0, 2, 0, 0, 'Couro curtido resistente a rasgo.');
      end;
    zaBracoEsq, zaBracoDir:
      begin
        AddP('Braçadeira Improvisada', 1, 0, 2, 0, 0, 'Tiras de couro e chapa fina.');
        AddP('Manga Reforçada', 0, 1, 1, 0, 0, 'Costura dupla no antebraço.');
        AddP('Luva de Couro', 1, 0, 1, 1, 0, 'Proteção para manuseio e frio.');
      end;
    zaPernas:
      begin
        AddP('Calça Tática', 1, 1, 1, 0, 0, 'Bolsos reforçados e tecido grosso.');
        AddP('Joelheiras Reforçadas', 2, 0, 1, 0, 0, 'Proteção de impacto nas articulações.');
      end;
    zaPes:
      begin
        AddP('Coturno Militar', 1, 0, 1, 1, 0, 'Biqueira rígida e solado grosso.');
        AddP('Botas Isolantes', 1, 0, 0, 2, 0, 'Borracha vedada para áreas alagadas.');
      end;
  end;

  FCbPreset.Items.BeginUpdate;
  try
    FCbPreset.Items.Clear;
    FCbPreset.Items.Add('(Personalizado / livre)');
    for i := 0 to High(FPresetsAtuais) do
      FCbPreset.Items.Add(FPresetsAtuais[i].Nome);
    FCbPreset.ItemIndex := 0;
  finally
    FCbPreset.Items.EndUpdate;
  end;
end;

procedure TPanelArmaduraOVS.CarregarEditorDaZona;
var
  P: TPecaArmadura;
begin
  FSincronizandoEditor := True;
  try
    CarregarPresetsZona(FZonaSel);
    if FCobaia <> nil then
      P := FCobaia.ObterPecaArmadura(FZonaSel)
    else
    begin
      P.Nome := '';
      P.Estado := eaIntacta;
      P.CON := 0; P.PER := 0; P.COR := 0; P.FIS := 0; P.CRB := 0;
      P.Observacao := '';
    end;

    FEstadoPending := P.Estado;
    FEdNome.Text := P.Nome;
    FSeCON.Value := Max(0, P.CON);
    FSePER.Value := Max(0, P.PER);
    FSeCOR.Value := Max(0, P.COR);
    FSeFIS.Value := Max(0, P.FIS);
    FSeCRB.Value := Max(0, P.CRB);
    FEdObs.Text := P.Observacao;
    AtualizarLabelEfetivo;
  finally
    FSincronizandoEditor := False;
  end;

  FBtnEstIntacta.Invalidate;
  FBtnEstDanificada.Invalidate;
  FBtnEstDestruida.Invalidate;
  FPnlCardEditor.Invalidate;
end;

procedure TPanelArmaduraOVS.AtualizarLabelEfetivo;
var
  c, p, r, f, b: Integer;
  MultTxt: string;
begin
  case FEstadoPending of
    eaIntacta:
      begin
        c := FSeCON.Value; p := FSePER.Value; r := FSeCOR.Value; f := FSeFIS.Value; b := FSeCRB.Value;
        MultTxt := '100%';
        FLbEfetivo.Font.Color := ColIntactaBdr;
      end;
    eaDanificada:
      begin
        c := FSeCON.Value div 2; p := FSePER.Value div 2; r := FSeCOR.Value div 2;
        f := FSeFIS.Value div 2; b := FSeCRB.Value div 2;
        MultTxt := '50%';
        FLbEfetivo.Font.Color := ColDanifBdr;
      end;
    eaDestruida:
      begin
        c := 0; p := 0; r := 0; f := 0; b := 0;
        MultTxt := '0%';
        FLbEfetivo.Font.Color := ColDestrBdr;
      end;
  else
    c := 0; p := 0; r := 0; f := 0; b := 0; MultTxt := '';
  end;

  FLbEfetivo.Font.Height := -9;
  if Trim(FEdNome.Text) = '' then
  begin
    FLbEfetivo.Font.Color := ColTxtDim;
    FLbEfetivo.Caption := Format('Prévia (%s): CON+%d PER+%d COR+%d FIS+%d CRB+%d',
      [MultTxt, c, p, r, f, b]);
  end
  else
    FLbEfetivo.Caption := Format('Efetivo (%s): CON+%d  PER+%d  COR+%d  FIS+%d  CRB+%d',
      [MultTxt, c, p, r, f, b]);
end;

procedure TPanelArmaduraOVS.AtualizarDados;
begin
  CarregarEditorDaZona;
  FPbCorpo.Invalidate;
end;

procedure TPanelArmaduraOVS.CarregarDemoArmaduras;
var
  P: TPecaArmadura;
begin
  if FCobaia = nil then Exit;
  FCobaia.LimparArmadurasCorpo;

  P.Nome := 'Máscara de Gás';
  P.Estado := eaIntacta;
  P.CON := 1; P.PER := 1; P.COR := 0; P.FIS := 2; P.CRB := 0;
  P.Observacao := 'Filtro OVS — vedação íntegra.';
  FCobaia.DefinirPecaArmadura(zaCabeca, P);

  P.Nome := 'Colete Balístico';
  P.Estado := eaDanificada;
  P.CON := 2; P.PER := 4; P.COR := 2; P.FIS := 0; P.CRB := 0;
  P.Observacao := 'Placa frontal trincada em combate.';
  FCobaia.DefinirPecaArmadura(zaTronco, P);

  P.Nome := 'Braçadeira Improvisada';
  P.Estado := eaDestruida;
  P.CON := 1; P.PER := 0; P.COR := 2; P.FIS := 0; P.CRB := 0;
  P.Observacao := 'Tiras rompidas — precisa de reparo.';
  FCobaia.DefinirPecaArmadura(zaBracoEsq, P);

  P.Nome := 'Coturno Militar';
  P.Estado := eaIntacta;
  P.CON := 1; P.PER := 0; P.COR := 1; P.FIS := 0; P.CRB := 0;
  P.Observacao := 'Biqueira reforçada.';
  FCobaia.DefinirPecaArmadura(zaPes, P);

  FZonaSel := zaTronco;
  AtualizarDados;
end;

procedure TPanelArmaduraOVS.NotificarAlteracao;
begin
  if Assigned(FOnArmaduraAlterada) then
    FOnArmaduraAlterada(Self);
end;

procedure TPanelArmaduraOVS.AtualizarLayout;
var
  W, H, EditorW, BodyW, Pad, CardW, SpinW, SpinGap, XCur, YCur, BtnW3, BtnW2: Integer;
begin
  if (not FInicializado) or FAtualizandoLayout then Exit;
  FAtualizandoLayout := True;
  try
    W := ClientWidth;
    H := ClientHeight;
    if (W < 300) or (H < 200) then Exit;

    FBtnVoltarMaleta.SetBounds(12, 9, 152, 28);
    FLbTituloTopo.SetBounds(176, 8, Max(180, W - 470), 30);
    FLbLegendaTopo.SetBounds(Max(360, W - 294), 8, 282, 30);

    Pad := 12;
    EditorW := EnsureRange(Round(W * 0.36), 320, 380);
    BodyW := Max(280, W - EditorW - Pad * 3);

    FPnlCorpoArea.SetBounds(Pad, 46 + Pad, BodyW, Max(200, H - 46 - Pad * 2));
    FPnlEditor.SetBounds(Pad * 2 + BodyW, 46 + Pad, EditorW, Max(200, H - 46 - Pad * 2));

    CardW := EditorW;

    YCur := 38;
    FLbEstado.SetBounds(12, YCur, CardW - 24, 16);
    Inc(YCur, 18);
    BtnW3 := (CardW - 24 - 12) div 3;
    FBtnEstIntacta.SetBounds(12, YCur, BtnW3, 28);
    FBtnEstDanificada.SetBounds(12 + BtnW3 + 6, YCur, BtnW3, 28);
    FBtnEstDestruida.SetBounds(12 + (BtnW3 + 6) * 2, YCur, CardW - 12 - (12 + (BtnW3 + 6) * 2), 28);
    Inc(YCur, 38);

    FLbPreset.SetBounds(12, YCur, CardW - 24, 16);
    Inc(YCur, 18);
    FCbPreset.SetBounds(12, YCur, CardW - 24, FCbPreset.Height);
    Inc(YCur, Max(24, FCbPreset.Height) + 8);

    FLbNome.SetBounds(12, YCur, CardW - 24, 16);
    Inc(YCur, 18);
    FPnlWrapNome.SetBounds(12, YCur, CardW - 24, 24);
    Inc(YCur, 32);

    FLbBonus.SetBounds(12, YCur, CardW - 24, 16);
    Inc(YCur, 18);
    SpinGap := 6;
    SpinW := (CardW - 24 - SpinGap * 4) div 5;
    XCur := 12;
    FLbSeCON.SetBounds(XCur, YCur, SpinW, 14); FSeCON.SetBounds(XCur, YCur + 15, SpinW, FSeCON.Height); Inc(XCur, SpinW + SpinGap);
    FLbSePER.SetBounds(XCur, YCur, SpinW, 14); FSePER.SetBounds(XCur, YCur + 15, SpinW, FSePER.Height); Inc(XCur, SpinW + SpinGap);
    FLbSeCOR.SetBounds(XCur, YCur, SpinW, 14); FSeCOR.SetBounds(XCur, YCur + 15, SpinW, FSeCOR.Height); Inc(XCur, SpinW + SpinGap);
    FLbSeFIS.SetBounds(XCur, YCur, SpinW, 14); FSeFIS.SetBounds(XCur, YCur + 15, SpinW, FSeFIS.Height); Inc(XCur, SpinW + SpinGap);
    FLbSeCRB.SetBounds(XCur, YCur, CardW - 12 - XCur, 14); FSeCRB.SetBounds(XCur, YCur + 15, CardW - 12 - XCur, FSeCRB.Height);
    Inc(YCur, 15 + Max(24, FSeCON.Height) + 6);

    FLbEfetivo.SetBounds(12, YCur, CardW - 24, 18);
    Inc(YCur, 24);

    FLbObs.SetBounds(12, YCur, CardW - 24, 16);
    Inc(YCur, 18);
    FPnlWrapObs.SetBounds(12, YCur, CardW - 24, 24);
    Inc(YCur, 34);

    BtnW2 := (CardW - 24 - 8) div 2;
    FBtnAplicar.SetBounds(12, YCur, BtnW2, 30);
    FBtnRemover.SetBounds(12 + BtnW2 + 8, YCur, CardW - 12 - (12 + BtnW2 + 8), 30);
    Inc(YCur, 36);

    FLbStatusEditor.SetBounds(12, YCur, CardW - 24, 28);
    FPnlCardEditor.SetBounds(0, 0, CardW, YCur + 34);

    FPnlCardRegras.SetBounds(0, FPnlCardEditor.Top + FPnlCardEditor.Height + 12,
      CardW, Max(118, FPnlEditor.Height - (FPnlCardEditor.Top + FPnlCardEditor.Height + 12)));
    FLbRegrasTxt.SetBounds(12, 36, CardW - 24, Max(72, FPnlCardRegras.Height - 44));
  finally
    FAtualizandoLayout := False;
  end;
end;

procedure TPanelArmaduraOVS.Resize;
begin
  inherited Resize;
  if FInicializado then
    AtualizarLayout;
end;

function TPanelArmaduraOVS.HitTestZona(X, Y: Integer): Integer;
var
  z: TZonaArmadura;
  Pt: TPoint;
begin
  Result := -1;
  Pt := Point(X, Y);
  for z := Low(TZonaArmadura) to High(TZonaArmadura) do
  begin
    if PtInRect(FSlotRects[z], Pt) or PtInRect(FBodyRects[z], Pt) then
      Exit(Ord(z));
  end;
end;

procedure TPanelArmaduraOVS.PbCorpoMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Idx: Integer;
begin
  if Button <> mbLeft then Exit;
  Idx := HitTestZona(X, Y);
  if Idx >= 0 then
  begin
    FZonaSel := TZonaArmadura(Idx);
    FLbStatusEditor.Font.Color := ColTxtDim;
    FLbStatusEditor.Caption := 'Editando zona: ' + ZonaArmaduraParaTexto(FZonaSel);
    CarregarEditorDaZona;
    FPbCorpo.Invalidate;
  end;
end;

procedure TPanelArmaduraOVS.PbCorpoMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  Idx: Integer;
begin
  Idx := HitTestZona(X, Y);
  if Idx <> FZonaHover then
  begin
    FZonaHover := Idx;
    FPbCorpo.Invalidate;
  end;
end;

procedure TPanelArmaduraOVS.PbCorpoMouseLeave(Sender: TObject);
begin
  if FZonaHover <> -1 then
  begin
    FZonaHover := -1;
    FPbCorpo.Invalidate;
  end;
end;

procedure TPanelArmaduraOVS.BtnVoltarMaletaClick(Sender: TObject);
begin
  if Assigned(FOnVoltarMaleta) then
    FOnVoltarMaleta(Self);
end;

procedure TPanelArmaduraOVS.BtnEstadoClick(Sender: TObject);
var
  NovoEstado: TEstadoArmadura;
  P: TPecaArmadura;
begin
  case TSpeedButton(Sender).Tag of
    10: NovoEstado := eaIntacta;
    11: NovoEstado := eaDanificada;
    12: NovoEstado := eaDestruida;
  else
    NovoEstado := eaIntacta;
  end;

  FEstadoPending := NovoEstado;
  if FCobaia <> nil then
  begin
    P := FCobaia.ObterPecaArmadura(FZonaSel);
    if Trim(P.Nome) <> '' then
    begin
      FCobaia.AlterarEstadoArmadura(FZonaSel, NovoEstado);
      FLbStatusEditor.Font.Color := ColOsso;
      FLbStatusEditor.Caption := Format('Estado de "%s" alterado para %s.',
        [P.Nome, EstadoArmaduraParaTexto(NovoEstado)]);
      NotificarAlteracao;
    end;
  end;

  AtualizarLabelEfetivo;
  FBtnEstIntacta.Invalidate;
  FBtnEstDanificada.Invalidate;
  FBtnEstDestruida.Invalidate;
  FPbCorpo.Invalidate;
end;

procedure TPanelArmaduraOVS.CbPresetChange(Sender: TObject);
var
  Idx: Integer;
begin
  if FSincronizandoEditor then Exit;
  Idx := FCbPreset.ItemIndex - 1;
  if (Idx < 0) or (Idx >= Length(FPresetsAtuais)) then Exit;

  FEdNome.Text := FPresetsAtuais[Idx].Nome;
  FSeCON.Value := FPresetsAtuais[Idx].CON;
  FSePER.Value := FPresetsAtuais[Idx].PER;
  FSeCOR.Value := FPresetsAtuais[Idx].COR;
  FSeFIS.Value := FPresetsAtuais[Idx].FIS;
  FSeCRB.Value := FPresetsAtuais[Idx].CRB;
  FEdObs.Text := FPresetsAtuais[Idx].Obs;
  FEstadoPending := eaIntacta;
  AtualizarLabelEfetivo;
  FBtnEstIntacta.Invalidate;
  FBtnEstDanificada.Invalidate;
  FBtnEstDestruida.Invalidate;
end;

procedure TPanelArmaduraOVS.SpinBonusChange(Sender: TObject);
begin
  if FSincronizandoEditor then Exit;
  AtualizarLabelEfetivo;
end;

procedure TPanelArmaduraOVS.BtnAplicarClick(Sender: TObject);
var
  P: TPecaArmadura;
begin
  if FCobaia = nil then Exit;
  if Trim(FEdNome.Text) = '' then
  begin
    FLbStatusEditor.Font.Color := ColCrimVivo;
    FLbStatusEditor.Caption := 'Informe o nome da peça ou escolha um preset antes de aplicar.';
    Exit;
  end;

  P.Nome := Trim(FEdNome.Text);
  P.Estado := FEstadoPending;
  P.CON := FSeCON.Value;
  P.PER := FSePER.Value;
  P.COR := FSeCOR.Value;
  P.FIS := FSeFIS.Value;
  P.CRB := FSeCRB.Value;
  P.Observacao := Trim(FEdObs.Text);
  FCobaia.DefinirPecaArmadura(FZonaSel, P);
  FCobaia.RegistrarHistorico(Format('Armadura [%s]: %s (%s)',
    [ZonaArmaduraParaTexto(FZonaSel), P.Nome, EstadoArmaduraParaTexto(P.Estado)]));

  FLbStatusEditor.Font.Color := ColIntactaBdr;
  FLbStatusEditor.Caption := Format('Aplicado em %s: %s (%s).',
    [ZonaArmaduraParaTexto(FZonaSel), P.Nome, EstadoArmaduraParaTexto(P.Estado)]);
  AtualizarLabelEfetivo;
  FPbCorpo.Invalidate;
  NotificarAlteracao;
end;

procedure TPanelArmaduraOVS.BtnRemoverClick(Sender: TObject);
var
  P: TPecaArmadura;
begin
  if FCobaia = nil then Exit;
  P := FCobaia.ObterPecaArmadura(FZonaSel);
  if Trim(P.Nome) <> '' then
    FCobaia.RegistrarHistorico(Format('Armadura removida [%s]: %s',
      [ZonaArmaduraParaTexto(FZonaSel), P.Nome]));
  FCobaia.LimparPecaArmadura(FZonaSel);
  FLbStatusEditor.Font.Color := ColTxtMut;
  FLbStatusEditor.Caption := Format('Zona %s desprotegida.', [ZonaArmaduraParaTexto(FZonaSel)]);
  CarregarEditorDaZona;
  FPbCorpo.Invalidate;
  NotificarAlteracao;
end;

procedure TPanelArmaduraOVS.PnlTopoPaint(Sender: TObject);
var
  C: TCanvas;
begin
  C := FPnlTopo.Canvas;
  C.Brush.Color := ColCardHdrArm;
  C.FillRect(0, 0, FPnlTopo.Width, FPnlTopo.Height);
  C.Brush.Color := ColCrim;
  C.FillRect(0, 0, FPnlTopo.Width, 2);
  C.Pen.Color := ColAcoArm;
  C.MoveTo(0, FPnlTopo.Height - 1);
  C.LineTo(FPnlTopo.Width, FPnlTopo.Height - 1);
end;

procedure TPanelArmaduraOVS.CardPaint(Sender: TObject);
var
  P: TPanel;
  W, H: Integer;
  Titulo: string;
  Accent: TColor;
  C: TCanvas;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  W := P.ClientWidth;
  H := P.ClientHeight;

  if P.Tag = 1 then
  begin
    Titulo := 'INSPEÇÃO DE ZONA // ' + UTF8UpperCase(ZonaArmaduraParaTexto(FZonaSel));
    Accent := ColCrim;
  end
  else
  begin
    Titulo := 'PROTOCOLO DE ARMADURAS // OPÇÃO 2';
    Accent := ColSanAzul;
  end;

  C := P.Canvas;
  C.Brush.Color := ColCardArm;
  C.FillRect(0, 0, W, H);
  C.Brush.Color := ColCardHdrArm;
  C.FillRect(0, 0, W, 28);
  C.Brush.Color := Accent;
  C.FillRect(0, 0, W, 2);
  C.Pen.Color := ColAcoArm;
  C.MoveTo(0, 28);
  C.LineTo(W, 28);
  C.Brush.Style := bsClear;
  C.Pen.Color := ColAcoArm;
  C.Rectangle(0, 0, W, H);
  C.Font.Name := FonteNome(fpDisplay);
  C.Font.Height := -10;
  C.Font.Style := [fsBold];
  C.Font.Color := ColOsso;
  C.TextOut(12, 7, Titulo);
  C.Brush.Style := bsSolid;
end;

procedure TPanelArmaduraOVS.WrapperPaint(Sender: TObject);
var
  P: TPanel;
  C: TCanvas;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  C := P.Canvas;
  C.Brush.Color := ColWellArm;
  C.FillRect(0, 0, P.Width, P.Height);
  C.Pen.Color := ColAcoArm;
  C.Brush.Style := bsClear;
  C.Rectangle(0, 0, P.Width, P.Height);
  C.Brush.Style := bsSolid;
end;

procedure TPanelArmaduraOVS.BotaoPaint(Sender: TObject);
var
  Btn: TSpeedButton;
  FillCol, BdrCol, TxtCol: TColor;
  Ativo: Boolean;
  TS: TTextStyle;
  C: TCanvas;
begin
  if not (Sender is TSpeedButton) then Exit;
  Btn := TSpeedButton(Sender);
  Ativo := False;

  case Btn.Tag of
    5:
      begin
        FillCol := ColCrimEscuro;
        BdrCol := ColCrimVivo;
        TxtCol := ColOsso;
      end;
    10:
      begin
        Ativo := FEstadoPending = eaIntacta;
        if Ativo then begin FillCol := ColIntactaFill; BdrCol := ColIntactaBdr; TxtCol := ColOsso; end
        else begin FillCol := ColCardHdrArm; BdrCol := ColAcoArm; TxtCol := ColTxtMut; end;
      end;
    11:
      begin
        Ativo := FEstadoPending = eaDanificada;
        if Ativo then begin FillCol := ColDanifFill; BdrCol := ColDanifBdr; TxtCol := ColOsso; end
        else begin FillCol := ColCardHdrArm; BdrCol := ColAcoArm; TxtCol := ColTxtMut; end;
      end;
    12:
      begin
        Ativo := FEstadoPending = eaDestruida;
        if Ativo then begin FillCol := ColDestrFill; BdrCol := ColDestrBdr; TxtCol := ColOsso; end
        else begin FillCol := ColCardHdrArm; BdrCol := ColAcoArm; TxtCol := ColTxtMut; end;
      end;
  else
    FillCol := ColCardHdrArm;
    BdrCol := ColAcoClaro;
    TxtCol := ColOsso;
  end;

  C := Btn.Canvas;
  C.Brush.Color := FillCol;
  C.Pen.Color := BdrCol;
  C.Rectangle(0, 0, Btn.Width, Btn.Height);
  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpTexto);
  if (Btn.Tag >= 10) and (Btn.Tag <= 12) then
    C.Font.Height := -9
  else
    C.Font.Height := -10;
  C.Font.Style := [fsBold];
  C.Font.Color := TxtCol;
  TS := C.TextStyle;
  TS.Alignment := taCenter;
  TS.Layout := tlCenter;
  TS.SingleLine := True;
  TS.Clipping := True;
  C.TextRect(Classes.Rect(3, 0, Btn.Width - 3, Btn.Height), 3, 0, Btn.Caption, TS);
  C.Brush.Style := bsSolid;
end;

procedure TPanelArmaduraOVS.ComboDarkDrawItem(Control: TWinControl; Index: Integer;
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
    C.Brush.Color := MisturarCorTema(ColCardHdrArm, ColCrim, 0.45)
  else
    C.Brush.Color := ColWellArm;
  C.FillRect(ARect);
  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpTexto);
  C.Font.Height := -11;
  C.Font.Style := [];
  C.Font.Color := ColOsso;
  TS := C.TextStyle;
  TS.Alignment := taLeftJustify;
  TS.Layout := tlCenter;
  TS.SingleLine := True;
  TS.Clipping := True;
  if (Index >= 0) and (Index < CB.Items.Count) then
    C.TextRect(ARect, ARect.Left + 6, ARect.Top, CB.Items[Index], TS);
  C.Brush.Style := bsSolid;
end;

procedure TPanelArmaduraOVS.PbCorpoPaint(Sender: TObject);
var
  W, H, X, Y, CX, FigTop, FigH, BottomBarH, AreaH: Integer;
  SlotW, SlotH, LeftX, RightX, i: Integer;
  BCON, BPER, BCOR, BFIS, BCRB: Integer;
  BaseArr, BonusArr: array[0..4] of Integer;
  LabelsRes: array[0..4] of string = ('CON', 'PER', 'COR', 'FIS', 'CRB');
  CellW, CellX: Integer;
  C: TCanvas;
  TS: TTextStyle;
  z: TZonaArmadura;
  Ancoras: array[TZonaArmadura] of TPoint;
  LeftZonas: array[0..2] of TZonaArmadura = (zaCabeca, zaBracoEsq, zaPernas);
  RightZonas: array[0..2] of TZonaArmadura = (zaTronco, zaBracoDir, zaPes);

  procedure ObterCoresZona(AZona: TZonaArmadura; out FillC, BdrC, TxtC: TColor; out BadgeTxt: string);
  var
    P: TPecaArmadura;
  begin
    if FCobaia <> nil then
      P := FCobaia.ObterPecaArmadura(AZona)
    else
      P.Nome := '';

    if Trim(P.Nome) = '' then
    begin
      FillC := ColVazioFill; BdrC := ColVazioBdr; TxtC := ColTxtDim; BadgeTxt := 'VAZIO';
    end
    else
      case P.Estado of
        eaIntacta:
          begin FillC := ColIntactaFill; BdrC := ColIntactaBdr; TxtC := ColIntactaBdr; BadgeTxt := 'INTACTA'; end;
        eaDanificada:
          begin FillC := ColDanifFill; BdrC := ColDanifBdr; TxtC := ColDanifBdr; BadgeTxt := 'DANIFICADA'; end;
        eaDestruida:
          begin FillC := ColDestrFill; BdrC := ColDestrBdr; TxtC := ColDestrBdr; BadgeTxt := 'DESTRUÍDA'; end;
      end;
  end;

  procedure DesenharPecaSilhueta(AZona: TZonaArmadura; R: TRect; EhCabeca: Boolean = False);
  var
    FillC, BdrC, TxtC: TColor;
    Badge: string;
    EhSel, EhHover: Boolean;
    P: TPecaArmadura;
  begin
    FBodyRects[AZona] := R;
    ObterCoresZona(AZona, FillC, BdrC, TxtC, Badge);
    EhSel := (AZona = FZonaSel);
    EhHover := (Ord(AZona) = FZonaHover);

    C.Brush.Style := bsSolid;
    C.Brush.Color := FillC;
    if EhSel then
      C.Pen.Color := ColOsso
    else if EhHover then
      C.Pen.Color := ColAcoClaro
    else
      C.Pen.Color := BdrC;
    C.Pen.Width := IfThen(EhSel, 2, 1);

    if EhCabeca then
      C.Ellipse(R)
    else
      C.RoundRect(R.Left, R.Top, R.Right, R.Bottom, 5, 5);

    // Linhas de fratura se destruída
    if FCobaia <> nil then
    begin
      P := FCobaia.ObterPecaArmadura(AZona);
      if (Trim(P.Nome) <> '') and (P.Estado = eaDestruida) then
      begin
        C.Pen.Color := ColDestrBdr;
        C.Pen.Width := 1;
        C.MoveTo(R.Left + 5, R.Top + 5);
        C.LineTo(R.Right - 5, R.Bottom - 5);
        C.MoveTo(R.Right - 5, R.Top + 5);
        C.LineTo(R.Left + 5, R.Bottom - 5);
      end;
    end;
    C.Pen.Width := 1;
  end;

  procedure DesenharSlotCard(AZona: TZonaArmadura; R: TRect; Esquerda: Boolean);
  var
    FillC, BdrC, TxtC: TColor;
    Badge, NomeTxt, BonusTxt: string;
    P: TPecaArmadura;
    zC, zP, zR, zF, zB: Integer;
    EhSel, EhHover: Boolean;
    MidY, LineStartX: Integer;
  begin
    FSlotRects[AZona] := R;
    ObterCoresZona(AZona, FillC, BdrC, TxtC, Badge);
    EhSel := (AZona = FZonaSel);
    EhHover := (Ord(AZona) = FZonaHover);

    // Linha conectora até a zona anatômica
    MidY := (R.Top + R.Bottom) div 2;
    if Esquerda then LineStartX := R.Right else LineStartX := R.Left;
    if EhSel then
      C.Pen.Color := ColOsso
    else
      C.Pen.Color := BdrC;
    C.MoveTo(LineStartX, MidY);
    C.LineTo((LineStartX + Ancoras[AZona].X) div 2, MidY);
    C.LineTo(Ancoras[AZona].X, Ancoras[AZona].Y);

    C.Brush.Style := bsSolid;
    C.Brush.Color := IfThen(EhSel, ColCardHdrArm, ColCardArm);
    C.Pen.Color := IfThen(EhSel, ColOsso, IfThen(EhHover, ColAcoClaro, BdrC));
    C.Pen.Width := IfThen(EhSel, 2, 1);
    C.Rectangle(R);
    C.Pen.Width := 1;

    // Barra lateral de estado
    C.Brush.Color := BdrC;
    C.FillRect(Classes.Rect(R.Left, R.Top, R.Left + 4, R.Bottom));

    // Cabeçalho da zona
    C.Brush.Style := bsClear;
    C.Font.Name := FonteNome(fpTexto);
    C.Font.Height := -9;
    C.Font.Style := [fsBold];
    C.Font.Color := ColTxtMut;
    TS.Alignment := taLeftJustify;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 6, R.Right - 68, R.Top + 20),
      R.Left + 10, R.Top + 6, UTF8UpperCase(ZonaArmaduraParaTexto(AZona)), TS);

    C.Font.Color := TxtC;
    TS.Alignment := taRightJustify;
    C.TextRect(Classes.Rect(R.Right - 72, R.Top + 6, R.Right - 7, R.Top + 20),
      R.Right - 72, R.Top + 6, Badge, TS);

    NomeTxt := '— Desprotegido —';
    BonusTxt := 'Sem proteção ativa';
    if FCobaia <> nil then
    begin
      P := FCobaia.ObterPecaArmadura(AZona);
      if Trim(P.Nome) <> '' then
      begin
        NomeTxt := P.Nome;
        if FCobaia.BonusArmaduraZona(AZona, zC, zP, zR, zF, zB) then
        begin
          BonusTxt := '';
          if zC > 0 then BonusTxt := BonusTxt + Format('+%d CON  ', [zC]);
          if zP > 0 then BonusTxt := BonusTxt + Format('+%d PER  ', [zP]);
          if zR > 0 then BonusTxt := BonusTxt + Format('+%d COR  ', [zR]);
          if zF > 0 then BonusTxt := BonusTxt + Format('+%d FIS  ', [zF]);
          if zB > 0 then BonusTxt := BonusTxt + Format('+%d CRB', [zB]);
          if Trim(BonusTxt) = '' then BonusTxt := 'Sem bônus numérico';
        end
        else
          BonusTxt := 'Destruída (0% proteção)';
      end;
    end;

    TS.Alignment := taLeftJustify;
    C.Font.Height := -11;
    C.Font.Style := [fsBold];
    C.Font.Color := IfThen(NomeTxt = '— Desprotegido —', ColTxtDim, ColOsso);
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 24, R.Right - 6, R.Top + 44),
      R.Left + 10, R.Top + 24, NomeTxt, TS);

    C.Font.Height := -9;
    C.Font.Style := [];
    C.Font.Color := TxtC;
    C.TextRect(Classes.Rect(R.Left + 10, R.Top + 44, R.Right - 6, R.Bottom - 6),
      R.Left + 10, R.Top + 44, Trim(BonusTxt), TS);
    C.Brush.Style := bsSolid;
  end;

begin
  W := FPbCorpo.Width;
  H := FPbCorpo.Height;
  if (W <= 20) or (H <= 40) then Exit;

  if (FBufCorpo.Width <> W) or (FBufCorpo.Height <> H) then
    FBufCorpo.SetSize(W, H);
  C := FBufCorpo.Canvas;

  // Fundo escuro fosco com grade técnica 24px
  C.Brush.Style := bsSolid;
  C.Brush.Color := ColWellArm;
  C.FillRect(0, 0, W, H);

  C.Pen.Color := RGBToColor(18, 20, 24);
  C.Pen.Width := 1;
  X := 0;
  while X < W do begin C.MoveTo(X, 0); C.LineTo(X, H); Inc(X, 24); end;
  Y := 0;
  while Y < H do begin C.MoveTo(0, Y); C.LineTo(W, Y); Inc(Y, 24); end;

  // Moldura externa + barra de título interna
  C.Brush.Style := bsClear;
  C.Pen.Color := ColAcoArm;
  C.Rectangle(0, 0, W, H);
  C.Brush.Style := bsSolid;
  C.Brush.Color := ColCardHdrArm;
  C.FillRect(1, 1, W - 1, 28);
  C.Brush.Color := ColCrim;
  C.FillRect(0, 0, W, 2);
  C.Pen.Color := ColAcoArm;
  C.MoveTo(0, 28);
  C.LineTo(W, 28);

  TS := C.TextStyle;
  TS.Layout := tlCenter;
  TS.SingleLine := True;
  TS.Clipping := True;
  TS.EndEllipsis := True;
  TS.Alignment := taLeftJustify;

  C.Brush.Style := bsClear;
  C.Font.Name := FonteNome(fpTexto);
  C.Font.Height := -10;
  C.Font.Style := [fsBold];
  C.Font.Color := ColOsso;
  C.TextOut(12, 7, 'ESQUEMA ANATÔMICO // 6 ZONAS DE PROTEÇÃO');
  C.Brush.Style := bsSolid;

  BottomBarH := 82;
  AreaH := Max(220, H - 28 - BottomBarH - 12);
  CX := W div 2;
  FigTop := 46 + Max(0, (AreaH - 360) div 2);
  FigH := Min(360, AreaH - 16);

  // Silhueta anatômica central (6 zonas clicáveis)
  DesenharPecaSilhueta(zaCabeca, Classes.Rect(CX - 22, FigTop, CX + 22, FigTop + Round(FigH * 0.14)), True);
  // Pescoço neutro
  C.Brush.Color := ColVazioFill;
  C.Pen.Color := ColVazioBdr;
  C.Rectangle(CX - 8, FigTop + Round(FigH * 0.14), CX + 8, FigTop + Round(FigH * 0.18));

  DesenharPecaSilhueta(zaTronco, Classes.Rect(CX - 36, FigTop + Round(FigH * 0.18), CX + 36, FigTop + Round(FigH * 0.50)));
  DesenharPecaSilhueta(zaBracoEsq, Classes.Rect(CX - 62, FigTop + Round(FigH * 0.19), CX - 40, FigTop + Round(FigH * 0.53)));
  DesenharPecaSilhueta(zaBracoDir, Classes.Rect(CX + 40, FigTop + Round(FigH * 0.19), CX + 62, FigTop + Round(FigH * 0.53)));
  DesenharPecaSilhueta(zaPernas, Classes.Rect(CX - 32, FigTop + Round(FigH * 0.52), CX + 32, FigTop + Round(FigH * 0.85)));
  // Divisória central sutil das pernas
  C.Pen.Color := ColWellArm;
  C.Pen.Width := 3;
  C.MoveTo(CX, FigTop + Round(FigH * 0.58));
  C.LineTo(CX, FigTop + Round(FigH * 0.86));
  C.Pen.Width := 1;

  DesenharPecaSilhueta(zaPes, Classes.Rect(CX - 36, FigTop + Round(FigH * 0.87), CX + 36, FigTop + FigH));
  C.Pen.Color := ColWellArm;
  C.Pen.Width := 3;
  C.MoveTo(CX, FigTop + Round(FigH * 0.86));
  C.LineTo(CX, FigTop + FigH + 1);
  C.Pen.Width := 1;

  // Âncoras das zonas para linhas conectoras
  Ancoras[zaCabeca]   := Point(FBodyRects[zaCabeca].Left,   (FBodyRects[zaCabeca].Top + FBodyRects[zaCabeca].Bottom) div 2);
  Ancoras[zaBracoEsq] := Point(FBodyRects[zaBracoEsq].Left, (FBodyRects[zaBracoEsq].Top + FBodyRects[zaBracoEsq].Bottom) div 2);
  Ancoras[zaPernas]   := Point(FBodyRects[zaPernas].Left,   (FBodyRects[zaPernas].Top + FBodyRects[zaPernas].Bottom) div 2);
  Ancoras[zaTronco]   := Point(FBodyRects[zaTronco].Right,  FBodyRects[zaTronco].Top + 8);
  Ancoras[zaBracoDir] := Point(FBodyRects[zaBracoDir].Right,(FBodyRects[zaBracoDir].Top + FBodyRects[zaBracoDir].Bottom) div 2);
  Ancoras[zaPes]      := Point(FBodyRects[zaPes].Right,     (FBodyRects[zaPes].Top + FBodyRects[zaPes].Bottom) div 2);

  // 6 Cartões laterais clicáveis
  SlotW := EnsureRange((W - 180) div 2, 130, 210);
  SlotH := 68;
  LeftX := 12;
  RightX := W - 12 - SlotW;

  for i := 0 to 2 do
  begin
    z := LeftZonas[i];
    DesenharSlotCard(z, Classes.Rect(LeftX, FigTop + 8 + i * Round((FigH - SlotH - 16) / 2), LeftX + SlotW,
      FigTop + 8 + i * Round((FigH - SlotH - 16) / 2) + SlotH), True);
  end;

  for i := 0 to 2 do
  begin
    z := RightZonas[i];
    DesenharSlotCard(z, Classes.Rect(RightX, FigTop + 8 + i * Round((FigH - SlotH - 16) / 2), RightX + SlotW,
      FigTop + 8 + i * Round((FigH - SlotH - 16) / 2) + SlotH), False);
  end;

  // Barra inferior: Resumo de Resistências Efetivas (Base + Peças)
  BCON := 0; BPER := 0; BCOR := 0; BFIS := 0; BCRB := 0;
  for i := 0 to 4 do begin BaseArr[i] := 0; BonusArr[i] := 0; end;
  if FCobaia <> nil then
  begin
    FCobaia.CalcularBonusArmadurasCorpo(BCON, BPER, BCOR, BFIS, BCRB);
    BaseArr[0] := FCobaia.Armadura.CON; BonusArr[0] := BCON;
    BaseArr[1] := FCobaia.Armadura.PER; BonusArr[1] := BPER;
    BaseArr[2] := FCobaia.Armadura.COR; BonusArr[2] := BCOR;
    BaseArr[3] := FCobaia.Armadura.FIS; BonusArr[3] := BFIS;
    BaseArr[4] := FCobaia.Armadura.CRB; BonusArr[4] := BCRB;
  end;

  C.Brush.Color := ColCardHdrArm;
  C.FillRect(1, H - BottomBarH, W - 1, H - 1);
  C.Pen.Color := ColAcoArm;
  C.MoveTo(0, H - BottomBarH);
  C.LineTo(W, H - BottomBarH);

  C.Brush.Style := bsClear;
  C.Font.Height := -9;
  C.Font.Style := [fsBold];
  C.Font.Color := ColTxtMut;
  TS.Alignment := taLeftJustify;
  C.TextOut(12, H - BottomBarH + 5, 'RESISTÊNCIAS EFETIVAS TOTAIS (BASE + PEÇAS ATIVAS)');
  C.Brush.Style := bsSolid;

  CellW := (W - 24 - 24) div 5;
  for i := 0 to 4 do
  begin
    CellX := 12 + i * (CellW + 6);
    C.Brush.Color := ColWellArm;
    C.Pen.Color := IfThen(BonusArr[i] > 0, ColIntactaBdr, ColAcoArm);
    C.Rectangle(CellX, H - BottomBarH + 23, CellX + CellW, H - 8);

    C.Brush.Style := bsClear;
    TS.Alignment := taCenter;
    C.Font.Height := -9;
    C.Font.Style := [fsBold];
    C.Font.Color := IfThen(i = 4, ColSanAzul, ColTxtMut);
    C.TextRect(Classes.Rect(CellX + 2, H - 57, CellX + CellW - 2, H - 43),
      CellX + 2, H - 57, LabelsRes[i], TS);

    C.Font.Height := -14;
    C.Font.Color := IfThen(BonusArr[i] > 0, ColIntactaBdr, ColOsso);
    C.TextRect(Classes.Rect(CellX + 2, H - 44, CellX + CellW - 2, H - 23),
      CellX + 2, H - 44, IntToStr(BaseArr[i] + BonusArr[i]), TS);

    C.Font.Height := -9;
    C.Font.Style := [];
    C.Font.Color := ColTxtDim;
    C.TextRect(Classes.Rect(CellX + 2, H - 24, CellX + CellW - 2, H - 10),
      CellX + 2, H - 24, Format('%d + %d', [BaseArr[i], BonusArr[i]]), TS);
    C.Brush.Style := bsSolid;
  end;

  FPbCorpo.Canvas.Draw(0, 0, FBufCorpo);
end;

end.
