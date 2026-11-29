import 'package:focus_story/core/widgets/app_bar_actions.dart';
import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// "Pergunte ao Focus" (extra E1). Provisória até o Marco 5.
class AssistantScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.askTitle),
        actions: const [SearchAction(), SettingsAction()],
      ),
      body: PlaceholderView(message: context.l10n.askPlaceholder),
    );
  }
}
