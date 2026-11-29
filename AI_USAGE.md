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
