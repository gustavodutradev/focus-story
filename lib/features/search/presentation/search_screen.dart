import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:material_ui/material_ui.dart';

/// Busca e filtros (F6). Provisória até o Marco 3.
class SearchScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')),
      body: const PlaceholderView(
        message: 'Busca por nome da versão ou motor, com filtros.',
      ),
    );
  }
}
