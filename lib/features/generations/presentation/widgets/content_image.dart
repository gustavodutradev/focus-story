import 'package:focus_story/core/content/image_credit.dart';
import 'package:material_ui/material_ui.dart';

/// Imagem do conteúdo em 16:9, cortada para preencher o espaço.
///
/// Se o arquivo não carregar, mostra um ícone no mesmo tamanho: o layout
/// não pula. A imagem não é lida pelo leitor de tela; quem a usa já tem um
/// texto que diz o que ela mostra.
class ContentImage extends StatelessWidget {
  const new({required this.credit, super.key});

  final ImageCredit credit;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Image.asset(
        credit.assetPath,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => const _ImageFallback(),
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Icon(
        Icons.directions_car_outlined,
        size: 48,
        color: scheme.onSurfaceVariant,
      ),
    );
  }
}
