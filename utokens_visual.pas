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

// Movimento reduzido (pausa particulas e pulso sutil preservando interface estatica completa)
function MovimentoReduzidoAtivo: Boolean; inline;
procedure DefinirMovimentoReduzido(Ativo: Boolean);
function DetectarFlagMovimentoReduzido: Boolean;

// Estilo Poço para inputs nativos (GTK2 RC inline no Linux; helpers de moldura no Win32+GTK2)
function InicializarTemaInputsOS: Boolean;
function TemaInputsOSAtivo: Boolean;
procedure DesenharMolduraPoco(C: TCanvas; W, H: Integer; Focado: Boolean = False);
// Bloqueia alteracao de TSpinEdit/TComboBox por roda do mouse quando sem foco e encaminha para o scroll ancestral
procedure TratarScrollSemFoco(Sender: TObject; WheelDelta: Integer; var Handled: Boolean);

// Tarja de Censura (assinatura visual do Efugio para conteudo nao descoberto/bloqueado)
function TokTarjaFundo: TColor; inline;
function TokTarjaBarra: TColor; inline;
function TokTarjaBorda: TColor; inline;
function TokTarjaTexto: TColor; inline;
function TokTarjaAcento: TColor; inline;
procedure DesenharTarjaCensura(
  ACanvas: TCanvas;
  const ARect: TRect;
  const Rotulo: string = 'CENSURADO';
  ComFileteSangue: Boolean = False;
  ComBarrasRedacao: Boolean = False
);

// Estado somente leitura (campos travados na visao do jogador)
function TokReadOnlyFundo: TColor; inline;
function TokReadOnlyBorda: TColor; inline;
function TokReadOnlyTexto: TColor; inline;

// Realce de silhueta alfa dos itens na maleta/mochila (configuravel em um unico lugar)
const
  TOK_REALCE_SILHUETA_ESP_PADRAO = 2;
  TOK_REALCE_SILHUETA_ESP_MIN    = 1;
  TOK_REALCE_SILHUETA_ESP_MAX    = 8;

function RealceSilhuetaCor: TColor; inline;
function RealceSilhuetaEspessura: Integer; inline;
procedure DefinirConfigRealceSilhueta(Cor: TColor; Espessura: Integer);
procedure ResetarConfigRealceSilhueta;

// Calcula o bounding box do conteudo nao-transparente (Alpha >= $2000) de um PNG/TRasterImage.
// Retorna True se o PNG possui canal alfa util e CropR contem a regiao recortada;
// para imagens opacas ou sem alfa util, retorna False e CropR = Rect(0, 0, Width, Height).
function ObterBoundingBoxAlfa(Origem: TPicture; out CropR: TRect): Boolean;

// Gera um PNG 32bpp pre-escalado para DrawWxDrawH com contorno de silhueta dilatado atras do item.
// Se RecortarAlfa=True, recorta o padding transparente (bounding box do alfa) antes do downscale.
// Se Rotacionar90=True, rotaciona a imagem 90 graus horario antes do downscale e o realce acompanha.
// Se o PNG nao tiver canal alfa util (fundo opaco), GerouRealce=False e retorna o sprite escalado puro.
function GerarSpriteComRealceSilhueta(
  Origem: TPicture;
  DrawW, DrawH: Integer;
  CorRealce: TColor;
  Espessura: Integer;
  out GerouRealce: Boolean;
  out PaddingUsado: Integer;
  Rotacionar90: Boolean = False;
  RecortarAlfa: Boolean = True
): TPortableNetworkGraphic;

implementation

uses
  Controls, Forms, IntfGraphics, FPImage, GraphType,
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

  // Configuracao do realce de silhueta alfa na maleta (um unico lugar)
  GRealceCor: TColor = $001A149C; // Sangue Arterial #9C141A
  GRealceEspessura: Integer = TOK_REALCE_SILHUETA_ESP_PADRAO;

  // Estado das fontes embarcadas
  GFontesFallbackForcado: Boolean = False;
  GFonteCarregada: array[TFontePapel] of Boolean = (False, False, False);
  GTemaInputsOSAtivo: Boolean = False;
  GMovimentoReduzido: Boolean = False;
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

function MovimentoReduzidoAtivo: Boolean; inline;
begin
  Result := GMovimentoReduzido;
end;

procedure DefinirMovimentoReduzido(Ativo: Boolean);
begin
  GMovimentoReduzido := Ativo;
end;

function DetectarFlagMovimentoReduzido: Boolean;
var
  i: Integer;
begin
  Result := False;
  for i := 1 to ParamCount do
    if SameText(ParamStr(i), '--reduced-motion') then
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
    '  base[INSENSITIVE] = "#111316"' + LineEnding +
    '  fg[NORMAL]      = "#D6D0C2"' + LineEnding +
    '  fg[PRELIGHT]    = "#EAE4D8"' + LineEnding +
    '  fg[ACTIVE]      = "#D6D0C2"' + LineEnding +
    '  fg[SELECTED]    = "#EAE4D8"' + LineEnding +
    '  fg[INSENSITIVE] = "#5A5F68"' + LineEnding +
    '  text[NORMAL]      = "#D6D0C2"' + LineEnding +
    '  text[PRELIGHT]    = "#EAE4D8"' + LineEnding +
    '  text[ACTIVE]      = "#D6D0C2"' + LineEnding +
    '  text[SELECTED]    = "#EAE4D8"' + LineEnding +
    '  text[INSENSITIVE] = "#BDB7AA"' + LineEnding +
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

procedure TratarScrollSemFoco(Sender: TObject; WheelDelta: Integer; var Handled: Boolean);
var
  WC: TWinControl;
  Anc: TWinControl;
  SB: TScrollingWinControl;
  NovoPos, MaxPos: Integer;
begin
  if not (Sender is TWinControl) then Exit;
  WC := TWinControl(Sender);
  // Se estiver focado e habilitado, deixa o controle processar normalmente
  if WC.Focused and WC.Enabled then Exit;

  // Sem foco: bloqueia alteracao acidental de valor e encaminha scroll para o painel ancestral
  Handled := True;
  Anc := WC.Parent;
  while Anc <> nil do
  begin
    if Anc is TScrollingWinControl then
    begin
      SB := TScrollingWinControl(Anc);
      MaxPos := Max(0, SB.VertScrollBar.Range - SB.ClientHeight);
      if MaxPos > 0 then
      begin
        NovoPos := EnsureRange(SB.VertScrollBar.Position - (WheelDelta div 3), 0, MaxPos);
        SB.VertScrollBar.Position := NovoPos;
      end;
      Exit;
    end;
    Anc := Anc.Parent;
  end;
end;

function RealceSilhuetaCor: TColor; inline;
begin
  Result := GRealceCor;
end;

function RealceSilhuetaEspessura: Integer; inline;
begin
  Result := GRealceEspessura;
end;

procedure DefinirConfigRealceSilhueta(Cor: TColor; Espessura: Integer);
begin
  GRealceCor := Cor;
  GRealceEspessura := EnsureRange(Espessura, TOK_REALCE_SILHUETA_ESP_MIN, TOK_REALCE_SILHUETA_ESP_MAX);
end;

procedure ResetarConfigRealceSilhueta;
begin
  GRealceCor := TokSangue;
  GRealceEspessura := TOK_REALCE_SILHUETA_ESP_PADRAO;
end;

function CalcularBoundingBoxAlfaIntf(SrcIntf: TLazIntfImage; out CropR: TRect): Boolean;
var
  SrcW, SrcH, x, y, MinX, MaxX, MinY, MaxY, TranspCount: Integer;
begin
  Result := False;
  if (SrcIntf = nil) or (SrcIntf.Width <= 0) or (SrcIntf.Height <= 0) then
  begin
    CropR := Classes.Rect(0, 0, 0, 0);
    Exit;
  end;

  SrcW := SrcIntf.Width;
  SrcH := SrcIntf.Height;
  MinX := SrcW;
  MinY := SrcH;
  MaxX := -1;
  MaxY := -1;
  TranspCount := 0;

  for y := 0 to SrcH - 1 do
    for x := 0 to SrcW - 1 do
    begin
      if SrcIntf.Colors[x, y].Alpha < $2000 then
        Inc(TranspCount)
      else
      begin
        if x < MinX then MinX := x;
        if x > MaxX then MaxX := x;
        if y < MinY then MinY := y;
        if y > MaxY then MaxY := y;
      end;
    end;

  // Exige >= 2% de pixels transparentes e pelo menos 1 pixel opaco para considerar alfa util
  if (MaxX >= MinX) and (MaxY >= MinY) and ((TranspCount * 50) >= (SrcW * SrcH)) then
  begin
    CropR := Classes.Rect(MinX, MinY, MaxX + 1, MaxY + 1);
    Result := True;
  end
  else
  begin
    CropR := Classes.Rect(0, 0, SrcW, SrcH);
    Result := False;
  end;
end;

function ObterBoundingBoxAlfa(Origem: TPicture; out CropR: TRect): Boolean;
var
  SrcIntf: TLazIntfImage;
begin
  Result := False;
  CropR := Classes.Rect(0, 0, 0, 0);
  if (Origem = nil) or (Origem.Graphic = nil) or Origem.Graphic.Empty then Exit;
  CropR := Classes.Rect(0, 0, Origem.Width, Origem.Height);
  if not (Origem.Graphic is TRasterImage) then Exit;

  SrcIntf := TRasterImage(Origem.Graphic).CreateIntfImage;
  try
    Result := CalcularBoundingBoxAlfaIntf(SrcIntf, CropR);
  finally
    SrcIntf.Free;
  end;
end;

function GerarSpriteComRealceSilhueta(
  Origem: TPicture;
  DrawW, DrawH: Integer;
  CorRealce: TColor;
  Espessura: Integer;
  out GerouRealce: Boolean;
  out PaddingUsado: Integer;
  Rotacionar90: Boolean = False;
  RecortarAlfa: Boolean = True
): TPortableNetworkGraphic;
type
  TOffsetPt = record
    DX, DY, D2: Integer;
  end;
var
  SrcIntf, OutIntf: TLazIntfImage;
  RawDesc: TRawImageDescription;
  CropR: TRect;
  SrcW, SrcH, CropW, CropH, EffSrcW, EffSrcH, OutW, OutH, Esp, Esp2: Integer;
  x, y, sx0, sy0, sx1, sy1, ox, oy, nx, ny, k, NumOff, MinD2: Integer;
  fx, fy, srcX, srcY, tx, ty, w00, w10, w01, w11: Double;
  c00, c10, c01, c11, Sc, BgC, OutC: TFPColor;
  Scaled: array of TFPColor;
  Mask: array of Byte;
  Offsets: array of TOffsetPt;
  TranspCount: Integer;
  AlfaNaOrigem, TemAlfaUtil: Boolean;
  CR, CG, CB: Byte;
  HaloR, HaloG, HaloB, HaloA: Word;
  Sa, Ha, InvSa, OutA: Double;
begin
  Result := nil;
  GerouRealce := False;
  PaddingUsado := 0;

  if (Origem = nil) or (Origem.Graphic = nil) or Origem.Graphic.Empty or
     (DrawW <= 0) or (DrawH <= 0) then
    Exit;

  if not (Origem.Graphic is TRasterImage) then
    Exit;

  SrcIntf := TRasterImage(Origem.Graphic).CreateIntfImage;
  try
    SrcW := SrcIntf.Width;
    SrcH := SrcIntf.Height;
    if (SrcW <= 0) or (SrcH <= 0) then Exit;

    if RecortarAlfa then
      AlfaNaOrigem := CalcularBoundingBoxAlfaIntf(SrcIntf, CropR)
    else
    begin
      AlfaNaOrigem := False;
      CropR := Classes.Rect(0, 0, SrcW, SrcH);
    end;

    CropW := CropR.Right - CropR.Left;
    CropH := CropR.Bottom - CropR.Top;
    if (CropW <= 0) or (CropH <= 0) then
    begin
      CropR := Classes.Rect(0, 0, SrcW, SrcH);
      CropW := SrcW;
      CropH := SrcH;
    end;

    if Rotacionar90 then
    begin
      EffSrcW := CropH;
      EffSrcH := CropW;
    end
    else
    begin
      EffSrcW := CropW;
      EffSrcH := CropH;
    end;

    // 1. Downscale bilinear sobre a regiao recortada (CropR) para DrawW x DrawH preservando canal alfa
    SetLength(Scaled, DrawW * DrawH);
    TranspCount := 0;
    for y := 0 to DrawH - 1 do
    begin
      if DrawH > 1 then
        fy := (y + 0.5) * (EffSrcH / DrawH) - 0.5
      else
        fy := 0.0;
      if fy < 0 then fy := 0;
      if fy > EffSrcH - 1 then fy := EffSrcH - 1;

      for x := 0 to DrawW - 1 do
      begin
        if DrawW > 1 then
          fx := (x + 0.5) * (EffSrcW / DrawW) - 0.5
        else
          fx := 0.0;
        if fx < 0 then fx := 0;
        if fx > EffSrcW - 1 then fx := EffSrcW - 1;

        if Rotacionar90 then
        begin
          // Rotacao 90° horario dentro do bounding box recortado
          srcX := CropR.Left + fy;
          srcY := CropR.Top + (CropH - 1) - fx;
        end
        else
        begin
          srcX := CropR.Left + fx;
          srcY := CropR.Top + fy;
        end;

        if srcX < CropR.Left then srcX := CropR.Left;
        if srcX > CropR.Right - 1 then srcX := CropR.Right - 1;
        if srcY < CropR.Top then srcY := CropR.Top;
        if srcY > CropR.Bottom - 1 then srcY := CropR.Bottom - 1;

        sx0 := Trunc(srcX);
        sx1 := Min(CropR.Right - 1, sx0 + 1);
        tx := srcX - sx0;
        sy0 := Trunc(srcY);
        sy1 := Min(CropR.Bottom - 1, sy0 + 1);
        ty := srcY - sy0;

        c00 := SrcIntf.Colors[sx0, sy0];
        c10 := SrcIntf.Colors[sx1, sy0];
        c01 := SrcIntf.Colors[sx0, sy1];
        c11 := SrcIntf.Colors[sx1, sy1];

        w00 := (1.0 - tx) * (1.0 - ty);
        w10 := tx * (1.0 - ty);
        w01 := (1.0 - tx) * ty;
        w11 := tx * ty;

        Sc.Red   := EnsureRange(Round(c00.Red * w00 + c10.Red * w10 + c01.Red * w01 + c11.Red * w11), 0, 65535);
        Sc.Green := EnsureRange(Round(c00.Green * w00 + c10.Green * w10 + c01.Green * w01 + c11.Green * w11), 0, 65535);
        Sc.Blue  := EnsureRange(Round(c00.Blue * w00 + c10.Blue * w10 + c01.Blue * w01 + c11.Blue * w11), 0, 65535);
        Sc.Alpha := EnsureRange(Round(c00.Alpha * w00 + c10.Alpha * w10 + c01.Alpha * w01 + c11.Alpha * w11), 0, 65535);

        Scaled[y * DrawW + x] := Sc;
        if Sc.Alpha < $2000 then
          Inc(TranspCount);
      end;
    end;

    // 2. Checa se o PNG possui canal alfa util (na origem antes do recorte ou no sprite escalado)
    TemAlfaUtil := (Espessura > 0) and (AlfaNaOrigem or ((TranspCount * 50) >= (DrawW * DrawH)));

    if not TemAlfaUtil then
    begin
      Esp := 0;
      OutW := DrawW;
      OutH := DrawH;
    end
    else
    begin
      Esp := EnsureRange(Espessura, TOK_REALCE_SILHUETA_ESP_MIN, TOK_REALCE_SILHUETA_ESP_MAX);
      OutW := DrawW + 2 * Esp;
      OutH := DrawH + 2 * Esp;
    end;

    RawDesc.Init_BPP32_B8G8R8A8_BIO_TTB(OutW, OutH);
    OutIntf := TLazIntfImage.Create(OutW, OutH);
    try
      OutIntf.DataDescription := RawDesc;

      if not TemAlfaUtil then
      begin
        for y := 0 to DrawH - 1 do
          for x := 0 to DrawW - 1 do
            OutIntf.Colors[x, y] := Scaled[y * DrawW + x];
        GerouRealce := False;
        PaddingUsado := 0;
      end
      else
      begin
        // 3. Mascara binaria da silhueta alfa
        SetLength(Mask, DrawW * DrawH);
        for k := 0 to DrawW * DrawH - 1 do
          if Scaled[k].Alpha >= $3000 then
            Mask[k] := 1
          else
            Mask[k] := 0;

        // 4. Tabela de offsets circulares para dilatacao suave em raio Esp
        Esp2 := Esp * Esp;
        SetLength(Offsets, (2 * Esp + 1) * (2 * Esp + 1));
        NumOff := 0;
        for ny := -Esp to Esp do
          for nx := -Esp to Esp do
            if (nx * nx + ny * ny) <= Esp2 then
            begin
              Offsets[NumOff].DX := nx;
              Offsets[NumOff].DY := ny;
              Offsets[NumOff].D2 := nx * nx + ny * ny;
              Inc(NumOff);
            end;

        RedGreenBlue(ColorToRGB(CorRealce), CR, CG, CB);
        HaloR := Word(CR) * 257;
        HaloG := Word(CG) * 257;
        HaloB := Word(CB) * 257;

        // 5. Compõe realce dilatado atras + sprite escalado na frente
        for oy := 0 to OutH - 1 do
        begin
          y := oy - Esp;
          for ox := 0 to OutW - 1 do
          begin
            x := ox - Esp;
            if (x >= 0) and (x < DrawW) and (y >= 0) and (y < DrawH) then
              Sc := Scaled[y * DrawW + x]
            else
            begin
              Sc.Red := 0; Sc.Green := 0; Sc.Blue := 0; Sc.Alpha := 0;
            end;

            // Pixel totalmente opaco do item: nao precisa consultar dilatacao
            if Sc.Alpha >= $F000 then
            begin
              OutIntf.Colors[ox, oy] := Sc;
              Continue;
            end;

            MinD2 := Esp2 + 1;
            for k := 0 to NumOff - 1 do
            begin
              nx := x + Offsets[k].DX;
              ny := y + Offsets[k].DY;
              if (nx >= 0) and (nx < DrawW) and (ny >= 0) and (ny < DrawH) then
                if Mask[ny * DrawW + nx] = 1 then
                begin
                  if Offsets[k].D2 < MinD2 then
                  begin
                    MinD2 := Offsets[k].D2;
                    if MinD2 <= 1 then Break;
                  end;
                end;
            end;

            if MinD2 <= Esp2 then
            begin
              if (Esp >= 2) and (MinD2 = Esp2) then
                HaloA := $C800 // borda externa suavizada (~78%)
              else
                HaloA := $FFFF;

              BgC.Red := HaloR;
              BgC.Green := HaloG;
              BgC.Blue := HaloB;
              BgC.Alpha := HaloA;

              if Sc.Alpha = 0 then
                OutIntf.Colors[ox, oy] := BgC
              else
              begin
                // Alpha-over: Sc (item) sobre BgC (realce)
                Sa := Sc.Alpha / 65535.0;
                Ha := BgC.Alpha / 65535.0;
                InvSa := 1.0 - Sa;
                OutA := Sa + Ha * InvSa;
                if OutA > 0.0001 then
                begin
                  OutC.Red   := EnsureRange(Round((Sc.Red * Sa + BgC.Red * Ha * InvSa) / OutA), 0, 65535);
                  OutC.Green := EnsureRange(Round((Sc.Green * Sa + BgC.Green * Ha * InvSa) / OutA), 0, 65535);
                  OutC.Blue  := EnsureRange(Round((Sc.Blue * Sa + BgC.Blue * Ha * InvSa) / OutA), 0, 65535);
                  OutC.Alpha := EnsureRange(Round(OutA * 65535.0), 0, 65535);
                end
                else
                begin
                  OutC.Red := 0; OutC.Green := 0; OutC.Blue := 0; OutC.Alpha := 0;
                end;
                OutIntf.Colors[ox, oy] := OutC;
              end;
            end
            else
              OutIntf.Colors[ox, oy] := Sc;
          end;
        end;

        GerouRealce := True;
        PaddingUsado := Esp;
      end;

      Result := TPortableNetworkGraphic.Create;
      Result.LoadFromIntfImage(OutIntf);
    finally
      OutIntf.Free;
    end;
  finally
    SrcIntf.Free;
  end;
end;

function TokTarjaFundo: TColor; inline; begin Result := RGBToColor(6, 7, 9); end;
function TokTarjaBarra: TColor; inline; begin Result := RGBToColor(16, 17, 21); end;
function TokTarjaBorda: TColor; inline; begin Result := RGBToColor(42, 44, 50); end;
function TokTarjaTexto: TColor; inline; begin Result := RGBToColor(152, 148, 140); end;
function TokTarjaAcento: TColor; inline; begin Result := TokSangue; end;

function TokReadOnlyFundo: TColor; inline; begin Result := MixColorVis(TokPoco, TokChapa, 0.35); end;
function TokReadOnlyBorda: TColor; inline; begin Result := MixColorVis(TokBorder, TokPoco, 0.35); end;
function TokReadOnlyTexto: TColor; inline; begin Result := MixColorVis(TokOsso, TokChumbo, 0.22); end;

procedure DesenharTarjaCensura(
  ACanvas: TCanvas;
  const ARect: TRect;
  const Rotulo: string = 'CENSURADO';
  ComFileteSangue: Boolean = False;
  ComBarrasRedacao: Boolean = False
);
const
  BarFracs: array[0..4] of Double = (0.86, 0.68, 0.92, 0.56, 0.78);
var
  W, H, i, BarY, BarH, BarGap, BarW, PadX, BadgeW, BadgeH, CX, CY: Integer;
  BadgeR, TextR: TRect;
  TS: TTextStyle;
begin
  if ACanvas = nil then Exit;
  W := ARect.Right - ARect.Left;
  H := ARect.Bottom - ARect.Top;
  if (W <= 2) or (H <= 2) then Exit;

  with ACanvas do
  begin
    Brush.Style := bsSolid;
    Brush.Color := TokTarjaFundo;
    Pen.Style := psSolid;
    Pen.Color := TokTarjaBorda;
    Rectangle(ARect);

    if ComFileteSangue and (W >= 10) and (H >= 8) then
    begin
      Brush.Color := TokTarjaAcento;
      FillRect(Classes.Rect(ARect.Left + 1, ARect.Top + 1, ARect.Left + 3, ARect.Bottom - 1));
    end;

    // Linhas geométricas planas de redação para áreas grandes (sem textura fotográfica)
    if ComBarrasRedacao and (W >= 80) and (H >= 48) then
    begin
      PadX := 14;
      if ComFileteSangue then PadX := 16;
      BarH := EnsureRange(H div 14, 6, 12);
      BarGap := Max(5, BarH div 2 + 2);
      BarY := ARect.Top + 12;
      i := 0;
      Brush.Color := TokTarjaBarra;
      while (BarY + BarH <= ARect.Bottom - 10) and (i < 16) do
      begin
        BarW := Round((W - PadX * 2) * BarFracs[i mod Length(BarFracs)]);
        if BarW > 12 then
          FillRect(Classes.Rect(ARect.Left + PadX, BarY, ARect.Left + PadX + BarW, BarY + BarH));
        Inc(BarY, BarH + BarGap);
        Inc(i);
      end;
    end;

    if Trim(Rotulo) <> '' then
    begin
      Font.Name := FonteNome(fpDado);
      if H <= 18 then
        Font.Height := -9
      else if H <= 28 then
        Font.Height := -10
      else
        Font.Height := -11;
      Font.Style := [fsBold];

      if ComBarrasRedacao and (W >= 110) and (H >= 44) then
      begin
        BadgeW := Min(W - 24, Max(TextWidth(Rotulo) + 22, 96));
        BadgeH := Min(H - 12, 24);
        CX := ARect.Left + W div 2;
        CY := ARect.Top + H div 2;
        BadgeR := Classes.Rect(CX - BadgeW div 2, CY - BadgeH div 2, CX + BadgeW div 2, CY + BadgeH div 2);
        Brush.Style := bsSolid;
        Brush.Color := TokTarjaFundo;
        Pen.Color := TokTarjaAcento;
        Rectangle(BadgeR);
        TextR := BadgeR;
      end
      else
      begin
        TextR := Classes.Rect(ARect.Left + 4, ARect.Top + 1, ARect.Right - 4, ARect.Bottom - 1);
        if ComFileteSangue then
          Inc(TextR.Left, 3);
      end;

      Brush.Style := bsClear;
      Font.Color := TokTarjaTexto;
      TS := TextStyle;
      TS.Alignment := taCenter;
      TS.Layout := tlCenter;
      TS.SingleLine := True;
      TS.Clipping := True;
      TS.EndEllipsis := True;
      TextRect(TextR, TextR.Left, TextR.Top, Rotulo, TS);
      Brush.Style := bsSolid;
    end;
  end;
end;

initialization
  ResetarPaletaVisual;
  ResetarConfigRealceSilhueta;

finalization
  FinalizarFontesVisuais;

end.
