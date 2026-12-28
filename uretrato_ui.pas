unit uretrato_ui;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Math, Types, Controls, Graphics, ExtCtrls, StdCtrls,
  Buttons, Forms, Dialogs, LCLType, LCLIntf, LazUTF8, Ucore, utokens_visual;

function ExecutarDialogoPortraitOVS(AOwner: TComponent; Cobaia: TCobaia;
  const PastaBase: string; EmblemaFallback: TPicture): Boolean;

implementation

function ColDarkBg: TColor; inline; begin Result := RGBToColor(10, 11, 13); end;
function ColSidebar: TColor; inline; begin Result := RGBToColor(15, 16, 19); end;
function ColCard: TColor; inline; begin Result := RGBToColor(22, 23, 27); end;
function ColCardHdr: TColor; inline; begin Result := RGBToColor(30, 31, 36); end;
function ColWell: TColor; inline; begin Result := RGBToColor(11, 12, 14); end;
function ColHover: TColor; inline; begin Result := RGBToColor(39, 40, 46); end;
function ColBorder: TColor; inline; begin Result := RGBToColor(46, 47, 54); end;
function ColBorderHi: TColor; inline; begin Result := RGBToColor(78, 80, 88); end;
function ColTxtPrimary: TColor; inline; begin Result := RGBToColor(235, 232, 226); end;
function ColTxtMuted: TColor; inline; begin Result := RGBToColor(152, 150, 156); end;
function ColTxtDim: TColor; inline; begin Result := RGBToColor(100, 99, 106); end;
function ColCrimson: TColor; inline; begin Result := RGBToColor(218, 28, 42); end;
function ColCrimsonBright: TColor; inline; begin Result := RGBToColor(242, 46, 58); end;
function ColCrimsonDark: TColor; inline; begin Result := RGBToColor(76, 12, 18); end;
function ColCrimsonText: TColor; inline; begin Result := RGBToColor(242, 82, 92); end;

function MixColorRet(C1, C2: TColor; T: Double): TColor;
var
  R1, G1, B1, R2, G2, B2: Byte;
begin
  if T <= 0 then Exit(C1);
  if T >= 1 then Exit(C2);
  RedGreenBlue(ColorToRGB(C1), R1, G1, B1);
  RedGreenBlue(ColorToRGB(C2), R2, G2, B2);
  Result := RGBToColor(
    EnsureRange(Round(R1 + (R2 - R1) * T), 0, 255),
    EnsureRange(Round(G1 + (G2 - G1) * T), 0, 255),
    EnsureRange(Round(B1 + (B2 - B1) * T), 0, 255));
end;

function FormatarNomeRetrato(const NomeArq: string): string;
var
  Base, Palavra: string;
  Partes: TStringList;
  i: Integer;
begin
  Base := ChangeFileExt(ExtractFileName(NomeArq), '');
  Partes := TStringList.Create;
  try
    Partes.StrictDelimiter := True;
    Partes.Delimiter := '-';
    Partes.DelimitedText := Base;
    Result := '';
    for i := 0 to Partes.Count - 1 do
    begin
      Palavra := Trim(Partes[i]);
      if Palavra = '' then Continue;
      Palavra := UTF8UpperCase(UTF8Copy(Palavra, 1, 1)) + UTF8LowerCase(UTF8Copy(Palavra, 2, UTF8Length(Palavra)));
      if Result <> '' then
        Result := Result + ' ';
      Result := Result + Palavra;
    end;
  finally
    Partes.Free;
  end;
  if Result = '' then
    Result := NomeArq;
end;

function ResolverArquivoPortrait(const PastaBase, Caminho: string): string;
var
  Base, Cand: string;
begin
  Result := '';
  if Trim(Caminho) = '' then Exit;
  if FileExists(Caminho) then Exit(Caminho);
  Base := IncludeTrailingPathDelimiter(PastaBase);
  Cand := Base + StringReplace(Caminho, '/', PathDelim, [rfReplaceAll]);
  if FileExists(Cand) then Exit(Cand);
  Cand := GetCurrentDir + PathDelim + StringReplace(Caminho, '/', PathDelim, [rfReplaceAll]);
  if FileExists(Cand) then Exit(Cand);
end;

type
  { TDialogoPortraitForm }

  TDialogoPortraitForm = class(TForm)
  private
    FCobaia: TCobaia;
    FPastaBase: string;
    FEmblemaFallback: TPicture;
    FPicPreview: TPicture;
    FCaminhosCombo: TStringList;
    FCaminhoAtual: string;

    FPbPreview: TPaintBox;
    FLbNome: TLabel;
    FLbMeta: TLabel;
    FLbCombo: TLabel;
    FCbRetratos: TComboBox;
    FLbEstado: TLabel;
    FPnlWrapEstado: TPanel;
    FEdEstado: TEdit;
    FBtnImportar: TSpeedButton;
    FBtnRestaurar: TSpeedButton;
    FLbNotaCloud: TLabel;
    FBtnAplicar: TSpeedButton;
    FBtnCancelar: TSpeedButton;

    procedure CarregarOpcoesCombo;
    procedure SelecionarNoComboPorCaminho(const Cam: string);
    procedure AtualizarPreviewImagem;
    procedure PbPreviewPaint(Sender: TObject);
    procedure FormPaintHandler(Sender: TObject);
    procedure WrapperEstadoPaint(Sender: TObject);
    procedure ComboDarkDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure BotaoPaint(Sender: TObject);
    procedure CbRetratosChange(Sender: TObject);
    procedure EdEstadoChange(Sender: TObject);
    procedure BtnImportarClick(Sender: TObject);
    procedure BtnRestaurarClick(Sender: TObject);
    procedure BtnAplicarClick(Sender: TObject);
    procedure BtnCancelarClick(Sender: TObject);
  public
    constructor CreateDialog(AOwner: TComponent; ACobaia: TCobaia;
      const APastaBase: string; AEmblemaFallback: TPicture);
    destructor Destroy; override;
  end;

constructor TDialogoPortraitForm.CreateDialog(AOwner: TComponent;
  ACobaia: TCobaia; const APastaBase: string; AEmblemaFallback: TPicture);
begin
  inherited CreateNew(AOwner);
  FCobaia := ACobaia;
  FPastaBase := APastaBase;
  FEmblemaFallback := AEmblemaFallback;
  FPicPreview := TPicture.Create;
  FCaminhosCombo := TStringList.Create;
  FCaminhoAtual := '';
  if FCobaia <> nil then
    FCaminhoAtual := Trim(FCobaia.RetratoCustomCaminho);

  Caption := 'EFÚGIO // Portrait da Cobaia';
  BorderStyle := bsDialog;
  Position := poMainFormCenter;
  ClientWidth := 540;
  ClientHeight := 400;
  Color := ColDarkBg;
  Font.Name := FonteNome(fpTexto);
  Font.Color := ColTxtPrimary;
  DoubleBuffered := True;
  OnPaint := @FormPaintHandler;

  FPbPreview := TPaintBox.Create(Self);
  FPbPreview.Parent := Self;
  FPbPreview.SetBounds(18, 20, 248, 248);
  FPbPreview.OnPaint := @PbPreviewPaint;

  FLbNome := TLabel.Create(Self);
  FLbNome.Parent := Self;
  FLbNome.AutoSize := False;
  FLbNome.SetBounds(284, 20, 238, 22);
  FLbNome.Font.Name := FonteNome(fpTexto);
  FLbNome.Font.Height := -15;
  FLbNome.Font.Style := [fsBold];
  FLbNome.Font.Color := ColTxtPrimary;
  if FCobaia <> nil then
    FLbNome.Caption := FCobaia.Nome
  else
    FLbNome.Caption := 'Cobaia';

  FLbMeta := TLabel.Create(Self);
  FLbMeta.Parent := Self;
  FLbMeta.AutoSize := False;
  FLbMeta.SetBounds(284, 44, 238, 16);
  FLbMeta.Font.Name := FonteNome(fpTexto);
  FLbMeta.Font.Height := -10;
  FLbMeta.Font.Color := ColCrimsonText;
  if FCobaia <> nil then
    FLbMeta.Caption := Format('Revisão #%d  •  Instalação Mar Negro', [FCobaia.RetratoRevisao])
  else
    FLbMeta.Caption := 'Revisão #0';

  FLbCombo := TLabel.Create(Self);
  FLbCombo.Parent := Self;
  FLbCombo.AutoSize := False;
  FLbCombo.SetBounds(284, 72, 238, 16);
  FLbCombo.Font.Name := FonteNome(fpTexto);
  FLbCombo.Font.Height := -11;
  FLbCombo.Font.Style := [fsBold];
  FLbCombo.Font.Color := ColTxtMuted;
  FLbCombo.Caption := 'Retrato na mesa:';

  FCbRetratos := TComboBox.Create(Self);
  FCbRetratos.Parent := Self;
  FCbRetratos.SetBounds(284, 92, 238, 24);
  FCbRetratos.Style := csOwnerDrawFixed;
  FCbRetratos.Color := ColWell;
  FCbRetratos.Font.Name := FonteNome(fpTexto);
  FCbRetratos.Font.Height := -11;
  FCbRetratos.Font.Color := ColTxtPrimary;
  FCbRetratos.ItemHeight := 20;
  FCbRetratos.OnDrawItem := @ComboDarkDrawItem;
  FCbRetratos.OnChange := @CbRetratosChange;

  FLbEstado := TLabel.Create(Self);
  FLbEstado.Parent := Self;
  FLbEstado.AutoSize := False;
  FLbEstado.SetBounds(284, 128, 238, 16);
  FLbEstado.Font.Name := FonteNome(fpTexto);
  FLbEstado.Font.Height := -11;
  FLbEstado.Font.Style := [fsBold];
  FLbEstado.Font.Color := ColTxtMuted;
  FLbEstado.Caption := 'Estado / Variante:';

  FPnlWrapEstado := TPanel.Create(Self);
  FPnlWrapEstado.Parent := Self;
  FPnlWrapEstado.SetBounds(284, 148, 238, 24);
  FPnlWrapEstado.BevelOuter := bvNone;
  FPnlWrapEstado.Color := ColWell;
  FPnlWrapEstado.Caption := '';
  FPnlWrapEstado.OnPaint := @WrapperEstadoPaint;

  FEdEstado := TEdit.Create(Self);
  FEdEstado.Parent := FPnlWrapEstado;
  FEdEstado.BorderStyle := bsNone;
  FEdEstado.Color := ColWell;
  FEdEstado.Font.Name := FonteNome(fpTexto);
  FEdEstado.Font.Height := -11;
  FEdEstado.Font.Color := ColTxtPrimary;
  FEdEstado.TextHint := 'Ex.: Normal, Ferido, Insano, Ira...';
  FEdEstado.Align := alClient;
  FEdEstado.BorderSpacing.Left := 6;
  FEdEstado.BorderSpacing.Right := 6;
  FEdEstado.BorderSpacing.Top := 4;
  FEdEstado.BorderSpacing.Bottom := 3;
  if FCobaia <> nil then
    FEdEstado.Text := FCobaia.RetratoEstado;
  FEdEstado.OnChange := @EdEstadoChange;

  FBtnImportar := TSpeedButton.Create(Self);
  FBtnImportar.Parent := Self;
  FBtnImportar.Tag := 0;
  FBtnImportar.SetBounds(284, 188, 238, 30);
  FBtnImportar.Caption := 'Importar Imagem (PNG/JPG)...';
  FBtnImportar.Cursor := crHandPoint;
  FBtnImportar.Flat := True;
  FBtnImportar.OnPaint := @BotaoPaint;
  FBtnImportar.OnClick := @BtnImportarClick;

  FBtnRestaurar := TSpeedButton.Create(Self);
  FBtnRestaurar.Parent := Self;
  FBtnRestaurar.Tag := 2;
  FBtnRestaurar.SetBounds(284, 226, 238, 30);
  FBtnRestaurar.Caption := 'Restaurar Padrão';
  FBtnRestaurar.Cursor := crHandPoint;
  FBtnRestaurar.Flat := True;
  FBtnRestaurar.OnPaint := @BotaoPaint;
  FBtnRestaurar.OnClick := @BtnRestaurarClick;

  FLbNotaCloud := TLabel.Create(Self);
  FLbNotaCloud.Parent := Self;
  FLbNotaCloud.AutoSize := False;
  FLbNotaCloud.WordWrap := True;
  FLbNotaCloud.SetBounds(18, 280, 504, 34);
  FLbNotaCloud.Font.Name := FonteNome(fpTexto);
  FLbNotaCloud.Font.Height := -10;
  FLbNotaCloud.Font.Color := ColTxtMuted;
  FLbNotaCloud.Caption := 'Arquivo local ou variante aplicada imediatamente na ficha.' + LineEnding +
    'Sincronização ao vivo pelo Mestre entrará na Etapa 4 (Cloud).';

  FBtnAplicar := TSpeedButton.Create(Self);
  FBtnAplicar.Parent := Self;
  FBtnAplicar.Tag := 1;
  FBtnAplicar.SetBounds(284, 344, 144, 36);
  FBtnAplicar.Caption := 'Aplicar Portrait';
  FBtnAplicar.Cursor := crHandPoint;
  FBtnAplicar.Flat := True;
  FBtnAplicar.OnPaint := @BotaoPaint;
  FBtnAplicar.OnClick := @BtnAplicarClick;

  FBtnCancelar := TSpeedButton.Create(Self);
  FBtnCancelar.Parent := Self;
  FBtnCancelar.Tag := 0;
  FBtnCancelar.SetBounds(436, 344, 86, 36);
  FBtnCancelar.Caption := 'Cancelar';
  FBtnCancelar.Cursor := crHandPoint;
  FBtnCancelar.Flat := True;
  FBtnCancelar.OnPaint := @BotaoPaint;
  FBtnCancelar.OnClick := @BtnCancelarClick;

  CarregarOpcoesCombo;
  SelecionarNoComboPorCaminho(FCaminhoAtual);
  AtualizarPreviewImagem;
end;

destructor TDialogoPortraitForm.Destroy;
begin
  FPicPreview.Free;
  FCaminhosCombo.Free;
  inherited Destroy;
end;

procedure TDialogoPortraitForm.CarregarOpcoesCombo;
var
  DirRetratos: string;
  SR: TSearchRec;
  ListaArqs: TStringList;
  i: Integer;
begin
  FCbRetratos.Items.BeginUpdate;
  ListaArqs := TStringList.Create;
  try
    FCbRetratos.Items.Clear;
    FCaminhosCombo.Clear;

    FCbRetratos.Items.Add('(Padrão da ficha)');
    FCaminhosCombo.Add('');

    DirRetratos := IncludeTrailingPathDelimiter(FPastaBase) + 'assets' + PathDelim + 'retratos';
    if not DirectoryExists(DirRetratos) then
      DirRetratos := GetCurrentDir + PathDelim + 'assets' + PathDelim + 'retratos';

    if DirectoryExists(DirRetratos) then
    begin
      if FindFirst(IncludeTrailingPathDelimiter(DirRetratos) + '*.png', faAnyFile, SR) = 0 then
      begin
        try
          repeat
            if (SR.Attr and faDirectory) = 0 then
              ListaArqs.Add(SR.Name);
          until FindNext(SR) <> 0;
        finally
          FindClose(SR);
        end;
      end;
      ListaArqs.Sort;
      for i := 0 to ListaArqs.Count - 1 do
      begin
        FCbRetratos.Items.Add(FormatarNomeRetrato(ListaArqs[i]));
        FCaminhosCombo.Add('assets/retratos/' + ListaArqs[i]);
      end;
    end;
  finally
    ListaArqs.Free;
    FCbRetratos.Items.EndUpdate;
  end;
end;

procedure TDialogoPortraitForm.SelecionarNoComboPorCaminho(const Cam: string);
var
  i: Integer;
  Norm: string;
begin
  Norm := Trim(Cam);
  if Norm = '' then
  begin
    if FCbRetratos.Items.Count > 0 then
      FCbRetratos.ItemIndex := 0;
    Exit;
  end;

  for i := 0 to FCaminhosCombo.Count - 1 do
  begin
    if SameText(FCaminhosCombo[i], Norm) then
    begin
      FCbRetratos.ItemIndex := i;
      Exit;
    end;
  end;

  FCbRetratos.Items.Add('(Customizado: ' + ExtractFileName(Norm) + ')');
  FCaminhosCombo.Add(Norm);
  FCbRetratos.ItemIndex := FCaminhosCombo.Count - 1;
end;

procedure TDialogoPortraitForm.AtualizarPreviewImagem;
var
  Alvo, Resolvido: string;
begin
  FPicPreview.Clear;
  Alvo := Trim(FCaminhoAtual);
  if (Alvo = '') and (FCobaia <> nil) then
    Alvo := Trim(FCobaia.RetratoArquivo);

  Resolvido := ResolverArquivoPortrait(FPastaBase, Alvo);
  if Resolvido <> '' then
  begin
    try
      FPicPreview.LoadFromFile(Resolvido);
    except
      FPicPreview.Clear;
    end;
  end;
  FPbPreview.Invalidate;
end;

procedure TDialogoPortraitForm.FormPaintHandler(Sender: TObject);
begin
  with Canvas do
  begin
    Brush.Color := ColDarkBg;
    FillRect(0, 0, ClientWidth, ClientHeight);

    Brush.Color := ColSidebar;
    FillRect(0, 326, ClientWidth, ClientHeight);

    Pen.Color := ColCrimson;
    MoveTo(0, 0);
    LineTo(ClientWidth, 0);
    MoveTo(0, 1);
    LineTo(ClientWidth, 1);

    Pen.Color := ColBorder;
    MoveTo(0, 326);
    LineTo(ClientWidth, 326);
  end;
end;

procedure TDialogoPortraitForm.WrapperEstadoPaint(Sender: TObject);
begin
  with FPnlWrapEstado.Canvas do
  begin
    Brush.Color := ColWell;
    Pen.Color := ColBorderHi;
    Rectangle(0, 0, FPnlWrapEstado.Width, FPnlWrapEstado.Height);
  end;
end;

procedure TDialogoPortraitForm.PbPreviewPaint(Sender: TObject);
var
  W, H, AreaW, AreaH, DrawW, DrawH, DX, DY: Integer;
  PicUso: TPicture;
  BarR, ImgR: TRect;
  TS: TTextStyle;
  StatusTxt: string;
begin
  W := FPbPreview.Width;
  H := FPbPreview.Height;

  with FPbPreview.Canvas do
  begin
    Brush.Color := ColWell;
    Pen.Color := ColCrimson;
    Rectangle(0, 0, W, H);

    ImgR := Classes.Rect(4, 4, W - 4, H - 26);
    PicUso := nil;
    if (FPicPreview <> nil) and (FPicPreview.Graphic <> nil) and (not FPicPreview.Graphic.Empty) then
      PicUso := FPicPreview
    else if (FEmblemaFallback <> nil) and (FEmblemaFallback.Graphic <> nil) and (not FEmblemaFallback.Graphic.Empty) then
      PicUso := FEmblemaFallback;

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

    // Retículas de mira tática nos cantos
    Pen.Color := ColCrimsonBright;
    MoveTo(4, 16); LineTo(4, 4); LineTo(16, 4);
    MoveTo(W - 16, 4); LineTo(W - 4, 4); LineTo(W - 4, 16);
    MoveTo(4, H - 36); LineTo(4, H - 26); LineTo(16, H - 26);
    MoveTo(W - 16, H - 26); LineTo(W - 4, H - 26); LineTo(W - 4, H - 36);

    BarR := Classes.Rect(1, H - 24, W - 1, H - 1);
    Brush.Color := ColSidebar;
    FillRect(BarR);
    Pen.Color := ColCrimsonDark;
    MoveTo(1, BarR.Top);
    LineTo(W - 1, BarR.Top);

    StatusTxt := Trim(FEdEstado.Text);
    if StatusTxt <> '' then
      StatusTxt := UTF8UpperCase(StatusTxt)
    else if Trim(FCaminhoAtual) <> '' then
      StatusTxt := 'VARIANTE LOCAL'
    else if (FCobaia <> nil) and (Trim(FCobaia.RetratoArquivo) <> '') then
      StatusTxt := 'PADRÃO DA FICHA'
    else
      StatusTxt := 'EMBLEMA EFÚGIO';

    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
    Font.Height := -10;
    Font.Style := [fsBold];
    Font.Color := ColCrimsonText;
    TS := TextStyle;
    TS.Alignment := taCenter;
    TS.Layout := tlCenter;
    TS.SingleLine := True;
    TS.Clipping := True;
    TextRect(BarR, BarR.Left, BarR.Top, StatusTxt, TS);
    Brush.Style := bsSolid;
  end;
end;

procedure TDialogoPortraitForm.ComboDarkDrawItem(Control: TWinControl;
  Index: Integer; ARect: TRect; State: TOwnerDrawState);
var
  CB: TComboBox;
  TS: TTextStyle;
begin
  if not (Control is TComboBox) then Exit;
  CB := TComboBox(Control);
  with CB.Canvas do
  begin
    if odSelected in State then
      Brush.Color := MixColorRet(ColCardHdr, ColCrimson, 0.35)
    else
      Brush.Color := ColWell;
    FillRect(ARect);

    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
    Font.Height := -11;
    Font.Style := [];
    Font.Color := ColTxtPrimary;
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

procedure TDialogoPortraitForm.BotaoPaint(Sender: TObject);
var
  Btn: TSpeedButton;
  IsHover, IsDown: Boolean;
  FillCol, BdrCol, TxtCol: TColor;
  TS: TTextStyle;
  Pt: TPoint;
begin
  if not (Sender is TSpeedButton) then Exit;
  Btn := TSpeedButton(Sender);
  Pt := Btn.ScreenToClient(Mouse.CursorPos);
  IsHover := Btn.Enabled and PtInRect(Btn.ClientRect, Pt);
  IsDown := Btn.Enabled and (csLButtonDown in Btn.ControlState);

  if Btn.Tag = 1 then
  begin
    if IsDown then
      FillCol := ColCrimsonDark
    else if IsHover then
      FillCol := MixColorRet(ColCrimsonDark, ColCrimson, 0.45)
    else
      FillCol := MixColorRet(ColCrimsonDark, ColCrimson, 0.25);
    BdrCol := ColCrimsonBright;
    TxtCol := ColTxtPrimary;
  end
  else if Btn.Tag = 2 then
  begin
    if IsHover then
      FillCol := MixColorRet(ColCardHdr, ColCrimson, 0.25)
    else
      FillCol := ColCardHdr;
    BdrCol := ColCrimson;
    TxtCol := ColCrimsonText;
  end
  else
  begin
    if IsHover then
      FillCol := ColHover
    else
      FillCol := ColCardHdr;
    BdrCol := ColBorderHi;
    TxtCol := ColTxtPrimary;
  end;

  with Btn.Canvas do
  begin
    Brush.Color := FillCol;
    Pen.Color := BdrCol;
    Rectangle(0, 0, Btn.Width, Btn.Height);
    if Btn.Tag = 1 then
    begin
      Brush.Color := ColCrimsonBright;
      FillRect(Classes.Rect(1, 1, 4, Btn.Height - 1));
    end;
    Brush.Style := bsClear;
    Font.Name := FonteNome(fpTexto);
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

procedure TDialogoPortraitForm.CbRetratosChange(Sender: TObject);
var
  Idx: Integer;
begin
  Idx := FCbRetratos.ItemIndex;
  if (Idx >= 0) and (Idx < FCaminhosCombo.Count) then
  begin
    FCaminhoAtual := FCaminhosCombo[Idx];
    AtualizarPreviewImagem;
  end;
end;

procedure TDialogoPortraitForm.EdEstadoChange(Sender: TObject);
begin
  FPbPreview.Invalidate;
end;

procedure TDialogoPortraitForm.BtnImportarClick(Sender: TObject);
var
  Dlg: TOpenDialog;
begin
  Dlg := TOpenDialog.Create(Self);
  try
    Dlg.Title := 'Selecionar Portrait da Cobaia';
    Dlg.Filter := 'Imagens (*.png;*.jpg;*.jpeg;*.bmp)|*.png;*.jpg;*.jpeg;*.bmp';
    if DirectoryExists(IncludeTrailingPathDelimiter(FPastaBase) + 'assets' + PathDelim + 'retratos') then
      Dlg.InitialDir := IncludeTrailingPathDelimiter(FPastaBase) + 'assets' + PathDelim + 'retratos';
    if Dlg.Execute then
    begin
      FCaminhoAtual := Dlg.FileName;
      SelecionarNoComboPorCaminho(FCaminhoAtual);
      AtualizarPreviewImagem;
    end;
  finally
    Dlg.Free;
  end;
end;

procedure TDialogoPortraitForm.BtnRestaurarClick(Sender: TObject);
begin
  FCaminhoAtual := '';
  FEdEstado.Text := '';
  if FCbRetratos.Items.Count > 0 then
    FCbRetratos.ItemIndex := 0;
  AtualizarPreviewImagem;
end;

procedure TDialogoPortraitForm.BtnAplicarClick(Sender: TObject);
var
  Cam, Est: string;
begin
  if FCobaia <> nil then
  begin
    Cam := Trim(FCaminhoAtual);
    Est := Trim(FEdEstado.Text);
    if (Cam = '') and (Est = '') then
    begin
      if (Trim(FCobaia.RetratoCustomCaminho) <> '') or
         (Trim(FCobaia.RetratoEstado) <> '') or
         (Trim(FCobaia.RetratoRemotoUrl) <> '') then
        FCobaia.LimparRetratoOverride;
    end
    else if (Cam <> Trim(FCobaia.RetratoCustomCaminho)) or
            (Est <> Trim(FCobaia.RetratoEstado)) then
      FCobaia.DefinirRetratoOverride(Cam, Est, '');
  end;
  ModalResult := mrOk;
end;

procedure TDialogoPortraitForm.BtnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

function ExecutarDialogoPortraitOVS(AOwner: TComponent; Cobaia: TCobaia;
  const PastaBase: string; EmblemaFallback: TPicture): Boolean;
var
  Dlg: TDialogoPortraitForm;
begin
  Result := False;
  if Cobaia = nil then Exit;
  Dlg := TDialogoPortraitForm.CreateDialog(AOwner, Cobaia, PastaBase, EmblemaFallback);
  try
    Result := Dlg.ShowModal = mrOk;
  finally
    Dlg.Free;
  end;
end;

end.
