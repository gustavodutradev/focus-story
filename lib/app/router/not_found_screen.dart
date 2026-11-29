import 'package:focus_story/core/routing/app_routes.dart';
import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Rota inexistente ou com ID inválido. Mensagem genérica: não repete o
/// endereço recebido na tela.
class NotFoundScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Página não encontrada')),
      body: PlaceholderView(
        message: 'O endereço aberto não existe no app.',
        action: FilledButton(
          onPressed: () => context.go(AppRoutes.timeline),
          child: const Text('Ir para o início'),
        ),
      ),
    );
  }
}
