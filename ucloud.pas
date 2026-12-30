unit ucloud;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DateUtils, Math, SyncObjs, Graphics,
  fpjson, jsonparser, fphttpclient, opensslsockets,
  fphttpserver, httpdefs, base64,
  Ucore, upersonagens_catalogo, umesa_fluxo;

type
  TCloudAbrirUrlProc = procedure(const Url: string) of object;

  TFirebaseConfigOVS = record
    ApiKey: string;
    AppId: string;
    AuthDomain: string;
    ProjectId: string;
    StorageBucket: string;
    DatabaseId: string;
    Carregada: Boolean;
  end;

  TCloudAuthSession = record
    Logado: Boolean;
    IdToken: string;
    RefreshToken: string;
    Uid: string;
    Email: string;
    DisplayName: string;
    ExpiraEmUtc: TDateTime;
  end;

  TCloudFichaResumo = record
    DocId: string;
    MesaId: string;
    OwnerId: string;
    PersonagemId: string;
    Nome: string;
    Jogador: string;
    VidaAtual: Integer;
    VidaMax: Integer;
    SanidadeAtual: Integer;
    SanidadeMax: Integer;
    UsaSanidade: Boolean;
    Rublos: Integer;
    Condicoes: string;
    RetratoAsset: string;
    RetratoEstado: string;
    RetratoBase64: string;
    RetratoRevisao: Integer;
    RetratoAtualizadoPor: string;
    ResumoArmaduras: string;
    ResumoArmasDurab: string;
    MovimentoBase: Integer;
    MovimentoEfetivo: Double;
    Destreza: Integer;
    UpdatedAt: string;
  end;

  TCloudRolagemItem = record
    DocId: string;
    OwnerId: string;
    SolicitacaoId: string;
    PersonagemNome: string;
    JogadorNome: string;
    Pericia: string;
    ValorPericia: Integer;
    Modificador: Integer;
    RolagemFinal: Integer;
    Resultado: string;
    Resumo: string;
    EhNPC: Boolean;
    Origem: string;
    ContextoMestre: string;
    ConsequenciaManual: string;
    ConsequenciaPublicada: Boolean;
    CreatedAt: string;
  end;

  TCloudCodigoItem = record
    Codigo: string;
    MesaId: string;
    NomeItem: string;
    Largura: Integer;
    Altura: Integer;
    Cor: Integer;
    ImagemArquivo: string;
    Descricao: string;
    Quantidade: Integer;
    MunicaoAtual: Integer;
    MunicaoMax: Integer;
    DurabilidadeMax: Integer;
    DurabilidadeVisivel: Boolean;
    Resgatado: Boolean;
    ResgatadoPorUid: string;
    ResgatadoPorNome: string;
    UpdateTime: string;
  end;

  TCloudFichaArray = array of TCloudFichaResumo;
  TCloudRolagemArray = array of TCloudRolagemItem;

  { TCloudLoopbackThread }

  TCloudLoopbackThread = class(TThread)
  private
    FServer: TFPHTTPServer;
    FConfig: TFirebaseConfigOVS;
    FStateNonce: string;
    FPort: Word;
    FLock: TCriticalSection;
    FPronto: Boolean;
    FRecebido: Boolean;
    FErro: string;
    FIdToken: string;
    FRefreshToken: string;
    FUid: string;
    FEmail: string;
    FDisplayName: string;
    FExpiresInSeg: Integer;
    procedure HandleRequest(Sender: TObject; var ARequest: TFPHTTPConnectionRequest;
      var AResponse: TFPHTTPConnectionResponse);
  protected
    procedure Execute; override;
  public
    constructor Create(const AConfig: TFirebaseConfigOVS; const AStateNonce: string; APort: Word);
    destructor Destroy; override;
    procedure Parar;
    function ConsultarResultado(out Pronta, Sucesso: Boolean; out IdToken, RefreshToken,
      Uid, Email, DisplayName, MsgErro: string; out ExpiresIn: Integer): Boolean;
    property Port: Word read FPort;
  end;

  { TCloudClienteOVS }

  TCloudClienteOVS = class
  private
    FConfig: TFirebaseConfigOVS;
    FSessao: TCloudAuthSession;
    FMesaAtualId: string;
    FMesaNome: string;
    FEhMestre: Boolean;
    FConectadoNaMesa: Boolean;
    FLoopback: TCloudLoopbackThread;
    FOnAbrirNavegador: TCloudAbrirUrlProc;

    function BaseFirestoreUrl: string;
    function PastaSessaoArquivo: string;
    function HttpReq(const Method, Url, BodyJson: string; Usartoken: Boolean;
      out RespCode: Integer; out RespBody, MsgErro: string): Boolean;
    function GarantirTokenValido(out MsgErro: string): Boolean;
    function ObterDocumento(const RelPath: string; out DocObj: TJSONObject;
      out RespCode: Integer; out MsgErro: string): Boolean;
    function CriarDocumento(const CollectionPath, DocId, FieldsJson: string;
      out RespCode: Integer; out MsgErro: string): Boolean;
    function PatchDocumento(const RelPath, FieldsJson: string; const UpdateFields: array of string;
      out RespCode: Integer; out MsgErro: string): Boolean;
  public
    constructor Create;
    destructor Destroy; override;

    function CarregarConfiguracao(const ArquivoCustom: string = ''): Boolean;
    procedure SalvarSessaoLocal;
    function CarregarSessaoLocal: Boolean;
    procedure Desconectar;

    function IniciarLoginGoogle(out UrlLogin, MsgErro: string): Boolean;
    function FinalizarLoginGoogleSePronto(out Finalizou, Sucesso: Boolean; out MsgErro: string): Boolean;
    procedure CancelarLoginGoogle;
    function RenovarTokenSeNecessario(out MsgErro: string): Boolean;

    function GarantirPerfilUsuario(out MsgErro: string): Boolean;
    function CriarOuConectarMesa(const MesaId, NomeMesa: string;
      out EhMestreOut: Boolean; out MsgErro: string): Boolean;
    function ConvidarEmailMesa(const MesaId, Email: string; out MsgErro: string): Boolean;

    function SincronizarFichaParaNuvem(const MesaId: string; Cobaia: TCobaia;
      out PortraitAtualizadoRemoto: Boolean; const PastaCacheRetrato: string;
      out MsgErro: string): Boolean;
    function BuscarAtualizacaoPortrait(const MesaId, TargetUid: string; Cobaia: TCobaia;
      const PastaCache: string; out Atualizou: Boolean; out MsgErro: string): Boolean;
    function EnviarPortraitPeloMestre(const MesaId, TargetUid, CaminhoOuAsset, Estado: string;
      out MsgErro: string): Boolean;

    function PublicarRolagem(const MesaId: string; Cobaia: TCobaia;
      const Reg: TRolagemRegistro; out MsgErro: string;
      const SolicitacaoId: string = ''; const ContextoMestre: string = '';
      Origem: TOrigemSolicitacaoTeste = osManual): Boolean;
    function PublicarRolagemNPC(const MesaId: string; const Entrada: TEntradaLogMestre;
      out MsgErro: string): Boolean;
    function ListarFichasMesa(const MesaId: string; out Fichas: TCloudFichaArray;
      out MsgErro: string): Boolean;
    function ListarRolagensMesa(const MesaId: string; out Rolagens: TCloudRolagemArray;
      out MsgErro: string): Boolean;

    function CriarSolicitacaoTesteNuvem(const MesaId: string;
      const S: TSolicitacaoTesteMestre; out MsgErro: string): Boolean;
    function ListarSolicitacoesTesteNuvem(const MesaId: string;
      out Lista: TSolicitacaoMestreArray; out MsgErro: string): Boolean;
    function ResolverSolicitacaoTesteNuvem(const MesaId, SolicitacaoId, RolagemId,
      ResultadoTxt, ResumoJogador: string; ValorPericia, RolagemFinal: Integer;
      out MsgErro: string): Boolean;
    function CancelarSolicitacaoTesteNuvem(const MesaId, SolicitacaoId: string;
      out MsgErro: string): Boolean;
    function AtualizarConsequenciaRolagemNuvem(const MesaId, RolagemId, SolicitacaoId,
      Consequencia: string; Publicada: Boolean; out MsgErro: string): Boolean;

    function PublicarIniciativaPublicaNuvem(const MesaId: string;
      const Fila: TFilaPublicaIniciativa; out MsgErro: string): Boolean;
    function ObterIniciativaPublicaNuvem(const MesaId, UidJogador: string;
      out Fila: TFilaPublicaIniciativa; out MsgErro: string): Boolean;

    function GerarCodigoItemUnico(const MesaId, NomeItem, Descricao, ImgArq: string;
      Larg, Alt, Qtd, MunAt, MunMax, Cor: Integer;
      out CodigoGerado, MsgErro: string;
      DurabilidadeMax: Integer = 0; DurabilidadeVisivel: Boolean = False): Boolean;
    function ResgatarCodigoItemUnico(const MesaId, Codigo: string; Cobaia: TCobaia;
      out ItemCriadoNome, MsgErro: string): Boolean;

    function SincronizarCatalogoMesa(const MesaId: string; Ger: TGerenciadorCatalogoMesa;
      out MsgErro: string): Boolean;
    function ConfirmarEscolhaNuvem(const MesaId, PersonagemId, JogadorNome: string;
      Categoria: TCategoriaCatalogo; const NomePers, Caminho, Fobia: string;
      out MsgErro: string): Boolean;
    function MarcarMortePermanenteNuvem(const MesaId, PersonagemId: string;
      out MsgErro: string): Boolean;

    property Config: TFirebaseConfigOVS read FConfig;
    property Sessao: TCloudAuthSession read FSessao;
    property MesaAtualId: string read FMesaAtualId write FMesaAtualId;
    property MesaNome: string read FMesaNome write FMesaNome;
    property EhMestre: Boolean read FEhMestre;
    property ConectadoNaMesa: Boolean read FConectadoNaMesa;
    property OnAbrirNavegador: TCloudAbrirUrlProc read FOnAbrirNavegador write FOnAbrirNavegador;
  end;

// Funções puras exportadas para testes unitários sem rede
function GerarCodigoAleatorioOVS: string;
function FormatarTimestampRFC3339(DTUtc: TDateTime): string;
function FsStrVal(const S: string): TJSONObject;
function FsIntVal(V: Int64): TJSONObject;
function FsBoolVal(B: Boolean): TJSONObject;
function FsTimeVal(const IsoUtc: string): TJSONObject;
function FsStrArrayVal(Strings: TStrings): TJSONObject;
function CodificarFichaParaFirestoreJSON(const MesaId, OwnerUid, RetratoBase64,
  RetratoAtualizadoPor, CreatedAtIso, UpdatedAtIso: string; Cobaia: TCobaia): string;
function DecodificarFichaResumoFirestore(DocObj: TJSONObject; out Resumo: TCloudFichaResumo): Boolean;
function DecodificarCodigoItemFirestore(DocObj: TJSONObject; out Item: TCloudCodigoItem): Boolean;
function MontarHTMLPopupLoginGoogle(const Cfg: TFirebaseConfigOVS;
  const StateNonce: string; Port: Word): string;

implementation

const
  ADMIN_EMAIL_BOOTSTRAP = 'renanopbr@gmail.com';
  MAX_RETRATO_BYTES_RAW = 112640; // ~110 KB raw -> ~150 KB base64 (< 180 KB rule bound)

function UrlEncodeSimple(const S: string): string;
const
  HexChars: array[0..15] of Char = '0123456789ABCDEF';
var
  i: Integer;
  B: Byte;
begin
  Result := '';
  for i := 1 to Length(S) do
  begin
    B := Ord(S[i]);
    if (Chr(B) in ['A'..'Z', 'a'..'z', '0'..'9', '-', '_', '.', '~']) then
      Result := Result + Chr(B)
    else
      Result := Result + '%' + HexChars[B shr 4] + HexChars[B and $0F];
  end;
end;

function GerarCodigoAleatorioOVS: string;
const
  Alfabeto = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
var
  i: Integer;
  Parte1, Parte2: string;
begin
  Parte1 := '';
  Parte2 := '';
  for i := 1 to 4 do
  begin
    Parte1 := Parte1 + Alfabeto[1 + Random(Length(Alfabeto))];
    Parte2 := Parte2 + Alfabeto[1 + Random(Length(Alfabeto))];
  end;
  Result := 'OVS-' + Parte1 + '-' + Parte2;
end;

function GerarIdAleatorioHex(BytesCount: Integer): string;
const
  HexChars = '0123456789abcdef';
var
  i: Integer;
begin
  Result := '';
  for i := 1 to BytesCount * 2 do
    Result := Result + HexChars[1 + Random(16)];
end;

function FormatarTimestampRFC3339(DTUtc: TDateTime): string;
begin
  Result := FormatDateTime('yyyy"-"mm"-"dd"T"hh":"nn":"ss"Z"', DTUtc);
end;

function AgoraUtcIso: string;
begin
  Result := FormatarTimestampRFC3339(LocalTimeToUniversal(Now));
end;

function FsStrVal(const S: string): TJSONObject;
begin
  Result := TJSONObject.Create;
  Result.Add('stringValue', S);
end;

function FsIntVal(V: Int64): TJSONObject;
begin
  Result := TJSONObject.Create;
  Result.Add('integerValue', IntToStr(V));
end;

function FsBoolVal(B: Boolean): TJSONObject;
begin
  Result := TJSONObject.Create;
  Result.Add('booleanValue', B);
end;

function FsTimeVal(const IsoUtc: string): TJSONObject;
begin
  Result := TJSONObject.Create;
  Result.Add('timestampValue', IsoUtc);
end;

function FsStrArrayVal(Strings: TStrings): TJSONObject;
var
  ArrObj: TJSONObject;
  Vals: TJSONArray;
  i: Integer;
begin
  Result := TJSONObject.Create;
  ArrObj := TJSONObject.Create;
  Vals := TJSONArray.Create;
  if Strings <> nil then
    for i := 0 to Strings.Count - 1 do
      Vals.Add(FsStrVal(Strings[i]));
  ArrObj.Add('values', Vals);
  Result.Add('arrayValue', ArrObj);
end;

function LerFsStr(Fields: TJSONObject; const Key: string; const Def: string = ''): string;
var
  Obj: TJSONObject;
begin
  Result := Def;
  if (Fields = nil) or not Fields.Find(Key, Obj) then Exit;
  if Obj.IndexOfName('stringValue') >= 0 then
    Result := Obj.Get('stringValue', Def)
  else if Obj.IndexOfName('timestampValue') >= 0 then
    Result := Obj.Get('timestampValue', Def);
end;

function LerFsInt(Fields: TJSONObject; const Key: string; Def: Int64 = 0): Int64;
var
  Obj: TJSONObject;
  Raw: TJSONData;
begin
  Result := Def;
  if (Fields = nil) or not Fields.Find(Key, Obj) then Exit;
  Raw := Obj.Find('integerValue');
  if Raw = nil then Exit;
  if Raw.JSONType in [jtNumber] then
    Result := Raw.AsInt64
  else
    Result := StrToInt64Def(Raw.AsString, Def);
end;

function LerFsBool(Fields: TJSONObject; const Key: string; Def: Boolean = False): Boolean;
var
  Obj: TJSONObject;
begin
  Result := Def;
  if (Fields = nil) or not Fields.Find(Key, Obj) then Exit;
  if Obj.IndexOfName('booleanValue') >= 0 then
    Result := Obj.Get('booleanValue', Def);
end;

procedure LerFsStrArray(Fields: TJSONObject; const Key: string; Dest: TStrings);
var
  Obj, ArrObj, ElemObj: TJSONObject;
  Vals: TJSONArray;
  i: Integer;
begin
  if Dest = nil then Exit;
  Dest.Clear;
  if (Fields = nil) or not Fields.Find(Key, Obj) then Exit;
  if not Obj.Find('arrayValue', ArrObj) then Exit;
  if not ArrObj.Find('values', Vals) then Exit;
  for i := 0 to Vals.Count - 1 do
  begin
    if Vals.Items[i] is TJSONObject then
    begin
      ElemObj := TJSONObject(Vals.Items[i]);
      if ElemObj.IndexOfName('stringValue') >= 0 then
        Dest.Add(ElemObj.Get('stringValue', ''));
    end;
  end;
end;

function ExtrairDocIdDoPath(const FullName: string): string;
var
  P: Integer;
begin
  Result := FullName;
  P := LastDelimiter('/', FullName);
  if P > 0 then
    Result := Copy(FullName, P + 1, Length(FullName));
end;

function CodificarFichaParaFirestoreJSON(const MesaId, OwnerUid, RetratoBase64,
  RetratoAtualizadoPor, CreatedAtIso, UpdatedAtIso: string; Cobaia: TCobaia): string;
var
  DocObj, FieldsObj: TJSONObject;
  Conds: TStringList;
  c: TCondicao;
  ResumoObj, AtrObj, ZonaObj, ArmaObj: TJSONObject;
  ArmadurasArr, ArmasArr: TJSONArray;
  z: TZonaArmadura;
  Peca: TPecaArmadura;
  i: Integer;
  Item: TItem;
  MovModif: Boolean;
begin
  Result := '{}';
  if Cobaia = nil then Exit;

  DocObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  Conds := TStringList.Create;
  ResumoObj := TJSONObject.Create;
  try
    for c := Low(TCondicao) to High(TCondicao) do
      if Cobaia.TemCondicao(c) then
        Conds.Add(CondicaoParaTexto(c));

    ResumoObj.Add('personagemId', Cobaia.PersonagemId);
    ResumoObj.Add('tendencia', Cobaia.Tendencia);
    ResumoObj.Add('potencial', Cobaia.Potencial);
    ResumoObj.Add('corpo', Cobaia.Corpo);
    ResumoObj.Add('movimento', Cobaia.Movimento);
    ResumoObj.Add('movimentoEfetivo', Cobaia.MovimentoEfetivo(MovModif));
    ResumoObj.Add('destreza', Cobaia.Fis.Destreza);
    ResumoObj.Add('aflicoes', Cobaia.Aflicoes);
    ResumoObj.Add('caminhoEscolhido', Cobaia.CaminhoEscolhido);
    ResumoObj.Add('itensQtd', Cobaia.QuantidadeItens);
    AtrObj := TJSONObject.Create;
    AtrObj.Add('armCON', Cobaia.ObterResistenciaEfetiva(tdConcussivo));
    AtrObj.Add('armPER', Cobaia.ObterResistenciaEfetiva(tdPerfurante));
    AtrObj.Add('armCOR', Cobaia.ObterResistenciaEfetiva(tdCortante));
    AtrObj.Add('armFIS', Cobaia.ObterResistenciaEfetiva(tdFisico));
    AtrObj.Add('armCRB', Cobaia.ObterResistenciaEfetiva(tdCerebral));
    ResumoObj.Add('armadura', AtrObj);

    ArmadurasArr := TJSONArray.Create;
    for z := Low(TZonaArmadura) to High(TZonaArmadura) do
    begin
      Peca := Cobaia.ObterPecaArmadura(z);
      if Trim(Peca.Nome) <> '' then
      begin
        ZonaObj := TJSONObject.Create;
        ZonaObj.Add('zona', ZonaArmaduraParaTexto(z));
        ZonaObj.Add('nome', Copy(Trim(Peca.Nome), 1, 80));
        ZonaObj.Add('estado', EstadoArmaduraParaSlug(Peca.Estado));
        ZonaObj.Add('con', Peca.CON);
        ZonaObj.Add('per', Peca.PER);
        ZonaObj.Add('cor', Peca.COR);
        ZonaObj.Add('fis', Peca.FIS);
        ZonaObj.Add('crb', Peca.CRB);
        ArmadurasArr.Add(ZonaObj);
      end;
    end;
    ResumoObj.Add('armadurasCorpo', ArmadurasArr);

    ArmasArr := TJSONArray.Create;
    for i := 0 to Cobaia.QuantidadeItens - 1 do
    begin
      Item := Cobaia.ObterItemPorIndice(i);
      if (Item <> nil) and (Item.DurabilidadeMax > 0) then
      begin
        ArmaObj := TJSONObject.Create;
        ArmaObj.Add('nome', Copy(Trim(Item.Nome), 1, 80));
        ArmaObj.Add('atual', Item.DurabilidadeAtual);
        ArmaObj.Add('max', Item.DurabilidadeMax);
        ArmaObj.Add('equipado', Item.Equipado);
        ArmaObj.Add('visivel', Item.DurabilidadeVisivel);
        ArmasArr.Add(ArmaObj);
      end;
    end;
    ResumoObj.Add('armasDurabilidade', ArmasArr);

    FieldsObj.Add('mesaId', FsStrVal(MesaId));
    FieldsObj.Add('ownerId', FsStrVal(OwnerUid));
    FieldsObj.Add('personagemId', FsStrVal(Cobaia.PersonagemId));
    FieldsObj.Add('nome', FsStrVal(Copy(Cobaia.Nome, 1, 100)));
    FieldsObj.Add('jogador', FsStrVal(Copy(Cobaia.Jogador, 1, 80)));
    FieldsObj.Add('vidaAtual', FsIntVal(Cobaia.VidaAtual));
    FieldsObj.Add('vidaMax', FsIntVal(Max(1, Cobaia.VidaMax)));
    FieldsObj.Add('sanidadeAtual', FsIntVal(Cobaia.SanidadeAtual));
    FieldsObj.Add('sanidadeMax', FsIntVal(Cobaia.SanidadeMax));
    FieldsObj.Add('usaSanidade', FsBoolVal(Cobaia.UsaSanidade));
    FieldsObj.Add('rublos', FsIntVal(Cobaia.Rublos));
    FieldsObj.Add('condicoes', FsStrArrayVal(Conds));
    FieldsObj.Add('resumoFichaJson', FsStrVal(Copy(ResumoObj.AsJSON, 1, 120000)));
    FieldsObj.Add('retratoAsset', FsStrVal(Copy(Cobaia.RetratoArquivo, 1, 256)));
    FieldsObj.Add('retratoEstado', FsStrVal(Copy(Cobaia.RetratoEstado, 1, 60)));
    FieldsObj.Add('retratoBase64', FsStrVal(Copy(RetratoBase64, 1, 180000)));
    FieldsObj.Add('retratoRevisao', FsIntVal(Max(0, Cobaia.RetratoRevisao)));
    FieldsObj.Add('retratoAtualizadoPor', FsStrVal(RetratoAtualizadoPor));
    FieldsObj.Add('createdAt', FsTimeVal(CreatedAtIso));
    FieldsObj.Add('updatedAt', FsTimeVal(UpdatedAtIso));

    DocObj.Add('fields', FieldsObj);
    Result := DocObj.AsJSON;
  finally
    ResumoObj.Free;
    Conds.Free;
    DocObj.Free;
  end;
end;

function DecodificarFichaResumoFirestore(DocObj: TJSONObject; out Resumo: TCloudFichaResumo): Boolean;
var
  Fields, ResObj, ItemObj: TJSONObject;
  Arr: TJSONArray;
  JData: TJSONData;
  Conds: TStringList;
  i, AtVal, MaxVal: Integer;
  ResumoStr, ZonaStr, NomeStr, EstStr, EstTag, EntryStr: string;
  EquipadoFlag: Boolean;
begin
  Result := False;
  FillChar(Resumo, SizeOf(Resumo), 0);
  if (DocObj = nil) or not DocObj.Find('fields', Fields) then Exit;

  Resumo.DocId := ExtrairDocIdDoPath(DocObj.Get('name', ''));
  Resumo.MesaId := LerFsStr(Fields, 'mesaId');
  Resumo.OwnerId := LerFsStr(Fields, 'ownerId');
  Resumo.PersonagemId := LerFsStr(Fields, 'personagemId');
  Resumo.Nome := LerFsStr(Fields, 'nome');
  Resumo.Jogador := LerFsStr(Fields, 'jogador');
  Resumo.VidaAtual := Integer(LerFsInt(Fields, 'vidaAtual', 0));
  Resumo.VidaMax := Integer(LerFsInt(Fields, 'vidaMax', 1));
  Resumo.SanidadeAtual := Integer(LerFsInt(Fields, 'sanidadeAtual', 0));
  Resumo.SanidadeMax := Integer(LerFsInt(Fields, 'sanidadeMax', 0));
  Resumo.UsaSanidade := LerFsBool(Fields, 'usaSanidade', True);
  Resumo.Rublos := Integer(LerFsInt(Fields, 'rublos', 0));
  Resumo.Condicoes := '';
  Conds := TStringList.Create;
  try
    LerFsStrArray(Fields, 'condicoes', Conds);
    for i := 0 to Conds.Count - 1 do
    begin
      if Trim(Conds[i]) <> '' then
      begin
        if Resumo.Condicoes <> '' then
          Resumo.Condicoes := Resumo.Condicoes + ', ';
        Resumo.Condicoes := Resumo.Condicoes + Trim(Conds[i]);
      end;
    end;
  finally
    Conds.Free;
  end;
  Resumo.RetratoAsset := LerFsStr(Fields, 'retratoAsset');
  Resumo.RetratoEstado := LerFsStr(Fields, 'retratoEstado');
  Resumo.RetratoBase64 := LerFsStr(Fields, 'retratoBase64');
  Resumo.RetratoRevisao := Integer(LerFsInt(Fields, 'retratoRevisao', 0));
  Resumo.RetratoAtualizadoPor := LerFsStr(Fields, 'retratoAtualizadoPor');
  Resumo.ResumoArmaduras := '';
  Resumo.ResumoArmasDurab := '';
  Resumo.MovimentoBase := 9;
  Resumo.MovimentoEfetivo := 9.0;
  Resumo.Destreza := 0;
  ResumoStr := Trim(LerFsStr(Fields, 'resumoFichaJson'));
  if ResumoStr <> '' then
  begin
    try
      JData := GetJSON(ResumoStr);
      try
        if JData is TJSONObject then
        begin
          ResObj := TJSONObject(JData);
          Resumo.MovimentoBase := ResObj.Get('movimento', 9);
          Resumo.MovimentoEfetivo := ResObj.Get('movimentoEfetivo', Double(Resumo.MovimentoBase));
          Resumo.Destreza := ResObj.Get('destreza', 0);
          if ResObj.Find('armadurasCorpo', Arr) then
          begin
            for i := 0 to Arr.Count - 1 do
            begin
              if not (Arr.Items[i] is TJSONObject) then Continue;
              ItemObj := Arr.Objects[i];
              ZonaStr := Trim(ItemObj.Get('zona', ''));
              NomeStr := Trim(ItemObj.Get('nome', ''));
              EstStr := LowerCase(Trim(ItemObj.Get('estado', 'intacta')));
              if NomeStr = '' then Continue;
              if EstStr = 'danificada' then
                EstTag := 'DAN 50%'
              else if EstStr = 'destruida' then
                EstTag := 'DESTR'
              else
                EstTag := 'OK';
              if ZonaStr <> '' then
                EntryStr := ZonaStr + ': ' + NomeStr + ' (' + EstTag + ')'
              else
                EntryStr := NomeStr + ' (' + EstTag + ')';
              if Resumo.ResumoArmaduras <> '' then
                Resumo.ResumoArmaduras := Resumo.ResumoArmaduras + ' • ';
              Resumo.ResumoArmaduras := Resumo.ResumoArmaduras + EntryStr;
            end;
          end;
          if ResObj.Find('armasDurabilidade', Arr) then
          begin
            for i := 0 to Arr.Count - 1 do
            begin
              if not (Arr.Items[i] is TJSONObject) then Continue;
              ItemObj := Arr.Objects[i];
              NomeStr := Trim(ItemObj.Get('nome', ''));
              AtVal := ItemObj.Get('atual', 0);
              MaxVal := ItemObj.Get('max', 0);
              EquipadoFlag := ItemObj.Get('equipado', False);
              if (NomeStr = '') or (MaxVal <= 0) then Continue;
              if AtVal <= 0 then
                EntryStr := Format('%s [0/%d • QUEBRADA]', [NomeStr, MaxVal])
              else if EquipadoFlag then
                EntryStr := Format('%s [%d/%d • EQP]', [NomeStr, AtVal, MaxVal])
              else
                EntryStr := Format('%s [%d/%d]', [NomeStr, AtVal, MaxVal]);
              if Resumo.ResumoArmasDurab <> '' then
                Resumo.ResumoArmasDurab := Resumo.ResumoArmasDurab + ' • ';
              Resumo.ResumoArmasDurab := Resumo.ResumoArmasDurab + EntryStr;
            end;
          end;
        end;
      finally
        JData.Free;
      end;
    except
      // Mantém resumo vazio em caso de JSON legado/malformado
    end;
  end;
  Resumo.UpdatedAt := LerFsStr(Fields, 'updatedAt');
  Result := (Resumo.OwnerId <> '') or (Resumo.Nome <> '');
end;

function DecodificarCodigoItemFirestore(DocObj: TJSONObject; out Item: TCloudCodigoItem): Boolean;
var
  Fields: TJSONObject;
begin
  Result := False;
  FillChar(Item, SizeOf(Item), 0);
  if (DocObj = nil) or not DocObj.Find('fields', Fields) then Exit;

  Item.Codigo := LerFsStr(Fields, 'codigo');
  Item.MesaId := LerFsStr(Fields, 'mesaId');
  Item.NomeItem := LerFsStr(Fields, 'nomeItem');
  Item.Largura := EnsureRange(Integer(LerFsInt(Fields, 'largura', 1)), 1, 12);
  Item.Altura := EnsureRange(Integer(LerFsInt(Fields, 'altura', 1)), 1, 12);
  Item.Cor := Integer(LerFsInt(Fields, 'cor', Integer(RGBToColor(110, 48, 52))));
  Item.ImagemArquivo := LerFsStr(Fields, 'imagemArquivo');
  Item.Descricao := LerFsStr(Fields, 'descricao');
  Item.Quantidade := EnsureRange(Integer(LerFsInt(Fields, 'quantidade', 1)), 1, 999);
  Item.MunicaoAtual := Integer(LerFsInt(Fields, 'municaoAtual', 0));
  Item.MunicaoMax := Integer(LerFsInt(Fields, 'municaoMax', 0));
  Item.DurabilidadeMax := EnsureRange(Integer(LerFsInt(Fields, 'durabilidadeMax', 0)), 0, 99);
  Item.DurabilidadeVisivel := LerFsBool(Fields, 'durabilidadeVisivel', False);
  Item.Resgatado := LerFsBool(Fields, 'resgatado', False);
  Item.ResgatadoPorUid := LerFsStr(Fields, 'resgatadoPorUid');
  Item.ResgatadoPorNome := LerFsStr(Fields, 'resgatadoPorNome');
  Item.UpdateTime := DocObj.Get('updateTime', '');
  Result := Item.Codigo <> '';
end;

function MontarHTMLPopupLoginGoogle(const Cfg: TFirebaseConfigOVS;
  const StateNonce: string; Port: Word): string;
begin
  Result :=
    '<!DOCTYPE html><html lang="pt-BR"><head><meta charset="utf-8">' +
    '<title>EFÚGIO // Login Cloud</title>' +
    '<style>' +
    'body{margin:0;background:#0a0b0d;color:#ebe8e2;font-family:"Segoe UI",sans-serif;display:flex;align-items:center;justify-content:center;min-height:100vh}' +
    '.box{width:420px;background:#111216;border:1px solid #da1c2a;padding:28px;box-shadow:0 16px 40px rgba(0,0,0,.7)}' +
    'h1{margin:0 0 8px;font-size:18px;letter-spacing:1.4px;color:#f2525c}' +
    'p{margin:0 0 18px;font-size:13px;color:#98969c;line-height:1.5}' +
    'button{width:100%;padding:12px 16px;background:#4c0c12;border:1px solid #f22e3a;color:#ebe8e2;font-weight:700;font-size:14px;cursor:pointer}' +
    'button:hover{background:#7e141f}' +
    '#st{margin-top:14px;font-size:12px;color:#d69238;min-height:18px}' +
    '</style>' +
    '<script src="https://www.gstatic.com/firebasejs/10.14.1/firebase-app-compat.js"></script>' +
    '<script src="https://www.gstatic.com/firebasejs/10.14.1/firebase-auth-compat.js"></script>' +
    '</head><body><div class="box">' +
    '<h1>EFÚGIO // LOGIN CLOUD</h1>' +
    '<p>Autentique sua conta Google para conectar ao banco da mesa e sincronizar fichas, rolagens, portraits e códigos.</p>' +
    '<button id="btn" onclick="entrar()">ENTRAR COM GOOGLE</button>' +
    '<div id="st">Pronto para autenticar.</div></div>' +
    '<script>' +
    'const cfg={apiKey:"' + Cfg.ApiKey + '",authDomain:"' + Cfg.AuthDomain + '",projectId:"' + Cfg.ProjectId + '",appId:"' + Cfg.AppId + '"};' +
    'firebase.initializeApp(cfg);' +
    'async function entrar(){' +
    ' const st=document.getElementById("st");' +
    ' try{st.textContent="Abrindo login Google...";' +
    '  const prov=new firebase.auth.GoogleAuthProvider();' +
    '  const res=await firebase.auth().signInWithPopup(prov);' +
    '  const tok=await res.user.getIdToken();' +
    '  const payload={idToken:tok,refreshToken:res.user.refreshToken||"",uid:res.user.uid||"",email:res.user.email||"",displayName:res.user.displayName||"",expiresIn:3600,state:"' + StateNonce + '"};' +
    '  const r=await fetch("http://localhost:' + IntToStr(Port) + '/callback",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify(payload)});' +
    '  if(r.ok){st.style.color="#44b878";st.textContent="Autenticado! Pode fechar esta aba e voltar ao Efúgio.";document.getElementById("btn").disabled=true;}' +
    '  else{st.style.color="#f2525c";st.textContent="Erro ao enviar token para o aplicativo.";}' +
    ' }catch(e){st.style.color="#f2525c";st.textContent="Falha no login: "+(e.message||e);}' +
    '}' +
    '</script></body></html>';
end;

{ TCloudLoopbackThread }

constructor TCloudLoopbackThread.Create(const AConfig: TFirebaseConfigOVS;
  const AStateNonce: string; APort: Word);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FConfig := AConfig;
  FStateNonce := AStateNonce;
  FPort := APort;
  FLock := TCriticalSection.Create;
  FPronto := False;
  FRecebido := False;
  FErro := '';
  FExpiresInSeg := 3600;
end;

destructor TCloudLoopbackThread.Destroy;
begin
  Parar;
  FLock.Free;
  inherited Destroy;
end;

procedure TCloudLoopbackThread.Parar;
begin
  if Assigned(FServer) then
  begin
    try
      FServer.Active := False;
    except
    end;
  end;
end;

procedure TCloudLoopbackThread.HandleRequest(Sender: TObject;
  var ARequest: TFPHTTPConnectionRequest; var AResponse: TFPHTTPConnectionResponse);
var
  JData: TJSONData;
  JObj: TJSONObject;
  St: string;
begin
  AResponse.CustomHeaders.Values['Access-Control-Allow-Origin'] := '*';
  AResponse.CustomHeaders.Values['Access-Control-Allow-Headers'] := 'Content-Type';
  AResponse.CustomHeaders.Values['Access-Control-Allow-Methods'] := 'GET, POST, OPTIONS';

  if SameText(ARequest.Method, 'OPTIONS') then
  begin
    AResponse.Code := 204;
    AResponse.Content := '';
    Exit;
  end;

  if (ARequest.URI = '/login') or (Pos('/login?', ARequest.URI) = 1) or (ARequest.URI = '/') then
  begin
    AResponse.Code := 200;
    AResponse.ContentType := 'text/html; charset=utf-8';
    AResponse.Content := MontarHTMLPopupLoginGoogle(FConfig, FStateNonce, FPort);
    Exit;
  end;

  if (ARequest.URI = '/callback') and SameText(ARequest.Method, 'POST') then
  begin
    JData := nil;
    try
      try
        JData := GetJSON(ARequest.Content);
        if (JData <> nil) and (JData is TJSONObject) then
        begin
          JObj := TJSONObject(JData);
          St := JObj.Get('state', '');
          if (St <> FStateNonce) or (JObj.Get('idToken', '') = '') then
          begin
            AResponse.Code := 400;
            AResponse.ContentType := 'application/json';
            AResponse.Content := '{"ok":false,"error":"state_invalido"}';
            Exit;
          end;

          FLock.Enter;
          try
            FIdToken := JObj.Get('idToken', '');
            FRefreshToken := JObj.Get('refreshToken', '');
            FUid := JObj.Get('uid', '');
            FEmail := JObj.Get('email', '');
            FDisplayName := JObj.Get('displayName', '');
            FExpiresInSeg := JObj.Get('expiresIn', 3600);
            FRecebido := True;
            FPronto := True;
          finally
            FLock.Leave;
          end;

          AResponse.Code := 200;
          AResponse.ContentType := 'application/json';
          AResponse.Content := '{"ok":true}';
          if Assigned(FServer) then
            FServer.Active := False;
          Exit;
        end;
      except
        on E: Exception do
        begin
          FLock.Enter;
          try
            FErro := E.Message;
            FPronto := True;
          finally
            FLock.Leave;
          end;
        end;
      end;
    finally
      if Assigned(JData) then
        JData.Free;
    end;
    AResponse.Code := 400;
    AResponse.Content := '{"ok":false}';
    Exit;
  end;

  AResponse.Code := 404;
  AResponse.Content := 'Not found';
end;

procedure TCloudLoopbackThread.Execute;
begin
  FServer := TFPHTTPServer.Create(nil);
  try
    FServer.Port := FPort;
    FServer.Threaded := False;
    FServer.OnRequest := @HandleRequest;
    try
      FServer.Active := True;
    except
      on E: Exception do
      begin
        FLock.Enter;
        try
          FErro := 'Erro ao abrir servidor loopback: ' + E.Message;
          FPronto := True;
        finally
          FLock.Leave;
        end;
      end;
    end;
  finally
    FreeAndNil(FServer);
  end;
end;

function TCloudLoopbackThread.ConsultarResultado(out Pronta, Sucesso: Boolean;
  out IdToken, RefreshToken, Uid, Email, DisplayName, MsgErro: string;
  out ExpiresIn: Integer): Boolean;
begin
  FLock.Enter;
  try
    Pronta := FPronto;
    Sucesso := FPronto and FRecebido and (FErro = '');
    IdToken := FIdToken;
    RefreshToken := FRefreshToken;
    Uid := FUid;
    Email := FEmail;
    DisplayName := FDisplayName;
    MsgErro := FErro;
    ExpiresIn := FExpiresInSeg;
    Result := FPronto;
  finally
    FLock.Leave;
  end;
end;

{ TCloudClienteOVS }

constructor TCloudClienteOVS.Create;
begin
  inherited Create;
  FillChar(FConfig, SizeOf(FConfig), 0);
  FillChar(FSessao, SizeOf(FSessao), 0);
  FMesaAtualId := '';
  FMesaNome := '';
  FEhMestre := False;
  FConectadoNaMesa := False;
  FLoopback := nil;
  FOnAbrirNavegador := nil;
end;

destructor TCloudClienteOVS.Destroy;
begin
  CancelarLoginGoogle;
  inherited Destroy;
end;

function TCloudClienteOVS.BaseFirestoreUrl: string;
begin
  Result := 'https://firestore.googleapis.com/v1/projects/' + FConfig.ProjectId +
    '/databases/' + FConfig.DatabaseId + '/documents';
end;

function TCloudClienteOVS.PastaSessaoArquivo: string;
var
  Dir: string;
begin
  Dir := GetAppConfigDir(False);
  ForceDirectories(Dir);
  Result := IncludeTrailingPathDelimiter(Dir) + 'efugio_cloud_session.json';
end;

function TCloudClienteOVS.CarregarConfiguracao(const ArquivoCustom: string = ''): Boolean;
var
  Cands: array[0..3] of string;
  i: Integer;
  SL: TStringList;
  JData: TJSONData;
  JObj: TJSONObject;
begin
  Result := False;
  FConfig.Carregada := False;

  Cands[0] := ArquivoCustom;
  Cands[1] := ExtractFilePath(ParamStr(0)) + 'firebase-applet-config.json';
  Cands[2] := GetCurrentDir + PathDelim + 'firebase-applet-config.json';
  Cands[3] := ExtractFileDir(ExcludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)))) +
    PathDelim + 'firebase-applet-config.json';

  for i := 0 to High(Cands) do
  begin
    if (Trim(Cands[i]) <> '') and FileExists(Cands[i]) then
    begin
      SL := TStringList.Create;
      JData := nil;
      try
        SL.LoadFromFile(Cands[i]);
        JData := GetJSON(SL.Text);
        if (JData <> nil) and (JData is TJSONObject) then
        begin
          JObj := TJSONObject(JData);
          FConfig.ApiKey := JObj.Get('apiKey', '');
          FConfig.AppId := JObj.Get('appId', '');
          FConfig.AuthDomain := JObj.Get('authDomain', '');
          FConfig.ProjectId := JObj.Get('projectId', '');
          FConfig.StorageBucket := JObj.Get('storageBucket', '');
          FConfig.DatabaseId := JObj.Get('firestoreDatabaseId', 'efugio-ovs-db');
          FConfig.Carregada := (FConfig.ApiKey <> '') and (FConfig.ProjectId <> '') and (FConfig.DatabaseId <> '');
          Result := FConfig.Carregada;
          Exit;
        end;
      finally
        if Assigned(JData) then JData.Free;
        SL.Free;
      end;
    end;
  end;
end;

procedure TCloudClienteOVS.SalvarSessaoLocal;
var
  JObj: TJSONObject;
  SL: TStringList;
begin
  if not FSessao.Logado then Exit;
  JObj := TJSONObject.Create;
  SL := TStringList.Create;
  try
    JObj.Add('uid', FSessao.Uid);
    JObj.Add('email', FSessao.Email);
    JObj.Add('displayName', FSessao.DisplayName);
    JObj.Add('idToken', FSessao.IdToken);
    JObj.Add('refreshToken', FSessao.RefreshToken);
    JObj.Add('expiraEmUtc', FloatToStr(FSessao.ExpiraEmUtc));
    SL.Text := JObj.AsJSON;
    SL.SaveToFile(PastaSessaoArquivo);
  finally
    SL.Free;
    JObj.Free;
  end;
end;

function TCloudClienteOVS.CarregarSessaoLocal: Boolean;
var
  Arq: string;
  SL: TStringList;
  JData: TJSONData;
  JObj: TJSONObject;
begin
  Result := False;
  Arq := PastaSessaoArquivo;
  if not FileExists(Arq) then Exit;
  SL := TStringList.Create;
  JData := nil;
  try
    SL.LoadFromFile(Arq);
    JData := GetJSON(SL.Text);
    if (JData <> nil) and (JData is TJSONObject) then
    begin
      JObj := TJSONObject(JData);
      FSessao.Uid := JObj.Get('uid', '');
      FSessao.Email := JObj.Get('email', '');
      FSessao.DisplayName := JObj.Get('displayName', '');
      FSessao.IdToken := JObj.Get('idToken', '');
      FSessao.RefreshToken := JObj.Get('refreshToken', '');
      FSessao.ExpiraEmUtc := StrToFloatDef(JObj.Get('expiraEmUtc', '0'), 0);
      FSessao.Logado := (FSessao.Uid <> '') and (FSessao.RefreshToken <> '');
      Result := FSessao.Logado;
    end;
  except
    FSessao.Logado := False;
  end;
  if Assigned(JData) then JData.Free;
  SL.Free;
end;

procedure TCloudClienteOVS.Desconectar;
var
  Arq: string;
begin
  CancelarLoginGoogle;
  FillChar(FSessao, SizeOf(FSessao), 0);
  FMesaAtualId := '';
  FMesaNome := '';
  FEhMestre := False;
  FConectadoNaMesa := False;
  Arq := PastaSessaoArquivo;
  if FileExists(Arq) then
    DeleteFile(Arq);
end;

function TCloudClienteOVS.HttpReq(const Method, Url, BodyJson: string; Usartoken: Boolean;
  out RespCode: Integer; out RespBody, MsgErro: string): Boolean;
var
  Client: TFPHTTPClient;
  InStream, OutStream: TStringStream;
begin
  Result := False;
  RespCode := 0;
  RespBody := '';
  MsgErro := '';

  Client := TFPHTTPClient.Create(nil);
  OutStream := TStringStream.Create('');
  InStream := nil;
  try
    Client.AllowRedirect := True;
    Client.IOTimeout := 15000;
    if Usartoken and (FSessao.IdToken <> '') then
      Client.AddHeader('Authorization', 'Bearer ' + FSessao.IdToken);
    if BodyJson <> '' then
    begin
      InStream := TStringStream.Create(BodyJson, TEncoding.UTF8);
      Client.AddHeader('Content-Type', 'application/json; charset=utf-8');
      Client.RequestBody := InStream;
    end;
    try
      Client.HTTPMethod(Method, Url, OutStream, [200, 201, 204, 400, 401, 403, 404, 409, 412, 500]);
      RespCode := Client.ResponseStatusCode;
      RespBody := OutStream.DataString;
      Result := (RespCode >= 200) and (RespCode < 300);
      if not Result then
        MsgErro := Format('HTTP %d: %s', [RespCode, Copy(RespBody, 1, 260)]);
    except
      on E: Exception do
      begin
        RespCode := Client.ResponseStatusCode;
        RespBody := OutStream.DataString;
        MsgErro := E.Message;
      end;
    end;
  finally
    if Assigned(InStream) then InStream.Free;
    OutStream.Free;
    Client.Free;
  end;
end;

function TCloudClienteOVS.RenovarTokenSeNecessario(out MsgErro: string): Boolean;
var
  Url, RespBody: string;
  RespCode, ExpSeg: Integer;
  JData: TJSONData;
  JObj: TJSONObject;
begin
  Result := True;
  MsgErro := '';
  if not FSessao.Logado then
  begin
    MsgErro := 'Sessão não iniciada.';
    Exit(False);
  end;
  if LocalTimeToUniversal(Now) < (FSessao.ExpiraEmUtc - (1.0 / 24.0 / 12.0)) then
    Exit(True);
  if FSessao.RefreshToken = '' then
  begin
    MsgErro := 'Token expirado; faça login novamente.';
    Exit(False);
  end;

  Url := 'https://securetoken.googleapis.com/v1/token?key=' + UrlEncodeSimple(FConfig.ApiKey);
  if not HttpReq('POST', Url, '{"grant_type":"refresh_token","refresh_token":"' +
    StringToJSONString(FSessao.RefreshToken) + '"}', False, RespCode, RespBody, MsgErro) then
    Exit(False);

  JData := nil;
  try
    JData := GetJSON(RespBody);
    if (JData <> nil) and (JData is TJSONObject) then
    begin
      JObj := TJSONObject(JData);
      FSessao.IdToken := JObj.Get('id_token', FSessao.IdToken);
      FSessao.RefreshToken := JObj.Get('refresh_token', FSessao.RefreshToken);
      ExpSeg := StrToIntDef(JObj.Get('expires_in', '3600'), 3600);
      FSessao.ExpiraEmUtc := LocalTimeToUniversal(Now) + (ExpSeg / 86400.0);
      SalvarSessaoLocal;
      Result := FSessao.IdToken <> '';
    end;
  finally
    if Assigned(JData) then JData.Free;
  end;
end;

function TCloudClienteOVS.GarantirTokenValido(out MsgErro: string): Boolean;
begin
  if not FConfig.Carregada then
  begin
    MsgErro := 'firebase-applet-config.json não encontrado.';
    Exit(False);
  end;
  Result := RenovarTokenSeNecessario(MsgErro);
end;

function TCloudClienteOVS.IniciarLoginGoogle(out UrlLogin, MsgErro: string): Boolean;
var
  StateNonce: string;
  Port: Word;
begin
  Result := False;
  UrlLogin := '';
  MsgErro := '';
  if not FConfig.Carregada then
  begin
    MsgErro := 'firebase-applet-config.json não encontrado na pasta do executável.';
    Exit;
  end;
  CancelarLoginGoogle;

  StateNonce := GerarIdAleatorioHex(16);
  Port := 48721 + Word(Random(18));
  FLoopback := TCloudLoopbackThread.Create(FConfig, StateNonce, Port);
  FLoopback.Start;
  UrlLogin := Format('http://localhost:%d/login', [Port]);
  if Assigned(FOnAbrirNavegador) then
    FOnAbrirNavegador(UrlLogin);
  Result := True;
end;

function TCloudClienteOVS.FinalizarLoginGoogleSePronto(out Finalizou, Sucesso: Boolean;
  out MsgErro: string): Boolean;
var
  Pronta, Ok: Boolean;
  Tok, Ref, Uid, Email, Disp, Err: string;
  ExpSeg: Integer;
begin
  Result := False;
  Finalizou := False;
  Sucesso := False;
  MsgErro := '';
  if FLoopback = nil then Exit;

  FLoopback.ConsultarResultado(Pronta, Ok, Tok, Ref, Uid, Email, Disp, Err, ExpSeg);
  if not Pronta then Exit;

  Finalizou := True;
  Result := True;
  CancelarLoginGoogle;

  if not Ok then
  begin
    MsgErro := Err;
    Exit;
  end;

  FSessao.Logado := True;
  FSessao.IdToken := Tok;
  FSessao.RefreshToken := Ref;
  FSessao.Uid := Uid;
  FSessao.Email := Email;
  FSessao.DisplayName := Disp;
  FSessao.ExpiraEmUtc := LocalTimeToUniversal(Now) + (ExpSeg / 86400.0);
  SalvarSessaoLocal;
  GarantirPerfilUsuario(Err);
  Sucesso := True;
end;

procedure TCloudClienteOVS.CancelarLoginGoogle;
begin
  if Assigned(FLoopback) then
  begin
    FLoopback.Parar;
    FLoopback.WaitFor;
    FreeAndNil(FLoopback);
  end;
end;

function TCloudClienteOVS.ObterDocumento(const RelPath: string; out DocObj: TJSONObject;
  out RespCode: Integer; out MsgErro: string): Boolean;
var
  RespBody: string;
  JData: TJSONData;
begin
  Result := False;
  DocObj := nil;
  if not HttpReq('GET', BaseFirestoreUrl + '/' + RelPath, '', True, RespCode, RespBody, MsgErro) then
    Exit;
  JData := GetJSON(RespBody);
  if (JData <> nil) and (JData is TJSONObject) then
  begin
    DocObj := TJSONObject(JData);
    Result := True;
  end
  else if Assigned(JData) then
    JData.Free;
end;

function TCloudClienteOVS.CriarDocumento(const CollectionPath, DocId, FieldsJson: string;
  out RespCode: Integer; out MsgErro: string): Boolean;
var
  Url, RespBody: string;
begin
  Url := BaseFirestoreUrl + '/' + CollectionPath + '?documentId=' + UrlEncodeSimple(DocId);
  Result := HttpReq('POST', Url, FieldsJson, True, RespCode, RespBody, MsgErro);
end;

function TCloudClienteOVS.PatchDocumento(const RelPath, FieldsJson: string;
  const UpdateFields: array of string; out RespCode: Integer; out MsgErro: string): Boolean;
var
  Url, RespBody, Sep: string;
  i: Integer;
begin
  Url := BaseFirestoreUrl + '/' + RelPath;
  Sep := '?';
  for i := 0 to High(UpdateFields) do
  begin
    Url := Url + Sep + 'updateMask.fieldPaths=' + UrlEncodeSimple(UpdateFields[i]);
    Sep := '&';
  end;
  Result := HttpReq('PATCH', Url, FieldsJson, True, RespCode, RespBody, MsgErro);
end;

function TCloudClienteOVS.GarantirPerfilUsuario(out MsgErro: string): Boolean;
var
  DocObj, RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  NowIso, RoleVal: string;
begin
  Result := False;
  if not GarantirTokenValido(MsgErro) then Exit;

  NowIso := AgoraUtcIso;
  if SameText(FSessao.Email, ADMIN_EMAIL_BOOTSTRAP) then
    RoleVal := 'gm'
  else
    RoleVal := 'player';

  if ObterDocumento('users/' + FSessao.Uid, DocObj, RespCode, MsgErro) then
  begin
    DocObj.Free;
    RootObj := TJSONObject.Create;
    FieldsObj := TJSONObject.Create;
    try
      FieldsObj.Add('displayName', FsStrVal(Copy(FSessao.DisplayName, 1, 100)));
      FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
      RootObj.Add('fields', FieldsObj);
      Result := PatchDocumento('users/' + FSessao.Uid, RootObj.AsJSON, ['displayName', 'updatedAt'], RespCode, MsgErro);
    finally
      RootObj.Free;
    end;
    Exit;
  end;

  if RespCode <> 404 then Exit(False);

  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('uid', FsStrVal(FSessao.Uid));
    FieldsObj.Add('displayName', FsStrVal(Copy(FSessao.DisplayName, 1, 100)));
    FieldsObj.Add('role', FsStrVal(RoleVal));
    FieldsObj.Add('createdAt', FsTimeVal(NowIso));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);
    Result := CriarDocumento('users', FSessao.Uid, RootObj.AsJSON, RespCode, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.CriarOuConectarMesa(const MesaId, NomeMesa: string;
  out EhMestreOut: Boolean; out MsgErro: string): Boolean;
var
  CleanId, NomeEfetivo, NowIso, OwnerId, EmailLower, InvErr: string;
  DocObj, InviteObj, Fields, RootObj, NewFields: TJSONObject;
  Members: TStringList;
  RespCode, InvCode: Integer;
begin
  Result := False;
  EhMestreOut := False;
  if not GarantirTokenValido(MsgErro) then Exit;

  CleanId := Trim(MesaId);
  if CleanId = '' then
  begin
    MsgErro := 'Informe um ID de mesa (letras, números, - ou _).';
    Exit;
  end;
  NomeEfetivo := Trim(NomeMesa);
  if NomeEfetivo = '' then
    NomeEfetivo := 'Mesa ' + CleanId;

  NowIso := AgoraUtcIso;

  if ObterDocumento('mesas/' + UrlEncodeSimple(CleanId), DocObj, RespCode, MsgErro) then
  begin
    Members := TStringList.Create;
    try
      if not DocObj.Find('fields', Fields) then
      begin
        MsgErro := 'Documento de mesa inválido.';
        Exit;
      end;
      OwnerId := LerFsStr(Fields, 'ownerId');
      LerFsStrArray(Fields, 'memberIds', Members);

      EhMestreOut := SameText(OwnerId, FSessao.Uid) or SameText(FSessao.Email, ADMIN_EMAIL_BOOTSTRAP);

      if (Members.IndexOf(FSessao.Uid) < 0) and (not SameText(OwnerId, FSessao.Uid)) then
      begin
        if not SameText(FSessao.Email, ADMIN_EMAIL_BOOTSTRAP) then
        begin
          EmailLower := LowerCase(Trim(FSessao.Email));
          InviteObj := nil;
          if not ObterDocumento('mesas/' + UrlEncodeSimple(CleanId) + '/convites/' + UrlEncodeSimple(EmailLower),
            InviteObj, InvCode, InvErr) then
          begin
            MsgErro := 'Você não está convidado nesta mesa. Peça ao Mestre para convidar: ' + FSessao.Email;
            Exit;
          end;
          if Assigned(InviteObj) then
            InviteObj.Free;
        end;
        Members.Add(FSessao.Uid);
        RootObj := TJSONObject.Create;
        NewFields := TJSONObject.Create;
        try
          NewFields.Add('memberIds', FsStrArrayVal(Members));
          NewFields.Add('updatedAt', FsTimeVal(NowIso));
          RootObj.Add('fields', NewFields);
          if not PatchDocumento('mesas/' + UrlEncodeSimple(CleanId), RootObj.AsJSON, ['memberIds', 'updatedAt'], RespCode, MsgErro) then
            Exit;
        finally
          RootObj.Free;
        end;
      end;

      FMesaAtualId := CleanId;
      FMesaNome := LerFsStr(Fields, 'nome', NomeEfetivo);
      FEhMestre := EhMestreOut;
      FConectadoNaMesa := True;
      Result := True;
    finally
      Members.Free;
      DocObj.Free;
    end;
    Exit;
  end;

  if RespCode = 403 then
  begin
    MsgErro := 'Acesso negado à mesa "' + CleanId + '". Peça ao Mestre para convidar: ' + FSessao.Email;
    Exit(False);
  end;
  if RespCode <> 404 then Exit(False);

  // Mesa não existe ainda -> cria como dono/Mestre
  RootObj := TJSONObject.Create;
  NewFields := TJSONObject.Create;
  Members := TStringList.Create;
  try
    Members.Add(FSessao.Uid);
    NewFields.Add('mesaId', FsStrVal(CleanId));
    NewFields.Add('nome', FsStrVal(Copy(NomeEfetivo, 1, 100)));
    NewFields.Add('ownerId', FsStrVal(FSessao.Uid));
    NewFields.Add('memberIds', FsStrArrayVal(Members));
    NewFields.Add('permitirExcecaoBonus', FsBoolVal(False));
    NewFields.Add('ativa', FsBoolVal(True));
    NewFields.Add('createdAt', FsTimeVal(NowIso));
    NewFields.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', NewFields);

    if not CriarDocumento('mesas', CleanId, RootObj.AsJSON, RespCode, MsgErro) then
      Exit;

    FMesaAtualId := CleanId;
    FMesaNome := NomeEfetivo;
    FEhMestre := True;
    EhMestreOut := True;
    FConectadoNaMesa := True;
    Result := True;
  finally
    Members.Free;
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.ConvidarEmailMesa(const MesaId, Email: string; out MsgErro: string): Boolean;
var
  CleanEmail, DomainPart, NowIso: string;
  AtPos: Integer;
  RootObj, NewFields: TJSONObject;
  RespCode: Integer;
begin
  Result := False;
  if not GarantirTokenValido(MsgErro) then Exit;
  CleanEmail := LowerCase(Trim(Email));
  AtPos := Pos('@', CleanEmail);
  DomainPart := Copy(CleanEmail, AtPos + 1, Length(CleanEmail));
  if (Length(CleanEmail) < 3) or (Length(CleanEmail) > 254) or
     (Pos(' ', CleanEmail) > 0) or (AtPos <= 1) or
     (Pos('.', DomainPart) <= 1) or (DomainPart[Length(DomainPart)] = '.') then
  begin
    MsgErro := 'Informe um e-mail válido.';
    Exit;
  end;

  NowIso := AgoraUtcIso;
  RootObj := TJSONObject.Create;
  NewFields := TJSONObject.Create;
  try
    NewFields.Add('mesaId', FsStrVal(MesaId));
    NewFields.Add('emailLower', FsStrVal(CleanEmail));
    NewFields.Add('invitedBy', FsStrVal(FSessao.Uid));
    NewFields.Add('createdAt', FsTimeVal(NowIso));
    RootObj.Add('fields', NewFields);
    Result := CriarDocumento('mesas/' + UrlEncodeSimple(MesaId) + '/convites', CleanEmail,
      RootObj.AsJSON, RespCode, MsgErro);
    if (not Result) and (RespCode = 409) then
    begin
      MsgErro := '';
      Result := True;
    end;
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.BuscarAtualizacaoPortrait(const MesaId, TargetUid: string;
  Cobaia: TCobaia; const PastaCache: string; out Atualizou: Boolean; out MsgErro: string): Boolean;
var
  DocObj: TJSONObject;
  Resumo: TCloudFichaResumo;
  RespCode: Integer;
  BinBytes, CacheDir, DestPath: string;
  FS: TFileStream;
begin
  Result := False;
  Atualizou := False;
  if (Cobaia = nil) or not GarantirTokenValido(MsgErro) then Exit;

  if not ObterDocumento('mesas/' + MesaId + '/fichas/' + TargetUid, DocObj, RespCode, MsgErro) then
  begin
    if RespCode = 404 then
    begin
      MsgErro := '';
      Exit(True);
    end;
    Exit(False);
  end;

  try
    if not DecodificarFichaResumoFirestore(DocObj, Resumo) then Exit(True);
    if Resumo.RetratoRevisao > Cobaia.RetratoRevisao then
    begin
      if Trim(Resumo.RetratoBase64) <> '' then
      begin
        CacheDir := PastaCache;
        if Trim(CacheDir) = '' then
          CacheDir := IncludeTrailingPathDelimiter(GetAppConfigDir(False)) + 'cache_retratos';
        ForceDirectories(CacheDir);
        DestPath := IncludeTrailingPathDelimiter(CacheDir) +
          Format('retrato_%s_r%d.png', [TargetUid, Resumo.RetratoRevisao]);
        BinBytes := DecodeStringBase64(Resumo.RetratoBase64);
        FS := TFileStream.Create(DestPath, fmCreate);
        try
          if Length(BinBytes) > 0 then
            FS.WriteBuffer(BinBytes[1], Length(BinBytes));
        finally
          FS.Free;
        end;
        Cobaia.DefinirRetratoOverride(DestPath, Resumo.RetratoEstado, '');
      end
      else
        Cobaia.DefinirRetratoOverride(Resumo.RetratoAsset, Resumo.RetratoEstado, '');

      Cobaia.RetratoRevisao := Resumo.RetratoRevisao;
      Atualizou := True;
    end;
    Result := True;
  finally
    DocObj.Free;
  end;
end;

function TCloudClienteOVS.SincronizarFichaParaNuvem(const MesaId: string; Cobaia: TCobaia;
  out PortraitAtualizadoRemoto: Boolean; const PastaCacheRetrato: string;
  out MsgErro: string): Boolean;
var
  DocObj: TJSONObject;
  Resumo: TCloudFichaResumo;
  RespCode, RevOrig: Integer;
  NowIso, JsonBody: string;
  CamposMask: array[0..11] of string;
begin
  Result := False;
  PortraitAtualizadoRemoto := False;
  if (Cobaia = nil) or not GarantirTokenValido(MsgErro) then Exit;

  NowIso := AgoraUtcIso;

  if not ObterDocumento('mesas/' + MesaId + '/fichas/' + FSessao.Uid, DocObj, RespCode, MsgErro) then
  begin
    if RespCode <> 404 then Exit(False);
    // Create exige retratoRevisao == 0 nas rules
    RevOrig := Cobaia.RetratoRevisao;
    Cobaia.RetratoRevisao := 0;
    JsonBody := CodificarFichaParaFirestoreJSON(MesaId, FSessao.Uid, '', FSessao.Uid, NowIso, NowIso, Cobaia);
    Result := CriarDocumento('mesas/' + MesaId + '/fichas', FSessao.Uid, JsonBody, RespCode, MsgErro);
    if not Result then
      Cobaia.RetratoRevisao := RevOrig;
    Exit;
  end;

  try
    if DecodificarFichaResumoFirestore(DocObj, Resumo) then
    begin
      if Resumo.RetratoRevisao > Cobaia.RetratoRevisao then
      begin
        DocObj.Free;
        DocObj := nil;
        BuscarAtualizacaoPortrait(MesaId, FSessao.Uid, Cobaia, PastaCacheRetrato, PortraitAtualizadoRemoto, MsgErro);
      end;
    end;
  finally
    if Assigned(DocObj) then DocObj.Free;
  end;

  JsonBody := CodificarFichaParaFirestoreJSON(MesaId, FSessao.Uid, '', FSessao.Uid, NowIso, NowIso, Cobaia);
  CamposMask[0] := 'personagemId';
  CamposMask[1] := 'nome';
  CamposMask[2] := 'jogador';
  CamposMask[3] := 'vidaAtual';
  CamposMask[4] := 'vidaMax';
  CamposMask[5] := 'sanidadeAtual';
  CamposMask[6] := 'sanidadeMax';
  CamposMask[7] := 'usaSanidade';
  CamposMask[8] := 'rublos';
  CamposMask[9] := 'condicoes';
  CamposMask[10] := 'resumoFichaJson';
  CamposMask[11] := 'updatedAt';
  Result := PatchDocumento('mesas/' + MesaId + '/fichas/' + FSessao.Uid, JsonBody, CamposMask, RespCode, MsgErro);
end;

function TCloudClienteOVS.EnviarPortraitPeloMestre(const MesaId, TargetUid,
  CaminhoOuAsset, Estado: string; out MsgErro: string): Boolean;
var
  DocObj, RootObj, FieldsObj: TJSONObject;
  Resumo: TCloudFichaResumo;
  RespCode, NovaRev: Integer;
  AssetTxt, B64Txt, BinStr, NowIso: string;
  FS: TFileStream;
begin
  Result := False;
  if not GarantirTokenValido(MsgErro) then Exit;

  if not ObterDocumento('mesas/' + MesaId + '/fichas/' + TargetUid, DocObj, RespCode, MsgErro) then
    Exit(False);
  try
    if not DecodificarFichaResumoFirestore(DocObj, Resumo) then
    begin
      MsgErro := 'Ficha remota inválida.';
      Exit;
    end;
    NovaRev := Resumo.RetratoRevisao + 1;
  finally
    DocObj.Free;
  end;

  AssetTxt := '';
  B64Txt := '';
  if Pos('assets/', CaminhoOuAsset) = 1 then
    AssetTxt := Copy(CaminhoOuAsset, 1, 256)
  else if FileExists(CaminhoOuAsset) then
  begin
    FS := TFileStream.Create(CaminhoOuAsset, fmOpenRead or fmShareDenyNone);
    try
      if FS.Size > MAX_RETRATO_BYTES_RAW then
      begin
        MsgErro := Format('Imagem muito grande (%d KB). Limite para push ao vivo: 110 KB.', [FS.Size div 1024]);
        Exit;
      end;
      SetLength(BinStr, FS.Size);
      if FS.Size > 0 then
        FS.ReadBuffer(BinStr[1], FS.Size);
      B64Txt := EncodeStringBase64(BinStr);
    finally
      FS.Free;
    end;
  end
  else
    AssetTxt := Copy(Trim(CaminhoOuAsset), 1, 256);

  NowIso := AgoraUtcIso;
  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('retratoAsset', FsStrVal(AssetTxt));
    FieldsObj.Add('retratoEstado', FsStrVal(Copy(Trim(Estado), 1, 60)));
    FieldsObj.Add('retratoBase64', FsStrVal(Copy(B64Txt, 1, 180000)));
    FieldsObj.Add('retratoRevisao', FsIntVal(NovaRev));
    FieldsObj.Add('retratoAtualizadoPor', FsStrVal(FSessao.Uid));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);

    Result := PatchDocumento('mesas/' + MesaId + '/fichas/' + TargetUid, RootObj.AsJSON,
      ['retratoAsset', 'retratoEstado', 'retratoBase64', 'retratoRevisao', 'retratoAtualizadoPor', 'updatedAt'],
      RespCode, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.PublicarRolagem(const MesaId: string; Cobaia: TCobaia;
  const Reg: TRolagemRegistro; out MsgErro: string;
  const SolicitacaoId: string; const ContextoMestre: string;
  Origem: TOrigemSolicitacaoTeste): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  DocId, ResTxt, NowIso: string;
begin
  Result := False;
  if (Cobaia = nil) or not GarantirTokenValido(MsgErro) then Exit;

  NowIso := AgoraUtcIso;
  DocId := 'r_' + FormatDateTime('yyyymmddhhnnss', Now) + '_' + GerarIdAleatorioHex(4);
  case Reg.Resultado of
    rtExtremo: ResTxt := 'Extremo';
    rtBom: ResTxt := 'Bom';
    rtNormal: ResTxt := 'Normal';
  else
    ResTxt := 'Fracasso';
  end;

  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('mesaId', FsStrVal(MesaId));
    FieldsObj.Add('ownerId', FsStrVal(FSessao.Uid));
    FieldsObj.Add('personagemNome', FsStrVal(Copy(Cobaia.Nome, 1, 100)));
    FieldsObj.Add('jogadorNome', FsStrVal(Copy(Cobaia.Jogador, 1, 80)));
    FieldsObj.Add('pericia', FsStrVal(Copy(Reg.NomePericia, 1, 80)));
    FieldsObj.Add('valorPericia', FsIntVal(EnsureRange(Reg.ValorAlvo, 0, 999)));
    FieldsObj.Add('modificador', FsIntVal(EnsureRange(Reg.ModificadorDados, -2, 2)));
    FieldsObj.Add('rolagemFinal', FsIntVal(EnsureRange(Reg.DadoEscolhido, 1, 100)));
    FieldsObj.Add('resultado', FsStrVal(ResTxt));
    FieldsObj.Add('resumo', FsStrVal(Copy(Cobaia.FormatarRolagem(Reg), 1, 300)));
    FieldsObj.Add('solicitacaoId', FsStrVal(Copy(Trim(SolicitacaoId), 1, 80)));
    FieldsObj.Add('ehNpc', FsBoolVal(False));
    FieldsObj.Add('origem', FsStrVal(OrigemSolicitacaoParaTexto(Origem)));
    FieldsObj.Add('contextoMestre', FsStrVal(Copy(Trim(ContextoMestre), 1, 300)));
    FieldsObj.Add('consequenciaManual', FsStrVal(''));
    FieldsObj.Add('consequenciaPublicada', FsBoolVal(False));
    FieldsObj.Add('createdAt', FsTimeVal(NowIso));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);

    Result := CriarDocumento('mesas/' + MesaId + '/rolagens', DocId, RootObj.AsJSON, RespCode, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.PublicarRolagemNPC(const MesaId: string; const Entrada: TEntradaLogMestre;
  out MsgErro: string): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  DocId, ResTxt, NowIso: string;
begin
  Result := False;
  if (not FEhMestre) or not GarantirTokenValido(MsgErro) then Exit;

  NowIso := AgoraUtcIso;
  DocId := Trim(Entrada.Id);
  if DocId = '' then
    DocId := 'npc_' + FormatDateTime('yyyymmddhhnnss', Now) + '_' + GerarIdAleatorioHex(4);
  case Entrada.Resultado of
    rtExtremo: ResTxt := 'Extremo';
    rtBom: ResTxt := 'Bom';
    rtNormal: ResTxt := 'Normal';
  else
    ResTxt := 'Fracasso';
  end;

  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('mesaId', FsStrVal(MesaId));
    FieldsObj.Add('ownerId', FsStrVal(FSessao.Uid));
    FieldsObj.Add('personagemNome', FsStrVal(Copy(Entrada.ParticipanteNome, 1, 100)));
    FieldsObj.Add('jogadorNome', FsStrVal('NPC/Mestre'));
    FieldsObj.Add('pericia', FsStrVal(Copy(Entrada.Pericia, 1, 80)));
    FieldsObj.Add('valorPericia', FsIntVal(EnsureRange(Entrada.ValorAlvo, 0, 999)));
    FieldsObj.Add('modificador', FsIntVal(EnsureRange(Entrada.ModificadorAplicado, -2, 2)));
    FieldsObj.Add('rolagemFinal', FsIntVal(EnsureRange(Entrada.RolagemFinal, 1, 100)));
    FieldsObj.Add('resultado', FsStrVal(ResTxt));
    FieldsObj.Add('resumo', FsStrVal(Copy(Entrada.ResumoMecanico, 1, 300)));
    FieldsObj.Add('solicitacaoId', FsStrVal(''));
    FieldsObj.Add('ehNpc', FsBoolVal(True));
    FieldsObj.Add('origem', FsStrVal(OrigemSolicitacaoParaTexto(Entrada.Origem)));
    FieldsObj.Add('contextoMestre', FsStrVal(Copy(Entrada.ContextoMestre, 1, 300)));
    FieldsObj.Add('consequenciaManual', FsStrVal(Copy(Entrada.ConsequenciaManual, 1, 1000)));
    FieldsObj.Add('consequenciaPublicada', FsBoolVal(Entrada.ConsequenciaPublicada));
    FieldsObj.Add('createdAt', FsTimeVal(NowIso));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);

    Result := CriarDocumento('mesas/' + MesaId + '/rolagens', DocId, RootObj.AsJSON, RespCode, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.ListarFichasMesa(const MesaId: string; out Fichas: TCloudFichaArray;
  out MsgErro: string): Boolean;
var
  Url, RespBody: string;
  RespCode, i, Count: Integer;
  JData: TJSONData;
  JObj, DocObj: TJSONObject;
  Docs: TJSONArray;
  Res: TCloudFichaResumo;
begin
  Result := False;
  SetLength(Fichas, 0);
  if not GarantirTokenValido(MsgErro) then Exit;

  if not FEhMestre then
  begin
    if not ObterDocumento('mesas/' + MesaId + '/fichas/' + FSessao.Uid, DocObj, RespCode, MsgErro) then
    begin
      if RespCode = 404 then
      begin
        MsgErro := '';
        Exit(True);
      end;
      Exit(False);
    end;
    try
      if DecodificarFichaResumoFirestore(DocObj, Res) then
      begin
        SetLength(Fichas, 1);
        Fichas[0] := Res;
      end;
      Exit(True);
    finally
      DocObj.Free;
    end;
  end;

  Url := BaseFirestoreUrl + '/mesas/' + UrlEncodeSimple(MesaId) + '/fichas?pageSize=30';
  if not HttpReq('GET', Url, '', True, RespCode, RespBody, MsgErro) then Exit;

  JData := GetJSON(RespBody);
  try
    if (JData <> nil) and (JData is TJSONObject) then
    begin
      JObj := TJSONObject(JData);
      if JObj.Find('documents', Docs) then
      begin
        SetLength(Fichas, Docs.Count);
        Count := 0;
        for i := 0 to Docs.Count - 1 do
          if (Docs.Items[i] is TJSONObject) and DecodificarFichaResumoFirestore(TJSONObject(Docs.Items[i]), Res) then
          begin
            Fichas[Count] := Res;
            Inc(Count);
          end;
        SetLength(Fichas, Count);
      end;
      Result := True;
    end;
  finally
    if Assigned(JData) then JData.Free;
  end;
end;

function TCloudClienteOVS.ListarRolagensMesa(const MesaId: string; out Rolagens: TCloudRolagemArray;
  out MsgErro: string): Boolean;
var
  Url, RespBody: string;
  RespCode, i, Count: Integer;
  JData: TJSONData;
  JObj, DocObj, Fields: TJSONObject;
  Docs: TJSONArray;
begin
  Result := False;
  SetLength(Rolagens, 0);
  MsgErro := '';
  // Log completo de rolagens e exclusivo do Mestre — cliente do jogador nunca consulta /rolagens
  if not FEhMestre then
    Exit(True);
  if not GarantirTokenValido(MsgErro) then Exit;

  Url := BaseFirestoreUrl + '/mesas/' + UrlEncodeSimple(MesaId) + '/rolagens?pageSize=40&orderBy=createdAt%20desc';
  if not HttpReq('GET', Url, '', True, RespCode, RespBody, MsgErro) then Exit;

  JData := GetJSON(RespBody);
  try
    if (JData <> nil) and (JData is TJSONObject) then
    begin
      JObj := TJSONObject(JData);
      if JObj.Find('documents', Docs) then
      begin
        SetLength(Rolagens, Docs.Count);
        Count := 0;
        for i := 0 to Docs.Count - 1 do
        begin
          if (Docs.Items[i] is TJSONObject) then
          begin
            DocObj := TJSONObject(Docs.Items[i]);
            if DocObj.Find('fields', Fields) then
            begin
              Rolagens[Count].DocId := ExtrairDocIdDoPath(DocObj.Get('name', ''));
              Rolagens[Count].OwnerId := LerFsStr(Fields, 'ownerId');
              Rolagens[Count].SolicitacaoId := LerFsStr(Fields, 'solicitacaoId');
              Rolagens[Count].PersonagemNome := LerFsStr(Fields, 'personagemNome');
              Rolagens[Count].JogadorNome := LerFsStr(Fields, 'jogadorNome');
              Rolagens[Count].Pericia := LerFsStr(Fields, 'pericia');
              Rolagens[Count].ValorPericia := Integer(LerFsInt(Fields, 'valorPericia', 0));
              Rolagens[Count].Modificador := Integer(LerFsInt(Fields, 'modificador', 0));
              Rolagens[Count].RolagemFinal := Integer(LerFsInt(Fields, 'rolagemFinal', 1));
              Rolagens[Count].Resultado := LerFsStr(Fields, 'resultado');
              Rolagens[Count].Resumo := LerFsStr(Fields, 'resumo');
              Rolagens[Count].EhNPC := LerFsBool(Fields, 'ehNpc', False);
              Rolagens[Count].Origem := LerFsStr(Fields, 'origem', 'manual');
              Rolagens[Count].ContextoMestre := LerFsStr(Fields, 'contextoMestre');
              Rolagens[Count].ConsequenciaManual := LerFsStr(Fields, 'consequenciaManual');
              Rolagens[Count].ConsequenciaPublicada := LerFsBool(Fields, 'consequenciaPublicada', False);
              Rolagens[Count].CreatedAt := LerFsStr(Fields, 'createdAt');
              Inc(Count);
            end;
          end;
        end;
        SetLength(Rolagens, Count);
      end;
      Result := True;
    end;
  finally
    if Assigned(JData) then JData.Free;
  end;
end;

function TCloudClienteOVS.CriarSolicitacaoTesteNuvem(const MesaId: string;
  const S: TSolicitacaoTesteMestre; out MsgErro: string): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  NowIso, CtxPub: string;
  ModPub: Integer;
begin
  Result := False;
  if (not FEhMestre) or not GarantirTokenValido(MsgErro) then Exit;

  NowIso := AgoraUtcIso;
  // Nunca grava contexto ou modificador ocultos no documento legivel pelo jogador
  if S.MostrarContexto then CtxPub := Copy(S.ContextoReal, 1, 300) else CtxPub := '';
  if S.MostrarModificador then ModPub := EnsureRange(S.ModificadorReal, -2, 2) else ModPub := 0;

  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('mesaId', FsStrVal(MesaId));
    FieldsObj.Add('solicitacaoId', FsStrVal(S.Id));
    FieldsObj.Add('createdBy', FsStrVal(FSessao.Uid));
    FieldsObj.Add('targetUid', FsStrVal(S.TargetUid));
    FieldsObj.Add('targetNome', FsStrVal(Copy(S.TargetNome, 1, 100)));
    FieldsObj.Add('pericia', FsStrVal(Copy(S.Pericia, 1, 80)));
    FieldsObj.Add('ehAtributo', FsBoolVal(S.EhAtributo));
    FieldsObj.Add('modificadorVisivel', FsBoolVal(S.MostrarModificador));
    FieldsObj.Add('modificadorPublico', FsIntVal(ModPub));
    FieldsObj.Add('contextoVisivel', FsBoolVal(S.MostrarContexto));
    FieldsObj.Add('contextoPublico', FsStrVal(CtxPub));
    FieldsObj.Add('origem', FsStrVal(OrigemSolicitacaoParaTexto(S.Origem)));
    FieldsObj.Add('status', FsStrVal('pendente'));
    FieldsObj.Add('valorPericia', FsIntVal(0));
    FieldsObj.Add('rolagemFinal', FsIntVal(0));
    FieldsObj.Add('resultado', FsStrVal(''));
    FieldsObj.Add('resumoJogador', FsStrVal(''));
    FieldsObj.Add('consequenciaPublicada', FsStrVal(''));
    FieldsObj.Add('rolagemId', FsStrVal(''));
    FieldsObj.Add('createdAt', FsTimeVal(NowIso));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);

    Result := CriarDocumento('mesas/' + MesaId + '/solicitacoes_teste', S.Id, RootObj.AsJSON, RespCode, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function DecodificarSolicitacaoDoc(DocObj: TJSONObject; out S: TSolicitacaoTesteMestre): Boolean;
var
  Fields: TJSONObject;
begin
  Result := False;
  FillChar(S, SizeOf(S), 0);
  if (DocObj = nil) or not DocObj.Find('fields', Fields) then Exit;
  S.Id := LerFsStr(Fields, 'solicitacaoId', ExtrairDocIdDoPath(DocObj.Get('name', '')));
  S.TargetUid := LerFsStr(Fields, 'targetUid');
  S.TargetNome := LerFsStr(Fields, 'targetNome');
  S.Pericia := LerFsStr(Fields, 'pericia');
  S.EhAtributo := LerFsBool(Fields, 'ehAtributo', False);
  S.MostrarModificador := LerFsBool(Fields, 'modificadorVisivel', False);
  S.ModificadorReal := Integer(LerFsInt(Fields, 'modificadorPublico', 0));
  S.MostrarContexto := LerFsBool(Fields, 'contextoVisivel', False);
  S.ContextoReal := LerFsStr(Fields, 'contextoPublico');
  S.Origem := TextoParaOrigemSolicitacao(LerFsStr(Fields, 'origem', 'manual'));
  S.Status := TextoParaStatusSolicitacao(LerFsStr(Fields, 'status', 'pendente'));
  S.ValorAlvo := Integer(LerFsInt(Fields, 'valorPericia', 0));
  S.RolagemFinal := Integer(LerFsInt(Fields, 'rolagemFinal', 0));
  S.Resultado := TextoParaResultadoTeste(LerFsStr(Fields, 'resultado', ''));
  S.ConsequenciaPublicada := LerFsStr(Fields, 'consequenciaPublicada');
  S.RolagemId := LerFsStr(Fields, 'rolagemId');
  S.CriadoEm := LerFsStr(Fields, 'createdAt');
  Result := S.Id <> '';
end;

function TCloudClienteOVS.ListarSolicitacoesTesteNuvem(const MesaId: string;
  out Lista: TSolicitacaoMestreArray; out MsgErro: string): Boolean;
var
  Url, RespBody, QueryBody: string;
  RespCode, i, Count: Integer;
  JData: TJSONData;
  JObj, DocObj: TJSONObject;
  Docs: TJSONArray;
  ItemS: TSolicitacaoTesteMestre;
begin
  Result := False;
  SetLength(Lista, 0);
  if not GarantirTokenValido(MsgErro) then Exit;

  if FEhMestre then
  begin
    Url := BaseFirestoreUrl + '/mesas/' + UrlEncodeSimple(MesaId) + '/solicitacoes_teste?pageSize=50';
    if not HttpReq('GET', Url, '', True, RespCode, RespBody, MsgErro) then Exit;
    JData := GetJSON(RespBody);
    try
      if (JData <> nil) and (JData is TJSONObject) then
      begin
        JObj := TJSONObject(JData);
        if JObj.Find('documents', Docs) then
        begin
          SetLength(Lista, Docs.Count);
          Count := 0;
          for i := 0 to Docs.Count - 1 do
            if (Docs.Items[i] is TJSONObject) and DecodificarSolicitacaoDoc(TJSONObject(Docs.Items[i]), ItemS) then
            begin
              Lista[Count] := ItemS;
              Inc(Count);
            end;
          SetLength(Lista, Count);
        end;
        Result := True;
      end;
    finally
      if Assigned(JData) then JData.Free;
    end;
    Exit;
  end;

  // Jogador consulta APENAS seus proprios pedidos (targetUid == FSessao.Uid) via runQuery
  Url := BaseFirestoreUrl + '/mesas/' + UrlEncodeSimple(MesaId) + ':runQuery';
  QueryBody := '{"structuredQuery":{"from":[{"collectionId":"solicitacoes_teste"}],' +
    '"where":{"fieldFilter":{"field":{"fieldPath":"targetUid"},"op":"EQUAL","value":{"stringValue":"' +
    StringReplace(FSessao.Uid, '"', '\"', [rfReplaceAll]) + '"}}},"limit":30}}';
  if not HttpReq('POST', Url, QueryBody, True, RespCode, RespBody, MsgErro) then Exit;

  JData := GetJSON(RespBody);
  try
    if (JData <> nil) and (JData is TJSONArray) then
    begin
      Docs := TJSONArray(JData);
      SetLength(Lista, Docs.Count);
      Count := 0;
      for i := 0 to Docs.Count - 1 do
        if (Docs.Items[i] is TJSONObject) and TJSONObject(Docs.Items[i]).Find('document', DocObj) then
          if DecodificarSolicitacaoDoc(DocObj, ItemS) then
          begin
            Lista[Count] := ItemS;
            Inc(Count);
          end;
      SetLength(Lista, Count);
      Result := True;
    end;
  finally
    if Assigned(JData) then JData.Free;
  end;
end;

function TCloudClienteOVS.ResolverSolicitacaoTesteNuvem(const MesaId, SolicitacaoId, RolagemId,
  ResultadoTxt, ResumoJogador: string; ValorPericia, RolagemFinal: Integer;
  out MsgErro: string): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  NowIso: string;
begin
  Result := False;
  if not GarantirTokenValido(MsgErro) then Exit;
  NowIso := AgoraUtcIso;

  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('status', FsStrVal('resolvido'));
    FieldsObj.Add('valorPericia', FsIntVal(EnsureRange(ValorPericia, 0, 999)));
    FieldsObj.Add('rolagemFinal', FsIntVal(EnsureRange(RolagemFinal, 1, 100)));
    FieldsObj.Add('resultado', FsStrVal(ResultadoTxt));
    FieldsObj.Add('resumoJogador', FsStrVal(Copy(ResumoJogador, 1, 300)));
    FieldsObj.Add('rolagemId', FsStrVal(Copy(RolagemId, 1, 80)));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);

    Result := PatchDocumento('mesas/' + MesaId + '/solicitacoes_teste/' + SolicitacaoId,
      RootObj.AsJSON,
      ['status', 'valorPericia', 'rolagemFinal', 'resultado', 'resumoJogador', 'rolagemId', 'updatedAt'],
      RespCode, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.CancelarSolicitacaoTesteNuvem(const MesaId, SolicitacaoId: string;
  out MsgErro: string): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  NowIso: string;
begin
  Result := False;
  if (not FEhMestre) or not GarantirTokenValido(MsgErro) then Exit;
  NowIso := AgoraUtcIso;

  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('status', FsStrVal('cancelado'));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);
    Result := PatchDocumento('mesas/' + MesaId + '/solicitacoes_teste/' + SolicitacaoId,
      RootObj.AsJSON, ['status', 'updatedAt'], RespCode, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.AtualizarConsequenciaRolagemNuvem(const MesaId, RolagemId, SolicitacaoId,
  Consequencia: string; Publicada: Boolean; out MsgErro: string): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  NowIso, PubTxt: string;
begin
  Result := False;
  if (not FEhMestre) or not GarantirTokenValido(MsgErro) then Exit;
  NowIso := AgoraUtcIso;

  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('consequenciaManual', FsStrVal(Copy(Trim(Consequencia), 1, 1000)));
    FieldsObj.Add('consequenciaPublicada', FsBoolVal(Publicada));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);
    Result := PatchDocumento('mesas/' + MesaId + '/rolagens/' + RolagemId,
      RootObj.AsJSON, ['consequenciaManual', 'consequenciaPublicada', 'updatedAt'], RespCode, MsgErro);
  finally
    RootObj.Free;
  end;

  if Result and (Trim(SolicitacaoId) <> '') then
  begin
    if Publicada then PubTxt := Copy(Trim(Consequencia), 1, 1000) else PubTxt := '';
    RootObj := TJSONObject.Create;
    FieldsObj := TJSONObject.Create;
    try
      FieldsObj.Add('consequenciaPublicada', FsStrVal(PubTxt));
      FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
      RootObj.Add('fields', FieldsObj);
      PatchDocumento('mesas/' + MesaId + '/solicitacoes_teste/' + SolicitacaoId,
        RootObj.AsJSON, ['consequenciaPublicada', 'updatedAt'], RespCode, MsgErro);
    finally
      RootObj.Free;
    end;
  end;
end;

function TCloudClienteOVS.GerarCodigoItemUnico(const MesaId, NomeItem, Descricao,
  ImgArq: string; Larg, Alt, Qtd, MunAt, MunMax, Cor: Integer;
  out CodigoGerado, MsgErro: string;
  DurabilidadeMax: Integer = 0; DurabilidadeVisivel: Boolean = False): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  NowIso: string;
begin
  Result := False;
  CodigoGerado := '';
  if not GarantirTokenValido(MsgErro) then Exit;

  CodigoGerado := GerarCodigoAleatorioOVS;
  NowIso := AgoraUtcIso;
  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('mesaId', FsStrVal(MesaId));
    FieldsObj.Add('codigo', FsStrVal(CodigoGerado));
    FieldsObj.Add('createdBy', FsStrVal(FSessao.Uid));
    FieldsObj.Add('nomeItem', FsStrVal(Copy(Trim(NomeItem), 1, 100)));
    FieldsObj.Add('largura', FsIntVal(EnsureRange(Larg, 1, 12)));
    FieldsObj.Add('altura', FsIntVal(EnsureRange(Alt, 1, 12)));
    FieldsObj.Add('cor', FsIntVal(Cor));
    FieldsObj.Add('imagemArquivo', FsStrVal(Copy(Trim(ImgArq), 1, 256)));
    FieldsObj.Add('descricao', FsStrVal(Copy(Trim(Descricao), 1, 1000)));
    FieldsObj.Add('quantidade', FsIntVal(EnsureRange(Qtd, 1, 999)));
    FieldsObj.Add('municaoAtual', FsIntVal(EnsureRange(MunAt, 0, 999)));
    FieldsObj.Add('municaoMax', FsIntVal(EnsureRange(MunMax, 0, 999)));
    FieldsObj.Add('durabilidadeMax', FsIntVal(EnsureRange(DurabilidadeMax, 0, 99)));
    FieldsObj.Add('durabilidadeVisivel', FsBoolVal(DurabilidadeVisivel));
    FieldsObj.Add('resgatado', FsBoolVal(False));
    FieldsObj.Add('resgatadoPorUid', FsStrVal(''));
    FieldsObj.Add('resgatadoPorNome', FsStrVal(''));
    FieldsObj.Add('createdAt', FsTimeVal(NowIso));
    FieldsObj.Add('resgatadoAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);

    Result := CriarDocumento('mesas/' + MesaId + '/codigos_itens', CodigoGerado, RootObj.AsJSON, RespCode, MsgErro);
    if not Result then
      CodigoGerado := '';
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.ResgatarCodigoItemUnico(const MesaId, Codigo: string;
  Cobaia: TCobaia; out ItemCriadoNome, MsgErro: string): Boolean;
var
  CodNorm, NowIso, CommitUrl, RespBody, DocFullName, JogNome: string;
  DocObj, RootObj, WriteObj, UpdObj, FieldsObj, MaskObj, PrecondObj: TJSONObject;
  WritesArr, PathsArr: TJSONArray;
  ItemCod: TCloudCodigoItem;
  RespCode, VX, VY: Integer;
  ItemNovo: TItem;
begin
  Result := False;
  ItemCriadoNome := '';
  if (Cobaia = nil) or not GarantirTokenValido(MsgErro) then Exit;

  CodNorm := UpperCase(Trim(Codigo));
  if CodNorm = '' then
  begin
    MsgErro := 'Código vazio.';
    Exit;
  end;
  if Cobaia.JaResgatouCodigo(CodNorm) then
  begin
    MsgErro := 'Este código já foi resgatado nesta ficha.';
    Exit;
  end;

  if not ObterDocumento('mesas/' + MesaId + '/codigos_itens/' + CodNorm, DocObj, RespCode, MsgErro) then
  begin
    if RespCode = 404 then
      MsgErro := 'Código não encontrado nesta mesa.';
    Exit(False);
  end;

  try
    if not DecodificarCodigoItemFirestore(DocObj, ItemCod) then
    begin
      MsgErro := 'Dados do código inválidos.';
      Exit;
    end;
    DocFullName := DocObj.Get('name', '');
  finally
    DocObj.Free;
  end;

  if ItemCod.Resgatado then
  begin
    MsgErro := 'Código já resgatado anteriormente.';
    Exit;
  end;

  if not Cobaia.EncontrarVaga(ItemCod.Largura, ItemCod.Altura, VX, VY) then
  begin
    MsgErro := Format('Sem espaço na maleta para %s (%dx%d).', [ItemCod.NomeItem, ItemCod.Largura, ItemCod.Altura]);
    Exit;
  end;

  NowIso := AgoraUtcIso;
  JogNome := Trim(Cobaia.Jogador);
  if JogNome = '' then
    JogNome := FSessao.DisplayName;
  if JogNome = '' then
    JogNome := FSessao.Email;

  CommitUrl := 'https://firestore.googleapis.com/v1/projects/' + FConfig.ProjectId +
    '/databases/' + FConfig.DatabaseId + '/documents:commit';

  RootObj := TJSONObject.Create;
  WritesArr := TJSONArray.Create;
  WriteObj := TJSONObject.Create;
  UpdObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  MaskObj := TJSONObject.Create;
  PathsArr := TJSONArray.Create;
  PrecondObj := TJSONObject.Create;
  try
    FieldsObj.Add('resgatado', FsBoolVal(True));
    FieldsObj.Add('resgatadoPorUid', FsStrVal(FSessao.Uid));
    FieldsObj.Add('resgatadoPorNome', FsStrVal(Copy(JogNome, 1, 80)));
    FieldsObj.Add('resgatadoAt', FsTimeVal(NowIso));

    UpdObj.Add('name', DocFullName);
    UpdObj.Add('fields', FieldsObj);

    PathsArr.Add('resgatado');
    PathsArr.Add('resgatadoPorUid');
    PathsArr.Add('resgatadoPorNome');
    PathsArr.Add('resgatadoAt');
    MaskObj.Add('fieldPaths', PathsArr);

    PrecondObj.Add('updateTime', ItemCod.UpdateTime);

    WriteObj.Add('update', UpdObj);
    WriteObj.Add('updateMask', MaskObj);
    WriteObj.Add('currentDocument', PrecondObj);
    WritesArr.Add(WriteObj);
    RootObj.Add('writes', WritesArr);

    if not HttpReq('POST', CommitUrl, RootObj.AsJSON, True, RespCode, RespBody, MsgErro) then
    begin
      if (RespCode = 400) or (RespCode = 409) or (RespCode = 412) then
        MsgErro := 'Código já foi resgatado por outro jogador neste instante.';
      Exit(False);
    end;
  finally
    RootObj.Free;
  end;

  Cobaia.AddItem(ItemCod.NomeItem, ItemCod.Largura, ItemCod.Altura, VX, VY,
    TColor(ItemCod.Cor), ItemCod.ImagemArquivo);
  ItemNovo := Cobaia.ObterItemNaPosicao(VX, VY);
  if ItemNovo <> nil then
  begin
    ItemNovo.Descricao := ItemCod.Descricao;
    ItemNovo.Quantidade := ItemCod.Quantidade;
    ItemNovo.MunicaoAtual := ItemCod.MunicaoAtual;
    ItemNovo.MunicaoMax := ItemCod.MunicaoMax;
    ItemNovo.CodigoOrigem := CodNorm;
    ItemNovo.DurabilidadeMax := ItemCod.DurabilidadeMax;
    ItemNovo.DurabilidadeAtual := ItemCod.DurabilidadeMax;
    ItemNovo.DurabilidadeVisivel := ItemCod.DurabilidadeVisivel;
  end;
  Cobaia.RegistrarCodigoResgatado(CodNorm);
  Cobaia.RegistrarHistorico(Format('Código resgatado (%s): %s', [CodNorm, ItemCod.NomeItem]));
  ItemCriadoNome := ItemCod.NomeItem;
  Result := True;
end;

function TCloudClienteOVS.SincronizarCatalogoMesa(const MesaId: string;
  Ger: TGerenciadorCatalogoMesa; out MsgErro: string): Boolean;
var
  Url, RespBody, Pid, Jog, StStr, Cam, Fob, PersNome, Motivo: string;
  RespCode, i: Integer;
  JData: TJSONData;
  JObj, DocObj, Fields: TJSONObject;
  Docs: TJSONArray;
  St: TStatusEscolhaMesa;
begin
  Result := False;
  if (Ger = nil) or not GarantirTokenValido(MsgErro) then Exit;

  if ObterDocumento('mesas/' + MesaId, DocObj, RespCode, MsgErro) then
  begin
    try
      if DocObj.Find('fields', Fields) then
        Ger.PermitirExcecaoBonus := LerFsBool(Fields, 'permitirExcecaoBonus', False);
    finally
      DocObj.Free;
    end;
  end;

  Url := BaseFirestoreUrl + '/mesas/' + UrlEncodeSimple(MesaId) + '/escolhas?pageSize=30';
  if not HttpReq('GET', Url, '', True, RespCode, RespBody, MsgErro) then Exit;

  JData := GetJSON(RespBody);
  try
    if (JData <> nil) and (JData is TJSONObject) then
    begin
      JObj := TJSONObject(JData);
      if JObj.Find('documents', Docs) then
      begin
        for i := 0 to Docs.Count - 1 do
        begin
          if not (Docs.Items[i] is TJSONObject) then Continue;
          DocObj := TJSONObject(Docs.Items[i]);
          if not DocObj.Find('fields', Fields) then Continue;
          Pid := LerFsStr(Fields, 'personagemId');
          Jog := LerFsStr(Fields, 'jogadorNome');
          StStr := LerFsStr(Fields, 'status', 'escolhido');
          PersNome := LerFsStr(Fields, 'nomePersonalizado');
          Cam := LerFsStr(Fields, 'caminhoEscolhido');
          Fob := LerFsStr(Fields, 'fobiaEscolhida');
          if SameText(StStr, 'morto') then
            St := emMorto
          else
            St := emEscolhido;
          if Pid <> '' then
          begin
            if St = emMorto then
              Ger.MarcarMortePermanente(Pid)
            else if Ger.StatusPersonagem(Pid) = emDisponivel then
              Ger.ConfirmarEscolha(Pid, Jog, PersNome, Cam, Fob, Motivo);
          end;
        end;
      end;
      Result := True;
    end;
  finally
    if Assigned(JData) then JData.Free;
  end;
end;

function TCloudClienteOVS.ConfirmarEscolhaNuvem(const MesaId, PersonagemId, JogadorNome: string;
  Categoria: TCategoriaCatalogo; const NomePers, Caminho, Fobia: string;
  out MsgErro: string): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
  NowIso, CatStr: string;
begin
  Result := False;
  if not GarantirTokenValido(MsgErro) then Exit;

  NowIso := AgoraUtcIso;
  if Categoria = catBonus then CatStr := 'Bonus' else CatStr := 'Normal';

  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('mesaId', FsStrVal(MesaId));
    FieldsObj.Add('personagemId', FsStrVal(PersonagemId));
    FieldsObj.Add('ownerId', FsStrVal(FSessao.Uid));
    FieldsObj.Add('jogadorNome', FsStrVal(Copy(Trim(JogadorNome), 1, 80)));
    FieldsObj.Add('categoria', FsStrVal(CatStr));
    FieldsObj.Add('status', FsStrVal('escolhido'));
    FieldsObj.Add('nomePersonalizado', FsStrVal(Copy(Trim(NomePers), 1, 80)));
    FieldsObj.Add('caminhoEscolhido', FsStrVal(Copy(Trim(Caminho), 1, 40)));
    FieldsObj.Add('fobiaEscolhida', FsStrVal(Copy(Trim(Fobia), 1, 120)));
    FieldsObj.Add('aprovadoMestre', FsBoolVal(False));
    FieldsObj.Add('createdAt', FsTimeVal(NowIso));
    FieldsObj.Add('updatedAt', FsTimeVal(NowIso));
    RootObj.Add('fields', FieldsObj);

    Result := CriarDocumento('mesas/' + MesaId + '/escolhas', PersonagemId, RootObj.AsJSON, RespCode, MsgErro);
    if (not Result) and (RespCode = 409) then
      MsgErro := 'Este personagem já foi escolhido por outro jogador nesta mesa.';
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.MarcarMortePermanenteNuvem(const MesaId, PersonagemId: string;
  out MsgErro: string): Boolean;
var
  RootObj, FieldsObj: TJSONObject;
  RespCode: Integer;
begin
  Result := False;
  if not GarantirTokenValido(MsgErro) then Exit;
  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    FieldsObj.Add('status', FsStrVal('morto'));
    FieldsObj.Add('updatedAt', FsTimeVal(AgoraUtcIso));
    RootObj.Add('fields', FieldsObj);
    Result := PatchDocumento('mesas/' + MesaId + '/escolhas/' + PersonagemId,
      RootObj.AsJSON, ['status', 'updatedAt'], RespCode, MsgErro);
  finally
    RootObj.Free;
  end;
end;

function TCloudClienteOVS.PublicarIniciativaPublicaNuvem(const MesaId: string;
  const Fila: TFilaPublicaIniciativa; out MsgErro: string): Boolean;
var
  RootObj, FieldsObj, ItemObj: TJSONObject;
  ItensArr: TJSONArray;
  i, RespCode: Integer;
  ItensStr: string;
begin
  Result := False;
  if not FEhMestre then
  begin
    MsgErro := 'Apenas o Mestre pode publicar a fila de iniciativa.';
    Exit;
  end;
  if not GarantirTokenValido(MsgErro) then Exit;

  ItensArr := TJSONArray.Create;
  RootObj := TJSONObject.Create;
  FieldsObj := TJSONObject.Create;
  try
    if Fila.Ativa then
    begin
      for i := 0 to High(Fila.Itens) do
      begin
        // Somente dados estritamente publicos: ZERO PV/PS/condicao/MOV/DES/resultado
        ItemObj := TJSONObject.Create;
        ItemObj.Add('id', Copy(Trim(Fila.Itens[i].Id), 1, 80));
        ItemObj.Add('oculto', Fila.Itens[i].Oculto);
        if Fila.Itens[i].Oculto then
        begin
          ItemObj.Add('nome', '???');
          ItemObj.Add('retrato', '');
          ItemObj.Add('targetUid', '');
        end
        else
        begin
          ItemObj.Add('nome', Copy(Trim(Fila.Itens[i].NomeExibido), 1, 80));
          ItemObj.Add('retrato', Copy(Trim(Fila.Itens[i].RetratoAsset), 1, 256));
          ItemObj.Add('targetUid', Copy(Trim(Fila.Itens[i].TargetUidPublico), 1, 128));
        end;
        ItensArr.Add(ItemObj);
      end;
    end;
    ItensStr := Copy(ItensArr.AsJSON, 1, 30000);

    FieldsObj.Add('mesaId', FsStrVal(MesaId));
    FieldsObj.Add('ativa', FsBoolVal(Fila.Ativa));
    FieldsObj.Add('rodada', FsIntVal(Max(0, Fila.Rodada)));
    FieldsObj.Add('indiceTurnoAtual', FsIntVal(Max(0, Fila.IndiceTurnoAtual)));
    FieldsObj.Add('itensJson', FsStrVal(ItensStr));
    FieldsObj.Add('updatedBy', FsStrVal(FSessao.Uid));
    FieldsObj.Add('updatedAt', FsTimeVal(AgoraUtcIso));
    RootObj.Add('fields', FieldsObj);

    Result := PatchDocumento('mesas/' + MesaId + '/iniciativa_publica/atual',
      RootObj.AsJSON,
      ['mesaId', 'ativa', 'rodada', 'indiceTurnoAtual', 'itensJson', 'updatedBy', 'updatedAt'],
      RespCode, MsgErro);
  finally
    RootObj.Free;
    ItensArr.Free;
  end;
end;

function TCloudClienteOVS.ObterIniciativaPublicaNuvem(const MesaId, UidJogador: string;
  out Fila: TFilaPublicaIniciativa; out MsgErro: string): Boolean;
var
  DocObj, Fields, ItemObj: TJSONObject;
  JData: TJSONData;
  Arr: TJSONArray;
  RespCode, i: Integer;
  ItensStr, UidTrim: string;
begin
  Result := False;
  FillChar(Fila, SizeOf(Fila), 0);
  SetLength(Fila.Itens, 0);
  if not GarantirTokenValido(MsgErro) then Exit;

  if not ObterDocumento('mesas/' + MesaId + '/iniciativa_publica/atual', DocObj, RespCode, MsgErro) then
  begin
    if RespCode = 404 then
    begin
      MsgErro := '';
      Exit(True);
    end;
    Exit(False);
  end;

  try
    if not DocObj.Find('fields', Fields) then Exit(True);
    Fila.Ativa := LerFsBool(Fields, 'ativa', False);
    Fila.Rodada := Integer(LerFsInt(Fields, 'rodada', 0));
    Fila.IndiceTurnoAtual := Integer(LerFsInt(Fields, 'indiceTurnoAtual', 0));
    ItensStr := Trim(LerFsStr(Fields, 'itensJson'));
    UidTrim := Trim(UidJogador);
    if Fila.Ativa and (ItensStr <> '') then
    begin
      try
        JData := GetJSON(ItensStr);
        try
          if JData is TJSONArray then
          begin
            Arr := TJSONArray(JData);
            SetLength(Fila.Itens, Arr.Count);
            for i := 0 to Arr.Count - 1 do
            begin
              FillChar(Fila.Itens[i], SizeOf(Fila.Itens[i]), 0);
              if not (Arr.Items[i] is TJSONObject) then Continue;
              ItemObj := Arr.Objects[i];
              Fila.Itens[i].Id := ItemObj.Get('id', '');
              Fila.Itens[i].Oculto := ItemObj.Get('oculto', False);
              if Fila.Itens[i].Oculto then
              begin
                Fila.Itens[i].NomeExibido := '???';
                Fila.Itens[i].RetratoAsset := '';
                Fila.Itens[i].TargetUidPublico := '';
              end
              else
              begin
                Fila.Itens[i].NomeExibido := ItemObj.Get('nome', '');
                Fila.Itens[i].RetratoAsset := ItemObj.Get('retrato', '');
                Fila.Itens[i].TargetUidPublico := ItemObj.Get('targetUid', '');
              end;
              Fila.Itens[i].EhProprioJogador := (UidTrim <> '') and
                (Fila.Itens[i].TargetUidPublico <> '') and
                SameText(Fila.Itens[i].TargetUidPublico, UidTrim);
              Fila.Itens[i].TurnoAtual := (i = Fila.IndiceTurnoAtual);
            end;
          end;
        finally
          JData.Free;
        end;
      except
        SetLength(Fila.Itens, 0);
      end;
    end;
    Result := True;
  finally
    DocObj.Free;
  end;
end;

end.
