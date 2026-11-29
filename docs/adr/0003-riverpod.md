# ADR 0003 — Riverpod para estado e injeção de dependência

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

O app precisa de estado compartilhado entre telas (seleção do comparador que
sobrevive à navegação, favoritos, filtros) e de injeção de dependência para
que as telas não saibam de onde vêm os dados (JSON local hoje, API amanhã).
Tudo precisa ser testável sem emulador.

## Decisão

`flutter_riverpod` 3.x, **sem geração de código** (`riverpod_generator`).
Providers e `Notifier` escritos à mão. Os providers legados (`StateProvider`,
`StateNotifierProvider`, `ChangeNotifierProvider`), que no Riverpod 3 ficam no
import `legacy.dart`, não são usados.

## Alternativas consideradas

| Opção | Prós | Contras |
|---|---|---|
| **Riverpod** | Não depende de `BuildContext`; providers trocáveis nos testes (`overrides`); erro de dependência aparece cedo | Conceitos próprios (`ref`, escopo, `autoDispose`) |
| Bloc | Eventos entram, estados saem: fluxo explícito e auditável; muito usado em empresas grandes | Mais cerimônia (evento + estado + bloc por fluxo); DI separada (`get_it` ou `RepositoryProvider`) |
| Provider | Simples, oficial por muito tempo | Depende de `BuildContext`; o próprio autor recomenda Riverpod |
| `setState` + `InheritedWidget` | Zero dependência | Não escala para estado compartilhado entre abas |
| Riverpod **com** `riverpod_generator` | Menos código repetido; padrão recomendado pela documentação | Mais uma camada de geração; esconde o que um provider é, justamente o que preciso saber explicar |

## Consequências

- O roteador já é um provider (`routerProvider`), trocável nos testes.
- `build_runner` entra no projeto só para `freezed`/`json_serializable`.
- Se o volume de providers crescer muito, migrar para o gerador é mecânico.
