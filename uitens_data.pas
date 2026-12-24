unit uitens_data;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Graphics;

type
  TCategoriaItemOVS = (
    ciAcessorios,
    ciArmasBrancas,
    ciArmasFogo,
    ciArremessaveis,
    ciCura,
    ciExclusivoLoja,
    ciItensChave,
    ciUtilidade
  );

  TItemCatalogoOVS = record
    Id: string;
    Nome: string;
    Descricao: string;
    ImagemArquivo: string;
    Categoria: TCategoriaItemOVS;
    Largura: Integer;
    Altura: Integer;
    MunicaoPadrao: Integer;
    Cor: TColor;
  end;

  TItemCatalogoArray = array of TItemCatalogoOVS;

function CategoriaItemParaTexto(Cat: TCategoriaItemOVS): string;
function ObterCatalogoItensMestre: TItemCatalogoArray;
function FormatarTituloDocumentoAsset(const ArquivoRel: string): string;

implementation

function CategoriaItemParaTexto(Cat: TCategoriaItemOVS): string;
begin
  case Cat of
    ciAcessorios: Result := 'Acessórios';
    ciArmasBrancas: Result := 'Armas Brancas';
    ciArmasFogo: Result := 'Armas de Fogo';
    ciArremessaveis: Result := 'Arremessáveis';
    ciCura: Result := 'Cura';
    ciExclusivoLoja: Result := 'Exclusivo de Loja';
    ciItensChave: Result := 'Itens Chave';
    ciUtilidade: Result := 'Utilidade';
  else
    Result := 'Outros';
  end;
end;

procedure AddItemCat(var Arr: TItemCatalogoArray; var Idx: Integer;
  const AId, ANome, ADesc, AImg: string; ACat: TCategoriaItemOVS;
  ALarg, AAlt, AMun: Integer; ACor: TColor);
begin
  Arr[Idx].Id := AId;
  Arr[Idx].Nome := ANome;
  Arr[Idx].Descricao := ADesc;
  Arr[Idx].ImagemArquivo := AImg;
  Arr[Idx].Categoria := ACat;
  Arr[Idx].Largura := ALarg;
  Arr[Idx].Altura := AAlt;
  Arr[Idx].MunicaoPadrao := AMun;
  Arr[Idx].Cor := ACor;
  Inc(Idx);
end;

function ObterCatalogoItensMestre: TItemCatalogoArray;
var
  Idx: Integer;
begin
  Result := nil;
  SetLength(Result, 80);
  Idx := 0;
  AddItemCat(Result, Idx, 'acessorios-amuleto-de-geraldo', 'Amuleto de Geraldo', '', 'assets/itens/acessorios/amuleto-de-geraldo.png', ciAcessorios, 1, 1, 0, RGBToColor(82, 92, 108));
  AddItemCat(Result, Idx, 'acessorios-amuleto-do-bau', 'Amuleto do Baú', '', 'assets/itens/acessorios/amuleto-do-bau.png', ciAcessorios, 1, 1, 0, RGBToColor(82, 92, 108));
  AddItemCat(Result, Idx, 'acessorios-anel', 'Anel', '', 'assets/itens/acessorios/anel.png', ciAcessorios, 1, 1, 0, RGBToColor(82, 92, 108));
  AddItemCat(Result, Idx, 'acessorios-cordao', 'Cordão', '', 'assets/itens/acessorios/cordao.png', ciAcessorios, 1, 1, 0, RGBToColor(82, 92, 108));
  AddItemCat(Result, Idx, 'acessorios-faixa', 'Faixa', '', 'assets/itens/acessorios/faixa.png', ciAcessorios, 1, 1, 0, RGBToColor(82, 92, 108));
  AddItemCat(Result, Idx, 'acessorios-mascara-de-gas', 'Máscara de Gás', '', 'assets/itens/acessorios/mascara-de-gas.png', ciAcessorios, 2, 2, 0, RGBToColor(82, 92, 108));
  AddItemCat(Result, Idx, 'armas-brancas-59-sem-titulo-20260216183205', 'Arma Branca #183205 [Sem título]', '', 'assets/itens/armas-brancas/59-sem-titulo-20260216183205.png', ciArmasBrancas, 1, 2, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-59-sem-titulo-20260216193113', 'Arma Branca #193113 [Sem título]', '', 'assets/itens/armas-brancas/59-sem-titulo-20260216193113.png', ciArmasBrancas, 1, 2, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-59-sem-titulo-20260216205703', 'Arma Branca #205703 [Sem título]', '', 'assets/itens/armas-brancas/59-sem-titulo-20260216205703.png', ciArmasBrancas, 1, 2, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-59-sem-titulo-20260216211034', 'Arma Branca #211034 [Sem título]', '', 'assets/itens/armas-brancas/59-sem-titulo-20260216211034.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-baseball-bat', 'Baseball Bat', '', 'assets/itens/armas-brancas/baseball-bat.png', ciArmasBrancas, 3, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-cano', 'Cano', '', 'assets/itens/armas-brancas/cano.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-cassetete', 'Cassetete', '', 'assets/itens/armas-brancas/cassetete.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-dilasceradora', 'Dilasceradora', '', 'assets/itens/armas-brancas/dilasceradora.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-faca-de-combate', 'Faca De Combate', '', 'assets/itens/armas-brancas/faca-de-combate.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-faca', 'Faca', '', 'assets/itens/armas-brancas/faca.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-facao', 'Facão', '', 'assets/itens/armas-brancas/facao.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-foice-grande', 'Foice Grande', '', 'assets/itens/armas-brancas/foice-grande.png', ciArmasBrancas, 2, 2, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-foice-negra', 'Foice Negra', '', 'assets/itens/armas-brancas/foice-negra.png', ciArmasBrancas, 2, 2, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-katana', 'Katana', '', 'assets/itens/armas-brancas/katana.png', ciArmasBrancas, 2, 2, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-lanca', 'Lança', '', 'assets/itens/armas-brancas/lanca.png', ciArmasBrancas, 4, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-machado-do-moacir', 'Machado Do Moacir', '', 'assets/itens/armas-brancas/machado-do-moacir.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-machado-medio', 'Machado Médio', '', 'assets/itens/armas-brancas/machado-medio.png', ciArmasBrancas, 3, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-marreta', 'Marreta', '', 'assets/itens/armas-brancas/marreta.png', ciArmasBrancas, 2, 2, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-martelo-iridescente', 'Martelo Iridescente', '', 'assets/itens/armas-brancas/martelo-iridescente.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-martelo', 'Martelo', '', 'assets/itens/armas-brancas/martelo.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-nunchaku', 'Nunchaku', '', 'assets/itens/armas-brancas/nunchaku.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-porrete', 'Porrete', '', 'assets/itens/armas-brancas/porrete.png', ciArmasBrancas, 2, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-tridente', 'Tridente', '', 'assets/itens/armas-brancas/tridente.png', ciArmasBrancas, 2, 2, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-brancas-violao-todo-estourado', 'Violão todo Estourado', '', 'assets/itens/armas-brancas/violao-todo-estourado.png', ciArmasBrancas, 4, 1, 0, RGBToColor(104, 72, 68));
  AddItemCat(Result, Idx, 'armas-de-fogo-1911', '1911', '', 'assets/itens/armas-de-fogo/1911.png', ciArmasFogo, 2, 1, 12, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-59-sem-titulo-20260216185644', 'Arma de Fogo #185644 [Sem título]', '', 'assets/itens/armas-de-fogo/59-sem-titulo-20260216185644.png', ciArmasFogo, 2, 1, 10, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-arma-de-pregos', 'Arma De Pregos', '', 'assets/itens/armas-de-fogo/arma-de-pregos.png', ciArmasFogo, 1, 1, 8, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-arma-de-chumbao', 'Arma de Chumbão', '', 'assets/itens/armas-de-fogo/arma-de-chumbao.png', ciArmasFogo, 4, 1, 8, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-besta', 'Besta', '', 'assets/itens/armas-de-fogo/besta.png', ciArmasFogo, 3, 1, 1, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-canhao-de-mao', 'Canhão de Mão', '', 'assets/itens/armas-de-fogo/canhao-de-mao.png', ciArmasFogo, 2, 1, 8, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-debilitadora', 'Debilitadora', '', 'assets/itens/armas-de-fogo/debilitadora.png', ciArmasFogo, 2, 1, 8, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-espingarda', 'Espingarda', '', 'assets/itens/armas-de-fogo/espingarda.png', ciArmasFogo, 4, 1, 6, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-famas', 'FAMAS', '', 'assets/itens/armas-de-fogo/famas.png', ciArmasFogo, 4, 1, 30, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-galil-danificada', 'Galil Danificada', '', 'assets/itens/armas-de-fogo/galil-danificada.png', ciArmasFogo, 4, 1, 30, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-glock-dostoiev', 'Glock Dostoiév', '', 'assets/itens/armas-de-fogo/glock-dostoiev.png', ciArmasFogo, 2, 1, 12, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-kalashnikov', 'Kalashnikov', '', 'assets/itens/armas-de-fogo/kalashnikov.png', ciArmasFogo, 4, 1, 30, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-lanca-chamas', 'Lança Chamas', '', 'assets/itens/armas-de-fogo/lanca-chamas.png', ciArmasFogo, 4, 1, 8, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-mp5', 'MP5', '', 'assets/itens/armas-de-fogo/mp5.png', ciArmasFogo, 3, 1, 25, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-mac-10', 'Mac-10', '', 'assets/itens/armas-de-fogo/mac-10.png', ciArmasFogo, 2, 1, 25, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-metralha', 'Metralha', '', 'assets/itens/armas-de-fogo/metralha.png', ciArmasFogo, 3, 1, 30, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-pistola', 'Pistola', '', 'assets/itens/armas-de-fogo/pistola.png', ciArmasFogo, 2, 1, 12, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-rifle-mata-pato', 'Rifle Mata Pato', '', 'assets/itens/armas-de-fogo/rifle-mata-pato.png', ciArmasFogo, 4, 1, 8, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-rifle', 'Rifle', '', 'assets/itens/armas-de-fogo/rifle.png', ciArmasFogo, 4, 1, 8, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-torreta-gavril', 'Torreta Gavril', '', 'assets/itens/armas-de-fogo/torreta-gavril.png', ciArmasFogo, 2, 2, 20, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-torreta-liubov', 'Torreta Liubov', '', 'assets/itens/armas-de-fogo/torreta-liubov.png', ciArmasFogo, 2, 2, 20, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-torreta-miller', 'Torreta Miller', '', 'assets/itens/armas-de-fogo/torreta-miller.png', ciArmasFogo, 2, 2, 20, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-torreta', 'Torreta', '', 'assets/itens/armas-de-fogo/torreta.png', ciArmasFogo, 2, 2, 20, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-trombolho', 'Trombolho', '', 'assets/itens/armas-de-fogo/trombolho.png', ciArmasFogo, 2, 1, 10, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-ump', 'UMP', '', 'assets/itens/armas-de-fogo/ump.png', ciArmasFogo, 3, 1, 25, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'armas-de-fogo-red-9-c-lazer', 'Red-9 C/ Lazer', '', 'assets/itens/armas-de-fogo/red-9-c-lazer.png', ciArmasFogo, 2, 1, 12, RGBToColor(72, 82, 96));
  AddItemCat(Result, Idx, 'arremessaveis-bumerangue', 'Bumerangue', '', 'assets/itens/arremessaveis/bumerangue.png', ciArremessaveis, 2, 1, 0, RGBToColor(112, 86, 52));
  AddItemCat(Result, Idx, 'arremessaveis-frasco-pequeno', 'Frasco Pequeno', '', 'assets/itens/arremessaveis/frasco-pequeno.png', ciArremessaveis, 1, 1, 0, RGBToColor(112, 86, 52));
  AddItemCat(Result, Idx, 'arremessaveis-granada', 'Granada', '', 'assets/itens/arremessaveis/granada.png', ciArremessaveis, 1, 1, 0, RGBToColor(112, 86, 52));
  AddItemCat(Result, Idx, 'cura-kit', 'Kit Médico', 'Suprimento médico.', 'assets/itens/cura/kit.png', ciCura, 2, 2, 0, RGBToColor(54, 96, 70));
  AddItemCat(Result, Idx, 'exclusivo-de-loja-armadilha-de-urso', 'Armadilha de Urso', '', 'assets/itens/exclusivo-de-loja/armadilha-de-urso.png', ciExclusivoLoja, 2, 2, 0, RGBToColor(124, 98, 54));
  AddItemCat(Result, Idx, 'exclusivo-de-loja-lampiao', 'Lampião', '', 'assets/itens/exclusivo-de-loja/lampiao.png', ciExclusivoLoja, 2, 1, 0, RGBToColor(124, 98, 54));
  AddItemCat(Result, Idx, 'exclusivo-de-loja-sanfona-do-erivaldinho', 'Sanfona do Erivaldinho', '', 'assets/itens/exclusivo-de-loja/sanfona-do-erivaldinho.png', ciExclusivoLoja, 2, 2, 0, RGBToColor(124, 98, 54));
  AddItemCat(Result, Idx, 'itens-chave-59-sem-titulo-20260216190605', 'Item Chave #190605 [Sem título]', '', 'assets/itens/itens-chave/59-sem-titulo-20260216190605.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-59-sem-titulo-20260216190925', 'Item Chave #190925 [Sem título]', '', 'assets/itens/itens-chave/59-sem-titulo-20260216190925.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-59-sem-titulo-20260216194727', 'Item Chave #194727 [Sem título]', '', 'assets/itens/itens-chave/59-sem-titulo-20260216194727.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-59-sem-titulo-20260216205124', 'Item Chave #205124 [Sem título]', '', 'assets/itens/itens-chave/59-sem-titulo-20260216205124.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-bussola-relogio', 'Bússola Relógio', '', 'assets/itens/itens-chave/bussola-relogio.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-chave-de-bronze', 'Chave de Bronze', '', 'assets/itens/itens-chave/chave-de-bronze.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-chave-de-prata', 'Chave de Prata', '', 'assets/itens/itens-chave/chave-de-prata.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-calice-sagrado', 'Cálice Sagrado', '', 'assets/itens/itens-chave/calice-sagrado.png', ciItensChave, 2, 2, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-dado-enraizado', 'Dado Enraizado', '', 'assets/itens/itens-chave/dado-enraizado.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-estatueta-do-senhor-da-guerra', 'Estatueta Do Senhor Da Guerra', '', 'assets/itens/itens-chave/estatueta-do-senhor-da-guerra.png', ciItensChave, 2, 2, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-flor', 'Flor', '', 'assets/itens/itens-chave/flor.png', ciItensChave, 1, 1, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-foto-de-familia', 'Foto de Família', '', 'assets/itens/itens-chave/foto-de-familia.png', ciItensChave, 2, 2, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-tablet-ligado', 'Tablet Ligado', '', 'assets/itens/itens-chave/tablet-ligado.png', ciItensChave, 2, 2, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-tablet-ligando', 'Tablet Ligando', '', 'assets/itens/itens-chave/tablet-ligando.png', ciItensChave, 2, 2, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'itens-chave-tablet', 'Tablet', '', 'assets/itens/itens-chave/tablet.png', ciItensChave, 2, 2, 0, RGBToColor(96, 76, 108));
  AddItemCat(Result, Idx, 'utilidade-59-sem-titulo-20260216200531', 'Utilidade #200531 [Sem título]', '', 'assets/itens/utilidade/59-sem-titulo-20260216200531.png', ciUtilidade, 2, 1, 0, RGBToColor(78, 92, 88));
  AddItemCat(Result, Idx, 'utilidade-59-sem-titulo-20260216204618', 'Utilidade #204618 [Sem título]', '', 'assets/itens/utilidade/59-sem-titulo-20260216204618.png', ciUtilidade, 2, 1, 0, RGBToColor(78, 92, 88));
end;

function FormatarTituloDocumentoAsset(const ArquivoRel: string): string;
var
  Base, S, Token, NumSufixo: string;
  P, i: Integer;
  Partes: TStringList;
begin
  Base := ChangeFileExt(ExtractFileName(SetDirSeparators(ArquivoRel)), '');
  if Trim(Base) = '' then Exit('Documento');

  P := Pos('sem-titulo', LowerCase(Base));
  if P > 0 then
  begin
    NumSufixo := '';
    for i := Length(Base) downto 1 do
      if Base[i] in ['0'..'9'] then
        NumSufixo := Base[i] + NumSufixo
      else if NumSufixo <> '' then
        Break;
    if Length(NumSufixo) >= 8 then
      NumSufixo := Copy(NumSufixo, 1, 8);
    if NumSufixo <> '' then
      Result := 'Doc #' + NumSufixo + ' [Sem título]'
    else
      Result := 'Doc [Sem título]';
    Exit;
  end;

  S := StringReplace(Base, '-', ' ', [rfReplaceAll]);
  S := StringReplace(S, '_', ' ', [rfReplaceAll]);
  Partes := TStringList.Create;
  try
    Partes.Delimiter := ' ';
    Partes.StrictDelimiter := True;
    Partes.DelimitedText := Trim(S);
    Result := '';
    for i := 0 to Partes.Count - 1 do
    begin
      Token := Trim(Partes[i]);
      if Token = '' then Continue;
      if (LowerCase(Token) = 'mbq') or (LowerCase(Token) = 'glm') or (LowerCase(Token) = 'pde') then
        Token := UpperCase(Token)
      else
        Token := UpperCase(Copy(Token, 1, 1)) + Copy(Token, 2, Length(Token));
      if Result <> '' then Result := Result + ' ';
      Result := Result + Token;
    end;
    if Result = '' then Result := Base;
  finally
    Partes.Free;
  end;
end;

end.
