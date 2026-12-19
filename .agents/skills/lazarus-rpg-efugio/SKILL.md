---
name: lazarus-rpg-efugio
description: Use when working on the sistema-rpg-lazarus / Efúgio (OVS) Lazarus-FreePascal project, especially persistence, character sheets/catalog, inventory, dice/tests, damage/sanity, portraits/themes, Firebase cloud sync, balancing, or lore-derived data. Enforces save compatibility, spoiler separation, non-regression rules, and vocabulary-first explanations for Renan.
---

# Lazarus RPG Efúgio (OVS)

Estado de referência: 19/12/2026, branch `fix/ovs-baseline-persistence`,
commit `5395432`. Se o repo divergir disso, o repo manda — atualize esta
skill em vez de seguir a versão velha.

## Stack e compatibilidade
- Desktop **Lazarus 3.0 / Free Pascal 3.2.2**. Compatibilidade obrigatória
  **Win32 + Linux/GTK2**.
- Nunca assumir Delphi, VCL, FireDAC, DUnitX ou métodos anônimos. Usar
  equivalentes LCL/FPC e dizer quando um padrão Delphi precisa de adaptação.

## Arquitetura atual (não é mais monolítica)
- `uprincipal.pas` — formulário principal (`TForm1`), UI tática (maleta
  estilo RE4, barra de perícias, batimento cardíaco suave 40 FPS com
  offscreen `TBitmap`, barra lateral com retrato circular).
  **Não editar `uprincipal.lfm` sem necessidade.**
- `ucore.pas` — domínio (`TCobaia`), perícias, armaduras, condições,
  documentos, inventário em grade e persistência JSON `.rpg`
  (`schemaVersion` atual com retrocompatibilidade v1).
- `upersonagens_catalogo.pas` — catálogo, `TPersonagemTemplate`,
  `TEscolhaMesa`, regras de trava/morte/bônus e `AplicarEmCobaia`.
- `upersonagens_data.pas` — base de fábrica dos **15 personagens
  selecionáveis** (não criáveis pelo jogador). Não editar para balancear:
  balanceamento vai no override externo.
- `ucatalogo_ui.pas` — aba **05 CATÁLOGO** (`TPanelCatalogoOVS`), filtros,
  dossiê, escolha com confirmação e ocultação de campos secretos/mestre.
- `uretrato_ui.pas` — retratos circulares RGBA com fallback/placeholder.
- `utemas_personagem.pas` — temas dinâmicos e partículas por personagem,
  desenhadas **atrás** do retrato com
  `SaveDC`/`IntersectClipRect`/`RestoreDC`.
- `ucloud.pas` + `ucloud_ui.pas` — **Firebase Auth + Cloud Firestore**
  (login Google, sincronização de mesa/fichas/rolagens, códigos únicos de
  itens para evitar duplicação e revisão de retrato).
- `ubalanceamento.pas` — override permanente em
  `<exe>/dados/balanceamento.json`, mantendo `upersonagens_data.pas`
  intacto como base de fábrica.
- **Modo Dev oculto** — 3 cliques rápidos em `VITAL // OVS` com senha
  mascarada: libera troca livre/campos ocultos no catálogo e mostra
  **`Salvar Base [DEV]`** na barra de perícias para gravar balanceamento
  direto em `dados/balanceamento.json`. É a exceção explícita à ocultação
  de campos secretos; não expor esse caminho na UI normal do jogador.

## Regras de não-regressão (já resolvido — não quebrar de novo)
- `SanidadeAtual` e `SanidadeMax` preservados separadamente no save/load.
- Grupo `Int.*` (`Aparencia`, `Intimidar`, `Labia`, `TesteInterpessoal`)
  salvo e carregado corretamente.
- Imagens relativas de itens e documentos persistem, com placeholder
  quando ausentes — nunca apagar o dado por falta do arquivo.
- Carregamento transacional: JSON inválido/corrompido não apaga a ficha
  em memória.
- Compatibilidade com fichas legadas v1.
- Regras do Firestore (`firestore.rules`) auditadas em **5/5** e publicadas
  no banco da nuvem. Arquivos sensíveis fora do Git via `.gitignore`:
  `.firebaserc`, `firebase-applet-config.json`, `firestore.rules` e
  `docs_local/`.

## Persistência
- Não quebrar compatibilidade retroativa de saves `.rpg` nem de
  `dados/balanceamento.json`. Nunca renomear chave em silêncio; migrar
  explicitamente com `schemaVersion`.
- Toda mudança em persistência exige roundtrip testado em
  `tests/test_ucore.lpr` (salvar → carregar → comparar), incluindo save
  legado v1 quando a mudança tocar formato antigo.
- Assets ao lado do executável, caminhos relativos, resolver a partir da
  pasta do executável e depois da pasta da ficha, placeholder se faltar.

## Testes e verificação
- Não usar DUnitX. Também **não** usar FPCUnit hoje: a suíte ativa é
  **`tests/test_ucore.lpr`** (`tests/test_ucore.lpi`), compilada com
  `lazbuild`.
- Comando padrão de verificação:
  `lazbuild rpg.lpi && lazbuild tests/test_ucore.lpi && ./tests/test_ucore`
- Estado de referência: **376 assertions | 0 failures**. Mudança que
  derrube assertion ou reduza a contagem sem justificativa não está pronta.
- Não commitar binários compilados (`rpg`, `tests/test_ucore`) nem
  segredos/configs Firebase.

## Lore e dados do Efúgio
- Fontes de lore podem se contradizer (OneNote vs Discord). Marcar
  lacunas e contradições; nunca corrigir em silêncio, fundir versões ou
  inventar valores, descrições ou dados de personagem.
- Valor oculto/desconhecido continua desconhecido (ausente/nulo com nota),
  nunca zero.
- Material secreto/de mestre nunca aparece nas telas do jogador; o
  **Modo Dev** é a única exceção explícita.
- Personagens pré-criados são selecionáveis e depois ligados a
  jogador/mesa, não criados pelo jogador.

## Modo de trabalho
- Fatias pequenas, parando para aprovação do Renan nas fronteiras que ele
  definir. Não pular para combate, rede/mestre ou reescrita quando a fatia
  atual é outra.
- Regra de negócio fora dos handlers de botão ao tocar no código, sem
  refatorar formulário não relacionado na mesma mudança.
- Commits curtos e descritivos, seguindo a convenção do repo. Fato
  separado de suposição.

## Explicando para o Renan
- A lógica e as regras de negócio dele são fortes; a lacuna é vocabulário.
  Nomear primeiro o componente/propriedade/evento/método, depois mostrar o
  menor código que usa aquilo, e deixar ele completar a lógica quando
  quiser aprender.
