# ADR 0001 — very_good_analysis como conjunto de lints

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

O enunciado exige `flutter analyze` sem avisos no CI. O `flutter create` traz o
`flutter_lints`, o conjunto mínimo recomendado pelo time do Flutter. O projeto é
desenvolvido por uma pessoa só, sem revisor: o analisador é a primeira revisão
de código que acontece.

## Decisão

Usar `very_good_analysis` (Very Good Ventures), com uma exceção:
`public_member_api_docs` desligada, porque o projeto é um app e não uma
biblioteca publicada.

## Alternativas consideradas

| Opção | Prós | Contras |
|---|---|---|
| `flutter_lints` | Padrão oficial, poucos avisos | Permissivo: não exige `const`, aceita chamadas dinâmicas |
| `very_good_analysis` | Estrito (`strict-casts`, `strict-inference`, `strict-raw-types`), muito usado no mercado | Mais avisos para tratar; regras novas a cada versão maior |
| Conjunto próprio | Controle total | Manutenção manual; sem referência externa |

## Consequências

- Erros de tipo e `dynamic` implícito aparecem na análise, não em produção.
- `prefer_const_constructors` evita rebuilds desnecessários de widgets.
- Atualizar o pacote pode trazer regras novas: tratar como tarefa própria,
  não misturar com feature.
