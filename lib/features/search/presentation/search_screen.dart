import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Busca e filtros (F6). Provisória até o Marco 3.
class SearchScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.searchTitle)),
      body: PlaceholderView(message: context.l10n.searchPlaceholder),
    );
  }
}
