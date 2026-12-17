unit UPrincipal;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, ComCtrls,
  StdCtrls, Spin, Grids, Buttons, Menus, Ucore, Types;

type

  { TForm1 }

  TForm1 = class(TForm)
    btnSalvar: TButton;
    btnCarregar: TButton;
    btnReceberItem: TButton;
    btnReceberDoc: TButton;
    gbCognicao: TGroupBox;
    gbBatalha: TGroupBox;
    gbGeral: TGroupBox;
    gbInterpessoal: TGroupBox;
    gbFisico: TGroupBox;
    gbDiligencia: TGroupBox;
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
    pbSanidade: TProgressBar;
    pbVida: TProgressBar;
    pbVital: TPaintBox;
    pnlLateral: TPanel;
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

    gbIdentidade: TGroupBox;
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

    gbCombate: TGroupBox;
    laDano: TLabel;
    seQtdDano: TSpinEdit;
    cbTipoDano: TComboBox;
    btnAplicarDano: TButton;
    btnCurarPV: TButton;
    laSanDelta: TLabel;
    seQtdSan: TSpinEdit;
    cbTipoTrauma: TComboBox;
    btnPerderPS: TButton;
    btnRecuperarPS: TButton;
    pnlLateralBotoes: TPanel;
    btnNovo: TButton;

    pnlRolagem: TPanel;
    laDicaRolagem: TLabel;
    cbModRolagem: TComboBox;
    lbResultadoRolagem: TLabel;

    gbCondicoes: TGroupBox;
    chkIncauto: TCheckBox;
    chkAflito: TCheckBox;
    chkEnlouquecendo: TCheckBox;
    chkEnlouquecido: TCheckBox;
    chkMorrendo: TCheckBox;
    chkMorto: TCheckBox;
    chkAgarrado: TCheckBox;
    chkSufocado: TCheckBox;
    chkDerrubado: TCheckBox;
    chkSangrando: TCheckBox;
    laEnlouquecendoCount: TLabel;
    seEnlouquecendoSessao: TSpinEdit;
    laAflicoes: TLabel;
    edAflicoes: TEdit;
    gbHistorico: TGroupBox;
    mmHistorico: TMemo;
    btnLimparHistorico: TButton;

    pnlDetalhesItem: TPanel;
    gbDetalhesItem: TGroupBox;
    laItemNome: TLabel;
    laItemTamanho: TLabel;
    chkItemEquipado: TCheckBox;
    laItemQtd: TLabel;
    seItemQtd: TSpinEdit;
    laItemMun: TLabel;
    seItemMunAtual: TSpinEdit;
    seItemMunMax: TSpinEdit;
    laItemImg: TLabel;
    edItemImg: TEdit;
    laItemDesc: TLabel;
    mmItemDesc: TMemo;
    btnUsarItem: TButton;
    btnRecarregarItem: TButton;
    btnDescartarSel: TButton;
    lbItemFeedback: TLabel;
    gbAcoesMedicas: TGroupBox;
    btnTorniquete: TButton;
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
    procedure laPericiaClick(Sender: TObject);
    procedure laResPERChange(Sender: TObject);
    procedure lbDocumentosClick(Sender: TObject);
    procedure miDescartarClick(Sender: TObject);
    procedure mmAnotacoesChange(Sender: TObject);
    procedure mmDiarioChange(Sender: TObject);
    procedure mmItemDescChange(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure pbVitalPaint(Sender: TObject);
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
    ItemAlvoMenu: TItem;
    CaminhosDocs: TStringList;
    CacheImagensItens: TStringList;
    FSincronizandoUI: Boolean;
    procedure AtualizarBarras;
    procedure AtualizarTituloJanela;
    procedure AtualizarHistoricoUI;
    procedure AtualizarCondicoesUI;
    procedure AtualizarDetalhesItemUI;
    procedure ConfigurarCliquesPericias;
    procedure SincronizarUIComCobaia;
    function ObterSpinEditPorLabel(Lbl: TLabel): TSpinEdit;
    function ObterImagemCache(const CaminhoRelativo: string): TPicture;
    procedure LimparCacheImagens;

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.AtualizarBarras;
begin
  if CobaiaPlayer = nil then Exit;

  pbVida.Max := CobaiaPlayer.VidaMax;
  pbVida.Position := CobaiaPlayer.VidaAtual;

  pbSanidade.Max := CobaiaPlayer.SanidadeMax;
  pbSanidade.Position := CobaiaPlayer.SanidadeAtual;
end;

procedure TForm1.seVidaAtualChange(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;

  CobaiaPlayer.VidaAtual := seVidaAtual.Value;

  AtualizarBarras;
end;

procedure TForm1.seVidaMaxChange(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  CobaiaPlayer.VidaMax := seVidaMax.Value;
  AtualizarBarras;
end;

procedure TForm1.seSanAtualChange(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  CobaiaPlayer.SanidadeAtual := seSanAtual.Value;
  AtualizarBarras;
end;

procedure TForm1.seSanMaxChange(Sender: TObject);
begin
  if CobaiaPlayer = nil then Exit;
  CobaiaPlayer.SanidadeMax := seSanMax.Value;
  AtualizarBarras;
end;

procedure TForm1.seResCONChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then CobaiaPlayer.Armadura.CON := seResCON.Value;
end;

procedure TForm1.seResPERChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then CobaiaPlayer.Armadura.PER := seResPER.Value;
end;

procedure TForm1.seResCORChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then CobaiaPlayer.Armadura.COR := seResCOR.Value;
end;

procedure TForm1.seResFISChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then CobaiaPlayer.Armadura.FIS := seResFIS.Value;
end;

procedure TForm1.seResCRBChange(Sender: TObject);
begin
  if CobaiaPlayer <> nil then CobaiaPlayer.Armadura.CRB := seResCRB.Value;
end;


procedure TForm1.AtualizarTituloJanela;
begin
  if CobaiaPlayer <> nil then
    Caption := 'OVS — O Verdadeiro Sofrimento | ' + CobaiaPlayer.Nome
  else
    Caption := 'OVS — O Verdadeiro Sofrimento';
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
    chkIncauto.Checked := CobaiaPlayer.TemCondicao(condIncauto);
    chkAflito.Checked := CobaiaPlayer.TemCondicao(condAflito);
    chkEnlouquecendo.Checked := CobaiaPlayer.TemCondicao(condEnlouquecendo);
    chkEnlouquecido.Checked := CobaiaPlayer.TemCondicao(condEnlouquecido);
    chkMorrendo.Checked := CobaiaPlayer.TemCondicao(condMorrendo);
    chkMorto.Checked := CobaiaPlayer.TemCondicao(condMorto);
    chkAgarrado.Checked := CobaiaPlayer.TemCondicao(condAgarrado);
    chkSufocado.Checked := CobaiaPlayer.TemCondicao(condSufocado);
    chkDerrubado.Checked := CobaiaPlayer.TemCondicao(condDerrubado);
    chkSangrando.Checked := CobaiaPlayer.TemCondicao(condSangrando);
    seEnlouquecendoSessao.Value := CobaiaPlayer.ContadorEnlouquecendoSessao;
    edAflicoes.Text := CobaiaPlayer.Aflicoes;
  finally
    FSincronizandoUI := False;
  end;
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
    end;
  end;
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

    seVidaMax.Value := CobaiaPlayer.VidaMax;
    seVidaAtual.Value := CobaiaPlayer.VidaAtual;
    seSanMax.Value := CobaiaPlayer.SanidadeMax;
    seSanAtual.Value := CobaiaPlayer.SanidadeAtual;
    AtualizarBarras;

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

    lbDocumentos.Items.Clear;
    CaminhosDocs.Clear;
    imgDocumento.Picture.Clear;
    for i := 0 to CobaiaPlayer.QuantidadeDocumentos - 1 do
    begin
      Doc := CobaiaPlayer.ObterDocumento(i);
      if Doc <> nil then
      begin
        lbDocumentos.Items.Add(Doc.Titulo);
        CaminhosDocs.Add(Doc.CaminhoArquivo);
      end;
    end;

    mmAnotacoes.Text := CobaiaPlayer.Anotacoes;
    mmDiario.Text := CobaiaPlayer.Diario;
    ItemSelecionado := nil;

    AtualizarHistoricoUI;
    StringGrid1.Invalidate;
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
end;

procedure TForm1.laPericiaClick(Sender: TObject);
var
  Lbl: TLabel;
  Spin: TSpinEdit;
  ModDados: Integer;
  Reg: TRolagemRegistro;
begin
  if (CobaiaPlayer = nil) or not (Sender is TLabel) then Exit;
  Lbl := TLabel(Sender);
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
  lbResultadoRolagem.Caption := CobaiaPlayer.FormatarRolagem(Reg);
  case Reg.Resultado of
    rtExtremo: lbResultadoRolagem.Font.Color := $0050E080;
    rtBom: lbResultadoRolagem.Font.Color := $00FFAA40;
    rtNormal: lbResultadoRolagem.Font.Color := $00EAEAEA;
    rtFracasso: lbResultadoRolagem.Font.Color := $005050FF;
  end;
  AtualizarHistoricoUI;
end;

procedure TForm1.edNomeChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Nome := edNome.Text;
  AtualizarTituloJanela;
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
end;

procedure TForm1.seMovimentoChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.Movimento := seMovimento.Value;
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
    lbResultadoRolagem.Caption := 'Última rolagem: nenhuma';
    SincronizarUIComCobaia;
  end;
end;

procedure TForm1.chkCondicaoChange(Sender: TObject);
begin
  if FSincronizandoUI or (CobaiaPlayer = nil) then Exit;
  CobaiaPlayer.DefinirCondicao(condIncauto, chkIncauto.Checked);
  CobaiaPlayer.DefinirCondicao(condAflito, chkAflito.Checked);
  CobaiaPlayer.DefinirCondicao(condEnlouquecendo, chkEnlouquecendo.Checked);
  CobaiaPlayer.DefinirCondicao(condEnlouquecido, chkEnlouquecido.Checked);
  CobaiaPlayer.DefinirCondicao(condMorrendo, chkMorrendo.Checked);
  CobaiaPlayer.DefinirCondicao(condMorto, chkMorto.Checked);
  CobaiaPlayer.DefinirCondicao(condAgarrado, chkAgarrado.Checked);
  CobaiaPlayer.DefinirCondicao(condSufocado, chkSufocado.Checked);
  CobaiaPlayer.DefinirCondicao(condDerrubado, chkDerrubado.Checked);
  CobaiaPlayer.DefinirCondicao(condSangrando, chkSangrando.Checked);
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

procedure TForm1.LimparCacheImagens;
var
  i: Integer;
begin
  if CacheImagensItens = nil then Exit;
  for i := 0 to CacheImagensItens.Count - 1 do
    TPicture(CacheImagensItens.Objects[i]).Free;
  CacheImagensItens.Clear;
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
  if Resolvido = '' then Exit;

  Pic := TPicture.Create;
  try
    Pic.LoadFromFile(Resolvido);
    CacheImagensItens.AddObject(CaminhoRelativo, Pic);
    Result := Pic;
  except
    Pic.Free;
    Result := nil;
  end;
end;

procedure TForm1.AtualizarDetalhesItemUI;
begin
  FSincronizandoUI := True;
  try
    if ItemSelecionado = nil then
    begin
      laItemNome.Caption := 'Nenhum item selecionado';
      laItemTamanho.Caption := 'Tamanho: -';
      chkItemEquipado.Checked := False;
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
    end
    else
    begin
      laItemNome.Caption := ItemSelecionado.Nome;
      laItemTamanho.Caption := Format('Tamanho: %dx%d (Pos: %d,%d)',
        [ItemSelecionado.Largura, ItemSelecionado.Altura, ItemSelecionado.SlotX, ItemSelecionado.SlotY]);
      chkItemEquipado.Enabled := True;
      chkItemEquipado.Checked := ItemSelecionado.Equipado;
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
    end;
  finally
    FSincronizandoUI := False;
  end;
end;

procedure TForm1.chkItemEquipadoChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.Equipado := chkItemEquipado.Checked;
  StringGrid1.Invalidate;
end;

procedure TForm1.seItemQtdChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.Quantidade := seItemQtd.Value;
end;

procedure TForm1.seItemMunAtualChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.MunicaoAtual := seItemMunAtual.Value;
  StringGrid1.Invalidate;
end;

procedure TForm1.seItemMunMaxChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.MunicaoMax := seItemMunMax.Value;
  btnRecarregarItem.Enabled := ItemSelecionado.MunicaoMax > 0;
  StringGrid1.Invalidate;
end;

procedure TForm1.edItemImgChange(Sender: TObject);
begin
  if FSincronizandoUI or (ItemSelecionado = nil) then Exit;
  ItemSelecionado.ImagemArquivo := Trim(edItemImg.Text);
  StringGrid1.Invalidate;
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
    AtualizarDetalhesItemUI;
    AtualizarHistoricoUI;
    StringGrid1.Invalidate;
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
    StringGrid1.Invalidate;
    lbItemFeedback.Caption := ItemSelecionado.Nome + ' recarregado!';
  end;
end;

procedure TForm1.btnDescartarSelClick(Sender: TObject);
begin
  if (CobaiaPlayer = nil) or (ItemSelecionado = nil) then Exit;
  CobaiaPlayer.RemoverItem(ItemSelecionado);
  ItemSelecionado := nil;
  AtualizarDetalhesItemUI;
  StringGrid1.Invalidate;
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  Randomize;
  DeslocamentoX := 0;
  FSincronizandoUI := False;
  ItemSelecionado := nil;

  CobaiaPlayer := TCobaia.Create('Jogador 1', 10, 10);
  CaminhosDocs := TStringList.Create;
  CacheImagensItens := TStringList.Create;

  ConfigurarCliquesPericias;
  SincronizarUIComCobaia;

  tmrPulso.Enabled := True;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  LimparCacheImagens;
  CacheImagensItens.Free;
  if Assigned(CobaiaPlayer) then
    CobaiaPlayer.Free;
  CaminhosDocs.Free;
end;

procedure TForm1.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  Temp: Integer;
begin
  if (Key = 82) or (Key = 32) then     // 82 é a letra 'R' e 32 é o 'Espaço'
    begin
    if ItemSegurado <> nil then
      begin
      Temp := ItemSegurado.Largura;
      ItemSegurado.Largura := ItemSegurado.Altura;
      ItemSegurado.Altura := Temp;

      StringGrid1.Invalidate;
      end;
    end;
end;

procedure TForm1.laResPERChange(Sender: TObject);
begin

end;

procedure TForm1.lbDocumentosClick(Sender: TObject);
var
  IndexClicado: Integer;
  NomeDoArquivo, Resolvido: string;
begin
  IndexClicado := lbDocumentos.ItemIndex;

  if IndexClicado >= 0 then
  begin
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
    StringGrid1.Invalidate;
    end;
end;

procedure TForm1.PageControl1Change(Sender: TObject);
begin

end;



procedure TForm1.tmrPulsoTimer(Sender: TObject);
begin
  Inc(DeslocamentoX, 5);

  if DeslocamentoX > pbVital.Width then
    DeslocamentoX := 0;

  tmrPulso.Interval := 50;
  pbVital.Invalidate;
end;

procedure TForm1.pbVitalPaint(Sender: TObject);
var
  X, MeioY: Integer;
  W, H: Integer;
  Distancia: Integer;
begin
  W := pbVital.Width;
  H := pbVital.Height;

  with pbVital.Canvas do
  begin

// fundo e grade

    Brush.Color := $00050505;
    FillRect(0, 0, W, H);

    Pen.Color := $001A1A1A;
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

    if CobaiaPlayer = nil then Exit;

// pulso

    MeioY := H div 2;
    Pen.Width := 4; // Glow

    if CobaiaPlayer.VidaAtual <= 1 then
       Pen.Color := $00000055
    else
       Pen.Color := $00004400;

    MoveTo(0, MeioY);

    for X := 0 to W do
    begin
      if (X > DeslocamentoX) and (X < DeslocamentoX + 25) then
         LineTo(X, MeioY - Random(40) + 20)
      else
         LineTo(X, MeioY);
    end;

    Pen.Width := 1;

    if CobaiaPlayer.VidaAtual <= 1 then
       Pen.Color := clRed
    else
       Pen.Color := clLime;

    MoveTo(0, MeioY);
    for X := 0 to W do
    begin
      Distancia := Abs(X - DeslocamentoX);
      if (Distancia < 100) or (Random(20) > 18) then
      begin
        if (X > DeslocamentoX) and (X < DeslocamentoX + 25) then
           LineTo(X, MeioY - Random(40) + 20)
        else
           LineTo(X, MeioY);
      end
      else
         MoveTo(X, MeioY);
    end;

    Brush.Color := clWhite;
    Pen.Color := clWhite;
    FillRect(DeslocamentoX-2, MeioY-2, DeslocamentoX+2, MeioY+2);
  end;
end;

procedure TForm1.pnlLateralClick(Sender: TObject);
begin

end;

procedure TForm1.StringGrid1DrawCell(Sender: TObject; aCol, aRow: Integer;
  aRect: TRect; aState: TGridDrawState);
var
  ItemEncontrado: TItem;
  Grid: TStringGrid;
  TopLeftRect, RectItem, DestRect: TRect;
  Pic: TPicture;
  DispW, DispH, ImgW, ImgH, DrawW, DrawH, Pad: Integer;
  Scale: Double;
  TextoBadge: string;
begin
  if CobaiaPlayer = nil then Exit;

  Grid := Sender as TStringGrid;
  ItemEncontrado := CobaiaPlayer.ObterItemNaPosicao(aCol, aRow);

  if ItemEncontrado <> nil then
  begin
    Grid.Canvas.Brush.Color := ItemEncontrado.Cor;
    Grid.Canvas.FillRect(aRect);

    // Desenha a imagem/borda/texto mesclados na ultima celula do item para nao ser sobrescrito
    if (aCol = ItemEncontrado.SlotX + ItemEncontrado.Largura - 1) and
       (aRow = ItemEncontrado.SlotY + ItemEncontrado.Altura - 1) then
    begin
      TopLeftRect := Grid.CellRect(ItemEncontrado.SlotX, ItemEncontrado.SlotY);
      RectItem := Classes.Rect(TopLeftRect.Left, TopLeftRect.Top, aRect.Right, aRect.Bottom);

      Grid.Canvas.Brush.Color := ItemEncontrado.Cor;
      Grid.Canvas.FillRect(RectItem);

      Pic := ObterImagemCache(ItemEncontrado.ImagemArquivo);
      if (Pic <> nil) and (Pic.Width > 0) and (Pic.Height > 0) then
      begin
        Pad := 4;
        DispW := (RectItem.Right - RectItem.Left) - Pad * 2;
        DispH := (RectItem.Bottom - RectItem.Top) - Pad * 2;
        if (DispW > 0) and (DispH > 0) then
        begin
          ImgW := Pic.Width;
          ImgH := Pic.Height;
          Scale := DispW / ImgW;
          if (DispH / ImgH) < Scale then
            Scale := DispH / ImgH;
          DrawW := Round(ImgW * Scale);
          DrawH := Round(ImgH * Scale);
          DestRect.Left := RectItem.Left + ((RectItem.Right - RectItem.Left) - DrawW) div 2;
          DestRect.Top := RectItem.Top + ((RectItem.Bottom - RectItem.Top) - DrawH) div 2;
          DestRect.Right := DestRect.Left + DrawW;
          DestRect.Bottom := DestRect.Top + DrawH;
          Grid.Canvas.StretchDraw(DestRect, Pic.Graphic);
        end;
      end
      else
      begin
        Grid.Canvas.Font.Color := clWhite;
        Grid.Canvas.Brush.Style := bsClear;
        Grid.Canvas.TextOut(RectItem.Left + 6, RectItem.Top + 6, ItemEncontrado.Nome);
        Grid.Canvas.Brush.Style := bsSolid;
      end;

      if ItemEncontrado.MunicaoMax > 0 then
      begin
        TextoBadge := Format('%d/%d', [ItemEncontrado.MunicaoAtual, ItemEncontrado.MunicaoMax]);
        Grid.Canvas.Brush.Color := clBlack;
        Grid.Canvas.Font.Color := clWhite;
        Grid.Canvas.TextOut(RectItem.Right - Grid.Canvas.TextWidth(TextoBadge) - 4,
                            RectItem.Bottom - Grid.Canvas.TextHeight(TextoBadge) - 2, TextoBadge);
      end;

      if ItemEncontrado = ItemSelecionado then
      begin
        Grid.Canvas.Pen.Color := clWhite;
        Grid.Canvas.Pen.Width := 2;
      end
      else if ItemEncontrado.Equipado then
      begin
        Grid.Canvas.Pen.Color := clYellow;
        Grid.Canvas.Pen.Width := 2;
      end
      else
      begin
        Grid.Canvas.Pen.Color := clBlack;
        Grid.Canvas.Pen.Width := 1;
      end;
      Grid.Canvas.Brush.Style := bsClear;
      Grid.Canvas.Rectangle(RectItem);
      Grid.Canvas.Brush.Style := bsSolid;
      Grid.Canvas.Pen.Width := 1;
    end;
  end;
end;

procedure TForm1.StringGrid1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ColunaClicada, LinhaClicada: Integer;
  PontoTela: TPoint;
begin
  if CobaiaPlayer = nil then Exit;
  StringGrid1.MouseToCell(X, Y, ColunaClicada, LinhaClicada);

  if Button = mbLeft then
  begin
   ItemSegurado := CobaiaPlayer.ObterItemNaPosicao(ColunaClicada, LinhaClicada);
   ItemSelecionado := ItemSegurado;
   AtualizarDetalhesItemUI;
   StringGrid1.Invalidate;
  if ItemSegurado <> nil then
  begin
    OrigemX := ItemSegurado.SlotX;
    OrigemY := ItemSegurado.SlotY;
    OrigemLarg := ItemSegurado.Largura;
    OrigemAlt := ItemSegurado.Altura;
  end;
  end

  else if Button = mbRight then
  begin
  ItemAlvoMenu := CobaiaPlayer.ObterItemNaPosicao(ColunaClicada, LinhaClicada);

  if ItemAlvoMenu <> nil then
  begin
    ItemSelecionado := ItemAlvoMenu;
    AtualizarDetalhesItemUI;
    PontoTela := StringGrid1.ClientToScreen(Point(X, Y));
    pmInventario.PopUp(PontoTela.X, PontoTela.Y);
  end;
  end;
end;

procedure TForm1.StringGrid1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  ColHover, RowHover: Integer;
  ItemHover: TItem;
  Dica: string;
begin
  if CobaiaPlayer = nil then Exit;
  StringGrid1.MouseToCell(X, Y, ColHover, RowHover);
  ItemHover := CobaiaPlayer.ObterItemNaPosicao(ColHover, RowHover);
  if ItemHover = nil then
  begin
    if StringGrid1.Hint <> '' then
      StringGrid1.Hint := '';
  end
  else
  begin
    Dica := Format('%s (%dx%d)', [ItemHover.Nome, ItemHover.Largura, ItemHover.Altura]);
    if ItemHover.Equipado then Dica := Dica + ' [Equipado]';
    if ItemHover.MunicaoMax > 0 then
      Dica := Dica + Format(' | Munição: %d/%d', [ItemHover.MunicaoAtual, ItemHover.MunicaoMax]);
    if ItemHover.Quantidade > 1 then
      Dica := Dica + Format(' | Qtd: %d', [ItemHover.Quantidade]);
    if ItemHover.Descricao <> '' then
      Dica := Dica + LineEnding + ItemHover.Descricao;
    if StringGrid1.Hint <> Dica then
      StringGrid1.Hint := Dica;
  end;
end;

procedure TForm1.StringGrid1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ColunaSolta, LinhaSolta: Integer;
begin
  if ItemSegurado = nil then Exit;

  StringGrid1.MouseToCell(X, Y, ColunaSolta, LinhaSolta);

  if CobaiaPlayer.EspacoLivre(ItemSegurado.Largura, ItemSegurado.Altura, ColunaSolta, LinhaSolta, ItemSegurado) then
  begin
    ItemSegurado.SlotX := ColunaSolta;
    ItemSegurado.SlotY := LinhaSolta;
  end
  else
  begin
    ItemSegurado.SlotX := OrigemX;
    ItemSegurado.SlotY := OrigemY;
    ItemSegurado.Altura := OrigemAlt;
    ItemSegurado.Largura := OrigemLarg;
    ShowMessage('Sem Espaço ou fora dos limites!')
  end;

  AtualizarDetalhesItemUI;
  ItemSegurado := nil;
  StringGrid1.Invalidate;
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
    CodigoMestre: string;
    Partes: TStringList;
    NomeItem, ImgItem: string;
    Larg, Alt, VagaX, VagaY: Integer;
    CorItem: TColor;
  begin
    if CobaiaPlayer = nil then Exit;

    CodigoMestre := InputBox('Carregamento de item', 'Cole o código do item recebido:', '');
    if Trim(CodigoMestre) = '' then Exit;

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
          StringGrid1.Invalidate;
          ShowMessage(NomeItem + ' recebido com sucesso!');
        end
        else
        begin
          ShowMessage('Seu inventário está cheio! Libere espaço primeiro.');
        end;
      end
      else
      begin
        ShowMessage('Código inválido! Formato: Nome|Largura|Altura|Cor ou Nome|Largura|Altura|Cor|assets/itens/item.png');
      end;
    finally
      Partes.Free;
    end;
  end;

end.
