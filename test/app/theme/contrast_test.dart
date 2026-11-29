import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/app/theme/app_theme.dart';
import 'package:focus_story/app/theme/focus_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Razão de contraste do WCAG 2.x entre duas cores (de 1 a 21).
double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final (hi, lo) = la > lb ? (la, lb) : (lb, la);
  return (hi + 0.05) / (lo + 0.05);
}

/// WCAG AA para texto normal. Vale para todos os pares abaixo, inclusive os
/// de ícone (que exigiriam só 3:1), para o mesmo token servir texto e ícone.
const _minimoAA = 4.5;

void main() {
  test('contrastRatio confere com valores de referência do WCAG', () {
    const branco = Color(0xFFFFFFFF);
    const preto = Color(0xFF000000);
    expect(contrastRatio(branco, preto), closeTo(21, 0.01));
    expect(contrastRatio(branco, branco), closeTo(1, 0.01));
    // Simétrica: a ordem dos argumentos não importa.
    expect(contrastRatio(preto, branco), contrastRatio(branco, preto));
  });

  // Lê as cores do tema montado, e não dos tokens: assim o teste também pega
  // um papel do ColorScheme apontando para a cor errada.
  final temas = {'escuro': AppTheme.dark, 'claro': AppTheme.light};

  for (final MapEntry(key: nome, value: theme) in temas.entries) {
    group('tema $nome', () {
      final scheme = theme.colorScheme;
      final focus = theme.extension<FocusColors>()!;
      final card = theme.cardTheme.color!;
      final appBar = theme.appBarTheme;

      final pares = <String, (Color frente, Color fundo)>{
        'onPrimary sobre primary': (scheme.onPrimary, scheme.primary),
        'onSecondary sobre secondary': (scheme.onSecondary, scheme.secondary),
        'onTertiary sobre tertiary': (scheme.onTertiary, scheme.tertiary),
        'onSurface sobre surface': (scheme.onSurface, scheme.surface),
        'onSurface sobre card': (scheme.onSurface, card),
        'primary (link) sobre surface': (scheme.primary, scheme.surface),
        'primary (link) sobre card': (scheme.primary, card),
        'ponto forte sobre surface': (focus.strength, scheme.surface),
        'ponto forte sobre card': (focus.strength, card),
        'ponto fraco sobre surface': (focus.weakness, scheme.surface),
        'ponto fraco sobre card': (focus.weakness, card),
        'texto da app bar': (appBar.foregroundColor!, appBar.backgroundColor!),
      };

      for (final MapEntry(key: descricao, value: (frente, fundo))
          in pares.entries) {
        test(descricao, () {
          final razao = contrastRatio(frente, fundo);
          expect(
            razao,
            greaterThanOrEqualTo(_minimoAA),
            reason: '$descricao: ${razao.toStringAsFixed(2)}:1',
          );
        });
      }
    });
  }
}
