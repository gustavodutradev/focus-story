# Uso de IA no projeto

Registro de onde a IA ajudou, onde errou e como cada saída foi validada.
Ferramenta principal: Claude (Anthropic), como par de programação e revisor.

## Regras que sigo

- Todo número da ficha técnica é conferido na fonte original, nunca aceito da IA.
- Versões de pacotes vêm do `pub add` / pub.dev, não de memória (da IA ou minha).
- Código gerado passa por `flutter analyze`, testes e revisão de segurança antes do merge.

## Registro

| Data | Etapa | O que a IA fez | Problema encontrado | Como validei |
|---|---|---|---|---|
| 2026-11-29 | Setup | Roteiro de instalação e configuração inicial | O conhecimento padrão de modelos usa `package:flutter/material.dart`, obsoleto no Flutter 3.50 (substituído por `material_ui`) | Release notes e guia de migração oficiais do Flutter 3.50; `dart fix --code=migrate_design_widgets` |
| 2026-11-29 | Setup | Código de exemplo de widgets | Construtores declarados com o nome da classe (`MainApp(...)`); o Dart 3.14 com very_good_analysis 11 prefere `new(...)` | `flutter analyze` (`unnecessary_type_name_in_constructor`) + `dart fix --apply` |
| 2026-11-29 | Tema | Cálculo de contraste de todos os pares de cor e tokens derivados | O enunciado (escrito com apoio de IA) checou o contraste dos botões, mas indicava `primary` para links sobre navy (3,59:1) e o verde da marca como ponto forte no tema claro (2,43:1) | Fórmula de luminância do WCAG em script; regra virou teste automatizado (`contrast_test.dart`) |
| 2026-11-29 | Navegação | Testes de widget da navegação | Usou `tester.pageBack()`, que procura o `BackButton` do Material embutido no SDK; com `material_ui` a AppBar cria outra classe de mesmo nome e o teste falhou | `flutter test` local; troca por `tester.tap(find.byType(BackButton))` com o tipo do `material_ui` |
| 2026-11-29 | Conteúdo | Levantamento das fichas técnicas do Focus vendido no Brasil | Quase tudo veio de agregadores, fora da prioridade de fontes do enunciado; o iCarros cadastra o Mk2 hatch com medidas do Mk1 (4174 mm / 2615 mm); o torque do 1.6 Ti-VCT aparece com três valores diferentes em três fontes | Cruzamento entre fontes; divergências registradas; nenhum número entra sem fonte (teste do conteúdo) |
| 2026-11-29 | Detalhe da geração | Correção do import de `FutureProviderFamily`, que o `dart fix` tinha puxado de `package:riverpod/src/...` | A IA afirmou, sem conferir, que `flutter_riverpod.dart` exportava a classe; no Riverpod 3 ela fica em `package:flutter_riverpod/misc.dart`. O `flutter analyze` acusou `undefined_class` | Código-fonte do pacote na tag `riverpod-v3.5.0` (`lib/misc.dart`) |
