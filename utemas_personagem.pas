unit utemas_personagem;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Math, Types, Graphics;

type
  TEfeitoAtmosfera = (
    efNenhum,
    efNeve,
    efBolhasAlquimia,
    efBrasasSagradas,
    efRunasGelo,
    efFolhasFloresta,
    efEstaticaLab,
    efPoeiraSombria,
    efChuvaTatica,
    efFlashPolaroid,
    efSoroClinico,
    efPenasCaos,
    efPetalaSangue,
    efPetalaSakura
  );

  TTemaPersonagemOVS = record
    PersonagemId: string;
    NomeTema: string;
    SubtituloHUD: string;
    CorAcento: TColor;
    CorAcentoVivo: TColor;
    CorAcentoEscuro: TColor;
    CorAcentoTexto: TColor;
    CorFundoTinta: TColor;
    CorParticula: TColor;
    CorParticulaSec: TColor;
    Efeito: TEfeitoAtmosfera;
    IntensidadeFundo: Double;
  end;

  TParticulaAtmosfera = record
    X: Double;
    Y: Double;
    VX: Double;
    VY: Double;
    Fase: Double;
    Raio: Double;
    Brilho: Double;
  end;

  { TAtmosferaPersonagem }

  TAtmosferaPersonagem = class
  private
    FTema: TTemaPersonagemOVS;
    FTempo: Double;
    FParticulas: array[0..35] of TParticulaAtmosfera;
    procedure SemearParticulas;
    function Wrap01(V: Double): Double;
  public
    constructor Create;
    procedure Configurar(const ATema: TTemaPersonagemOVS);
    procedure Avancar(DeltaSeg: Double);
    procedure Desenhar(ACanvas: TCanvas; const Area: TRect; Densidade: Double = 1.0);
    procedure DesenharPoeiraContida(ACanvas: TCanvas; const Area: TRect;
      CorBaseFundo, CorAcento: TColor; Densidade: Double = 0.35; Intensidade: Double = 0.22;
      const AreasExcluidas: array of TRect);
    procedure DesenharPoeiraMoldura(ACanvas: TCanvas; const AreaExterna, AreaInternaExcluida: TRect;
      CorBaseFundo, CorAcento: TColor; Densidade: Double = 0.40; Intensidade: Double = 0.24);
    function ContarParticulas: Integer;
    function ObterParticula(Idx: Integer): TParticulaAtmosfera;
    property Tempo: Double read FTempo;
    property Tema: TTemaPersonagemOVS read FTema;
  end;

function MisturarCorTema(C1, C2: TColor; T: Double): TColor;
function ObterTemaPadraoEfugio: TTemaPersonagemOVS;
function ObterTemaPersonagem(const PersonagemId, CaminhoEscolhido: string): TTemaPersonagemOVS;

implementation

function MisturarCorTema(C1, C2: TColor; T: Double): TColor;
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

function ObterTemaPadraoEfugio: TTemaPersonagemOVS;
begin
  Result.PersonagemId := '';
  Result.NomeTema := 'Efúgio Padrão';
  Result.SubtituloHUD := 'EFÚGIO // OVS';
  Result.CorAcento := RGBToColor(156, 20, 26);
  Result.CorAcentoVivo := RGBToColor(186, 28, 34);
  Result.CorAcentoEscuro := RGBToColor(58, 11, 14);
  Result.CorAcentoTexto := RGBToColor(198, 66, 70);
  Result.CorFundoTinta := RGBToColor(24, 10, 12);
  Result.CorParticula := RGBToColor(156, 20, 26);
  Result.CorParticulaSec := RGBToColor(96, 16, 20);
  Result.Efeito := efNenhum;
  Result.IntensidadeFundo := 0.06;
end;

function CriarTema(const Id, Nome, Subtitulo: string;
  Acento, Vivo, Escuro, Texto, Fundo, Part1, Part2: TColor;
  Efeito: TEfeitoAtmosfera; Intensidade: Double): TTemaPersonagemOVS;
begin
  Result.PersonagemId := Id;
  Result.NomeTema := Nome;
  Result.SubtituloHUD := Subtitulo;
  Result.CorAcento := Acento;
  Result.CorAcentoVivo := Vivo;
  Result.CorAcentoEscuro := Escuro;
  Result.CorAcentoTexto := Texto;
  Result.CorFundoTinta := Fundo;
  Result.CorParticula := Part1;
  Result.CorParticulaSec := Part2;
  Result.Efeito := Efeito;
  Result.IntensidadeFundo := Intensidade;
end;

function ObterTemaPersonagem(const PersonagemId, CaminhoEscolhido: string): TTemaPersonagemOVS;
var
  Key, Cam: string;
begin
  Key := LowerCase(Trim(PersonagemId));
  Cam := Trim(CaminhoEscolhido);

  if Key = 'katya-ivanev' then
    Result := CriarTema('katya-ivanev', 'Nevasca Glacial', 'NEVASCA // CAÇADORA',
      RGBToColor(92, 130, 152), RGBToColor(124, 162, 184), RGBToColor(26, 40, 50),
      RGBToColor(150, 182, 200), RGBToColor(18, 28, 36),
      RGBToColor(196, 212, 224), RGBToColor(118, 150, 170), efNeve, 0.08)
  else if Key = 'alan-batista' then
    Result := CriarTema('alan-batista', 'Reagente Alquímico', 'ALQUIMIA // QUÍMICO',
      RGBToColor(68, 134, 96), RGBToColor(92, 160, 118), RGBToColor(20, 44, 30),
      RGBToColor(118, 178, 138), RGBToColor(14, 30, 22),
      RGBToColor(96, 162, 120), RGBToColor(142, 188, 156), efBolhasAlquimia, 0.08)
  else if Key = 'bento-bismark' then
    Result := CriarTema('bento-bismark', 'Vigília Sagrada', 'FÉ // PALADINO',
      RGBToColor(168, 128, 58), RGBToColor(194, 154, 80), RGBToColor(56, 38, 16),
      RGBToColor(202, 168, 102), RGBToColor(34, 24, 14),
      RGBToColor(190, 144, 72), RGBToColor(152, 42, 34), efBrasasSagradas, 0.08)
  else if Key = 'talar' then
    Result := CriarTema('talar', 'Aço & Runas Nórdicas', 'FORÇA ANCESTRAL // NÓRDICO',
      RGBToColor(86, 118, 152), RGBToColor(114, 146, 180), RGBToColor(24, 36, 52),
      RGBToColor(138, 168, 198), RGBToColor(18, 26, 38),
      RGBToColor(148, 178, 204), RGBToColor(86, 118, 152), efRunasGelo, 0.07)
  else if Key = 'saulo-dendriel' then
    Result := CriarTema('saulo-dendriel', 'Mata Fechada', 'RASTREADOR // MATA',
      RGBToColor(76, 124, 84), RGBToColor(102, 152, 110), RGBToColor(22, 40, 26),
      RGBToColor(124, 170, 132), RGBToColor(16, 28, 18),
      RGBToColor(104, 148, 110), RGBToColor(138, 152, 88), efFolhasFloresta, 0.07)
  else if Key = 'cobaia-fugitiva' then
    Result := CriarTema('cobaia-fugitiva', 'Ruptura Psíquica', 'ANOMALIA // FUGITIVA',
      RGBToColor(118, 78, 148), RGBToColor(144, 102, 174), RGBToColor(38, 22, 50),
      RGBToColor(166, 128, 192), RGBToColor(26, 16, 34),
      RGBToColor(144, 102, 174), RGBToColor(98, 62, 128), efEstaticaLab, 0.08)
  else if Key = 'wilhem-brew' then
    Result := CriarTema('wilhem-brew', 'Telemetria Driver', 'DRIVER // TÁBULA RASA',
      RGBToColor(162, 34, 44), RGBToColor(192, 48, 58), RGBToColor(58, 14, 18),
      RGBToColor(204, 78, 86), RGBToColor(34, 12, 16),
      RGBToColor(162, 34, 44), RGBToColor(104, 142, 156), efEstaticaLab, 0.08)
  else if Key = 'o-britanico' then
    Result := CriarTema('o-britanico', 'Aço Frio', 'ESPIONAGEM // SOMBRA',
      RGBToColor(118, 128, 142), RGBToColor(150, 160, 174), RGBToColor(36, 40, 48),
      RGBToColor(170, 178, 192), RGBToColor(20, 24, 30),
      RGBToColor(144, 152, 166), RGBToColor(92, 98, 110), efPoeiraSombria, 0.06)
  else if Key = 'robert-nanini' then
    Result := CriarTema('robert-nanini', 'Relíquia Imperial', 'COLECIONADOR // RELÍQUIAS',
      RGBToColor(142, 46, 68), RGBToColor(172, 66, 90), RGBToColor(48, 16, 24),
      RGBToColor(190, 92, 114), RGBToColor(30, 12, 18),
      RGBToColor(172, 66, 90), RGBToColor(168, 132, 74), efPoeiraSombria, 0.07)
  else if Key = 'joshua-prado' then
    Result := CriarTema('joshua-prado', 'Chuva de Campo', 'EX-MILITAR // DISCIPLINA',
      RGBToColor(102, 126, 86), RGBToColor(128, 154, 110), RGBToColor(30, 40, 26),
      RGBToColor(148, 172, 130), RGBToColor(20, 26, 18),
      RGBToColor(138, 156, 168), RGBToColor(102, 126, 86), efChuvaTatica, 0.07)
  else if Key = 'roy-talkerk' then
    Result := CriarTema('roy-talkerk', 'Asfalto & Brasas', 'LUTADOR // RUA',
      RGBToColor(166, 86, 42), RGBToColor(194, 108, 60), RGBToColor(56, 28, 14),
      RGBToColor(204, 128, 82), RGBToColor(32, 18, 12),
      RGBToColor(194, 108, 60), RGBToColor(156, 36, 28), efBrasasSagradas, 0.07)
  else if Key = 'jaspe-procur' then
    Result := CriarTema('jaspe-procur', 'Câmara Escura', 'INVESTIGAÇÃO // CÂMERA',
      RGBToColor(82, 134, 136), RGBToColor(108, 162, 164), RGBToColor(22, 42, 44),
      RGBToColor(134, 180, 182), RGBToColor(16, 28, 30),
      RGBToColor(196, 184, 148), RGBToColor(82, 134, 136), efFlashPolaroid, 0.07)
  else if Key = 'daniel' then
    Result := CriarTema('daniel', 'Soro Clínico', 'MEDICINA // CIRURGIA',
      RGBToColor(76, 136, 148), RGBToColor(102, 164, 176), RGBToColor(20, 42, 48),
      RGBToColor(130, 182, 192), RGBToColor(14, 28, 32),
      RGBToColor(128, 176, 186), RGBToColor(78, 136, 108), efSoroClinico, 0.07)
  else if Key = 'colombiano' then
    Result := CriarTema('colombiano', 'Orichá & Caos', 'CAOS // ORICHÁ',
      RGBToColor(176, 84, 34), RGBToColor(204, 106, 52), RGBToColor(58, 26, 10),
      RGBToColor(212, 124, 72), RGBToColor(34, 16, 10),
      RGBToColor(204, 106, 52), RGBToColor(162, 34, 28), efPenasCaos, 0.08)
  else if Key = 'daisuke-satou' then
  begin
    if SameText(Cam, 'Ira') then
      Result := CriarTema('daisuke-satou', 'Caminho da Ira', 'SAMURAI // IRA',
        RGBToColor(166, 22, 28), RGBToColor(196, 34, 42), RGBToColor(62, 10, 14),
        RGBToColor(208, 68, 74), RGBToColor(34, 10, 12),
        RGBToColor(166, 22, 28), RGBToColor(196, 48, 54), efPetalaSangue, 0.09)
    else
      Result := CriarTema('daisuke-satou', 'Caminho da Redenção', 'SAMURAI // REDENÇÃO',
        RGBToColor(156, 98, 112), RGBToColor(182, 122, 136), RGBToColor(50, 28, 34),
        RGBToColor(196, 144, 156), RGBToColor(28, 18, 22),
        RGBToColor(182, 122, 136), RGBToColor(172, 176, 184), efPetalaSakura, 0.07);
  end
  else
    Result := ObterTemaPadraoEfugio;
end;

{ TAtmosferaPersonagem }

constructor TAtmosferaPersonagem.Create;
begin
  inherited Create;
  FTempo := 0.0;
  Configurar(ObterTemaPadraoEfugio);
end;

function TAtmosferaPersonagem.Wrap01(V: Double): Double;
begin
  Result := V - Floor(V);
  if Result < 0 then
    Result := Result + 1.0;
  if Result >= 1.0 then
    Result := 0.9999;
end;

procedure TAtmosferaPersonagem.SemearParticulas;
var
  i: Integer;
  H1, H2, H3: Double;
begin
  for i := 0 to High(FParticulas) do
  begin
    H1 := Frac(Sin((i + 1) * 12.9898) * 43758.5453);
    H2 := Frac(Sin((i + 7) * 78.233) * 29431.1731);
    H3 := Frac(Sin((i + 13) * 41.719) * 19381.4127);

    FParticulas[i].X := Abs(H1);
    FParticulas[i].Y := Abs(H2);
    FParticulas[i].Fase := Abs(H3) * 6.28318;
    FParticulas[i].Brilho := 0.45 + 0.55 * Abs(Frac(H1 + H3));

    case FTema.Efeito of
      efNeve:
        begin
          FParticulas[i].VX := (H3 - 0.5) * 0.025;
          FParticulas[i].VY := 0.045 + Abs(H2) * 0.065;
          FParticulas[i].Raio := 1.6 + Abs(H1) * 3.0;
        end;
      efBolhasAlquimia:
        begin
          FParticulas[i].VX := (H3 - 0.5) * 0.018;
          FParticulas[i].VY := -(0.045 + Abs(H2) * 0.075);
          FParticulas[i].Raio := 2.4 + Abs(H1) * 5.2;
        end;
      efBrasasSagradas:
        begin
          FParticulas[i].VX := (H3 - 0.5) * 0.022;
          FParticulas[i].VY := -(0.055 + Abs(H2) * 0.085);
          FParticulas[i].Raio := 1.4 + Abs(H1) * 2.4;
        end;
      efRunasGelo, efFolhasFloresta, efPetalaSangue, efPetalaSakura, efPenasCaos:
        begin
          FParticulas[i].VX := 0.012 + (H3 - 0.5) * 0.035;
          FParticulas[i].VY := 0.035 + Abs(H2) * 0.055;
          FParticulas[i].Raio := 2.0 + Abs(H1) * 3.2;
        end;
      efChuvaTatica:
        begin
          FParticulas[i].VX := 0.055 + Abs(H3) * 0.025;
          FParticulas[i].VY := 0.34 + Abs(H2) * 0.22;
          FParticulas[i].Raio := 5.0 + Abs(H1) * 7.0;
        end;
      efEstaticaLab:
        begin
          FParticulas[i].VX := (H3 - 0.5) * 0.14;
          FParticulas[i].VY := 0.015 + Abs(H2) * 0.03;
          FParticulas[i].Raio := 2.0 + Abs(H1) * 5.0;
        end;
      efFlashPolaroid, efSoroClinico, efPoeiraSombria:
        begin
          FParticulas[i].VX := (H3 - 0.5) * 0.016;
          FParticulas[i].VY := (H2 - 0.5) * 0.022;
          FParticulas[i].Raio := 1.5 + Abs(H1) * 2.6;
        end;
      else
      begin
        // Poeira ambiente visivel e calma para atmosfera contida tambem no tema padrao (efNenhum)
        FParticulas[i].VX := (H3 - 0.5) * 0.022;
        FParticulas[i].VY := -0.022 - Abs(H2) * 0.028;
        FParticulas[i].Raio := 1.4 + Abs(H1) * 1.4;
      end;
    end;
  end;
end;

procedure TAtmosferaPersonagem.Configurar(const ATema: TTemaPersonagemOVS);
begin
  FTema := ATema;
  SemearParticulas;
end;

procedure TAtmosferaPersonagem.Avancar(DeltaSeg: Double);
var
  i: Integer;
  Dt, Osc: Double;
begin
  Dt := EnsureRange(DeltaSeg, 0.001, 0.25);
  FTempo := FTempo + Dt;

  for i := 0 to High(FParticulas) do
  begin
    with FParticulas[i] do
    begin
      Fase := Fase + Dt * (1.5 + (i mod 5) * 0.28);
      case FTema.Efeito of
        efNeve, efRunasGelo, efFolhasFloresta, efPetalaSangue, efPetalaSakura, efPenasCaos:
          Osc := Sin(Fase) * 0.018;
        efBolhasAlquimia, efBrasasSagradas:
          Osc := Cos(Fase) * 0.014;
        efEstaticaLab:
          Osc := Sin(Fase * 3.1) * 0.04;
      else
        Osc := Sin(Fase) * 0.011;
      end;
      X := Wrap01(X + (VX + Osc) * Dt);
      Y := Wrap01(Y + VY * Dt);
    end;
  end;
end;

procedure TAtmosferaPersonagem.Desenhar(ACanvas: TCanvas; const Area: TRect; Densidade: Double = 1.0);
var
  W, H, i, MaxPart, PX, PY, RInt, BarW: Integer;
  CorP, CorP2: TColor;
begin
  if ACanvas = nil then Exit;
  W := Area.Right - Area.Left;
  H := Area.Bottom - Area.Top;
  if (W <= 12) or (H <= 12) then Exit;

  if FTema.Efeito = efNenhum then
  begin
    DesenharPoeiraContida(ACanvas, Area, RGBToColor(14, 15, 17), FTema.CorAcento,
      EnsureRange(Densidade * 0.75, 0.25, 0.85), 0.36, []);
    Exit;
  end;

  MaxPart := EnsureRange(Round(Length(FParticulas) * Densidade), 4, Length(FParticulas));

  with ACanvas do
  begin
    for i := 0 to MaxPart - 1 do
    begin
      PX := Area.Left + Round(FParticulas[i].X * W);
      PY := Area.Top + Round(FParticulas[i].Y * H);
      if (i and 1) = 0 then
        CorP := FTema.CorParticula
      else
        CorP := FTema.CorParticulaSec;
      CorP2 := MisturarCorTema(RGBToColor(12, 14, 16), CorP, 0.35 + 0.55 * FParticulas[i].Brilho);
      RInt := Max(1, Round(FParticulas[i].Raio));

      case FTema.Efeito of
        efNeve:
          begin
            if (i mod 4) = 0 then
            begin
              Pen.Color := CorP2;
              Pen.Width := 1;
              MoveTo(PX - RInt, PY); LineTo(PX + RInt + 1, PY);
              MoveTo(PX, PY - RInt); LineTo(PX, PY + RInt + 1);
            end
            else
            begin
              Brush.Style := bsSolid;
              Brush.Color := CorP2;
              Pen.Color := CorP2;
              Ellipse(PX - RInt div 2, PY - RInt div 2, PX + Max(1, RInt div 2) + 1, PY + Max(1, RInt div 2) + 1);
            end;
          end;

        efBolhasAlquimia:
          begin
            Brush.Style := bsSolid;
            Brush.Color := MisturarCorTema(RGBToColor(10, 14, 12), CorP, 0.22);
            Pen.Color := CorP2;
            Pen.Width := 1;
            Ellipse(PX - RInt, PY - RInt, PX + RInt, PY + RInt);
            if RInt >= 3 then
            begin
              Brush.Color := clWhite;
              FillRect(Classes.Rect(PX - Max(1, RInt div 3), PY - Max(1, RInt div 3),
                PX - Max(1, RInt div 3) + 2, PY - Max(1, RInt div 3) + 2));
            end;
          end;

        efBrasasSagradas:
          begin
            Brush.Style := bsSolid;
            Brush.Color := CorP2;
            Pen.Color := CorP2;
            Ellipse(PX - 1, PY - 1, PX + RInt, PY + RInt);
            if (i mod 5) = 0 then
            begin
              Pen.Color := MisturarCorTema(CorP2, clWhite, 0.35);
              MoveTo(PX, PY - RInt - 1);
              LineTo(PX, PY + RInt + 1);
            end;
          end;

        efRunasGelo:
          begin
            Pen.Color := CorP2;
            Pen.Width := 1;
            MoveTo(PX, PY - RInt); LineTo(PX + RInt, PY);
            LineTo(PX, PY + RInt); LineTo(PX - RInt, PY); LineTo(PX, PY - RInt);
          end;

        efFolhasFloresta, efPetalaSangue, efPetalaSakura, efPenasCaos:
          begin
            Brush.Style := bsSolid;
            Brush.Color := CorP2;
            Pen.Color := CorP2;
            if (i and 1) = 0 then
              Ellipse(PX - RInt, PY - Max(1, RInt div 2), PX + RInt, PY + Max(1, RInt div 2))
            else
              Ellipse(PX - Max(1, RInt div 2), PY - RInt, PX + Max(1, RInt div 2), PY + RInt);
          end;

        efChuvaTatica:
          begin
            Pen.Color := CorP2;
            Pen.Width := 1;
            MoveTo(PX, PY);
            LineTo(PX + 2, PY + RInt + 3);
          end;

        efEstaticaLab:
          begin
            BarW := 6 + (i mod 4) * 5;
            Pen.Color := CorP2;
            Pen.Width := 1;
            MoveTo(PX - BarW div 2, PY);
            LineTo(PX + BarW div 2, PY);
          end;

        efFlashPolaroid:
          begin
            Pen.Color := CorP2;
            Pen.Width := 1;
            if (i mod 6) = 0 then
              Ellipse(PX - RInt, PY - RInt, PX + RInt, PY + RInt)
            else
            begin
              Brush.Style := bsSolid;
              Brush.Color := CorP2;
              FillRect(Classes.Rect(PX, PY, PX + 2, PY + 2));
            end;
          end;

        efSoroClinico:
          begin
            Pen.Color := CorP2;
            Pen.Width := 1;
            MoveTo(PX - 2, PY); LineTo(PX + 3, PY);
            MoveTo(PX, PY - 2); LineTo(PX, PY + 3);
          end;

        efPoeiraSombria:
          begin
            Brush.Style := bsSolid;
            Brush.Color := CorP2;
            Pen.Color := CorP2;
            Ellipse(PX, PY, PX + 2, PY + 2);
          end;
      end;
    end;
    Brush.Style := bsSolid;
    Pen.Width := 1;
  end;
end;

procedure TAtmosferaPersonagem.DesenharPoeiraContida(ACanvas: TCanvas; const Area: TRect;
  CorBaseFundo, CorAcento: TColor; Densidade: Double; Intensidade: Double;
  const AreasExcluidas: array of TRect);
var
  W, H, i, k, MaxPart, PX, PY, Sz, NivIdx: Integer;
  CorNeutra: TColor;
  Pal: array[0..2] of TColor;
  TBase: Double;
  Bloqueado: Boolean;
begin
  if ACanvas = nil then Exit;
  W := Area.Right - Area.Left;
  H := Area.Bottom - Area.Top;
  if (W <= 12) or (H <= 12) then Exit;

  MaxPart := EnsureRange(Round(Length(FParticulas) * EnsureRange(Densidade, 0.05, 1.0)), 4, Length(FParticulas));
  // Pre-calcula 3 niveis dessaturados fora do loop (elimina MisturarCorTema/Sin por particula)
  CorNeutra := MisturarCorTema(RGBToColor($9A, $9E, $A8), CorAcento, 0.22);
  TBase := EnsureRange(Intensidade, 0.10, 0.50);
  Pal[0] := MisturarCorTema(CorBaseFundo, CorNeutra, EnsureRange(0.16 + TBase * 0.45, 0.14, 0.40));
  Pal[1] := MisturarCorTema(CorBaseFundo, CorNeutra, EnsureRange(0.18 + TBase * 0.72, 0.16, 0.48));
  Pal[2] := MisturarCorTema(CorBaseFundo, CorNeutra, EnsureRange(0.20 + TBase * 0.96, 0.18, 0.56));

  with ACanvas do
  begin
    Brush.Style := bsSolid;
    for i := 0 to MaxPart - 1 do
    begin
      PX := Area.Left + Round(FParticulas[i].X * (W - 3));
      PY := Area.Top + Round(FParticulas[i].Y * (H - 3));
      if (i and 1) = 0 then Sz := 2 else Sz := 1;

      Bloqueado := False;
      for k := Low(AreasExcluidas) to High(AreasExcluidas) do
      begin
        if (AreasExcluidas[k].Right > AreasExcluidas[k].Left) and
           (AreasExcluidas[k].Bottom > AreasExcluidas[k].Top) and
           (PX + Sz >= AreasExcluidas[k].Left - 2) and (PX <= AreasExcluidas[k].Right + 2) and
           (PY + Sz >= AreasExcluidas[k].Top - 2) and (PY <= AreasExcluidas[k].Bottom + 2) then
        begin
          Bloqueado := True;
          Break;
        end;
      end;
      if Bloqueado then Continue;

      NivIdx := (i + Trunc(FParticulas[i].Fase)) mod 3;
      if NivIdx < 0 then NivIdx := 0;
      Brush.Color := Pal[NivIdx];
      FillRect(Classes.Rect(PX, PY, PX + Sz, PY + Sz));
    end;
  end;
end;

procedure TAtmosferaPersonagem.DesenharPoeiraMoldura(ACanvas: TCanvas;
  const AreaExterna, AreaInternaExcluida: TRect;
  CorBaseFundo, CorAcento: TColor; Densidade: Double; Intensidade: Double);
var
  Excl: array[0..0] of TRect;
begin
  Excl[0] := AreaInternaExcluida;
  DesenharPoeiraContida(ACanvas, AreaExterna, CorBaseFundo, CorAcento, Densidade, Intensidade, Excl);
end;

function TAtmosferaPersonagem.ContarParticulas: Integer;
begin
  Result := Length(FParticulas);
end;

function TAtmosferaPersonagem.ObterParticula(Idx: Integer): TParticulaAtmosfera;
begin
  Result := FParticulas[EnsureRange(Idx, 0, High(FParticulas))];
end;

end.
