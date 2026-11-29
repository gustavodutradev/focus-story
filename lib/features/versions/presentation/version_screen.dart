import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Ficha técnica da versão (F3). Provisória até o Marco 2.
///
/// É aberta a partir de várias abas: cada aba empilha a própria cópia.
class VersionScreen extends StatelessWidget {
  const new({required this.versionId, super.key});

  final String versionId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.versionTitle(versionId))),
      body: PlaceholderView(message: context.l10n.versionPlaceholder),
    );
  }
}
