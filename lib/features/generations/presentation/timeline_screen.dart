import 'package:focus_story/core/routing/app_routes.dart';
import 'package:focus_story/core/widgets/app_bar_actions.dart';
import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Linha do tempo das gerações (F1). Provisória até o Marco 2.
class TimelineScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appTitle),
        actions: const [SearchAction(), SettingsAction()],
      ),
      body: PlaceholderView(
        message: context.l10n.timelinePlaceholder,
        action: FilledButton(
          onPressed: () => context.go(AppRoutes.generation('mk3')),
          child: Text(context.l10n.timelineOpenExample),
        ),
      ),
    );
  }
}
