import 'package:focus_story/core/routing/app_routes.dart';
import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Detalhe da geração (F2). Provisória até o Marco 2.
class GenerationDetailScreen extends StatelessWidget {
  const new({required this.generationId, super.key});

  final String generationId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.generationTitle(generationId))),
      body: PlaceholderView(
        message: context.l10n.generationPlaceholder,
        action: FilledButton(
          onPressed: () => context.go(
            AppRoutes.generationVersion(generationId, 'mk3-br-20-titanium'),
          ),
          child: Text(context.l10n.generationOpenExample),
        ),
      ),
    );
  }
}
