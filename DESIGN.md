# DESIGN.md — Contrato Visual do Efúgio / OVS (`sistema-rpg-lazarus`)

Este documento consolida o contrato visual efetivamente implementado nas **Fatias 1–6**, na **correção pós-Windows (Parte 0)** e no **ajuste da maleta (Parte 1)** na branch `visual/efugio-identidade-2026-12-28`. Toda tela nova ou revisão futura deve respeitar os tokens, papéis tipográficos, materiais e regras anti-spoiler documentados aqui.

> **Fonte da verdade:** valores e nomes abaixo foram extraídos diretamente de `utokens_visual.pas`, `uprincipal.pas`, `ucatalogo_ui.pas`, `ucloud_ui.pas`, `uarmadura_ui.pas`, `upersonagens_catalogo.pas`, `upersonagens_data.pas`, `uitens_data.pas` e `ucore.pas`. Tudo o que foi discutido e ainda não está no código aparece explicitamente em **Pendente / não implementado**.

---

## 1. Princípios

1. **Identidade a partir do assunto (valise forense / sistema clínico):** o Efúgio é um RPG de horror investigativo com dossiês, maleta de campo e leitura clínica de cobaias. A base visual é o **sistema atual em metal escuro/sangue** com "cara de sistema" operacional — principalmente na visão do Mestre.
2. **Mockups são moodboard, nunca alvo:** material se sugere com cor, borda, geometria seca (`TOK_RAIO_PADRAO = 0`) e hierarquia tipográfica. Nada de textura fotográfica, imitação de ilustração, gradiente roxo, efeito glass ou cards genéricos.
3. **Evolução em fatias pequenas e reversíveis:** cada fatia visual entra em commit próprio, validada com prints antes/depois (em `1366×768` e `1440×900`, incluindo teste com `--font-fallback`), suíte de testes verde, `--bench-maleta` sem regressão, save antigo intacto e aprovação do Renan na tela (incluindo conferência real em Windows/Win32).
4. **Spoiler é sagrado:** nenhum nome, lore, descrição, perícia completa ou asset secreto de personagem/item/documento pode ser exposto antes da descoberta ou desbloqueio — nem no app, nem em prints, nem em tooltips/acessibilidade.
5. **Performance é requisito:** nunca trocar cache pré-renderizado por `StretchDraw` ou recomputação pixel a pixel por frame.
6. **Nomes diretos e funcionais na interface:** termos de lore (como "Mar Negro", "Instalação", "Arquivo Classificado", "Caderno de Campo" ou codinomes decorativos) **não** viram marca nem enfeite espalhado pelas telas. Títulos, abas, cards e estados usam o nome direto da função da tela.

---

## 2. Tokens (`utokens_visual.pas`)

### 2.1 Paleta canônica (6 cores nomeadas)

| Token (função / constante) | Hex / RGB real | Papel no sistema |
|---|---|---|
| `TokChapa` (`HEX_CHAPA`) | `#16181B` (`22, 24, 27`) | Superfície metálica base de referência |
| `TokPoco` (`HEX_POCO`) | `#0C0D0F` (`12, 13, 15`) | Poço rebaixado para inputs, campos e visores escuros |
| `TokOsso` (`HEX_OSSO`) | `#D6D0C2` (`214, 208, 194`) | **Exclusivamente cor de fonte/texto claro sobre fundo escuro** (títulos, rótulos e números). **Proibido** como cor de fundo de painel, card, lista, visor, campo, botão, chip/tag ou faixa, em qualquer tamanho |
| `TokChumbo` (`HEX_CHUMBO`) | `#7C8088` (`124, 128, 136`) | Metadados neutros, divisores, barra de PS e estado clínico óbito |
| `TokSangue` (`HEX_SANGUE`) | `#9C141A` (`156, 20, 26`) | Sangue Arterial — acento principal, foco ativo, realce de silhueta na maleta, borda da visão do Mestre |
| `TokLatao` (`HEX_LATAO`) | `#8C7547` (`140, 117, 71`) | Latão Fosco — marcadores secundários, destaques de metadados/1/5 e selos discretos |

### 2.2 Constantes de geometria

| Constante | Valor | Uso |
|---|---|---|
| `TOK_RAIO_PADRAO` | `0` | Cantos secos (sem arredondamento genérico) |
| `TOK_SOMBRA_DESLOC_PX` | `2` | Deslocamento técnico padrão quando há sombra seca |

### 2.3 Tokens derivados e superfícies ativas

Os tokens abaixo partem do metal escuro neutro (`ResetarPaletaVisual`) e podem receber tingimento sutil do personagem ativo via `AplicarPaletaTemaVisual` (`IntensidadeFundo` limitada a `0.0..0.45`):

| Token | Base neutra (`ResetarPaletaVisual`) | Uso |
|---|---|---|
| `TokDarkBg` | `RGB(14, 15, 17)` (`#0E0F11`) | Fundo principal da janela e das áreas de trabalho |
| `TokSidebar` | `RGB(19, 20, 23)` (`#131417`) | Coluna lateral fixa e painéis secundários |
| `TokCard` | `RGB(27, 29, 33)` (`#1B1D21`) | Corpo de cards e blocos de seção |
| `TokCardHdr` | `RGB(35, 37, 42)` (`#23252A`) | Cabeçalho de cards e cabeçalho de listas |
| `TokWell` | `RGB(13, 14, 16)` (`#0D0E10`) | Poço de campos editáveis, listas e visores internos |
| `TokHover` | `RGB(44, 47, 53)` (`#2C2F35`) | Estado hover de botões, linhas e controles |
| `TokBorder` | `RGB(54, 57, 64)` (`#363940`) | Borda estrutural padrão (`1px`) |
| `TokBorderHi` | `RGB(80, 84, 92)` (`#50545C`) | Borda de contraste elevado (hover, divisores, destaque sutil) |
| `TokTxtPrimary` | `RGB(224, 220, 214)` (`#E0DCD6`) | Texto principal sobre superfícies escuras |
| `TokTxtMuted` | `RGB(144, 142, 146)` (`#908E92`) | Texto secundário, subtítulos e rótulos auxiliares |
| `TokTxtDim` | `RGB(96, 95, 100)` (`#605F64`) | Texto terciário, pistas e metadados discretos |
| `TokCrimson` | `TokSangue` (`#9C141A`) | Acento primário (tingível pelo tema do personagem fora do monitor vital) |
| `TokCrimsonBright` | `RGB(186, 28, 34)` (`#BA1C22`) | Acento vivo (badge `EQP`, bordas de alerta, aba ativa) |
| `TokCrimsonDark` | `RGB(58, 11, 14)` (`#3A0B0E`) | Fundo escuro de botões primários e seleções |
| `TokCrimsonText` | `RGB(198, 66, 70)` (`#C64246`) | Texto de destaque/ação em vermelho legível sobre escuro |
| `TokLataoEscuro` | `RGB(68, 56, 34)` (`#443822`) | Fundo/borda discreta de acentos em latão |

### 2.4 Tokens clínicos fixos (monitor vital e barra de VIDA)

**Regra absoluta:** estes tokens **nunca** sofrem tingimento pela cor do personagem. A identidade cromática do personagem vale no retrato e nos acentos da ficha, nunca na leitura vital.

| Token | Valor real | Uso clínico fixo |
|---|---|---|
| `TokVitalNormal` | `RGB(58, 178, 92)` (`#3AB25C`) | Traçado ECG e texto de estado estável/normal |
| `TokVitalNormalGlow` | `RGB(18, 62, 32)` (`#123E20`) | Brilho/base do traçado ECG normal |
| `TokVitalCritico` | `RGB(186, 28, 34)` (`#BA1C22`) | Traçado ECG e alerta em estado crítico |
| `TokVitalCriticoGlow` | `RGB(78, 14, 18)` (`#4E0E12`) | Brilho/base do traçado ECG crítico |
| `TokVitalMorto` | `TokChumbo` (`#7C8088`) | Linha reta (flatline) e estado óbito |
| `TokVitalMortoGlow` | `RGB(32, 34, 38)` (`#202226`) | Base da linha reta em óbito |
| `TokVitalVidaBar` | `RGB(156, 20, 26)` (`#9C141A`) | Preenchimento fixo da barra de VIDA (PV) |
| `TokVitalVidaDark` | `RGB(64, 12, 16)` (`#400C10`) | Fundo escuro da barra de VIDA e da tag `MESTRE` |

### 2.5 Tokens de compatibilidade sem semáforo (substituíram verde/ciano/azul)

Mantidos com os nomes originais de função para não quebrar referências internas, mas remapeados na Fatia 3 para a paleta sem semáforo:

| Token | Valor real atual | Papel |
|---|---|---|
| `TokSanBlue` | `#8A8F98` | Barra de Sanidade (PS) em Chumbo hachurado (sem azul) |
| `TokSanDark` | `#24272C` | Fundo da barra de Sanidade (PS) |
| `TokGreen` | `#C8C2B4` | Neutro Osso (substituiu verde neon em badges/contadores/ghost válido) |
| `TokGreenDark` | `#2D3036` | Borda/fundo neutro escuro correspondente |
| `TokCyan` | `#B0945A` | Latão claro (substituiu ciano) |
| `TokAmber` | `#B0945A` | Latão claro (item selecionado, colunas `1/5`, avisos de munição e marcações técnicas do Mestre) |

### 2.6 Tokens de estado somente leitura e Tarja de Censura

| Grupo | Token | Valor real | Uso |
|---|---|---|---|
| **Read-only** | `TokReadOnlyFundo` | `MixColorVis(TokPoco, TokChapa, 0.35)` | Fundo de campos travados na visão do jogador (atributos BASE) |
| **Read-only** | `TokReadOnlyBorda` | `MixColorVis(TokBorder, TokPoco, 0.35)` | Borda discreta de campo somente leitura |
| **Read-only** | `TokReadOnlyTexto` | `MixColorVis(TokOsso, TokChumbo, 0.22)` | Texto legível porém claramente não editável |
| **Tarja** | `TokTarjaFundo` | `RGB(6, 7, 9)` (`#060709`) | Bloco preto opaco da Tarja de Censura |
| **Tarja** | `TokTarjaBarra` | `RGB(16, 17, 21)` (`#101115`) | Barras geométricas planas de redação em áreas grandes |
| **Tarja** | `TokTarjaBorda` | `RGB(42, 44, 50)` (`#2A2C32`) | Borda fina da tarja |
| **Tarja** | `TokTarjaTexto` | `RGB(152, 148, 140)` (`#98948C`) | Rótulo técnico central (`CENSURADO`, `///`, etc.) |
| **Tarja** | `TokTarjaAcento` | `TokSangue` (`#9C141A`) | Filete lateral opcional de 2px e borda do selo central |

### 2.7 Tokens depreciados / removidos

- **`TokFolha*` e `TokVisorOsso*` (`ovs_folha_memo`):** removidos integralmente na Parte 0 (2026-12-30) após reprovação no teste real em Windows. O bege (`#D6D0C2`) foi banido de toda superfície de fundo e permanece apenas como cor de fonte (`TokOsso`).

---

## 3. Tipografia

Carregada dinamicamente em runtime a partir de `assets/fontes/` (`InicializarFontesVisuais` via `AddFontResourceExW` privado no Win32 e `fontconfig`/`Pango` no Linux/GTK2), com flag de teste `--font-fallback` (`DetectarFlagFontFallback`) que força os fallbacks nativos.

| Papel (`TFontePapel`) | Família embarcada (`assets/fontes/`) | Arquivos TTF embarcados | Fallback Win32 | Fallback Linux/GTK2 | Onde é usada |
|---|---|---|---|---|---|
| `fpDisplay` | **Barlow Condensed** | `BarlowCondensed-SemiBold.ttf`, `BarlowCondensed-Bold.ttf` | `Arial Narrow` | `DejaVu Sans Condensed` | Títulos de tela, cabeçalhos de seção/card, navegação superior, título do monitor do Mestre (`PAINEL DO MESTRE // OVS`), título de seções anatômicas |
| `fpTexto` | **Noto Sans** | `NotoSans-Regular.ttf`, `NotoSans-Bold.ttf` | `Segoe UI` | `DejaVu Sans` | Rótulos de ficha, descrições, botões, combos, listas, dossiê, anotações, nomes de itens e símbolo de rublos (`₽`, U+20BD — garantido em Win32 e GTK2) |
| `fpDado` | **Courier Prime** | `CourierPrime-Regular.ttf`, `CourierPrime-Bold.ttf` | `Courier New` | `DejaVu Sans Mono` | Valores numéricos (`1/2`, `1/5`, PV/PS, munição `12/15`, stack `x2`), rótulos técnicos da Tarja de Censura, tag `MESTRE`, coordenadas e telemetria clínica |

### Escala real de tamanhos e pesos no código

| Nível hierárquico | `Font.Height` (px) / `Font.Style` no código | Exemplos reais |
|---|---|---|
| Títulos de cabeçalho / painel | `-12` a `-13`, `[fsBold]` (`fpDisplay`) | Cabeçalhos de cards de perícias, `EQUIPAMENTOS`, `COBAIA`, `APLICAÇÃO DE DANOS`, cabeçalhos do Catálogo e Monitor do Mestre |
| Títulos de abas e blocos médios | `-11`, `[fsBold]` (`fpDisplay` / `fpTexto`) | TopNav (`01 PERÍCIAS`..`06 CLOUD`), subseções (`Anotações`, `Diário`), nome de item selecionado |
| Corpo e campos de entrada | `-10` a `-11`, `[]` ou `[fsBold]` (`fpTexto`) | Nomes de perícias (`[]`), testes de grupo (`[fsBold]`), inputs, descrições, dossiê, nomes no rodapé dos slots da maleta (`-10`, `[fsBold]`) |
| Dados numéricos e badges | `-9` a `-11`, `[fsBold]` (`fpDado`) | Badges de munição/quantidade (`-10`), `BLQ` e tarjas curtas (`-9`), selo `MESTRE` e resumo vital (`-9` a `-11`) |
| Micro-selos e marcações | `-8` a `-9`, `[]` ou `[fsBold]` | Selo `QUEBRADA` (`-8`), `EQP` (`-9`), carimbo de células `4x1` (`-9`) |

---

## 4. Materiais por tela

**Regra geral:** **metal escuro em todas as telas**, sem exceção. O teste da Fatia 6 com superfícies claras bege (`Folha` em Documentos/Dossiê e `Visor Osso` no Monitor do Mestre) foi rejeitado pelo Renan no Windows em 2026-12-30 por quebrar a "cara de sistema".

| Tela / Aba | Material de superfície | Tratamento visual e hierarquia |
|---|---|---|
| **Coluna Lateral (Retrato + Vital + Resistências + Cobaia + Aplicação de Danos)** | Metal escuro (`TokSidebar`, `TokCard`, `TokWell`) | Retrato preserva identidade cromática do personagem; Monitor Vital e barra de VIDA usam exclusivamente tokens clínicos fixos (`TokVitalNormal` / `TokVitalCritico` / `TokVitalMorto` / `TokVitalVidaBar`); barra de SAN em Chumbo hachurado (`TokSanBlue`/`TokSanDark`); seção `COBAIA` sem o campo `Potencial`; botão `Protocolo Médico` removido |
| **01 Perícias** | Metal escuro (`TokDarkBg`, `TokCard`, `TokCardHdr`) | 6 cards de grupo com cabeçalho `fpDisplay` e colunas `BASE` / `1/2` / `1/5`; campos `BASE` somente leitura (`TokReadOnly*`) na visão do jogador e editáveis na visão do Mestre; sem partículas sobre os cards |
| **02 Maleta & Equipamentos (+ Armaduras 6 Zonas)** | Metal escuro (`TokDarkBg`, bandeja rebaixada `RGB(9,10,12)`, slots `RGB(15,16,20)`) | Estrutura de grade e painel lateral preservados sem mudança estrutural (foco na legibilidade dos sprites recortados com contorno vermelho e na fluidez de drag/rotação); submodo de armaduras usa título único `Esquema Anatômico`, `Regras de Funcionamento` e nome real da zona selecionada |
| **03 Documentos** | Metal escuro (`TokDarkBg`, `TokCard`, `TokWell`) | Revertido ao escuro anterior à Fatia 6 (`Arquivos`, visor central `Efúgio RPG`, `Anotações`, `Diário`); documentos bloqueados recebem Tarja de Censura sobre o fundo escuro; sem partículas sobre o visor de documento |
| **04 Estado & Log** | Metal escuro (`TokDarkBg`, `TokCard`, `TokWell`) | Estrutura preservada sem mudança estrutural por já seguir o padrão clínico de listas e blocos (`Condições e Aflições` e `Log de Ações`) |
| **05 Catálogo** | Metal escuro (`TokDarkBg`, `TokCard`, `TokWell`) | Lista de cobaias e painel de dossiê em metal escuro (sem bloco bege); rótulo `DESCRIÇÃO` com texto literal do Discord; Tarja de Censura em habilidades/detalhes não descobertos |
| **06 Cloud / Monitor do Mestre** | Metal escuro clínico (`TokDarkBg`, `TokCard`, `TokWell`) | **Sem fundo claro/bege.** Visão do Mestre se diferencia por **faixa superior escura com tag `MESTRE`** (`TokVitalVidaDark` + borda `TokSangue` + texto `TokOsso`) e **borda externa `TokSangue`**. Cards das cobaias exibem vitais clínicos fixos (`TokVitalNormal` / `TokVitalCritico` / `TokVitalMorto` / `TokSanBlue`), nunca tintados pela cor do personagem |

---

## 5. Componentes e estados

- **Cabeçalhos de seção e cards:** faixa `TokCardHdr` com filete/borda `TokBorder` e título em `fpDisplay` negrito (`TokOsso`/`TokTxtPrimary`).
- **Inputs nativos em Poço (sem branco GTK):** no Linux/GTK2, `InicializarTemaInputsOS` injeta RC inline (`ovs_poco_base`, `ovs_poco_input`, `ovs_poco_scroll`, `ovs_poco_menu`) com `base[NORMAL] = #0C0D0F` e `text[NORMAL] = #D6D0C2`; no Win32 e pinturas manuais, usa-se `TokWell`/`TokPoco` e `DesenharMolduraPoco` (rebaixo 1px escuro topo/esquerda, 1px claro base/direita; borda `TokSangue` quando focado).
- **Trava de scroll sem foco (`TratarScrollSemFoco`):** em `TSpinEdit` e `TComboBox`, a roda do mouse **não** altera o valor se o controle não estiver focado; o evento é consumido e encaminhado ao `TScrollingWinControl` ancestral (Win32 e GTK2).
- **Estados consistentes:**
  - **Normal:** fundo `TokWell` / `TokCard`, borda `TokBorder`, texto `TokTxtPrimary` / `TokOsso`.
  - **Hover:** fundo `TokHover` (ou mistura sutil `MixColor` de `0.07` em tiles da maleta), borda `TokBorderHi` / `TokTxtMuted`, sublinhado em rótulos clicáveis de perícia.
  - **Foco:** borda `TokSangue` (`DesenharMolduraPoco(..., True)`).
  - **Selecionado:** borda dupla `TokAmber` em itens da maleta (e contorno de silhueta `+1px`), fundo `TokCrimsonDark` (`#5A1114` no GTK RC) em itens de lista/menu, indicador `TokCrimsonBright` na aba ativa.
  - **Somente leitura / Desabilitado (jogador):** atributos `BASE` travados via `PodeEditarAtributos` (somente Mestre ou modo Dev edita); visual em `TokReadOnlyFundo`, `TokReadOnlyBorda`, `TokReadOnlyTexto`, sem spin, sem digitação e sem scroll.
- **Realce de silhueta na maleta (`GerarSpriteComRealceSilhueta`):**
  - **Asset único e limpo:** 1 PNG por item em `assets/itens/`, sem borda desenhada na arte e sem PNG duplicado.
  - **Geração em runtime com cache:** `GerarSpriteComRealceSilhueta` dilata o canal alfa do PNG atrás do sprite e o resultado é cacheado em `FCacheRealceItens` (chave inclui arquivo, `DrawW×DrawH`, cor, espessura e `Rot90`, limite de 96 entradas).
  - **Configuração centralizada:** `RealceSilhuetaCor` (padrão `TokSangue` `#9C141A`) e `RealceSilhuetaEspessura` (padrão `TOK_REALCE_SILHUETA_ESP_PADRAO = 2`, intervalo `1..8`, `+1px` no item selecionado), ajustáveis via `DefinirConfigRealceSilhueta`.
  - **Escopo estrito:** aplicado **somente** na maleta/mochila (`pbMaletaPaint`, slots e preview de arrastar). Mapas/tabletop e outras telas não recebem realce.
  - **Fallback seguro:** PNG sem alfa útil (fundo opaco, `< 2%` pixels transparentes) é desenhado normalmente sem contorno (`GerouRealce = False`, `PaddingUsado = 0`).

---

## 6. Maleta e inventário

- **Fim oficial de `P` e `G`, sem escala substituta:** a classificação de tamanhos `P` e `G` foi abandonada oficialmente e **não** deve receber categorias substitutas nem tabela fechada de tamanhos. A nova escala será definida pelo Renan/Matheus "assim que der na telha" e entrará apenas como dado, sem refatoração.
- **Footprint livre por item (`Largura × Altura` em células):**
  - `TItem` (`ucore.pas`) e `TItemCatalogoOVS` (`uitens_data.pas`) armazenam diretamente `Largura` e `Altura` inteiros (sem enum fechado).
  - O painel do Mestre (`ucloud_ui.pas`: `FSeItemL` e `FSeItemA`, intervalo `1..12`) e os fluxos `+ Novo Item` / `+ Código do Mestre` (`Nome|Largura|Altura`) permitem definir qualquer footprint caso a caso.
  - Saves JSON antigos e novos gravam/lêem `'Largura'` e `'Altura'` diretamente (compatibilidade preservada).
- **Imagem fiel ao tamanho ocupado (Parte 1):**
  - `ObterBoundingBoxAlfa` e `GerarSpriteComRealceSilhueta(..., RecortarAlfa = True)` recortam automaticamente o padding transparente do PNG (pixels com `Alpha >= $2000`) antes do downscale bilinear.
  - `FCacheDimAlfaItens` (`ObterDimensoesVisiveisItem`) cacheia as dimensões recortadas por caminho de PNG uma única vez — zero varredura por frame no repaint.
  - O sprite escala preservando **100% da proporção** (sem esticar/distorcer) para preencher o footprint ocupado de ponta a ponta (ex.: `espingarda.png` passa de `384×154` para `384×71` recortado e preenche toda a caixa `4×1` e `1×4`).
  - `Pad = 2 + EspUsada`; caixas com `Altura >= 2` células (`BoxH >= 96px`) reservam a faixa de 18px do nome no rodapé; caixas de 1 linha (`4×1`) aproveitam toda a altura disponível para não encolher itens longos.
  - Rotação `90°` (`ItemDeveRotacionar90`) usa as dimensões recortadas visíveis e gira imagem + realce tanto no slot quanto no preview/ghost durante o arrastar.
  - Regra de escopo: vale apenas na maleta/mochila; não altera mapas/tabletop.

---

## 7. Tarja de Censura e anti-spoiler

- **Componente (`DesenharTarjaCensura` em `utokens_visual.pas`):** retângulo plano opaco em `TokTarjaFundo`, borda `TokTarjaBorda`, filete opcional de 2px em `TokTarjaAcento` (`TokSangue`), barras geométricas planas opcionais (`TokTarjaBarra`) em áreas grandes e rótulo técnico em `fpDado` (`TokTarjaTexto`). Sem textura fotográfica.
- **Onde é aplicada (visão do jogador):**
  1. **Documentos bloqueados (`03 Documentos`):** título na lista e área do visor cobertos pela tarja; nenhum texto real ou miniatura legível é carregado/renderizado por baixo.
  2. **Habilidades no Catálogo (`05 Catálogo`):** detalhes (descrição/custo/limite) de habilidades próprias não descobertas são substituídos por linha/tarja sem o texto real; habilidades secretas (`HabilidadesOcultasNoCatalogo` ou `EhSpoilerMestre`) exibem apenas uma única linha `■ ??? — [ CENSURADO ]` (sem vazar nem a quantidade).
  3. **Slots bloqueados na maleta (`02 Maleta`):** células marcadas em `TCobaia.SlotEstaBloqueado` desenham `DesenharTarjaCensura(..., '///', True, False)` para o jogador, sem revelar o que caberia ali.
- **Garantia anti-spoiler:** o conteúdo bloqueado **não é inserido** no controle de UI (nem em `Caption`, `Lines`, `Hint`/tooltip ou texto de acessibilidade) antes do desbloqueio. Ao desbloquear/descobrir, o conteúdo real passa a renderizar normalmente.
- **Visão do Mestre (`PodeEditarAtributos`):** vê o conteúdo real sem tarja, sinalizado com marcações discretas (`OCULTO` / `[MESTRE // SPOILER]` em textos e `BLQ` pontilhado em `TokAmber` nos slots bloqueados).
- **Campo `Potencial`:** removido da UI da ficha da cobaia (tanto para o jogador quanto para o Mestre sobre cobaias de jogadores) por ser escala de ameaça destinada a criaturas/NPCs. As funções `TCobaia.CalcularPotencialPontos` e `TCobaia.ClassificarPotencial` e a serialização tolerante de `FPotencial` permanecem guardadas em `ucore.pas` para compatibilidade com saves antigos e uso futuro no painel de criaturas/NPCs do Mestre.

---

## 8. Apresentação da cobaia (`05 Catálogo`)

Antes de o jogador assumir a ficha (`not PersonagemConfirmadoParaJogador` e fora da visão do Mestre), o painel do Catálogo exibe **exclusivamente a apresentação de escolha** equivalente aos canais `Personagens` e `Personagens-Bonus` do Discord:

1. **Identificação básica:** nome, dificuldade e barras/resumo básico (PV, SAN, movimento, armadura).
2. **Citação e `DESCRIÇÃO` literais do Discord:** rótulo `DESCRIÇÃO` (não `CONCEITO`), contendo **palavra por palavra** o texto transcrito dos canais `Personagens` e `Personagens-Bonus` do Discord (incluindo maiúsculas, pontuação e grafia originais).
   - **Proibição expressa:** nunca resumir, reescrever ou inventar "conceito curto" a partir da ficha ou da lore do Mestre — isso pode revelar o mistério central do personagem (como ocorria antes com `O Britânico`).
   - Se um personagem não possuir citação ou descrição literal no Discord (ex.: `Joshua Prado` sem citação), o campo fica vazio/oculto — nunca preenchido por inferência.
   - O nome **"O Britânico"** pode aparecer na UI; a lore secreta dele, não.
3. **Melhores perícias (Top 3):** apenas as 3 maiores perícias individuais (`FormatarPericiasParaUI`), no formato da apresentação do Discord — nunca a lista completa (`PERÍCIAS DA FICHA` fica oculta até assumir a ficha ou entrar na visão do Mestre). Personagens com perícias ocultas (ex.: `Wilhem Brew`) mantêm a censura.
4. **Habilidades (gostinho controlado):**
   - Cobaias comuns: apenas os **nomes** das habilidades próprias; descrição, custo, limite e efeito ficam censurados.
   - Cobaias com habilidades secretas na apresentação (ex.: `Talar`, `O Britânico`, `Wilhem Brew`): tarja `???` integral em linha única (`■ ??? — [ CENSURADO ]`), sem vazar nomes nem quantidade.
5. **Após assumir a ficha (ou na visão do Mestre):** ficha completa liberada normalmente (todas as perícias e demais seções), verificada estritamente pelo vínculo `FPersonagemAssumidoId` / `CobaiaPlayer.PersonagemId`.

---

## 9. Efeitos e atmosfera

- **O que foi corrigido / contido:**
  - **ECG / Monitor Vital:** corrigido o bug de traçado atravessado e de resíduo de cor do personagem em estado crítico; renderização limpa em buffer (`FBufVital`) com cores clínicas fixas.
  - **Partículas removidas de superfícies de leitura:** `FAtmosfera.Desenhar` foi removido de `01 Perícias` (`ScrollBoxPericias`) e de `03 Documentos`, eliminando os pontos espalhados sobre cards e documentos bloqueados.
  - **Onde `FAtmosfera` permanece contido hoje:** apenas no retrato da cobaia (`pbRetratoCobaiaPaint`, intensidade `0.60`) e na barra de rolagem de dados (`pnlRolagem`, intensidade `0.70`).
  - **Performance da maleta:** camada estática da maleta cacheada em `FBufMaletaFundo`, sprites recortados + realce cacheados em `FCacheRealceItens`, dimensões alfa cacheadas em `FCacheDimAlfaItens` e invalidação somente na troca real de slot (`--bench-maleta` em `~1.4–1.6 ms/paint`, `drag100 = 2 paints / 7–9 ms`).
- **Regra para futura atmosfera:** qualquer efeito atmosférico adicional entra **exclusivamente em fatia própria dedicada**, após o encerramento e aprovação das fatias visuais, sempre com medição antes/depois via `--bench-maleta` e validação em Windows (Win32).

---

## 10. Do's & Don'ts

### Do's
- **Use os tokens de `utokens_visual.pas`** (`TokChapa`, `TokPoco`, `TokOsso`, `TokChumbo`, `TokSangue`, `TokLatao`, `TokVital*`, `TokReadOnly*`, `TokTarja*`) em toda nova tela ou componente.
- **Mantenha a hierarquia tipográfica real:** `Barlow Condensed` (`fpDisplay`) em títulos/cabeçalhos, `Noto Sans` (`fpTexto`) em texto geral e `₽`, `Courier Prime` (`fpDado`) em números/dados técnicos, sempre testando também com `--font-fallback`.
- **Use nomes diretos e funcionais na interface:** títulos, abas, cards e cabeçalhos devem nomear a função real da tela (ex.: `Arquivos`, `Anotações`, `Efúgio RPG`, `Painel do Mestre`).
- **Diferencie a visão do Mestre por sinalização clínica escura** (faixa/tag `MESTRE` e borda `TokSangue`), mantendo a "cara de sistema".
- **Preserve o cache na maleta** (`FBufMaletaFundo`, `FCacheRealceItens`, `FCacheDimAlfaItens`) e valide sempre com `--bench-maleta` e suíte completa (`tests/test_ucore`).
- **Valide no Windows real (Win32)** além do Linux/GTK2 antes de dar qualquer fatia por encerrada.

### Don'ts
- **Não espalhe termos de lore como enfeite de interface:** termo de lore (ex.: "Mar Negro", "Instalação", "Arquivo Classificado", "Caderno de Campo" ou codinomes decorativos) não vira marca de janela, cabeçalho ou rótulo de painel.
- **Não persiga mockup nem textura fotográfica** — prefira a versão plana e clínica bem feita à ilustração mal imitada.
- **Não crie cores avulsas fora dos tokens** nem reintroduza semáforo verde/ciano/azul fora da leitura clínica do ECG.
- **Não use bege (`#D6D0C2` / `TokOsso`) ou cores claras como fundo de nada** — nem painel, card, lista, visor, campo, botão, chip/tag ou faixa, em qualquer tamanho. `TokOsso` é somente cor de fonte sobre fundo escuro.
- **Não invente escala de tamanhos de item** nem reintroduza `P`/`G` — footprint continua dado livre `Largura × Altura`.
- **Não vaze spoiler nem ficha completa no Catálogo:** nunca renderize conteúdo censurado por baixo da tarja (nem em tooltip/acessibilidade) e nunca gere/resuma descrição fora do texto literal do Discord.
- **Não altere o layout estrutural já aprovado** (`02 Maleta`, `04 Estado & Log`, coluna lateral) nem modifique o formato de save sem fatia própria dedicada.

---

## 11. Pendente / não implementado

Itens discutidos durante a revisão visual que **ainda não existem no código** (registrados aqui para não confundir contrato implementado com plano futuro):

1. **Controle de UI no modo Dev para cor e espessura do realce de silhueta:** a configuração centralizada já existe no código (`DefinirConfigRealceSilhueta`, padrão `TokSangue` e `2px`, faixa `1..8px`), mas ainda não há controle visual dedicado na interface do modo Dev para alterá-la em runtime.
2. **Pulso sutil animado no item selecionado da maleta:** ainda não implementado; hoje o destaque do item selecionado é estático (borda dupla `TokAmber` + espessura de silhueta `+1px`).
3. **Suporte a `reduced-motion`:** ainda não há detecção da preferência do sistema operacional ou opção manual de movimento reduzido (as tarjas de censura são atualmente estáticas).
4. **Painel de Criaturas / NPCs do Mestre com Potencial Existente:** `CalcularPotencialPontos`, `ClassificarPotencial` e `FPotencial` estão preservados em `ucore.pas`, aguardando a futura tela de gestão de criaturas/NPCs do Mestre.
5. **Fatia dedicada de atmosfera:** suspensa até aprovação final do Renan sobre o contrato visual; não iniciar sem medição de performance e teste no Windows (Win32).
6. **Validação final no Windows (Win32) das Partes 0 e 1:** os testes automatizados (`1015/0`), o benchmark da maleta e os prints de validação foram executados em Linux/GTK2; a conferência visual final no Windows real fica pendente com o Renan/Matheus.
