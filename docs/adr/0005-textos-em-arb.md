# ADR 0005 — Textos em arquivos ARB (pt-BR) com gen-l10n

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

O enunciado exige textos em pt-BR via arquivos ARB e nenhum texto fixo em
widget. Fazer isso antes das telas reais evita uma migração maior depois.

## Decisão

- `gen-l10n` oficial (`flutter_localizations` + `intl`), com `app_pt.arb`
  como template e `nullable-getter: false` (sem `!` nas telas).
- Atalho `context.l10n` em `lib/l10n/l10n.dart`.
- Os arquivos gerados (`app_localizations*.dart`) **não são versionados**:
  são recriados a cada `flutter pub get` e excluídos do analisador.
- A lista de `localizationsDelegates` é montada à mão com
  `GlobalMaterialLocalizations.delegates` do `material_ui`. A lista gerada
  (`AppLocalizations.localizationsDelegates`) ainda usa os delegates
  obsoletos do `flutter_localizations` no Flutter 3.50 e falha em locales que
  não são inglês (flutter/flutter#191072).
- `flutter_localizations` não é importado no código do app (só no gerado):
  importá-lo junto com `material_ui` causa `ambiguous_import`.
- Locale suportado: `pt`. Um aparelho em outro idioma cai no português.

## Alternativas consideradas

| Opção | Por que não |
|---|---|
| Strings em constantes Dart | Sem pluralização ICU nem formatação por locale; foge do requisito |
| Pacotes de terceiros (`easy_localization`, `slang`) | Mais uma dependência; o oficial resolve |
| Versionar os arquivos gerados | Diffs barulhentos e risco de ficarem fora de sincronia com o ARB |
| Usar `AppLocalizations.localizationsDelegates` | Bug conhecido no 3.50 (acima) |

## Consequências

- Todo texto novo nasce no ARB, com `description` para dar contexto.
- O CI precisa rodar `flutter pub get` antes do `analyze` (já é o padrão).
- Quando a issue for resolvida, a lista manual pode voltar a ser a gerada.
