import 'package:focus_story/app/theme/app_colors.dart';
import 'package:focus_story/app/theme/focus_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Temas claro e escuro, montados a partir de [AppColors].
///
/// O [ColorScheme] parte do `fromSeed`, que calcula os papéis que não
/// definimos (containers, outline, inverse...), e o `copyWith` fixa os papéis
/// ligados à marca. Os pares de contraste são verificados por teste.
/// Decisão registrada em docs/adr/0002-tema-e-contraste.md.
abstract final class AppTheme {
  static final ThemeData dark = _build(
    scheme:
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.primaryOnDark,
          onPrimary: AppColors.navy,
          secondary: AppColors.action,
          onSecondary: AppColors.navy,
          tertiary: AppColors.accent,
          onTertiary: AppColors.black,
          surface: AppColors.navy,
          onSurface: AppColors.white,
        ),
    cardColor: AppColors.navyDeep,
    focusColors: FocusColors.dark,
  );

  static final ThemeData light = _build(
    // Sem `brightness`: o padrão do fromSeed já é claro.
    scheme: ColorScheme.fromSeed(seedColor: AppColors.primary).copyWith(
      primary: AppColors.primaryOnLight,
      onPrimary: AppColors.white,
      secondary: AppColors.action,
      onSecondary: AppColors.navy,
      tertiary: AppColors.accent,
      onTertiary: AppColors.black,
      surface: AppColors.white,
      onSurface: AppColors.navy,
    ),
    cardColor: AppColors.surfaceTint,
    focusColors: FocusColors.light,
  );

  /// Escala 32 / 24 / 20 / 16 / 14 / 12. Títulos em Poppins; corpo em Inter.
  ///
  /// Só tamanho, família e peso: cor, altura de linha e espaçamento vêm do
  /// padrão do Material 3 (o ThemeData faz o merge). Algarismos tabulares
  /// entram só no estilo da ficha técnica, não no texto corrido.
  static const _textTheme = TextTheme(
    displayLarge: _poppinsBold32,
    displayMedium: _poppinsBold32,
    displaySmall: _poppinsBold32,
    headlineLarge: _poppinsBold32,
    headlineMedium: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 24,
      fontWeight: FontWeight.w600,
    ),
    headlineSmall: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 24,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontFamily: 'Inter',
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: TextStyle(
      fontFamily: 'Inter',
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(fontFamily: 'Inter', fontSize: 16),
    bodyMedium: TextStyle(fontFamily: 'Inter', fontSize: 14),
    bodySmall: TextStyle(fontFamily: 'Inter', fontSize: 12),
    labelLarge: TextStyle(
      fontFamily: 'Inter',
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    labelMedium: TextStyle(
      fontFamily: 'Inter',
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
    labelSmall: TextStyle(
      fontFamily: 'Inter',
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
  );

  static const _poppinsBold32 = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 32,
    fontWeight: FontWeight.w700,
  );

  /// Cantos de 12 e área de toque mínima de 48 de altura em todos os botões.
  static const _buttonStyle = ButtonStyle(
    minimumSize: WidgetStatePropertyAll(Size(64, 48)),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
  );

  static ThemeData _build({
    required ColorScheme scheme,
    required Color cardColor,
    required FocusColors focusColors,
  }) {
    return ThemeData(
      colorScheme: scheme,
      textTheme: _textTheme,
      // App bar navy nos dois temas, como no topo do site de referência.
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      filledButtonTheme: const FilledButtonThemeData(style: _buttonStyle),
      outlinedButtonTheme: const OutlinedButtonThemeData(style: _buttonStyle),
      textButtonTheme: const TextButtonThemeData(style: _buttonStyle),
      elevatedButtonTheme: const ElevatedButtonThemeData(style: _buttonStyle),
      extensions: [focusColors],
    );
  }
}
