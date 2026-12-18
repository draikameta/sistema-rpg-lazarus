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
    function ContarParticulas: Integer;
    function ObterParticula(Idx: Integer): TParticulaAtmosfera;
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
  Result.SubtituloHUD := 'INSTALAÇÃO // MAR NEGRO';
  Result.CorAcento := RGBToColor(218, 28, 42);
  Result.CorAcentoVivo := RGBToColor(242, 46, 58);
  Result.CorAcentoEscuro := RGBToColor(76, 12, 18);
  Result.CorAcentoTexto := RGBToColor(242, 82, 92);
  Result.CorFundoTinta := RGBToColor(28, 10, 14);
  Result.CorParticula := RGBToColor(218, 28, 42);
  Result.CorParticulaSec := RGBToColor(140, 18, 28);
  Result.Efeito := efNenhum;
  Result.IntensidadeFundo := 0.08;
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
      RGBToColor(88, 178, 232), RGBToColor(136, 212, 250), RGBToColor(20, 52, 76),
      RGBToColor(148, 218, 252), RGBToColor(18, 44, 68),
      RGBToColor(220, 240, 255), RGBToColor(136, 212, 250), efNeve, 0.13)
  else if Key = 'alan-batista' then
    Result := CriarTema('alan-batista', 'Reagente Alquímico', 'ALQUIMIA // QUÍMICO',
      RGBToColor(48, 206, 128), RGBToColor(88, 238, 158), RGBToColor(16, 62, 40),
      RGBToColor(102, 242, 168), RGBToColor(14, 48, 34),
      RGBToColor(88, 238, 158), RGBToColor(168, 255, 204), efBolhasAlquimia, 0.12)
  else if Key = 'bento-bismark' then
    Result := CriarTema('bento-bismark', 'Vigília Sagrada', 'FÉ // PALADINO',
      RGBToColor(224, 172, 64), RGBToColor(246, 202, 98), RGBToColor(74, 48, 16),
      RGBToColor(248, 208, 114), RGBToColor(48, 28, 14),
      RGBToColor(246, 186, 82), RGBToColor(218, 62, 48), efBrasasSagradas, 0.12)
  else if Key = 'talar' then
    Result := CriarTema('talar', 'Aço & Runas Nórdicas', 'FORÇA ANCESTRAL // NÓRDICO',
      RGBToColor(98, 156, 224), RGBToColor(134, 192, 248), RGBToColor(24, 44, 72),
      RGBToColor(152, 204, 252), RGBToColor(18, 32, 54),
      RGBToColor(164, 212, 255), RGBToColor(98, 156, 224), efRunasGelo, 0.10)
  else if Key = 'saulo-dendriel' then
    Result := CriarTema('saulo-dendriel', 'Mata Fechada', 'RASTREADOR // MATA',
      RGBToColor(84, 178, 102), RGBToColor(118, 212, 134), RGBToColor(22, 54, 28),
      RGBToColor(132, 220, 148), RGBToColor(16, 40, 22),
      RGBToColor(118, 212, 134), RGBToColor(172, 196, 98), efFolhasFloresta, 0.10)
  else if Key = 'cobaia-fugitiva' then
    Result := CriarTema('cobaia-fugitiva', 'Ruptura Psíquica', 'ANOMALIA // FUGITIVA',
      RGBToColor(164, 96, 232), RGBToColor(196, 134, 250), RGBToColor(48, 22, 74),
      RGBToColor(206, 152, 255), RGBToColor(34, 16, 52),
      RGBToColor(196, 134, 250), RGBToColor(130, 72, 210), efEstaticaLab, 0.11)
  else if Key = 'wilhem-brew' then
    Result := CriarTema('wilhem-brew', 'Telemetria Driver', 'DRIVER // TÁBULA RASA',
      RGBToColor(228, 52, 72), RGBToColor(248, 86, 104), RGBToColor(76, 16, 24),
      RGBToColor(250, 112, 128), RGBToColor(44, 14, 22),
      RGBToColor(228, 52, 72), RGBToColor(88, 210, 236), efEstaticaLab, 0.11)
  else if Key = 'o-britanico' then
    Result := CriarTema('o-britanico', 'Aço Frio', 'ESPIONAGEM // SOMBRA',
      RGBToColor(142, 154, 174), RGBToColor(184, 196, 214), RGBToColor(40, 44, 54),
      RGBToColor(194, 206, 224), RGBToColor(24, 28, 36),
      RGBToColor(168, 178, 196), RGBToColor(102, 112, 128), efPoeiraSombria, 0.09)
  else if Key = 'robert-nanini' then
    Result := CriarTema('robert-nanini', 'Relíquia Imperial', 'COLECIONADOR // RELÍQUIAS',
      RGBToColor(196, 58, 98), RGBToColor(232, 92, 132), RGBToColor(64, 16, 32),
      RGBToColor(238, 114, 148), RGBToColor(42, 14, 26),
      RGBToColor(232, 92, 132), RGBToColor(214, 146, 56), efPoeiraSombria, 0.10)
  else if Key = 'joshua-prado' then
    Result := CriarTema('joshua-prado', 'Chuva de Campo', 'EX-MILITAR // DISCIPLINA',
      RGBToColor(122, 166, 102), RGBToColor(154, 202, 130), RGBToColor(32, 48, 28),
      RGBToColor(164, 210, 142), RGBToColor(22, 34, 20),
      RGBToColor(164, 192, 212), RGBToColor(122, 166, 102), efChuvaTatica, 0.10)
  else if Key = 'roy-talkerk' then
    Result := CriarTema('roy-talkerk', 'Asfalto & Brasas', 'LUTADOR // RUA',
      RGBToColor(226, 122, 54), RGBToColor(248, 152, 82), RGBToColor(72, 36, 14),
      RGBToColor(250, 166, 98), RGBToColor(44, 22, 12),
      RGBToColor(248, 152, 82), RGBToColor(218, 62, 48), efBrasasSagradas, 0.10)
  else if Key = 'jaspe-procur' then
    Result := CriarTema('jaspe-procur', 'Câmara Escura', 'INVESTIGAÇÃO // CÂMERA',
      RGBToColor(92, 194, 198), RGBToColor(132, 226, 228), RGBToColor(22, 54, 56),
      RGBToColor(148, 232, 234), RGBToColor(16, 40, 42),
      RGBToColor(242, 226, 178), RGBToColor(92, 194, 198), efFlashPolaroid, 0.10)
  else if Key = 'daniel' then
    Result := CriarTema('daniel', 'Soro Clínico', 'MEDICINA // CIRURGIA',
      RGBToColor(78, 198, 218), RGBToColor(118, 228, 244), RGBToColor(18, 56, 64),
      RGBToColor(138, 234, 248), RGBToColor(14, 42, 48),
      RGBToColor(138, 234, 248), RGBToColor(72, 214, 162), efSoroClinico, 0.10)
  else if Key = 'colombiano' then
    Result := CriarTema('colombiano', 'Orichá & Caos', 'CAOS // ORICHÁ',
      RGBToColor(240, 114, 36), RGBToColor(255, 148, 68), RGBToColor(78, 34, 10),
      RGBToColor(255, 162, 86), RGBToColor(46, 20, 8),
      RGBToColor(255, 148, 68), RGBToColor(232, 64, 48), efPenasCaos, 0.11)
  else if Key = 'daisuke-satou' then
  begin
    if SameText(Cam, 'Ira') then
      Result := CriarTema('daisuke-satou', 'Caminho da Ira', 'SAMURAI // IRA',
        RGBToColor(232, 28, 44), RGBToColor(255, 58, 72), RGBToColor(82, 10, 16),
        RGBToColor(255, 92, 104), RGBToColor(48, 10, 14),
        RGBToColor(232, 28, 44), RGBToColor(255, 84, 96), efPetalaSangue, 0.13)
    else
      Result := CriarTema('daisuke-satou', 'Caminho da Redenção', 'SAMURAI // REDENÇÃO',
        RGBToColor(224, 142, 162), RGBToColor(246, 178, 196), RGBToColor(68, 36, 46),
        RGBToColor(248, 192, 208), RGBToColor(38, 22, 28),
        RGBToColor(246, 178, 196), RGBToColor(218, 224, 232), efPetalaSakura, 0.10);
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
        FParticulas[i].VX := 0;
        FParticulas[i].VY := 0;
        FParticulas[i].Raio := 0;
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
  if FTema.Efeito = efNenhum then Exit;
  Dt := EnsureRange(DeltaSeg, 0.001, 0.25);
  FTempo := FTempo + Dt;

  for i := 0 to High(FParticulas) do
  begin
    with FParticulas[i] do
    begin
      Fase := Fase + Dt * (1.4 + (i mod 5) * 0.25);
      case FTema.Efeito of
        efNeve, efRunasGelo, efFolhasFloresta, efPetalaSangue, efPetalaSakura, efPenasCaos:
          Osc := Sin(Fase) * 0.018;
        efBolhasAlquimia, efBrasasSagradas:
          Osc := Cos(Fase) * 0.014;
        efEstaticaLab:
          Osc := Sin(Fase * 3.1) * 0.04;
      else
        Osc := 0;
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
  if (ACanvas = nil) or (FTema.Efeito = efNenhum) then Exit;
  W := Area.Right - Area.Left;
  H := Area.Bottom - Area.Top;
  if (W <= 12) or (H <= 12) then Exit;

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

function TAtmosferaPersonagem.ContarParticulas: Integer;
begin
  Result := Length(FParticulas);
end;

function TAtmosferaPersonagem.ObterParticula(Idx: Integer): TParticulaAtmosfera;
begin
  Result := FParticulas[EnsureRange(Idx, 0, High(FParticulas))];
end;

end.
