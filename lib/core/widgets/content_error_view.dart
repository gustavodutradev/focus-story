import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Estado de erro ao ler o conteúdo: mensagem genérica e "Tentar de novo".
///
/// Nunca mostra o detalhe técnico do erro (caminho de arquivo, exceção):
/// ele fica no `ContentError`, para logs e testes.
class ContentErrorView extends StatelessWidget {
  const new({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return PlaceholderView(
      message: context.l10n.contentLoadError,
      action: FilledButton(
        onPressed: onRetry,
        child: Text(context.l10n.contentRetry),
      ),
    );
  }
}
