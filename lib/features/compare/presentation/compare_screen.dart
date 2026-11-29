import 'package:focus_story/core/widgets/app_bar_actions.dart';
import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Comparador de versões (F5). Provisório até o Marco 3.
class CompareScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.compareTitle),
        actions: const [SearchAction(), SettingsAction()],
      ),
      body: PlaceholderView(message: context.l10n.comparePlaceholder),
    );
  }
}
