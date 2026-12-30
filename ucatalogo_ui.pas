unit ucatalogo_ui;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Math, Types, Controls, Graphics, ExtCtrls, StdCtrls,
  Buttons, Forms, Dialogs, LCLType, LCLIntf, LazUTF8, Ucore, upersonagens_catalogo,
  utokens_visual, utemas_personagem;

type
  TFichaInstanciadaEvent = procedure(NovaCobaia: TCobaia) of object;

  { TPanelCatalogoOVS }

  TPanelCatalogoOVS = class(TPanel)
  private
    FGerenciador: TGerenciadorCatalogoMesa;
    FPapel: TPapelUsuario;
    FModoDev: Boolean;
    FFiltroCategoria: Integer; // 0 = Todos, 1 = Normais, 2 = Bônus
    FSelecionadoId: string;
    FPersonagemAssumidoId: string;
    FHoverId: string;
    FCacheRetratos: TStringList;
    FListaVisivel: TList;
    FCardCols: Integer;
    FCardW: Integer;
    FCardH: Integer;
    FCardGap: Integer;
    FInicializado: Boolean;
    FAtualizandoLayout: Boolean;
    FAtmosfera: TAtmosferaPersonagem;
    FBufGrade: TBitmap;
    FOnFichaInstanciada: TFichaInstanciadaEvent;

    FPnlTopo: TPanel;
    FBtnFiltroTodos: TSpeedButton;
    FBtnFiltroNormais: TSpeedButton;
    FBtnFiltroBonus: TSpeedButton;
    FPbResumoMesa: TPaintBox;

    FPnlDetalhe: TPanel;
    FPbDetalheHeader: TPaintBox;
    FPbDetalheStats: TPaintBox;
    FPnlDossierWrap: TPanel;
    FPbTarjaHabilidades: TPaintBox;
    FRotuloTarjaHabilidades: string;
    FMmDossier: TMemo;

    FPnlConfirmar: TPanel;
    FLbJogador: TLabel;
    FPnlWrapJogador: TPanel;
    FEdJogador: TEdit;
    FLbNomeLivre: TLabel;
    FPnlWrapNomeLivre: TPanel;
    FEdNomeLivre: TEdit;
    FLbCaminho: TLabel;
    FCbCaminho: TComboBox;
    FLbFobia: TLabel;
    FPnlWrapFobia: TPanel;
    FEdFobia: TEdit;
    FLbAviso: TLabel;
    FBtnConfirmar: TSpeedButton;

    FSbGrade: TScrollBox;
    FPbGrade: TPaintBox;

    function ObterTemplateSelecionado: TPersonagemTemplate;
    function PersonagemConfirmadoParaJogador(const PersonagemId: string): Boolean;
    function TemHabilidadesCensuradas(T: TPersonagemTemplate; Conf: Boolean): Boolean;
    function ResolverCaminhoRetrato(const CaminhoRelativo: string): string;
    function ObterRetratoCache(const CaminhoRelativo: string): TPicture;
    procedure LimparCacheRetratos;
    function CorDificuldade(Dif: TDificuldadePersonagem): TColor;
    function RetratoAtivoDetalhe(T: TPersonagemTemplate): string;

    procedure ReconstruirListaVisivel;
    procedure AtualizarCaptionsFiltros;
    procedure AtualizarCamposConfirmacao;
    procedure AtualizarDossier;
    procedure PosicionarGrade;
    function IndiceNoPonto(X, Y: Integer): Integer;
    function CriarWrapperInput(AParent: TWinControl; out Ed: TEdit; const Placeholder: string): TPanel;

    procedure PnlTopoPaint(Sender: TObject);
    procedure WrapperInputPaint(Sender: TObject);
    procedure PnlDetalhePaint(Sender: TObject);
    procedure PnlDossierWrapPaint(Sender: TObject);
    procedure PnlConfirmarPaint(Sender: TObject);
    procedure PbResumoMesaPaint(Sender: TObject);
    procedure PbDetalheHeaderPaint(Sender: TObject);
    procedure PbDetalheStatsPaint(Sender: TObject);
    procedure PbTarjaHabilidadesPaint(Sender: TObject);
    procedure PbGradePaint(Sender: TObject);
    procedure FiltroButtonPaint(Sender: TObject);
    procedure BtnConfirmarPaint(Sender: TObject);
    procedure ComboDarkDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);

    procedure FiltroButtonClick(Sender: TObject);
    procedure PbGradeMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure PbGradeMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure PbGradeMouseLeave(Sender: TObject);
    procedure SbGradeResize(Sender: TObject);
    procedure CbCaminhoChange(Sender: TObject);
    procedure CamposTextoChange(Sender: TObject);
    procedure BtnConfirmarClick(Sender: TObject);
  protected
    procedure Resize; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure Configurar(AGerenciador: TGerenciadorCatalogoMesa; APapel: TPapelUsuario = puJogador);
    procedure DefinirAtmosfera(AAtmosfera: TAtmosferaPersonagem);
    procedure TickAtmosfera;
    procedure DefinirPapel(APapel: TPapelUsuario);
    procedure DefinirPersonagemAssumido(const AId: string);
    procedure SelecionarPrimeiroComHabilidadeOculta;
    procedure SelecionarPorId(const AId: string);
    procedure DefinirNomeJogadorPadrao(const NomeJog: string);
    procedure DefinirModoDev(Ativo: Boolean);
    procedure AtualizarLayout;
    procedure AtualizarDados;

    property ModoDev: Boolean read FModoDev;
    property OnFichaInstanciada: TFichaInstanciadaEvent read FOnFichaInstanciada write FOnFichaInstanciada;
  end;

implementation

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
function ColCrimson: TColor; inline; begin Result := TokSangue; end;
function ColCrimsonBright: TColor; inline; begin Result := TokCrimsonBright; end;
function ColCrimsonDark: TColor; inline; begin Result := TokCrimsonDark; end;
function ColCrimsonText: TColor; inline; begin Result := TokCrimsonText; end;
function ColSanBlue: TColor; inline; begin Result := TokSanBlue; end;
function ColBrass: TColor; inline; begin Result := TokSangue; end;
function ColBrassDark: TColor; inline; begin Result := TokCrimsonDark; end;
function ColGreen: TColor; inline; begin Result := TokGreen; end;
function ColAmber: TColor; inline; begin Result := TokAmber; end;

function MixColorCat(C1, C2: TColor; T: Double): TColor; inline;
begin
  Result := MixColorVis(C1, C2, T);
end;

function EncurtarTextoCanvas(ACanvas: TCanvas; const S: string; MaxW: Integer): string;
var
  Len: PtrInt;
begin
  Result := S;
  if (MaxW <= 0) or (ACanvas.TextWidth(Result) <= MaxW) then Exit;
  Len := UTF8Length(Result);
  while (Len > 1) and (ACanvas.TextWidth(UTF8Copy(Result, 1, Len) + '...') > MaxW) do
    Dec(Len);
  if Len <= 1 then
    Result := UTF8Copy(Result, 1, 1) + '...'
  else
    Result := UTF8Copy(Result, 1, Len) + '...';
end;

{ TPanelCatalogoOVS }

function TPanelCatalogoOVS.CriarWrapperInput(AParent: TWinControl; out Ed: TEdit; const Placeholder: string): TPanel;
begin
  Result := TPanel.Create(Self);
  Result.Parent := AParent;
  Result.BevelOuter := bvNone;
  Result.Color := ColWell;
  Result.Caption := '';
  Result.Height := 24;
  Result.OnPaint := @WrapperInputPaint;

  Ed := TEdit.Create(Self);
  Ed.Parent := Result;
  Ed.BorderStyle := bsNone;
  Ed.Color := ColWell;
  Ed.Font.Name := FonteNome(fpTexto);
  Ed.Font.Height := -11;
  Ed.Font.Color := ColTxtPrimary;
  Ed.Text := '';
  Ed.TextHint := Placeholder;
  Ed.Align := alClient;
  Ed.BorderSpacing.Left := 6;
  Ed.BorderSpacing.Right := 6;
  Ed.BorderSpacing.Top := 4;
  Ed.BorderSpacing.Bottom := 3;
  Ed.OnChange := @CamposTextoChange;
end;

constructor TPanelCatalogoOVS.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  BevelOuter := bvNone;
  Caption := '';
  Color := ColDarkBg;
  DoubleBuffered := True;

  FCacheRetratos := TStringList.Create;
  FCacheRetratos.CaseSensitive := False;
  FListaVisivel := TList.Create;
  FPapel := puJogador;
  FFiltroCategoria := 0;
  FCardCols := 3;
  FCardW := 240;
  FCardH := 134;
  FCardGap := 12;

  // 1. Barra superior
  FPnlTopo := TPanel.Create(Self);
  FPnlTopo.Parent := Self;
  FPnlTopo.Align := alTop;
  FPnlTopo.Height := 52;
  FPnlTopo.BevelOuter := bvNone;
  FPnlTopo.Color := ColSidebar;
  FPnlTopo.Caption := '';
  FPnlTopo.DoubleBuffered := True;
  FPnlTopo.OnPaint := @PnlTopoPaint;

  FBtnFiltroTodos := TSpeedButton.Create(Self);
  FBtnFiltroTodos.Parent := FPnlTopo;
  FBtnFiltroTodos.Tag := 0;
  FBtnFiltroTodos.Left := 14;
  FBtnFiltroTodos.Top := 10;
  FBtnFiltroTodos.Width := 122;
  FBtnFiltroTodos.Height := 32;
  FBtnFiltroTodos.Caption := 'TODOS (15)';
  FBtnFiltroTodos.Cursor := crHandPoint;
  FBtnFiltroTodos.OnPaint := @FiltroButtonPaint;
  FBtnFiltroTodos.OnClick := @FiltroButtonClick;

  FBtnFiltroNormais := TSpeedButton.Create(Self);
  FBtnFiltroNormais.Parent := FPnlTopo;
  FBtnFiltroNormais.Tag := 1;
  FBtnFiltroNormais.Left := 144;
  FBtnFiltroNormais.Top := 10;
  FBtnFiltroNormais.Width := 126;
  FBtnFiltroNormais.Height := 32;
  FBtnFiltroNormais.Caption := 'NORMAIS (10)';
  FBtnFiltroNormais.Cursor := crHandPoint;
  FBtnFiltroNormais.OnPaint := @FiltroButtonPaint;
  FBtnFiltroNormais.OnClick := @FiltroButtonClick;

  FBtnFiltroBonus := TSpeedButton.Create(Self);
  FBtnFiltroBonus.Parent := FPnlTopo;
  FBtnFiltroBonus.Tag := 2;
  FBtnFiltroBonus.Left := 278;
  FBtnFiltroBonus.Top := 10;
  FBtnFiltroBonus.Width := 118;
  FBtnFiltroBonus.Height := 32;
  FBtnFiltroBonus.Caption := 'BÔNUS (5)';
  FBtnFiltroBonus.Cursor := crHandPoint;
  FBtnFiltroBonus.OnPaint := @FiltroButtonPaint;
  FBtnFiltroBonus.OnClick := @FiltroButtonClick;

  FPbResumoMesa := TPaintBox.Create(Self);
  FPbResumoMesa.Parent := FPnlTopo;
  FPbResumoMesa.Align := alRight;
  FPbResumoMesa.Width := 370;
  FPbResumoMesa.OnPaint := @PbResumoMesaPaint;

  // 2. Painel direito (Dossiê)
  FPnlDetalhe := TPanel.Create(Self);
  FPnlDetalhe.Parent := Self;
  FPnlDetalhe.Align := alRight;
  FPnlDetalhe.Width := 400;
  FPnlDetalhe.BevelOuter := bvNone;
  FPnlDetalhe.Color := ColSidebar;
  FPnlDetalhe.Caption := '';
  FPnlDetalhe.DoubleBuffered := True;
  FPnlDetalhe.OnPaint := @PnlDetalhePaint;

  FPbDetalheHeader := TPaintBox.Create(Self);
  FPbDetalheHeader.Parent := FPnlDetalhe;
  FPbDetalheHeader.Align := alTop;
  FPbDetalheHeader.Height := 128;
  FPbDetalheHeader.BorderSpacing.Left := 1;
  FPbDetalheHeader.OnPaint := @PbDetalheHeaderPaint;

  FPbDetalheStats := TPaintBox.Create(Self);
  FPbDetalheStats.Parent := FPnlDetalhe;
  FPbDetalheStats.Align := alTop;
  FPbDetalheStats.Height := 64;
  FPbDetalheStats.BorderSpacing.Left := 1;
  FPbDetalheStats.OnPaint := @PbDetalheStatsPaint;

  FPnlConfirmar := TPanel.Create(Self);
  FPnlConfirmar.Parent := FPnlDetalhe;
  FPnlConfirmar.Align := alBottom;
  FPnlConfirmar.Height := 206;
  FPnlConfirmar.BevelOuter := bvNone;
  FPnlConfirmar.Color := ColSidebar;
  FPnlConfirmar.Caption := '';
  FPnlConfirmar.BorderSpacing.Left := 1;
  FPnlConfirmar.DoubleBuffered := True;
  FPnlConfirmar.OnPaint := @PnlConfirmarPaint;

  FLbJogador := TLabel.Create(Self);
  FLbJogador.Parent := FPnlConfirmar;
  FLbJogador.AutoSize := False;
  FLbJogador.Caption := 'Jogador:';
  FLbJogador.Font.Name := FonteNome(fpTexto);
  FLbJogador.Font.Height := -11;
  FLbJogador.Font.Style := [fsBold];
  FLbJogador.Font.Color := ColTxtMuted;
  FPnlWrapJogador := CriarWrapperInput(FPnlConfirmar, FEdJogador, 'Seu nome na mesa');

  FLbNomeLivre := TLabel.Create(Self);
  FLbNomeLivre.Parent := FPnlConfirmar;
  FLbNomeLivre.AutoSize := False;
  FLbNomeLivre.Caption := 'Nome da Cobaia:';
  FLbNomeLivre.Font.Name := FonteNome(fpTexto);
  FLbNomeLivre.Font.Height := -11;
  FLbNomeLivre.Font.Style := [fsBold];
  FLbNomeLivre.Font.Color := ColTxtMuted;
  FPnlWrapNomeLivre := CriarWrapperInput(FPnlConfirmar, FEdNomeLivre, 'Escolha do jogador');

  FLbCaminho := TLabel.Create(Self);
  FLbCaminho.Parent := FPnlConfirmar;
  FLbCaminho.AutoSize := False;
  FLbCaminho.Caption := 'Caminho:';
  FLbCaminho.Font.Name := FonteNome(fpTexto);
  FLbCaminho.Font.Height := -11;
  FLbCaminho.Font.Style := [fsBold];
  FLbCaminho.Font.Color := ColTxtMuted;

  FCbCaminho := TComboBox.Create(Self);
  FCbCaminho.Parent := FPnlConfirmar;
  FCbCaminho.Style := csOwnerDrawFixed;
  FCbCaminho.Color := ColWell;
  FCbCaminho.Font.Name := FonteNome(fpTexto);
  FCbCaminho.Font.Height := -11;
  FCbCaminho.Font.Color := ColTxtPrimary;
  FCbCaminho.ItemHeight := 20;
  FCbCaminho.OnDrawItem := @ComboDarkDrawItem;
  FCbCaminho.OnChange := @CbCaminhoChange;

  FLbFobia := TLabel.Create(Self);
  FLbFobia.Parent := FPnlConfirmar;
  FLbFobia.AutoSize := False;
  FLbFobia.Caption := 'Fobia:';
  FLbFobia.Font.Name := FonteNome(fpTexto);
  FLbFobia.Font.Height := -11;
  FLbFobia.Font.Style := [fsBold];
  FLbFobia.Font.Color := ColTxtMuted;
  FPnlWrapFobia := CriarWrapperInput(FPnlConfirmar, FEdFobia, 'Ex.: Escuro, Altura, Espaços fechados');

  FLbAviso := TLabel.Create(Self);
  FLbAviso.Parent := FPnlConfirmar;
  FLbAviso.AutoSize := False;
  FLbAviso.WordWrap := True;
  FLbAviso.Font.Name := FonteNome(fpTexto);
  FLbAviso.Font.Height := -11;
  FLbAviso.Font.Color := ColAmber;

  FBtnConfirmar := TSpeedButton.Create(Self);
  FBtnConfirmar.Parent := FPnlConfirmar;
  FBtnConfirmar.Caption := 'CONFIRMAR ESCOLHA E CARREGAR FICHA';
  FBtnConfirmar.Cursor := crHandPoint;
  FBtnConfirmar.OnPaint := @BtnConfirmarPaint;
  FBtnConfirmar.OnClick := @BtnConfirmarClick;

  FPnlDossierWrap := TPanel.Create(Self);
  FPnlDossierWrap.Parent := FPnlDetalhe;
  FPnlDossierWrap.Align := alClient;
  FPnlDossierWrap.BevelOuter := bvNone;
  FPnlDossierWrap.Color := ColSidebar;
  FPnlDossierWrap.Caption := '';
  FPnlDossierWrap.BorderWidth := 8;
  FPnlDossierWrap.BorderSpacing.Left := 1;
  FPnlDossierWrap.DoubleBuffered := True;
  FPnlDossierWrap.OnPaint := @PnlDossierWrapPaint;

  FPbTarjaHabilidades := TPaintBox.Create(Self);
  FPbTarjaHabilidades.Parent := FPnlDossierWrap;
  FPbTarjaHabilidades.Align := alTop;
  FPbTarjaHabilidades.Height := 34;
  FPbTarjaHabilidades.BorderSpacing.Bottom := 6;
  FPbTarjaHabilidades.Visible := False;
  FPbTarjaHabilidades.OnPaint := @PbTarjaHabilidadesPaint;

  FMmDossier := TMemo.Create(Self);
  FMmDossier.Name := 'FMmDossier';
  FMmDossier.Parent := FPnlDossierWrap;
  FMmDossier.Align := alClient;
  FMmDossier.ReadOnly := True;
  FMmDossier.BorderStyle := bsNone;
  FMmDossier.Color := ColWell;
  FMmDossier.Font.Name := FonteNome(fpTexto);
  FMmDossier.Font.Height := -11;
  FMmDossier.Font.Color := ColTxtPrimary;
  FMmDossier.ScrollBars := ssVertical;
  FMmDossier.WordWrap := True;

  // 3. Grade rolável à esquerda
  FSbGrade := TScrollBox.Create(Self);
  FSbGrade.Parent := Self;
  FSbGrade.Align := alClient;
  FSbGrade.BorderStyle := bsNone;
  FSbGrade.Color := ColDarkBg;
  FSbGrade.DoubleBuffered := True;
  FSbGrade.HorzScrollBar.Visible := False;
  FSbGrade.VertScrollBar.Tracking := True;
  FSbGrade.OnResize := @SbGradeResize;

  FPbGrade := TPaintBox.Create(Self);
  FPbGrade.Parent := FSbGrade;
  FPbGrade.Align := alNone;
  FPbGrade.Left := 0;
  FPbGrade.Top := 0;
  FPbGrade.Cursor := crHandPoint;
  FPbGrade.OnPaint := @PbGradePaint;
  FPbGrade.OnMouseMove := @PbGradeMouseMove;
  FPbGrade.OnMouseDown := @PbGradeMouseDown;
  FPbGrade.OnMouseLeave := @PbGradeMouseLeave;
  FBufGrade := TBitmap.Create;
  FAtmosfera := nil;
  FInicializado := True;
end;

destructor TPanelCatalogoOVS.Destroy;
begin
  if Assigned(FBufGrade) then FBufGrade.Free;
  LimparCacheRetratos;
  FCacheRetratos.Free;
  FListaVisivel.Free;
  inherited Destroy;
end;

procedure TPanelCatalogoOVS.DefinirAtmosfera(AAtmosfera: TAtmosferaPersonagem);
begin
  FAtmosfera := AAtmosfera;
end;

procedure TPanelCatalogoOVS.TickAtmosfera;
begin
  if (FPbGrade <> nil) and FPbGrade.Visible then
    FPbGrade.Invalidate;
  if (FPnlTopo <> nil) and FPnlTopo.Visible then
    FPnlTopo.Invalidate;
end;

procedure TPanelCatalogoOVS.LimparCacheRetratos;
var
  i: Integer;
begin
  for i := 0 to FCacheRetratos.Count - 1 do
    TPicture(FCacheRetratos.Objects[i]).Free;
  FCacheRetratos.Clear;
end;

function TPanelCatalogoOVS.ResolverCaminhoRetrato(const CaminhoRelativo: string): string;
var
  Norm, BaseExe, Tentativa: string;
begin
  Result := '';
  Norm := SetDirSeparators(Trim(CaminhoRelativo));
  if Norm = '' then Exit;
  if FileExists(Norm) then Exit(Norm);
  BaseExe := ExtractFilePath(ParamStr(0));
  if BaseExe <> '' then
  begin
    Tentativa := IncludeTrailingPathDelimiter(BaseExe) + Norm;
    if FileExists(Tentativa) then Exit(Tentativa);
  end;
end;

function TPanelCatalogoOVS.ObterRetratoCache(const CaminhoRelativo: string): TPicture;
var
  Key, Resolvido: string;
  Idx: Integer;
  Pic: TPicture;
begin
  Result := nil;
  Key := Trim(CaminhoRelativo);
  if Key = '' then Exit;
  Idx := FCacheRetratos.IndexOf(Key);
  if Idx >= 0 then
    Exit(TPicture(FCacheRetratos.Objects[Idx]));

  Resolvido := ResolverCaminhoRetrato(Key);
  if Resolvido = '' then Exit;

  Pic := TPicture.Create;
  try
    Pic.LoadFromFile(Resolvido);
    FCacheRetratos.AddObject(Key, Pic);
    Result := Pic;
  except
    Pic.Free;
    Result := nil;
  end;
end;

function DificuldadeCurta(Dif: TDificuldadePersonagem): string;
begin
  case Dif of
    difMuitoFacil:    Result := 'M. FÁCIL';
    difFacil:         Result := 'FÁCIL';
    difIntermediario: Result := 'MÉDIO';
    difDificil:       Result := 'DIFÍCIL';
    difPesadelo:      Result := 'PESADELO';
  else
    Result := UTF8UpperCase(DificuldadeParaTexto(Dif));
  end;
end;

function TPanelCatalogoOVS.CorDificuldade(Dif: TDificuldadePersonagem): TColor;
begin
  case Dif of
    difPesadelo: Result := ColCrimson;
    difDificil: Result := ColAmber;
    difIntermediario: Result := TokOsso;
  else
    Result := TokChumbo;
  end;
end;

function TPanelCatalogoOVS.ObterTemplateSelecionado: TPersonagemTemplate;
begin
  if (FGerenciador = nil) or (FSelecionadoId = '') then
    Result := nil
  else
    Result := FGerenciador.BuscarTemplate(FSelecionadoId);
end;

function TPanelCatalogoOVS.PersonagemConfirmadoParaJogador(const PersonagemId: string): Boolean;
begin
  Result := (Trim(FPersonagemAssumidoId) <> '') and SameText(Trim(FPersonagemAssumidoId), Trim(PersonagemId));
end;

function TPanelCatalogoOVS.RetratoAtivoDetalhe(T: TPersonagemTemplate): string;
var
  VarCam: TCaminhoVariante;
begin
  Result := '';
  if T = nil then Exit;
  Result := T.RetratoArquivo;
  if T.ExigeEscolhaCaminho and (FCbCaminho.ItemIndex >= 0) then
  begin
    if T.BuscarCaminho(FCbCaminho.Text, VarCam) and (Trim(VarCam.RetratoArquivo) <> '') then
      Result := VarCam.RetratoArquivo;
  end;
end;

procedure TPanelCatalogoOVS.Configurar(AGerenciador: TGerenciadorCatalogoMesa; APapel: TPapelUsuario = puJogador);
begin
  FGerenciador := AGerenciador;
  FPapel := APapel;
  AtualizarDados;
end;

procedure TPanelCatalogoOVS.DefinirNomeJogadorPadrao(const NomeJog: string);
begin
  if (Trim(FEdJogador.Text) = '') and (Trim(NomeJog) <> '') then
  begin
    FEdJogador.Text := Trim(NomeJog);
    AtualizarCamposConfirmacao;
  end;
end;

procedure TPanelCatalogoOVS.AtualizarCaptionsFiltros;
var
  i, Tot, Nrm, Bns: Integer;
  T: TPersonagemTemplate;
begin
  Tot := 0; Nrm := 0; Bns := 0;
  if FGerenciador <> nil then
  begin
    Tot := FGerenciador.QuantidadeTemplates;
    for i := 0 to Tot - 1 do
    begin
      T := FGerenciador.ObterTemplate(i);
      if T.Categoria = catNormal then Inc(Nrm) else Inc(Bns);
    end;
  end;
  FBtnFiltroTodos.Caption := Format('TODOS (%d)', [Tot]);
  FBtnFiltroNormais.Caption := Format('NORMAIS (%d)', [Nrm]);
  FBtnFiltroBonus.Caption := Format('BÔNUS (%d)', [Bns]);
end;

procedure TPanelCatalogoOVS.ReconstruirListaVisivel;
var
  i: Integer;
  T: TPersonagemTemplate;
  SelecionadoVisivel: Boolean;
begin
  FListaVisivel.Clear;
  SelecionadoVisivel := False;
  if FGerenciador <> nil then
  begin
    for i := 0 to FGerenciador.QuantidadeTemplates - 1 do
    begin
      T := FGerenciador.ObterTemplate(i);
      if (FFiltroCategoria = 1) and (T.Categoria <> catNormal) then Continue;
      if (FFiltroCategoria = 2) and (T.Categoria <> catBonus) then Continue;
      FListaVisivel.Add(T);
      if SameText(T.Id, FSelecionadoId) then
        SelecionadoVisivel := True;
    end;
  end;
  if (not SelecionadoVisivel) and (FListaVisivel.Count > 0) then
    FSelecionadoId := TPersonagemTemplate(FListaVisivel[0]).Id
  else if FListaVisivel.Count = 0 then
    FSelecionadoId := '';
end;

procedure TPanelCatalogoOVS.PosicionarGrade;
var
  AvailW, Rows, TotalH: Integer;
begin
  if (FSbGrade = nil) or (FPbGrade = nil) then Exit;
  AvailW := Max(260, FSbGrade.ClientWidth - 2);

  if AvailW >= 960 then
    FCardCols := 4
  else if AvailW >= 640 then
    FCardCols := 3
  else if AvailW >= 400 then
    FCardCols := 2
  else
    FCardCols := 1;

  FCardGap := 12;
  FCardW := (AvailW - (FCardCols + 1) * FCardGap) div FCardCols;
  if FCardW < 180 then FCardW := 180;
  FCardH := 134;

  if FListaVisivel.Count = 0 then
    Rows := 1
  else
    Rows := (FListaVisivel.Count + FCardCols - 1) div FCardCols;

  TotalH := Max(Rows * (FCardH + FCardGap) + FCardGap, FSbGrade.ClientHeight);
  if (FPbGrade.Left <> 0) or (FPbGrade.Top <> 0) or
     (FPbGrade.Width <> AvailW) or (FPbGrade.Height <> TotalH) then
    FPbGrade.SetBounds(0, 0, AvailW, TotalH);
  FPbGrade.Invalidate;
end;

procedure TPanelCatalogoOVS.AtualizarCamposConfirmacao;
var
  T: TPersonagemTemplate;
  Conf: TEscolhaMesa;
  YCur, LeftPad, WCtrl, i: Integer;
  Motivo, Extras: string;
  Pode: Boolean;
begin
  T := ObterTemplateSelecionado;
  LeftPad := 12;
  WCtrl := Max(160, FPnlConfirmar.Width - 24);

  // Primeiro atualiza visibilidade dos opcionais
  if T <> nil then
  begin
    FLbNomeLivre.Visible := T.NomeDefinivelPeloJogador;
    FPnlWrapNomeLivre.Visible := T.NomeDefinivelPeloJogador;
    FLbCaminho.Visible := T.ExigeEscolhaCaminho;
    FCbCaminho.Visible := T.ExigeEscolhaCaminho;
    FLbFobia.Visible := T.ExigeEscolhaFobia;
    FPnlWrapFobia.Visible := T.ExigeEscolhaFobia;

    if T.ExigeEscolhaCaminho then
    begin
      if (FCbCaminho.Items.Count <> Length(T.Caminhos)) or
         ((Length(T.Caminhos) > 0) and (FCbCaminho.Items.Count > 0) and (FCbCaminho.Items[0] <> T.Caminhos[0].Nome)) then
      begin
        FCbCaminho.Items.BeginUpdate;
        try
          FCbCaminho.Items.Clear;
          for i := 0 to High(T.Caminhos) do
            FCbCaminho.Items.Add(T.Caminhos[i].Nome);
          if FCbCaminho.Items.Count > 0 then
            FCbCaminho.ItemIndex := 0;
        finally
          FCbCaminho.Items.EndUpdate;
        end;
      end;
    end
    else
      FCbCaminho.Items.Clear;

    Conf := FGerenciador.ObterEscolha(T.Id);
    if (Conf <> nil) and (Conf.Status <> emDisponivel) then
    begin
      if Conf.Jogador <> '' then FEdJogador.Text := Conf.Jogador;
      if T.NomeDefinivelPeloJogador and (Conf.NomePersonalizado <> '') then
        FEdNomeLivre.Text := Conf.NomePersonalizado;
      if T.ExigeEscolhaCaminho and (Conf.CaminhoEscolhido <> '') then
        FCbCaminho.ItemIndex := FCbCaminho.Items.IndexOf(Conf.CaminhoEscolhido);
      if T.ExigeEscolhaFobia and (Conf.FobiaEscolhida <> '') then
        FEdFobia.Text := Conf.FobiaEscolhida;
    end;
  end
  else
  begin
    FLbNomeLivre.Visible := False; FPnlWrapNomeLivre.Visible := False;
    FLbCaminho.Visible := False; FCbCaminho.Visible := False;
    FLbFobia.Visible := False; FPnlWrapFobia.Visible := False;
  end;

  YCur := 10;
  FLbJogador.SetBounds(LeftPad, YCur + 4, 86, 18);
  FPnlWrapJogador.SetBounds(LeftPad + 96, YCur, WCtrl - 96, 24);
  Inc(YCur, 30);

  if FLbNomeLivre.Visible then
  begin
    FLbNomeLivre.Caption := 'Nome livre:';
    FLbNomeLivre.SetBounds(LeftPad, YCur + 4, 92, 18);
    FPnlWrapNomeLivre.SetBounds(LeftPad + 96, YCur, WCtrl - 96, 24);
    Inc(YCur, 30);
  end;

  if FLbCaminho.Visible then
  begin
    FLbCaminho.SetBounds(LeftPad, YCur + 4, 92, 18);
    FCbCaminho.SetBounds(LeftPad + 96, YCur, WCtrl - 96, 24);
    Inc(YCur, 30);
  end;

  if FLbFobia.Visible then
  begin
    FLbFobia.SetBounds(LeftPad, YCur + 4, 92, 18);
    FPnlWrapFobia.SetBounds(LeftPad + 96, YCur, WCtrl - 96, 24);
    Inc(YCur, 30);
  end;

  FLbAviso.SetBounds(LeftPad, YCur + 2, WCtrl, 38);
  Inc(YCur, 42);
  FBtnConfirmar.SetBounds(LeftPad, YCur, WCtrl, 34);
  Inc(YCur, 44);
  if FPnlConfirmar.Height <> YCur then
    FPnlConfirmar.Height := YCur;

  // Texto de status/aviso e estado do botão
  if (T = nil) or (FGerenciador = nil) then
  begin
    FBtnConfirmar.Enabled := False;
    FLbAviso.Font.Color := ColTxtMuted;
    FLbAviso.Caption := 'Selecione um personagem na grade.';
    Exit;
  end;

  if FModoDev then
  begin
    FBtnConfirmar.Enabled := True;
    FLbAviso.Font.Color := ColAmber;
    FLbAviso.Caption := '[MODO DEV] Troca livre habilitada — não registra escolha definitiva.';
    Exit;
  end;

  Conf := FGerenciador.ObterEscolha(T.Id);
  if (Conf <> nil) and (Conf.Status = emMorto) then
  begin
    FBtnConfirmar.Enabled := False;
    FLbAviso.Font.Color := ColCrimson;
    FLbAviso.Caption := 'Morte permanente registrada nesta mesa. Personagem indisponível.';
    Exit;
  end;
  if (Conf <> nil) and (Conf.Status = emEscolhido) then
  begin
    FBtnConfirmar.Enabled := False;
    FLbAviso.Font.Color := ColAmber;
    FLbAviso.Caption := Format('Já escolhido por %s. Escolha definitiva (sem repetição ou troca).', [Conf.Jogador]);
    Exit;
  end;

  Pode := FGerenciador.PodeEscolher(T.Id, FEdJogador.Text, Motivo);
  if (not Pode) and (Trim(FEdJogador.Text) <> '') then
  begin
    FBtnConfirmar.Enabled := False;
    FLbAviso.Font.Color := ColCrimson;
    FLbAviso.Caption := Motivo;
  end
  else
  begin
    FBtnConfirmar.Enabled := True;
    Extras := '';
    if T.ExigeEscolhaPocoes then Extras := Extras + ' • 10 poções';
    if T.ExigeEscolhaArmaInicial then Extras := Extras + ' • Arma inicial';
    if T.ExigeEscolhaFobia then Extras := Extras + ' • Fobia';
    if T.ExigeEscolhaCaminho then Extras := Extras + ' • Caminho';
    if Extras <> '' then
    begin
      FLbAviso.Font.Color := ColAmber;
      FLbAviso.Caption := 'Escolha definitiva (aprovação do mestre' + Extras + ').';
    end
    else
    begin
      FLbAviso.Font.Color := ColTxtMuted;
      FLbAviso.Caption := 'Escolha definitiva na mesa: sem troca e morte permanente.';
    end;
  end;
end;

function TPanelCatalogoOVS.TemHabilidadesCensuradas(T: TPersonagemTemplate; Conf: Boolean): Boolean;
var
  i: Integer;
begin
  Result := False;
  if T = nil then Exit;
  if (not T.PodeVerDadoOculto(FPapel, Conf)) and (Length(T.Habilidades) > 0) then
    Exit(True);
  if not T.PodeVerSpoilerMestre(FPapel) then
  begin
    for i := 0 to High(T.Habilidades) do
      if T.Habilidades[i].EhSpoilerMestre then
        Exit(True);
  end;
end;

procedure TPanelCatalogoOVS.AtualizarDossier;
var
  T: TPersonagemTemplate;
  Conf, PodeVerFicha, TemCam, TemDetCens, TemNomeSec, PerCens: Boolean;
  VarCam: TCaminhoVariante;
  CamNome: string;
  i: Integer;
  S: TStringList;
begin
  T := ObterTemplateSelecionado;
  FPbDetalheHeader.Invalidate;
  FPbDetalheStats.Invalidate;
  AtualizarCamposConfirmacao;

  if T = nil then
  begin
    if Assigned(FPbTarjaHabilidades) then
      FPbTarjaHabilidades.Visible := False;
    FMmDossier.Lines.Text := 'Nenhum personagem selecionado.';
    Exit;
  end;

  Conf := PersonagemConfirmadoParaJogador(T.Id);
  PodeVerFicha := T.PodeVerDadoOculto(FPapel, Conf);
  TemCam := False;
  CamNome := '';
  if T.ExigeEscolhaCaminho and (FCbCaminho.ItemIndex >= 0) then
  begin
    CamNome := FCbCaminho.Text;
    TemCam := T.BuscarCaminho(CamNome, VarCam);
  end;

  S := TStringList.Create;
  try
    if Trim(T.Citacao) <> '' then
    begin
      S.Add(T.Citacao);
      S.Add('');
    end;

    if Trim(T.Conceito) <> '' then
    begin
      S.Add('DESCRIÇÃO');
      S.Add(T.Conceito);
      if PodeVerFicha and TemCam then
        S.Add('Caminho selecionado (' + VarCam.Nome + '): ' + VarCam.Descricao);
      S.Add('');
    end;

    // Melhores Perícias (apresentação) ou Perícias da Ficha (após assumir / visão do Mestre)
    if PodeVerFicha then
      S.Add('PERÍCIAS DA FICHA')
    else
      S.Add('MELHORES PERÍCIAS');
    T.FormatarPericiasParaUI(FPapel, Conf, S, PerCens);
    S.Add('');

    // Habilidades (apresentação: somente nomes ou ???; ficha assumida/Mestre: detalhes completos)
    S.Add('HABILIDADES');
    T.FormatarHabilidadesParaUI(FPapel, Conf, CamNome, S, TemDetCens, TemNomeSec);

    // Detalhes internos da ficha (PERFIL / notas) só após assumir a cobaia ou na visão do Mestre
    if PodeVerFicha then
    begin
      S.Add('');
      S.Add('PERFIL');
      S.Add('Línguas: ' + T.Linguas);
      if T.SentidoAgucado <> '' then
        S.Add('Sentido aguçado: ' + T.SentidoAgucado);
      if T.DivergenciaNota <> '' then
        S.Add('Nota de versão: ' + T.DivergenciaNota);

      for i := 0 to T.NotasPublicas.Count - 1 do
        S.Add('• ' + T.NotasPublicas[i]);
    end;

    // Spoilers exclusivos do Mestre (nunca renderiza quando puJogador)
    if T.PodeVerSpoilerMestre(FPapel) and (T.NotasSpoilerMestre.Count > 0) then
    begin
      S.Add('');
      S.Add('[MESTRE // SPOILER]');
      for i := 0 to T.NotasSpoilerMestre.Count - 1 do
        S.Add('• ' + T.NotasSpoilerMestre[i]);
    end;

    if Assigned(FPbTarjaHabilidades) then
    begin
      if (not PodeVerFicha) and (TemNomeSec or PerCens) and (not TemDetCens) then
      begin
        FRotuloTarjaHabilidades := 'HABILIDADES / DADOS: ???  [ CENSURADO ]';
        FPbTarjaHabilidades.Visible := True;
      end
      else if (not PodeVerFicha) and (TemDetCens or TemNomeSec) then
      begin
        FRotuloTarjaHabilidades := 'DETALHES DE HABILIDADES: [ CENSURADO ]';
        FPbTarjaHabilidades.Visible := True;
      end
      else
      begin
        FRotuloTarjaHabilidades := '';
        FPbTarjaHabilidades.Visible := False;
      end;
      if FPbTarjaHabilidades.Visible then
        FPbTarjaHabilidades.Invalidate;
    end;

    FMmDossier.Lines.Assign(S);
    FMmDossier.SelStart := 0;
  finally
    S.Free;
  end;
end;

procedure TPanelCatalogoOVS.AtualizarLayout;
var
  TargetDetW, TargetResumoW: Integer;
begin
  if (not FInicializado) or FAtualizandoLayout then Exit;
  FAtualizandoLayout := True;
  try
    if Width < 920 then
      TargetDetW := 340
    else
      TargetDetW := 400;
    if FPnlDetalhe.Width <> TargetDetW then
      FPnlDetalhe.Width := TargetDetW;

    if Width < 800 then
    begin
      FBtnFiltroTodos.SetBounds(10, 10, 96, 32);
      FBtnFiltroNormais.SetBounds(112, 10, 106, 32);
      FBtnFiltroBonus.SetBounds(224, 10, 92, 32);
      TargetResumoW := Max(250, Min(340, Width - 324));
    end
    else
    begin
      FBtnFiltroTodos.SetBounds(14, 10, 122, 32);
      FBtnFiltroNormais.SetBounds(144, 10, 126, 32);
      FBtnFiltroBonus.SetBounds(278, 10, 118, 32);
      TargetResumoW := 370;
    end;
    if FPbResumoMesa.Width <> TargetResumoW then
      FPbResumoMesa.Width := TargetResumoW;

    PosicionarGrade;
    AtualizarCamposConfirmacao;
    FPbResumoMesa.Invalidate;
    FPbDetalheHeader.Invalidate;
    FPbDetalheStats.Invalidate;
  finally
    FAtualizandoLayout := False;
  end;
end;

procedure TPanelCatalogoOVS.AtualizarDados;
begin
  if not FInicializado then Exit;
  AtualizarCaptionsFiltros;
  ReconstruirListaVisivel;
  AtualizarLayout;
  AtualizarDossier;
  FPnlTopo.Invalidate;
end;

procedure TPanelCatalogoOVS.Resize;
begin
  inherited Resize;
  if FInicializado then
    AtualizarLayout;
end;

procedure TPanelCatalogoOVS.SbGradeResize(Sender: TObject);
begin
  if FInicializado then
    PosicionarGrade;
end;

procedure TPanelCatalogoOVS.PnlTopoPaint(Sender: TObject);
var
  Excl: array of TRect;
  i, Count: Integer;
  Ctrl: TControl;
begin
  with FPnlTopo.Canvas do
  begin
    Brush.Color := ColSidebar;
    FillRect(0, 0, FPnlTopo.Width, FPnlTopo.Height);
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
      FAtmosfera.DesenharPoeiraContida(FPnlTopo.Canvas, FPnlTopo.ClientRect,
        ColSidebar, ColCrimson, 0.70, 0.36, Excl);
    end;
    Pen.Color := ColBorder;
    MoveTo(0, FPnlTopo.Height - 1);
    LineTo(FPnlTopo.Width, FPnlTopo.Height - 1);
  end;
end;

procedure TPanelCatalogoOVS.WrapperInputPaint(Sender: TObject);
var
  P: TPanel;
begin
  if not (Sender is TPanel) then Exit;
  P := TPanel(Sender);
  DesenharMolduraPoco(P.Canvas, P.Width, P.Height, False);
end;

procedure TPanelCatalogoOVS.PnlDetalhePaint(Sender: TObject);
begin
  with FPnlDetalhe.Canvas do
  begin
    Brush.Color := ColSidebar;
    FillRect(0, 0, FPnlDetalhe.Width, FPnlDetalhe.Height);
    Pen.Color := ColBorder;
    MoveTo(0, 0);
    LineTo(0, FPnlDetalhe.Height);
  end;
end;

procedure TPanelCatalogoOVS.PnlDossierWrapPaint(Sender: TObject);
var
  W, H: Integer;
begin
  if FPnlDossierWrap = nil then Exit;
  W := FPnlDossierWrap.ClientWidth;
  H := FPnlDossierWrap.ClientHeight;
  with FPnlDossierWrap.Canvas do
  begin
    Brush.Style := bsSolid;
    Brush.Color := ColSidebar;
    FillRect(0, 0, W, H);
    Brush.Style := bsClear;
    Pen.Color := ColBorder;
    Rectangle(7, 7, W - 7, H - 7);
    Brush.Style := bsSolid;
  end;
end;

procedure TPanelCatalogoOVS.PnlConfirmarPaint(Sender: TObject);
begin
  with FPnlConfirmar.Canvas do
  begin
    Brush.Color := ColSidebar;
    FillRect(0, 0, FPnlConfirmar.Width, FPnlConfirmar.Height);
    Pen.Color := ColBorder;
    MoveTo(0, 0);
    LineTo(FPnlConfirmar.Width, 0);
  end;
end;

procedure TPanelCatalogoOVS.PbResumoMesaPaint(Sender: TObject);
var
  W, H, i, Tot, Disp, BonusUsados, PillW, FontH: Integer;
  T: TPersonagemTemplate;
  BonusTxt, DispTxt: string;
  ColBonus, ColDisp: TColor;
  R1, R2: TRect;
  TS: TTextStyle;
begin
  W := FPbResumoMesa.Width;
  H := FPbResumoMesa.Height;
  Tot := 0; Disp := 0; BonusUsados := 0;

  if FGerenciador <> nil then
  begin
    Tot := FGerenciador.QuantidadeTemplates;
    BonusUsados := FGerenciador.ContarBonusUsados;
    for i := 0 to Tot - 1 do
    begin
      T := FGerenciador.ObterTemplate(i);
      if FGerenciador.StatusPersonagem(T.Id) = emDisponivel then
        Inc(Disp);
    end;
  end;

  if (BonusUsados >= 1) and ((FGerenciador = nil) or not FGerenciador.PermitirExcecaoBonus) then
    ColBonus := ColCrimson
  else if BonusUsados >= 1 then
    ColBonus := ColAmber
  else
    ColBonus := ColGreen;

  ColDisp := ColCrimsonText;
  PillW := Min(160, (W - 26) div 2);
  if PillW < 136 then
  begin
    FontH := -10;
    BonusTxt := Format('BÔNUS: %d/1', [BonusUsados]);
    DispTxt := Format('DISP: %d/%d', [Disp, Tot]);
  end
  else if PillW < 154 then
  begin
    FontH := -10;
    BonusTxt := Format('BÔNUS MESA: %d / 1', [BonusUsados]);
    DispTxt := Format('DISPONÍVEIS: %d / %d', [Disp, Tot]);
  end
  else
  begin
    FontH := -11;
    BonusTxt := Format('BÔNUS MESA: %d / 1', [BonusUsados]);
    DispTxt := Format('DISPONÍVEIS: %d / %d', [Disp, Tot]);
  end;

  with FPbResumoMesa.Canvas do
  begin
    Brush.Color := ColSidebar;
    FillRect(0, 0, W, H);
    Pen.Color := ColBorder;
    MoveTo(0, H - 1);
    LineTo(W, H - 1);

    R2 := Classes.Rect(W - 10 - PillW, 10, W - 10, H - 10);
    R1 := Classes.Rect(R2.Left - 8 - PillW, 10, R2.Left - 8, H - 10);

    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;

    Brush.Color := ColWell;
    Pen.Color := ColBonus;
    Rectangle(R1);
    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
    Font.Height := FontH;
    Font.Style := [fsBold];
    Font.Color := ColBonus;
    TextRect(R1, R1.Left, R1.Top, BonusTxt, TS);

    Brush.Style := bsSolid;
    Brush.Color := ColWell;
    Pen.Color := ColDisp;
    Rectangle(R2);
    Brush.Style := bsClear;
    Font.Color := ColDisp;
    TextRect(R2, R2.Left, R2.Top, DispTxt, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TPanelCatalogoOVS.PbDetalheHeaderPaint(Sender: TObject);
var
  T: TPersonagemTemplate;
  W, H, XInfo: Integer;
  Accent, CatCol, StCol: TColor;
  PortR, BadgeR: TRect;
  Pic: TPicture;
  TS: TTextStyle;
  St: TStatusEscolhaMesa;
  StTxt, MetaTxt: string;
begin
  W := FPbDetalheHeader.Width;
  H := FPbDetalheHeader.Height;
  T := ObterTemplateSelecionado;

  with FPbDetalheHeader.Canvas do
  begin
    Brush.Color := ColCardHdr;
    FillRect(0, 0, W, H);
    Pen.Color := ColBorder;
    MoveTo(0, H - 1);
    LineTo(W, H - 1);

    if T = nil then Exit;
    Accent := CorDificuldade(T.Dificuldade);
    Brush.Color := Accent;
    FillRect(Classes.Rect(0, 0, W, 3));

    PortR := Classes.Rect(14, 16, 100, 102);
    Brush.Color := ColWell;
    Pen.Color := ColBorderHi;
    Rectangle(PortR);

    Pic := ObterRetratoCache(RetratoAtivoDetalhe(T));
    if (Pic <> nil) and (Pic.Width > 0) and (Pic.Height > 0) then
      StretchDraw(Classes.Rect(PortR.Left + 2, PortR.Top + 2, PortR.Right - 2, PortR.Bottom - 2), Pic.Graphic)
    else
    begin
      Brush.Style := bsClear;
      Font.Name := FonteNome(fpDisplay);
      Font.Height := -20;
      Font.Style := [fsBold];
      Font.Color := Accent;
      TS := TextStyle;
      TS.Alignment := taCenter;
      TS.Layout := tlCenter;
      TextRect(PortR, PortR.Left, PortR.Top, UTF8UpperCase(UTF8Copy(T.NomeExibicao, 1, 2)), TS);
      Brush.Style := bsSolid;
    end;

    XInfo := 112;
    Brush.Style := bsClear;
    Font.Name := FonteNome(fpDisplay);
    Font.Height := -15;
    Font.Style := [fsBold];
    Font.Color := ColTxtPrimary;
    TS := TextStyle;
    TS.Alignment := taLeftJustify;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;
    TextRect(Classes.Rect(XInfo, 14, W - 12, 38), XInfo, 14,
      EncurtarTextoCanvas(FPbDetalheHeader.Canvas, T.TextoNomeParaUI(FPapel), W - 12 - XInfo), TS);

    // Pills: Categoria, Dificuldade, Status
    Brush.Style := bsSolid;
    if T.Categoria = catBonus then CatCol := ColAmber else CatCol := ColTxtMuted;
    BadgeR := Classes.Rect(XInfo, 44, XInfo + 68, 63);
    Brush.Color := MixColorCat(ColWell, CatCol, 0.22);
    Pen.Color := CatCol;
    Rectangle(BadgeR);
    Brush.Style := bsClear;
    Font.Height := -10;
    Font.Style := [fsBold];
    Font.Color := CatCol;
    TS.Alignment := taCenter;
    TextRect(BadgeR, BadgeR.Left, BadgeR.Top, UTF8UpperCase(CategoriaCatalogoParaTexto(T.Categoria)), TS);

    Brush.Style := bsSolid;
    BadgeR := Classes.Rect(XInfo + 74, 44, Min(XInfo + 174, W - 14), 63);
    Brush.Color := MixColorCat(ColWell, Accent, 0.20);
    Pen.Color := Accent;
    Rectangle(BadgeR);
    Brush.Style := bsClear;
    Font.Color := Accent;
    TextRect(BadgeR, BadgeR.Left, BadgeR.Top, UTF8UpperCase(DificuldadeParaTexto(T.Dificuldade)), TS);

    if FGerenciador <> nil then
      St := FGerenciador.StatusPersonagem(T.Id)
    else
      St := emDisponivel;
    case St of
      emDisponivel: begin StCol := ColGreen; StTxt := 'DISPONÍVEL'; end;
      emEscolhido: begin StCol := ColAmber; StTxt := 'ESCOLHIDO'; end;
      emMorto: begin StCol := ColCrimson; StTxt := 'MORTO'; end;
    end;
    Brush.Style := bsSolid;
    BadgeR := Classes.Rect(XInfo, 70, W - 14, 90);
    Brush.Color := MixColorCat(ColWell, StCol, 0.16);
    Pen.Color := StCol;
    Rectangle(BadgeR);
    Brush.Style := bsClear;
    Font.Color := StCol;
    TextRect(BadgeR, BadgeR.Left, BadgeR.Top, StTxt, TS);

    MetaTxt := Format('%s  •  %s  •  %s  •  Enredo: %s',
      [T.Nacionalidade, T.IdadeTexto, T.Tendencia, T.LigacaoEnredo]);
    Font.Height := -10;
    Font.Style := [];
    Font.Color := ColTxtMuted;
    TS.Alignment := taLeftJustify;
    TextRect(Classes.Rect(14, 106, W - 12, H - 4), 14, 106,
      EncurtarTextoCanvas(FPbDetalheHeader.Canvas, MetaTxt, W - 26), TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TPanelCatalogoOVS.PbDetalheStatsPaint(Sender: TObject);
var
  T: TPersonagemTemplate;
  W, H, BoxW, i, X0: Integer;
  Labels: array[0..3] of string = ('VIDA', 'SANIDADE', 'CORPO / MOV', 'ARMADURA');
  Vals: array[0..3] of string;
  Cols: array[0..3] of TColor;
  R: TRect;
  TS: TTextStyle;
  Conf: Boolean;
  VarCam: TCaminhoVariante;
begin
  W := FPbDetalheStats.Width;
  H := FPbDetalheStats.Height;
  T := ObterTemplateSelecionado;

  with FPbDetalheStats.Canvas do
  begin
    Brush.Color := ColSidebar;
    FillRect(0, 0, W, H);
    Pen.Color := ColBorder;
    MoveTo(0, H - 1);
    LineTo(W, H - 1);

    if T = nil then Exit;
    Conf := PersonagemConfirmadoParaJogador(T.Id);

    Vals[0] := IntToStr(T.VidaMax);
    Vals[1] := T.TextoSanidadeParaUI(FPapel, Conf);
    Vals[2] := Format('%d / %dm', [T.Corpo, T.Movimento]);
    if T.ExigeEscolhaCaminho and (FCbCaminho.ItemIndex >= 0) and T.BuscarCaminho(FCbCaminho.Text, VarCam) then
      Vals[3] := Format('%d/%d/%d/%d/%d', [VarCam.ArmCON, VarCam.ArmPER, VarCam.ArmCOR, VarCam.ArmFIS, VarCam.ArmCRB])
    else
      Vals[3] := T.TextoArmaduraParaUI(FPapel, Conf);

    Cols[0] := ColCrimson;
    if not T.UsaSanidade then Cols[1] := ColTxtMuted else Cols[1] := ColSanBlue;
    Cols[2] := ColTxtPrimary;
    Cols[3] := ColTxtPrimary;

    BoxW := (W - 36) div 4;
    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;

    for i := 0 to 3 do
    begin
      X0 := 10 + i * (BoxW + 5);
      R := Classes.Rect(X0, 8, X0 + BoxW, H - 8);
      Brush.Color := ColWell;
      Pen.Color := ColBorder;
      Rectangle(R);

      Brush.Style := bsClear;
      Font.Name := FonteNome(fpTexto);
      if BoxW < 84 then
        Font.Height := -8
      else
        Font.Height := -9;
      Font.Style := [fsBold];
      Font.Color := ColTxtDim;
      TextRect(Classes.Rect(R.Left + 2, R.Top + 3, R.Right - 2, R.Top + 18), R.Left + 2, R.Top + 3, Labels[i], TS);

      if Vals[i] = '???' then
      begin
        DesenharTarjaCensura(FPbDetalheStats.Canvas,
          Classes.Rect(R.Left + 5, R.Top + 21, R.Right - 5, R.Bottom - 5),
          '???', True, False);
      end
      else
      begin
        if BoxW < 84 then
          Font.Height := -11
        else
          Font.Height := -12;
        Font.Color := Cols[i];
        TextRect(Classes.Rect(R.Left + 2, R.Top + 20, R.Right - 2, R.Bottom - 2), R.Left + 2, R.Top + 20, Vals[i], TS);
      end;
      Brush.Style := bsSolid;
    end;
  end;
end;

procedure TPanelCatalogoOVS.PbTarjaHabilidadesPaint(Sender: TObject);
var
  W, H: Integer;
  R: TRect;
  Rot: string;
begin
  if FPbTarjaHabilidades = nil then Exit;
  W := FPbTarjaHabilidades.Width;
  H := FPbTarjaHabilidades.Height;
  if (W <= 4) or (H <= 4) then Exit;

  Rot := FRotuloTarjaHabilidades;
  if Trim(Rot) = '' then
    Rot := 'DETALHES DE HABILIDADES: [ CENSURADO ]';

  with FPbTarjaHabilidades.Canvas do
  begin
    Brush.Style := bsSolid;
    Brush.Color := ColSidebar;
    FillRect(0, 0, W, H);

    R := Classes.Rect(0, 0, W, H);
    DesenharTarjaCensura(FPbTarjaHabilidades.Canvas, R, Rot, True, False);
  end;
end;

procedure TPanelCatalogoOVS.PbGradePaint(Sender: TObject);
var
  W, H, i, Row, Col, X0, Y0, BonusUsados, MaxNameW: Integer;
  T: TPersonagemTemplate;
  CardR, PortR, PillR, StR: TRect;
  ExclCards: array of TRect;
  Accent, BdrCol, CardFill, CatCol, StCol: TColor;
  IsSel, IsHover, BonusTravado, Conf: Boolean;
  Pic: TPicture;
  TS: TTextStyle;
  St: TStatusEscolhaMesa;
  StTxt, SubTxt, StatTxt, NomeTxt: string;
  Canv: TCanvas;
begin
  W := FPbGrade.Width;
  H := FPbGrade.Height;
  if (W <= 0) or (H <= 0) then Exit;

  if Assigned(FBufGrade) then
  begin
    if (FBufGrade.Width <> W) or (FBufGrade.Height <> H) then
      FBufGrade.SetSize(W, H);
    Canv := FBufGrade.Canvas;
  end
  else
    Canv := FPbGrade.Canvas;

  BonusUsados := 0;
  if FGerenciador <> nil then
    BonusUsados := FGerenciador.ContarBonusUsados;

  with Canv do
  begin
    Brush.Style := bsSolid;
    Brush.Color := ColDarkBg;
    FillRect(0, 0, W, H);

    // Atmosfera contida estritamente atras e nos vaos entre os cards (nunca sobre cards, texto ou tarjas)
    if Assigned(FAtmosfera) and (not MovimentoReduzidoAtivo) then
    begin
      SetLength(ExclCards, FListaVisivel.Count);
      for i := 0 to FListaVisivel.Count - 1 do
      begin
        Row := i div FCardCols;
        Col := i mod FCardCols;
        X0 := FCardGap + Col * (FCardW + FCardGap);
        Y0 := FCardGap + Row * (FCardH + FCardGap);
        ExclCards[i] := Classes.Rect(X0, Y0, X0 + FCardW, Y0 + FCardH);
      end;
      FAtmosfera.DesenharPoeiraContida(Canv, Classes.Rect(0, 0, W, H),
        ColDarkBg, ColCrimson, 0.70, 0.38, ExclCards);
    end;

    TS := TextStyle;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TS.EndEllipsis := True;

    for i := 0 to FListaVisivel.Count - 1 do
    begin
      T := TPersonagemTemplate(FListaVisivel[i]);
      Row := i div FCardCols;
      Col := i mod FCardCols;
      X0 := FCardGap + Col * (FCardW + FCardGap);
      Y0 := FCardGap + Row * (FCardH + FCardGap);
      CardR := Classes.Rect(X0, Y0, X0 + FCardW, Y0 + FCardH);

      IsSel := SameText(T.Id, FSelecionadoId);
      IsHover := SameText(T.Id, FHoverId);
      Accent := CorDificuldade(T.Dificuldade);
      Conf := PersonagemConfirmadoParaJogador(T.Id);

      if IsSel then
        CardFill := MixColorCat(ColCard, ColCrimson, 0.14)
      else if IsHover then
        CardFill := ColHover
      else
        CardFill := ColCard;

      if IsSel then
        BdrCol := ColCrimsonBright
      else if IsHover then
        BdrCol := ColBorderHi
      else
        BdrCol := ColBorder;

      Brush.Color := CardFill;
      Pen.Color := BdrCol;
      Rectangle(CardR);

      if IsSel then
      begin
        Brush.Style := bsClear;
        Pen.Color := ColCrimsonBright;
        Rectangle(CardR.Left + 1, CardR.Top + 1, CardR.Right - 1, CardR.Bottom - 1);
        Brush.Style := bsSolid;
      end;

      // Faixa superior pela dificuldade
      Brush.Color := Accent;
      FillRect(Classes.Rect(CardR.Left + 1, CardR.Top + 1, CardR.Right - 1, CardR.Top + 4));

      // Retrato PNG à esquerda
      PortR := Classes.Rect(CardR.Left + 10, CardR.Top + 14, CardR.Left + 84, CardR.Top + 88);
      Brush.Color := ColWell;
      Pen.Color := ColBorderHi;
      Rectangle(PortR);

      Pic := ObterRetratoCache(T.RetratoArquivo);
      if (Pic <> nil) and (Pic.Width > 0) and (Pic.Height > 0) then
        StretchDraw(Classes.Rect(PortR.Left + 2, PortR.Top + 2, PortR.Right - 2, PortR.Bottom - 2), Pic.Graphic)
      else
      begin
        Brush.Style := bsClear;
        Font.Name := FonteNome(fpTexto);
        Font.Height := -18;
        Font.Style := [fsBold];
        Font.Color := Accent;
        TS.Alignment := taCenter;
        TextRect(PortR, PortR.Left, PortR.Top, UTF8UpperCase(UTF8Copy(T.NomeExibicao, 1, 2)), TS);
        Brush.Style := bsSolid;
      end;

      // Pill Categoria + Dificuldade
      if T.Categoria = catBonus then CatCol := ColAmber else CatCol := ColTxtMuted;
      PillR := Classes.Rect(CardR.Left + 94, CardR.Top + 13, CardR.Left + 148, CardR.Top + 29);
      Brush.Color := MixColorCat(ColWell, CatCol, 0.16);
      Pen.Color := CatCol;
      Rectangle(PillR);
      Brush.Style := bsClear;
      Font.Name := FonteNome(fpDisplay);
      Font.Height := -10;
      Font.Style := [fsBold];
      Font.Color := CatCol;
      TS.Alignment := taCenter;
      TextRect(PillR, PillR.Left, PillR.Top, UTF8UpperCase(CategoriaCatalogoParaTexto(T.Categoria)), TS);

      Brush.Style := bsSolid;
      PillR := Classes.Rect(CardR.Left + 152, CardR.Top + 13, CardR.Right - 10, CardR.Top + 29);
      Brush.Color := MixColorCat(ColWell, Accent, 0.16);
      Pen.Color := Accent;
      Rectangle(PillR);
      Brush.Style := bsClear;
      Font.Color := Accent;
      TextRect(PillR, PillR.Left, PillR.Top, DificuldadeCurta(T.Dificuldade), TS);
      Font.Name := FonteNome(fpTexto);

      // Nome (autoajusta fonte de -13 até -11 para não cortar títulos longos como "Cobaia Fugitiva (Nome livre)")
      MaxNameW := (CardR.Right - 10) - (CardR.Left + 94);
      NomeTxt := T.TextoNomeParaUI(FPapel);
      Font.Height := -13;
      Font.Style := [fsBold];
      Font.Color := ColTxtPrimary;
      if TextWidth(NomeTxt) > MaxNameW then
        Font.Height := -12;
      if TextWidth(NomeTxt) > MaxNameW then
        Font.Height := -11;
      if TextWidth(NomeTxt) > MaxNameW then
        Font.Height := -10;
      NomeTxt := EncurtarTextoCanvas(FPbGrade.Canvas, NomeTxt, MaxNameW);
      TS.Alignment := taLeftJustify;
      TextRect(Classes.Rect(CardR.Left + 94, CardR.Top + 34, CardR.Right - 10, CardR.Top + 56),
        CardR.Left + 94, CardR.Top + 34, NomeTxt, TS);

      // Origem & ligação
      Font.Height := -10;
      Font.Style := [];
      Font.Color := ColTxtMuted;
      SubTxt := EncurtarTextoCanvas(FPbGrade.Canvas, Format('%s • Enredo: %s', [T.Nacionalidade, T.LigacaoEnredo]), MaxNameW);
      TextRect(Classes.Rect(CardR.Left + 94, CardR.Top + 56, CardR.Right - 10, CardR.Top + 74),
        CardR.Left + 94, CardR.Top + 56, SubTxt, TS);

      // Atributos rápidos
      Font.Height := -10;
      Font.Style := [fsBold];
      Font.Color := ColTxtPrimary;
      StatTxt := EncurtarTextoCanvas(FPbGrade.Canvas,
        Format('PV %d  |  SAN %s  |  MOV %dm', [T.VidaMax, T.TextoSanidadeParaUI(FPapel, Conf), T.Movimento]),
        MaxNameW);
      TextRect(Classes.Rect(CardR.Left + 94, CardR.Top + 74, CardR.Right - 10, CardR.Top + 92),
        CardR.Left + 94, CardR.Top + 74, StatTxt, TS);

      // Rodapé de status na mesa
      if FGerenciador <> nil then
        St := FGerenciador.StatusPersonagem(T.Id)
      else
        St := emDisponivel;
      BonusTravado := (not FModoDev) and (St = emDisponivel) and (T.Categoria = catBonus) and (BonusUsados >= 1) and
                      ((FGerenciador = nil) or not FGerenciador.PermitirExcecaoBonus);

      if St = emMorto then
      begin
        StCol := ColCrimson;
        StTxt := 'MORTO (PERMANENTE)';
      end
      else if St = emEscolhido then
      begin
        StCol := ColAmber;
        StTxt := 'ESCOLHIDO';
      end
      else if BonusTravado then
      begin
        StCol := ColCrimson;
        StTxt := 'BÔNUS TRAVADO (1/1 NA MESA)';
      end
      else
      begin
        StCol := ColGreen;
        StTxt := 'DISPONÍVEL';
      end;

      Brush.Style := bsSolid;
      StR := Classes.Rect(CardR.Left + 10, CardR.Bottom - 30, CardR.Right - 10, CardR.Bottom - 10);
      Brush.Color := MixColorCat(ColWell, StCol, 0.14);
      Pen.Color := MixColorCat(ColBorder, StCol, 0.55);
      Rectangle(StR);
      Brush.Style := bsClear;
      Font.Height := -10;
      Font.Style := [fsBold];
      Font.Color := StCol;
      TS.Alignment := taCenter;
      TextRect(StR, StR.Left, StR.Top, StTxt, TS);
      Brush.Style := bsSolid;
    end;
  end;

  if Assigned(FBufGrade) then
    FPbGrade.Canvas.Draw(0, 0, FBufGrade);
end;

procedure TPanelCatalogoOVS.FiltroButtonPaint(Sender: TObject);
var
  Btn: TSpeedButton;
  IsAtivo, IsHover: Boolean;
  FillCol, BdrCol, TxtCol: TColor;
  TS: TTextStyle;
  Pt: TPoint;
begin
  if not (Sender is TSpeedButton) then Exit;
  Btn := TSpeedButton(Sender);
  IsAtivo := Btn.Tag = FFiltroCategoria;
  Pt := Btn.ScreenToClient(Mouse.CursorPos);
  IsHover := Btn.Enabled and PtInRect(Btn.ClientRect, Pt);

  if IsAtivo then
  begin
    FillCol := MixColorCat(ColCardHdr, ColCrimson, 0.28);
    BdrCol := ColCrimsonBright;
    TxtCol := ColTxtPrimary;
  end
  else if IsHover then
  begin
    FillCol := ColHover;
    BdrCol := ColBorderHi;
    TxtCol := ColTxtPrimary;
  end
  else
  begin
    FillCol := ColWell;
    BdrCol := ColBorder;
    TxtCol := ColTxtMuted;
  end;

  with Btn.Canvas do
  begin
    Brush.Color := FillCol;
    Pen.Color := BdrCol;
    Rectangle(0, 0, Btn.Width, Btn.Height);
    if IsAtivo then
    begin
      Brush.Color := ColCrimsonBright;
      FillRect(Classes.Rect(1, Btn.Height - 3, Btn.Width - 1, Btn.Height - 1));
    end;
    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
    if Btn.Width < 110 then
      Font.Height := -10
    else
      Font.Height := -11;
    Font.Style := [fsBold];
    Font.Color := TxtCol;
    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TextRect(Classes.Rect(0, 0, Btn.Width, Btn.Height), 0, 0, Btn.Caption, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TPanelCatalogoOVS.BtnConfirmarPaint(Sender: TObject);
var
  IsHover, IsDown: Boolean;
  FillCol, BdrCol, TxtCol: TColor;
  TS: TTextStyle;
  Pt: TPoint;
begin
  Pt := FBtnConfirmar.ScreenToClient(Mouse.CursorPos);
  IsHover := FBtnConfirmar.Enabled and PtInRect(FBtnConfirmar.ClientRect, Pt);
  IsDown := FBtnConfirmar.Enabled and (csLButtonDown in FBtnConfirmar.ControlState);

  if not FBtnConfirmar.Enabled then
  begin
    FillCol := ColWell;
    BdrCol := ColBorder;
    TxtCol := ColTxtDim;
  end
  else if IsDown then
  begin
    FillCol := ColCrimsonDark;
    BdrCol := ColCrimsonBright;
    TxtCol := ColTxtPrimary;
  end
  else if IsHover then
  begin
    FillCol := MixColorCat(ColCrimsonDark, ColCrimson, 0.45);
    BdrCol := ColCrimsonBright;
    TxtCol := clWhite;
  end
  else
  begin
    FillCol := MixColorCat(ColCrimsonDark, ColCrimson, 0.25);
    BdrCol := ColCrimsonBright;
    TxtCol := ColTxtPrimary;
  end;

  with FBtnConfirmar.Canvas do
  begin
    Brush.Color := FillCol;
    Pen.Color := BdrCol;
    Rectangle(0, 0, FBtnConfirmar.Width, FBtnConfirmar.Height);
    if FBtnConfirmar.Enabled then
    begin
      Brush.Color := ColCrimsonBright;
      FillRect(Classes.Rect(1, 1, 5, FBtnConfirmar.Height - 1));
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
    TextRect(Classes.Rect(6, 0, FBtnConfirmar.Width - 4, FBtnConfirmar.Height), 6, 0, FBtnConfirmar.Caption, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TPanelCatalogoOVS.ComboDarkDrawItem(Control: TWinControl; Index: Integer;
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

procedure TPanelCatalogoOVS.FiltroButtonClick(Sender: TObject);
begin
  if not (Sender is TSpeedButton) then Exit;
  FFiltroCategoria := TSpeedButton(Sender).Tag;
  FBtnFiltroTodos.Invalidate;
  FBtnFiltroNormais.Invalidate;
  FBtnFiltroBonus.Invalidate;
  ReconstruirListaVisivel;
  PosicionarGrade;
  AtualizarDossier;
end;

function TPanelCatalogoOVS.IndiceNoPonto(X, Y: Integer): Integer;
var
  Col, Row, Idx, CardX, CardY: Integer;
begin
  Result := -1;
  if (X < FCardGap) or (Y < FCardGap) or (FCardCols <= 0) then Exit;
  Col := (X - FCardGap) div (FCardW + FCardGap);
  Row := (Y - FCardGap) div (FCardH + FCardGap);
  if (Col < 0) or (Col >= FCardCols) then Exit;

  CardX := FCardGap + Col * (FCardW + FCardGap);
  CardY := FCardGap + Row * (FCardH + FCardGap);
  if (X > CardX + FCardW) or (Y > CardY + FCardH) then Exit;

  Idx := Row * FCardCols + Col;
  if (Idx >= 0) and (Idx < FListaVisivel.Count) then
    Result := Idx;
end;

procedure TPanelCatalogoOVS.PbGradeMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  Idx: Integer;
  NewHover: string;
begin
  Idx := IndiceNoPonto(X, Y);
  if Idx >= 0 then
    NewHover := TPersonagemTemplate(FListaVisivel[Idx]).Id
  else
    NewHover := '';
  if NewHover <> FHoverId then
  begin
    FHoverId := NewHover;
    FPbGrade.Invalidate;
  end;
end;

procedure TPanelCatalogoOVS.PbGradeMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Idx: Integer;
  NewId: string;
begin
  if Button <> mbLeft then Exit;
  Idx := IndiceNoPonto(X, Y);
  if Idx < 0 then Exit;
  NewId := TPersonagemTemplate(FListaVisivel[Idx]).Id;
  if not SameText(NewId, FSelecionadoId) then
  begin
    FSelecionadoId := NewId;
    FPbGrade.Invalidate;
    AtualizarDossier;
  end;
end;

procedure TPanelCatalogoOVS.PbGradeMouseLeave(Sender: TObject);
begin
  if FHoverId <> '' then
  begin
    FHoverId := '';
    FPbGrade.Invalidate;
  end;
end;

procedure TPanelCatalogoOVS.CbCaminhoChange(Sender: TObject);
begin
  AtualizarDossier;
end;

procedure TPanelCatalogoOVS.CamposTextoChange(Sender: TObject);
begin
  AtualizarCamposConfirmacao;
  FBtnConfirmar.Invalidate;
end;

procedure TPanelCatalogoOVS.DefinirPapel(APapel: TPapelUsuario);
begin
  if FModoDev then
    FPapel := puMestre
  else
    FPapel := APapel;
  AtualizarDados;
  AtualizarCamposConfirmacao;
  if Assigned(FBtnConfirmar) then
    FBtnConfirmar.Invalidate;
end;

procedure TPanelCatalogoOVS.DefinirPersonagemAssumido(const AId: string);
begin
  if SameText(Trim(FPersonagemAssumidoId), Trim(AId)) then Exit;
  FPersonagemAssumidoId := Trim(AId);
  if FInicializado then
    AtualizarDossier;
end;

procedure TPanelCatalogoOVS.SelecionarPrimeiroComHabilidadeOculta;
var
  i: Integer;
  T: TPersonagemTemplate;
begin
  if FListaVisivel = nil then Exit;
  for i := 0 to FListaVisivel.Count - 1 do
  begin
    T := TPersonagemTemplate(FListaVisivel[i]);
    if (T <> nil) and T.HabilidadesOcultasNoCatalogo then
    begin
      FSelecionadoId := T.Id;
      AtualizarDossier;
      if Assigned(FPbGrade) then FPbGrade.Invalidate;
      Exit;
    end;
  end;
end;

procedure TPanelCatalogoOVS.SelecionarPorId(const AId: string);
var
  i: Integer;
  T: TPersonagemTemplate;
begin
  if (FListaVisivel = nil) or (Trim(AId) = '') then Exit;
  for i := 0 to FListaVisivel.Count - 1 do
  begin
    T := TPersonagemTemplate(FListaVisivel[i]);
    if (T <> nil) and SameText(T.Id, Trim(AId)) then
    begin
      FSelecionadoId := T.Id;
      AtualizarDossier;
      if Assigned(FPbGrade) then FPbGrade.Invalidate;
      Exit;
    end;
  end;
end;

procedure TPanelCatalogoOVS.DefinirModoDev(Ativo: Boolean);
begin
  FModoDev := Ativo;
  if FModoDev then
    FPapel := puMestre
  else
    FPapel := puJogador;
  AtualizarDados;
  AtualizarCamposConfirmacao;
  if Assigned(FBtnConfirmar) then
    FBtnConfirmar.Invalidate;
end;

procedure TPanelCatalogoOVS.BtnConfirmarClick(Sender: TObject);
var
  T: TPersonagemTemplate;
  Motivo, CaminhoSel, JogDev: string;
  NovaFicha: TCobaia;
  SanIni: Integer;
  MsgConfirm: string;
begin
  if FGerenciador = nil then Exit;
  T := ObterTemplateSelecionado;
  if T = nil then Exit;

  CaminhoSel := '';
  if T.ExigeEscolhaCaminho then
    CaminhoSel := Trim(FCbCaminho.Text);

  if FModoDev then
  begin
    if T.UsaSanidade then
      SanIni := T.SanidadeMax
    else
      SanIni := 1;
    JogDev := Trim(FEdJogador.Text);
    if JogDev = '' then
      JogDev := 'DEV';
    NovaFicha := TCobaia.Create(T.NomeExibicao, T.VidaMax, SanIni);
    T.AplicarEmCobaia(NovaFicha, JogDev, Trim(FEdNomeLivre.Text), CaminhoSel, Trim(FEdFobia.Text));
    AtualizarDados;
    if Assigned(FOnFichaInstanciada) then
      FOnFichaInstanciada(NovaFicha)
    else
      NovaFicha.Free;
    Exit;
  end;

  if not FGerenciador.PodeEscolher(T.Id, FEdJogador.Text, Motivo) then
  begin
    FLbAviso.Font.Color := ColCrimson;
    FLbAviso.Caption := Motivo;
    Exit;
  end;
  if T.NomeDefinivelPeloJogador and (Trim(FEdNomeLivre.Text) = '') then
  begin
    FLbAviso.Font.Color := ColCrimson;
    FLbAviso.Caption := 'Informe o nome escolhido para a cobaia.';
    Exit;
  end;
  if T.ExigeEscolhaCaminho and (CaminhoSel = '') then
  begin
    FLbAviso.Font.Color := ColCrimson;
    FLbAviso.Caption := 'Selecione um caminho para este personagem.';
    Exit;
  end;
  if T.ExigeEscolhaFobia and (Trim(FEdFobia.Text) = '') then
  begin
    FLbAviso.Font.Color := ColCrimson;
    FLbAviso.Caption := 'Informe a fobia escolhida pelo jogador.';
    Exit;
  end;

  MsgConfirm := Format(
    'Confirmar "%s" para o jogador "%s"?' + LineEnding + LineEnding +
    '• A escolha é definitiva na mesa (sem troca e morte permanente).' + LineEnding +
    '• Campos ocultos (???) serão revelados agora e requerem ciência do mestre.',
    [T.NomeExibicao, Trim(FEdJogador.Text)]);

  if MessageDlg('Confirmar Escolha no Catálogo', MsgConfirm, mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  if not FGerenciador.ConfirmarEscolha(T.Id, FEdJogador.Text, FEdNomeLivre.Text,
    CaminhoSel, FEdFobia.Text, Motivo) then
  begin
    FLbAviso.Font.Color := ColCrimson;
    FLbAviso.Caption := Motivo;
    Exit;
  end;

  FPersonagemAssumidoId := T.Id;
  NovaFicha := FGerenciador.InstanciarFichaConfirmada(T.Id);
  AtualizarDados;
  if Assigned(FOnFichaInstanciada) and (NovaFicha <> nil) then
    FOnFichaInstanciada(NovaFicha)
  else if NovaFicha <> nil then
    NovaFicha.Free;
end;

end.
