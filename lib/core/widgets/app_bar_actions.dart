import 'package:focus_story/core/routing/app_routes.dart';
import 'package:focus_story/l10n/l10n.dart';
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
      // O tooltip também é o rótulo lido pelo TalkBack.
      tooltip: context.l10n.actionSearch,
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
      tooltip: context.l10n.actionSettings,
      onPressed: () => context.push(AppRoutes.settings),
    );
  }
}
