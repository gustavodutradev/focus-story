import 'package:focus_story/core/routing/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Ações da app bar das telas principais: busca e configurações.
///
/// As duas rotas ficam fora das abas, então `push` abre a tela por cima da
/// barra inferior, e o voltar retorna para a aba onde o usuário estava.
class SearchAction extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.search),
      tooltip: 'Buscar versões', // também é o rótulo lido pelo TalkBack
      onPressed: () => context.push(AppRoutes.search),
    );
  }
}

class SettingsAction extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.settings_outlined),
      tooltip: 'Configurações',
      onPressed: () => context.push(AppRoutes.settings),
    );
  }
}
