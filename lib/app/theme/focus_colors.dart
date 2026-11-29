import 'package:focus_story/app/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Cores com significado no app: pontos fortes e pontos fracos.
///
/// Ficam numa [ThemeExtension], e não soltas no código, para que um único
/// lugar defina o que "ponto forte" significa visualmente e para que a troca
/// de tema seja animada sem saltos de cor (ver [lerp]).
///
/// Cor nunca é a única pista: todo item também leva ícone e rótulo.
@immutable
class FocusColors extends ThemeExtension<FocusColors> {
  const new({required this.strength, required this.weakness});

  /// Ponto forte. Contraste >= 4,5:1 sobre as superfícies do tema.
  final Color strength;

  /// Ponto fraco. Contraste >= 4,5:1 sobre as superfícies do tema.
  final Color weakness;

  static const dark = FocusColors(
    strength: AppColors.action,
    weakness: AppColors.weaknessOnDark,
  );

  static const light = FocusColors(
    strength: AppColors.strengthOnLight,
    weakness: AppColors.weaknessOnLight,
  );

  @override
  FocusColors copyWith({Color? strength, Color? weakness}) => FocusColors(
    strength: strength ?? this.strength,
    weakness: weakness ?? this.weakness,
  );

  @override
  FocusColors lerp(FocusColors? other, double t) {
    if (other == null) return this;
    return FocusColors(
      strength: Color.lerp(strength, other.strength, t)!,
      weakness: Color.lerp(weakness, other.weakness, t)!,
    );
  }
}

/// Atalho: `context.focusColors.strength`.
extension FocusColorsContext on BuildContext {
  FocusColors get focusColors => Theme.of(this).extension<FocusColors>()!;
}
