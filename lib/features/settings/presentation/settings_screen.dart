import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:material_ui/material_ui.dart';

/// Configurações: tema e fontes e créditos (F8). Provisória.
class SettingsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: const PlaceholderView(
        message: 'Tema do app e a lista de fontes e créditos.',
      ),
    );
  }
}
