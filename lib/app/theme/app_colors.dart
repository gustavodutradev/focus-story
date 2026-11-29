import 'dart:ui' show Color;

/// Tokens de cor do app.
///
/// "Marca": cores extraídas do site de referência em 29/11/2026.
/// "Derivados": mesmo matiz da cor de marca, com luminosidade ajustada até
/// passar no WCAG AA (4,5:1 para texto normal). Os contrastes de cada par são
/// garantidos por teste em test/app/theme/contrast_test.dart.
abstract final class AppColors {
  // ---------------------------------------------------------------- Marca ---
  static const navy = Color(0xFF21222B);
  static const navyDeep = Color(0xFF1C1C28);

  /// Só para elementos que não são texto (indicadores, linha do tempo,
  /// gráficos): 3,59:1 sobre navy e 4,41:1 sobre branco. Passa no mínimo de
  /// 3:1 para componentes gráficos, mas reprova para texto normal.
  static const primary = Color(0xFF4C6BF8);
  static const primaryBright = Color(0xFF5A78FF);

  /// Fundo de ação principal, sempre com texto [navy] (6,5:1).
  /// Texto branco sobre esta cor (2,4:1) é proibido.
  static const action = Color(0xFF2DBE5E);

  /// Destaques e badges. Texto sobre ela: preto (5,89:1), não branco (3,57:1).
  static const accent = Color(0xFFFF3167);

  static const surfaceLight = Color(0xFFE7EFFC);
  static const surfaceTint = Color(0xFFD9E0FF);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);

  // ------------------------------------------------------------ Derivados ---
  /// Texto, links e `primary` do tema escuro: 4,58:1 sobre navy.
  /// Leva texto [navy] por cima (4,58:1), como manda o padrão do M3 no escuro.
  static const primaryOnDark = Color(0xFF6781F9);

  /// `primary` do tema claro: texto branco por cima (5,90:1) e texto sobre
  /// as superfícies claras (pior caso: 4,51:1 sobre [surfaceTint]).
  static const primaryOnLight = Color(0xFF2A4FF7);

  /// Ponto fraco no tema escuro: 4,51:1 sobre navy (o [accent] dá 4,43:1).
  static const weaknessOnDark = Color(0xFFFF366B);

  /// Pontos forte e fraco no tema claro: pior caso 4,57:1 e 4,51:1 sobre
  /// [surfaceTint]. O [action] dá só 2,43:1 sobre branco.
  static const strengthOnLight = Color(0xFF1B7238);
  static const weaknessOnLight = Color(0xFFCA0035);
}
