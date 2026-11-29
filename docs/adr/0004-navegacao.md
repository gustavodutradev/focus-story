# ADR 0004 — Navegação: go_router com abas que guardam a própria pilha

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

O enunciado pede 4 abas na barra inferior, cada uma com a própria pilha
("quem está na ficha, vai a Favoritos e volta encontra a ficha"), deep links
por rota e botão voltar do Android respeitando a pilha da aba atual. Há 5
telas principais candidatas a aba: linha do tempo, busca, comparador,
favoritos e o assistente de IA.

## Decisão

- `go_router` com `StatefulShellRoute.indexedStack`: um `Navigator` por aba.
- Abas: **Gerações, Comparar, Perguntar, Favoritos**. A busca e as
  configurações ficam na app bar e abrem por cima das abas.
- A aba "Perguntar" fica com tela provisória até o assistente (Marco 5).
- A rota da ficha (`version/:versionId`) existe dentro de cada aba que leva a
  ela, para a ficha ser empilhada na aba atual.
- Deep link curto `/version/<id>` redireciona para a ficha na aba Gerações.
- IDs vindos da URL são validados (`isValidContentId`) antes de montar a tela;
  ID inválido ou rota inexistente mostram "Página não encontrada".
- Caminhos centralizados em `core/routing/app_routes.dart`, para as telas
  navegarem sem importar o roteador (dependência: app → features → core).

## Alternativas consideradas

| Opção | Por que não |
|---|---|
| `Navigator` 2.0 direto | Muito código para abas com pilha própria e deep links |
| `auto_route` | Bom, mas depende de geração de código; `go_router` é mantido pelo time do Flutter |
| Busca como aba | Deixaria a IA sem entrada visível; a busca funciona bem como ação global |
| Ficha só no nível raiz | Abriria por cima da barra inferior e perderia a pilha por aba |

## Consequências

- Deep links precisam de `intent-filter` no Android para abrir o app de fora;
  isso entra junto com o compartilhamento da ficha.
- A aba de IA aparece na demo antes de existir; a tela provisória diz isso.
