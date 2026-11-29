import 'package:focus_story/core/widgets/app_bar_actions.dart';
import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:material_ui/material_ui.dart';

/// Comparador de versões (F5). Provisório até o Marco 3.
class CompareScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comparar'),
        actions: const [SearchAction(), SettingsAction()],
      ),
      body: const PlaceholderView(
        message: 'Escolha de 2 a 3 versões para comparar lado a lado.',
      ),
    );
  }
}
