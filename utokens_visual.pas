unit utokens_visual;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Graphics, Math, utemas_personagem;

type
  TFontePapel = (fpDisplay, fpTexto, fpDado);

const
  // 6 tokens cromaticos canonicos do Efugio / OVS (contrato visual DESIGN.md)
  // Valores em RGBToColor / $00BBGGRR:
  // Chapa           #16181B
  // Poco            #0C0D0F
  // Osso            #D6D0C2
  // Chumbo          #7C8088
  // Sangue Arterial #9C141A
  // Latao Fosco     #8C7547
  HEX_CHAPA  = '#16181B';
  HEX_POCO   = '#0C0D0F';
  HEX_OSSO   = '#D6D0C2';
  HEX_CHUMBO = '#7C8088';
  HEX_SANGUE = '#9C141A';
  HEX_LATAO  = '#8C7547';

  // Constantes canonicas de geometria
  TOK_RAIO_PADRAO      = 0;
  TOK_SOMBRA_DESLOC_PX = 2;

// Tokens canonicos (6 cores nomeadas)
function TokChapa: TColor; inline;
function TokPoco: TColor; inline;
function TokOsso: TColor; inline;
function TokChumbo: TColor; inline;
function TokSangue: TColor; inline;
function TokLatao: TColor; inline;

// Tokens derivados / ativos (respeitam tingimento de TAtmosferaPersonagem)
function TokDarkBg: TColor; inline;
function TokSidebar: TColor; inline;
function TokCard: TColor; inline;
function TokCardHdr: TColor; inline;
function TokWell: TColor; inline;
function TokHover: TColor; inline;
function TokBorder: TColor; inline;
function TokBorderHi: TColor; inline;

function TokTxtPrimary: TColor; inline;
function TokTxtMuted: TColor; inline;
function TokTxtDim: TColor; inline;

function TokCrimson: TColor; inline;
function TokCrimsonBright: TColor; inline;
function TokCrimsonDark: TColor; inline;
function TokCrimsonText: TColor; inline;
function TokLataoEscuro: TColor; inline;

// Tokens clinicos fixos do monitor vital e barra de VIDA (NUNCA tingidos pela cor do personagem)
function TokVitalNormal: TColor; inline;
function TokVitalNormalGlow: TColor; inline;
function TokVitalCritico: TColor; inline;
function TokVitalCriticoGlow: TColor; inline;
function TokVitalMorto: TColor; inline;
function TokVitalMortoGlow: TColor; inline;
function TokVitalVidaBar: TColor; inline;
function TokVitalVidaDark: TColor; inline;

// Cores de transicao (mantidas na Fatia 1 para compatibilidade;
// serao substituidas pelo sistema sem semaforo na Fatia 3)
function TokSanBlue: TColor; inline;
function TokSanDark: TColor; inline;
function TokGreen: TColor; inline;
function TokGreenDark: TColor; inline;
function TokCyan: TColor; inline;
function TokAmber: TColor; inline;

// Mistura linear entre duas cores
function MixColorVis(C1, C2: TColor; T: Double): TColor;

// Aplica ou reseta o tingimento do tema do personagem sobre a paleta base
procedure AplicarPaletaTemaVisual(const ATema: TTemaPersonagemOVS);
procedure ResetarPaletaVisual;

// Tipografia (3 papeis: Display, Texto, Dado) com carga embarcada e fallback Win32/GTK2
function InicializarFontesVisuais(const DirApp: string; ForcarFallback: Boolean = False): Boolean;
procedure FinalizarFontesVisuais;
function FonteNome(Papel: TFontePapel): string;
function FonteFallbackNome(Papel: TFontePapel): string;
function FonteEmbarcadaAtiva(Papel: TFontePapel): Boolean;
function FontesUsandoFallback: Boolean;
function DetectarFlagFontFallback: Boolean;

// Estilo Poço para inputs nativos (GTK2 RC inline no Linux; helpers de moldura no Win32+GTK2)
function InicializarTemaInputsOS: Boolean;
function TemaInputsOSAtivo: Boolean;
procedure DesenharMolduraPoco(C: TCanvas; W, H: Integer; Focado: Boolean = False);

implementation

uses
  {$IFDEF UNIX}
  dynlibs
  {$ENDIF}
  {$IFDEF WINDOWS}
  Windows
  {$ENDIF}
  ;

{$IFDEF WINDOWS}
const
  FR_PRIVATE_OVS = $10;

function AddFontResourceExW(lpszFilename: PWideChar; fl: DWORD; pdv: Pointer): Integer;
  stdcall; external 'gdi32.dll' name 'AddFontResourceExW';
function RemoveFontResourceExW(lpszFilename: PWideChar; fl: DWORD; pdv: Pointer): BOOL;
  stdcall; external 'gdi32.dll' name 'RemoveFontResourceExW';
{$ENDIF}

{$IFDEF UNIX}
type
  TFcInit = function: LongInt; cdecl;
  TFcConfigAppFontAddFile = function(config: Pointer; filePath: PChar): LongInt; cdecl;
  TPangoCairoFontMapGetDefault = function: Pointer; cdecl;
  TPangoFcFontMapConfigChanged = procedure(fcfontmap: Pointer); cdecl;
  TGtkRcParseString = procedure(rc_string: PChar); cdecl;
{$ENDIF}

var
  // Estado da paleta ativa (inicializada com os mesmos valores da base atual)
  GPalDarkBg: TColor = $000D0B0A;
  GPalSidebar: TColor = $0013100F;
  GPalCard: TColor = $001B1716;
  GPalCardHdr: TColor = $00241F1E;
  GPalWell: TColor = $000E0C0B;
  GPalHover: TColor = $002E2827;
  GPalBorder: TColor = $00362F2E;
  GPalBorderHi: TColor = $0058504E;
  GPalCrimson: TColor = $001A149C;
  GPalCrimsonBright: TColor = $00221CBA;
  GPalCrimsonDark: TColor = $000E0B3A;
  GPalCrimsonText: TColor = $004642C6;

  // Estado das fontes embarcadas
  GFontesFallbackForcado: Boolean = False;
  GFonteCarregada: array[TFontePapel] of Boolean = (False, False, False);
  GTemaInputsOSAtivo: Boolean = False;
  {$IFDEF WINDOWS}
  GFontesWinRegistradas: TStringList = nil;
  {$ENDIF}
  {$IFDEF UNIX}
  GLibFontConfig: TLibHandle = NilHandle;
  {$ENDIF}

function TokChapa: TColor; inline;
begin
  Result := RGBToColor($16, $18, $1B);
end;

function TokPoco: TColor; inline;
begin
  Result := RGBToColor($0C, $0D, $0F);
end;

function TokOsso: TColor; inline;
begin
  Result := RGBToColor($D6, $D0, $C2);
end;

function TokChumbo: TColor; inline;
begin
  Result := RGBToColor($7C, $80, $88);
end;

function TokSangue: TColor; inline;
begin
  Result := RGBToColor($9C, $14, $1A);
end;

function TokLatao: TColor; inline;
begin
  Result := RGBToColor($8C, $75, $47);
end;

function TokDarkBg: TColor; inline; begin Result := GPalDarkBg; end;
function TokSidebar: TColor; inline; begin Result := GPalSidebar; end;
function TokCard: TColor; inline; begin Result := GPalCard; end;
function TokCardHdr: TColor; inline; begin Result := GPalCardHdr; end;
function TokWell: TColor; inline; begin Result := GPalWell; end;
function TokHover: TColor; inline; begin Result := GPalHover; end;
function TokBorder: TColor; inline; begin Result := GPalBorder; end;
function TokBorderHi: TColor; inline; begin Result := GPalBorderHi; end;

function TokTxtPrimary: TColor; inline; begin Result := RGBToColor(224, 220, 214); end;
function TokTxtMuted: TColor; inline; begin Result := RGBToColor(144, 142, 146); end;
function TokTxtDim: TColor; inline; begin Result := RGBToColor(96, 95, 100); end;

function TokCrimson: TColor; inline; begin Result := GPalCrimson; end;
function TokCrimsonBright: TColor; inline; begin Result := GPalCrimsonBright; end;
function TokCrimsonDark: TColor; inline; begin Result := GPalCrimsonDark; end;
function TokCrimsonText: TColor; inline; begin Result := GPalCrimsonText; end;
function TokLataoEscuro: TColor; inline; begin Result := RGBToColor(68, 56, 34); end;

function TokVitalNormal: TColor; inline; begin Result := RGBToColor(58, 178, 92); end;
function TokVitalNormalGlow: TColor; inline; begin Result := RGBToColor(18, 62, 32); end;
function TokVitalCritico: TColor; inline; begin Result := RGBToColor(186, 28, 34); end;
function TokVitalCriticoGlow: TColor; inline; begin Result := RGBToColor(78, 14, 18); end;
function TokVitalMorto: TColor; inline; begin Result := TokChumbo; end;
function TokVitalMortoGlow: TColor; inline; begin Result := RGBToColor(32, 34, 38); end;
function TokVitalVidaBar: TColor; inline; begin Result := RGBToColor(156, 20, 26); end;
function TokVitalVidaDark: TColor; inline; begin Result := RGBToColor(64, 12, 16); end;

function TokSanBlue: TColor; inline; begin Result := RGBToColor($8A, $8F, $98); end;
function TokSanDark: TColor; inline; begin Result := RGBToColor($24, $27, $2C); end;
function TokGreen: TColor; inline; begin Result := RGBToColor($C8, $C2, $B4); end;
function TokGreenDark: TColor; inline; begin Result := RGBToColor($2D, $30, $36); end;
function TokCyan: TColor; inline; begin Result := RGBToColor($B0, $94, $5A); end;
function TokAmber: TColor; inline; begin Result := RGBToColor($B0, $94, $5A); end;

function MixColorVis(C1, C2: TColor; T: Double): TColor;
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

procedure ResetarPaletaVisual;
begin
  GPalDarkBg := RGBToColor(14, 15, 17);
  GPalSidebar := RGBToColor(19, 20, 23);
  GPalCard := RGBToColor(27, 29, 33);
  GPalCardHdr := RGBToColor(35, 37, 42);
  GPalWell := RGBToColor(13, 14, 16);
  GPalHover := RGBToColor(44, 47, 53);
  GPalBorder := RGBToColor(54, 57, 64);
  GPalBorderHi := RGBToColor(80, 84, 92);
  GPalCrimson := TokSangue;
  GPalCrimsonBright := RGBToColor(186, 28, 34);
  GPalCrimsonDark := RGBToColor(58, 11, 14);
  GPalCrimsonText := RGBToColor(198, 66, 70);
end;

procedure AplicarPaletaTemaVisual(const ATema: TTemaPersonagemOVS);
var
  F: Double;
begin
  F := EnsureRange(ATema.IntensidadeFundo, 0.0, 0.45);
  GPalDarkBg := MixColorVis(RGBToColor(14, 15, 17), ATema.CorFundoTinta, F);
  GPalSidebar := MixColorVis(RGBToColor(19, 20, 23), ATema.CorFundoTinta, F * 0.80);
  GPalCard := MixColorVis(RGBToColor(27, 29, 33), ATema.CorFundoTinta, F * 0.60);
  GPalCardHdr := MixColorVis(RGBToColor(35, 37, 42), ATema.CorFundoTinta, F * 0.55);
  GPalWell := MixColorVis(RGBToColor(13, 14, 16), ATema.CorFundoTinta, F * 0.65);
  GPalHover := MixColorVis(RGBToColor(44, 47, 53), ATema.CorFundoTinta, F * 0.45);
  GPalBorder := MixColorVis(RGBToColor(54, 57, 64), ATema.CorAcentoEscuro, 0.18);
  GPalBorderHi := MixColorVis(RGBToColor(80, 84, 92), ATema.CorAcento, 0.14);
  GPalCrimson := ATema.CorAcento;
  GPalCrimsonBright := ATema.CorAcentoVivo;
  GPalCrimsonDark := ATema.CorAcentoEscuro;
  GPalCrimsonText := ATema.CorAcentoTexto;
end;

function FonteFallbackNome(Papel: TFontePapel): string;
begin
  {$IFDEF WINDOWS}
  case Papel of
    fpDisplay: Result := 'Arial Narrow';
    fpTexto:   Result := 'Segoe UI';
    fpDado:    Result := 'Courier New';
  else
    Result := 'Segoe UI';
  end;
  {$ELSE}
  case Papel of
    fpDisplay: Result := 'DejaVu Sans Condensed';
    fpTexto:   Result := 'DejaVu Sans';
    fpDado:    Result := 'DejaVu Sans Mono';
  else
    Result := 'DejaVu Sans';
  end;
  {$ENDIF}
end;

function FonteEmbarcadaNome(Papel: TFontePapel): string;
begin
  case Papel of
    fpDisplay: Result := 'Barlow Condensed';
    fpTexto:   Result := 'Noto Sans';
    fpDado:    Result := 'Courier Prime';
  else
    Result := 'Noto Sans';
  end;
end;

function RegistrarArquivoFonteOS(const CaminhoArq: string): Boolean;
{$IFDEF UNIX}
var
  FnInit: TFcInit;
  FnAdd: TFcConfigAppFontAddFile;
{$ENDIF}
{$IFDEF WINDOWS}
var
  WPath: WideString;
{$ENDIF}
begin
  Result := False;
  if not FileExists(CaminhoArq) then Exit;
  {$IFDEF WINDOWS}
  WPath := UTF8Decode(CaminhoArq);
  if AddFontResourceExW(PWideChar(WPath), FR_PRIVATE_OVS, nil) > 0 then
  begin
    if GFontesWinRegistradas = nil then
      GFontesWinRegistradas := TStringList.Create;
    GFontesWinRegistradas.Add(CaminhoArq);
    Result := True;
  end;
  {$ENDIF}
  {$IFDEF UNIX}
  if GLibFontConfig = NilHandle then
  begin
    GLibFontConfig := LoadLibrary('libfontconfig.so.1');
    if GLibFontConfig = NilHandle then
      GLibFontConfig := LoadLibrary('libfontconfig.so');
    if GLibFontConfig <> NilHandle then
    begin
      Pointer(FnInit) := GetProcedureAddress(GLibFontConfig, 'FcInit');
      if Assigned(FnInit) then
        FnInit();
    end;
  end;
  if GLibFontConfig <> NilHandle then
  begin
    Pointer(FnAdd) := GetProcedureAddress(GLibFontConfig, 'FcConfigAppFontAddFile');
    if Assigned(FnAdd) then
      Result := FnAdd(nil, PChar(CaminhoArq)) <> 0;
  end;
  {$ENDIF}
end;

{$IFDEF UNIX}
procedure NotificarPangoFontesAlteradas;
var
  LibPC, LibPFT: TLibHandle;
  FnGetDef: TPangoCairoFontMapGetDefault;
  FnChanged: TPangoFcFontMapConfigChanged;
  FM: Pointer;
begin
  LibPC := LoadLibrary('libpangocairo-1.0.so.0');
  if LibPC = NilHandle then Exit;
  try
    LibPFT := LoadLibrary('libpangoft2-1.0.so.0');
    if LibPFT = NilHandle then Exit;
    try
      Pointer(FnGetDef) := GetProcedureAddress(LibPC, 'pango_cairo_font_map_get_default');
      Pointer(FnChanged) := GetProcedureAddress(LibPFT, 'pango_fc_font_map_config_changed');
      if Assigned(FnGetDef) and Assigned(FnChanged) then
      begin
        FM := FnGetDef();
        if FM <> nil then
          FnChanged(FM);
      end;
    finally
      UnloadLibrary(LibPFT);
    end;
  finally
    UnloadLibrary(LibPC);
  end;
end;
{$ENDIF}

function ResolverDirFontes(const DirApp: string): string;
var
  Base: string;
begin
  Base := IncludeTrailingPathDelimiter(DirApp);
  Result := Base + 'assets' + PathDelim + 'fontes' + PathDelim;
  if DirectoryExists(Result) then Exit;
  Base := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
  Result := Base + 'assets' + PathDelim + 'fontes' + PathDelim;
  if DirectoryExists(Result) then Exit;
  Result := IncludeTrailingPathDelimiter(GetCurrentDir) + 'assets' + PathDelim + 'fontes' + PathDelim;
end;

function InicializarFontesVisuais(const DirApp: string; ForcarFallback: Boolean): Boolean;
var
  DirFontes: string;
  OkDisp1, OkDisp2, OkTxt1, OkTxt2, OkDad1, OkDad2: Boolean;
begin
  GFonteCarregada[fpDisplay] := False;
  GFonteCarregada[fpTexto] := False;
  GFonteCarregada[fpDado] := False;
  GFontesFallbackForcado := ForcarFallback;

  if ForcarFallback then
    Exit(False);

  DirFontes := ResolverDirFontes(DirApp);
  if not DirectoryExists(DirFontes) then
    Exit(False);

  OkDisp1 := RegistrarArquivoFonteOS(DirFontes + 'BarlowCondensed-SemiBold.ttf');
  OkDisp2 := RegistrarArquivoFonteOS(DirFontes + 'BarlowCondensed-Bold.ttf');
  GFonteCarregada[fpDisplay] := OkDisp1 or OkDisp2;

  OkTxt1 := RegistrarArquivoFonteOS(DirFontes + 'NotoSans-Regular.ttf');
  OkTxt2 := RegistrarArquivoFonteOS(DirFontes + 'NotoSans-Bold.ttf');
  GFonteCarregada[fpTexto] := OkTxt1 and OkTxt2;

  OkDad1 := RegistrarArquivoFonteOS(DirFontes + 'CourierPrime-Regular.ttf');
  OkDad2 := RegistrarArquivoFonteOS(DirFontes + 'CourierPrime-Bold.ttf');
  GFonteCarregada[fpDado] := OkDad1 or OkDad2;

  {$IFDEF UNIX}
  if GFonteCarregada[fpDisplay] or GFonteCarregada[fpTexto] or GFonteCarregada[fpDado] then
    NotificarPangoFontesAlteradas;
  {$ENDIF}

  Result := GFonteCarregada[fpDisplay] and GFonteCarregada[fpTexto] and GFonteCarregada[fpDado];
end;

procedure FinalizarFontesVisuais;
{$IFDEF WINDOWS}
var
  i: Integer;
  WPath: WideString;
{$ENDIF}
begin
  {$IFDEF WINDOWS}
  if GFontesWinRegistradas <> nil then
  begin
    for i := 0 to GFontesWinRegistradas.Count - 1 do
    begin
      WPath := UTF8Decode(GFontesWinRegistradas[i]);
      RemoveFontResourceExW(PWideChar(WPath), FR_PRIVATE_OVS, nil);
    end;
    FreeAndNil(GFontesWinRegistradas);
  end;
  {$ENDIF}
  {$IFDEF UNIX}
  if GLibFontConfig <> NilHandle then
  begin
    UnloadLibrary(GLibFontConfig);
    GLibFontConfig := NilHandle;
  end;
  {$ENDIF}
  GFonteCarregada[fpDisplay] := False;
  GFonteCarregada[fpTexto] := False;
  GFonteCarregada[fpDado] := False;
end;

function FonteNome(Papel: TFontePapel): string;
begin
  if (not GFontesFallbackForcado) and GFonteCarregada[Papel] then
    Result := FonteEmbarcadaNome(Papel)
  else
    Result := FonteFallbackNome(Papel);
end;

function FonteEmbarcadaAtiva(Papel: TFontePapel): Boolean;
begin
  Result := (not GFontesFallbackForcado) and GFonteCarregada[Papel];
end;

function FontesUsandoFallback: Boolean;
begin
  Result := GFontesFallbackForcado or
    (not (GFonteCarregada[fpDisplay] and GFonteCarregada[fpTexto] and GFonteCarregada[fpDado]));
end;

function DetectarFlagFontFallback: Boolean;
var
  i: Integer;
begin
  Result := False;
  for i := 1 to ParamCount do
    if SameText(ParamStr(i), '--font-fallback') then
      Exit(True);
end;

function InicializarTemaInputsOS: Boolean;
{$IFDEF UNIX}
const
  CRcPocoGTK2 =
    'style "ovs_poco_base" {' + LineEnding +
    '  xthickness = 1' + LineEnding +
    '  ythickness = 1' + LineEnding +
    '  bg[NORMAL]      = "#16181B"' + LineEnding +
    '  bg[PRELIGHT]    = "#22262C"' + LineEnding +
    '  bg[ACTIVE]      = "#0C0D0F"' + LineEnding +
    '  bg[SELECTED]    = "#5A1114"' + LineEnding +
    '  bg[INSENSITIVE] = "#121417"' + LineEnding +
    '  base[NORMAL]      = "#0C0D0F"' + LineEnding +
    '  base[PRELIGHT]    = "#121417"' + LineEnding +
    '  base[ACTIVE]      = "#3A1013"' + LineEnding +
    '  base[SELECTED]    = "#5A1114"' + LineEnding +
    '  base[INSENSITIVE] = "#0A0B0D"' + LineEnding +
    '  fg[NORMAL]      = "#D6D0C2"' + LineEnding +
    '  fg[PRELIGHT]    = "#EAE4D8"' + LineEnding +
    '  fg[ACTIVE]      = "#D6D0C2"' + LineEnding +
    '  fg[SELECTED]    = "#EAE4D8"' + LineEnding +
    '  fg[INSENSITIVE] = "#5E626A"' + LineEnding +
    '  text[NORMAL]      = "#D6D0C2"' + LineEnding +
    '  text[PRELIGHT]    = "#EAE4D8"' + LineEnding +
    '  text[ACTIVE]      = "#D6D0C2"' + LineEnding +
    '  text[SELECTED]    = "#EAE4D8"' + LineEnding +
    '  text[INSENSITIVE] = "#6A6E76"' + LineEnding +
    '}' + LineEnding +
    'style "ovs_poco_input" = "ovs_poco_base" {' + LineEnding +
    '  xthickness = 1' + LineEnding +
    '  ythickness = 1' + LineEnding +
    '  bg[NORMAL]   = "#1D2025"' + LineEnding +
    '  bg[PRELIGHT] = "#282C33"' + LineEnding +
    '  bg[ACTIVE]   = "#14161A"' + LineEnding +
    '  base[NORMAL] = "#0C0D0F"' + LineEnding +
    '  fg[NORMAL]   = "#D6D0C2"' + LineEnding +
    '  fg[PRELIGHT] = "#F0EAE0"' + LineEnding +
    '}' + LineEnding +
    'style "ovs_poco_scroll" = "ovs_poco_base" {' + LineEnding +
    '  GtkRange::trough-border = 0' + LineEnding +
    '  GtkScrollbar::slider-width = 12' + LineEnding +
    '  GtkScrollbar::has-backward-stepper = 1' + LineEnding +
    '  GtkScrollbar::has-forward-stepper = 1' + LineEnding +
    '  bg[NORMAL]      = "#2B2F36"' + LineEnding +
    '  bg[PRELIGHT]    = "#424852"' + LineEnding +
    '  bg[ACTIVE]      = "#0C0D0F"' + LineEnding +
    '  bg[INSENSITIVE] = "#16181B"' + LineEnding +
    '  fg[NORMAL]      = "#8E939C"' + LineEnding +
    '  fg[PRELIGHT]    = "#D6D0C2"' + LineEnding +
    '}' + LineEnding +
    'style "ovs_poco_menu" = "ovs_poco_base" {' + LineEnding +
    '  bg[NORMAL]   = "#121417"' + LineEnding +
    '  bg[PRELIGHT] = "#5A1114"' + LineEnding +
    '  bg[SELECTED] = "#5A1114"' + LineEnding +
    '  fg[NORMAL]   = "#D6D0C2"' + LineEnding +
    '  fg[PRELIGHT] = "#F0EAE0"' + LineEnding +
    '}' + LineEnding +
    'class "GtkWidget" style "ovs_poco_base"' + LineEnding +
    'class "GtkEntry" style "ovs_poco_input"' + LineEnding +
    'class "GtkSpinButton" style "ovs_poco_input"' + LineEnding +
    'class "GtkComboBox" style "ovs_poco_input"' + LineEnding +
    'widget_class "*<GtkComboBox>*<GtkToggleButton>*" style "ovs_poco_input"' + LineEnding +
    'widget_class "*<GtkComboBox>*<GtkCellView>*" style "ovs_poco_input"' + LineEnding +
    'class "GtkTextView" style "ovs_poco_input"' + LineEnding +
    'class "GtkTreeView" style "ovs_poco_input"' + LineEnding +
    'class "GtkScrolledWindow" style "ovs_poco_base"' + LineEnding +
    'class "GtkScrollbar" style "ovs_poco_scroll"' + LineEnding +
    'class "GtkVScrollbar" style "ovs_poco_scroll"' + LineEnding +
    'class "GtkHScrollbar" style "ovs_poco_scroll"' + LineEnding +
    'class "GtkCheckButton" style "ovs_poco_input"' + LineEnding +
    'class "GtkMenu" style "ovs_poco_menu"' + LineEnding +
    'class "GtkMenuItem" style "ovs_poco_menu"' + LineEnding;
var
  LibGtk: TLibHandle;
  FnRcParse: TGtkRcParseString;
{$ENDIF}
begin
  Result := False;
  {$IFDEF UNIX}
  LibGtk := LoadLibrary('libgtk-x11-2.0.so.0');
  if LibGtk = NilHandle then
    LibGtk := LoadLibrary('libgtk-x11-2.0.so');
  if LibGtk <> NilHandle then
  begin
    try
      Pointer(FnRcParse) := GetProcedureAddress(LibGtk, 'gtk_rc_parse_string');
      if Assigned(FnRcParse) then
      begin
        FnRcParse(PChar(CRcPocoGTK2));
        GTemaInputsOSAtivo := True;
        Result := True;
      end;
    finally
      UnloadLibrary(LibGtk);
    end;
  end;
  {$ELSE}
  GTemaInputsOSAtivo := True;
  Result := True;
  {$ENDIF}
end;

function TemaInputsOSAtivo: Boolean;
begin
  Result := GTemaInputsOSAtivo;
end;

procedure DesenharMolduraPoco(C: TCanvas; W, H: Integer; Focado: Boolean);
begin
  if (C = nil) or (W < 3) or (H < 3) then Exit;
  C.Brush.Color := TokPoco;
  C.FillRect(0, 0, W, H);
  // Rebaixo Poco: 1px mais escuro em cima/esquerda, 1px mais claro embaixo/direita
  if Focado then
  begin
    C.Pen.Color := TokSangue;
    C.Brush.Style := bsClear;
    C.Rectangle(0, 0, W, H);
  end
  else
  begin
    C.Pen.Color := RGBToColor(5, 6, 7);
    C.MoveTo(0, H - 1);
    C.LineTo(0, 0);
    C.LineTo(W - 1, 0);
    C.Pen.Color := RGBToColor(46, 50, 58);
    C.MoveTo(W - 1, 1);
    C.LineTo(W - 1, H - 1);
    C.LineTo(0, H - 1);
  end;
end;

initialization
  ResetarPaletaVisual;

finalization
  FinalizarFontesVisuais;

end.
