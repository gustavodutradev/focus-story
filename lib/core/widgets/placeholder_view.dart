import 'package:material_ui/material_ui.dart';

/// Mensagem centralizada com uma ação opcional: estados vazio e de erro, e
/// telas ainda não implementadas.
class PlaceholderView extends StatelessWidget {
  const new({required this.message, this.action, super.key});

  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}
