import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_story/app/router/app_shell.dart';
import 'package:focus_story/app/router/not_found_screen.dart';
import 'package:focus_story/core/routing/app_routes.dart';
import 'package:focus_story/features/assistant/presentation/assistant_screen.dart';
import 'package:focus_story/features/compare/presentation/compare_screen.dart';
import 'package:focus_story/features/favorites/presentation/favorites_screen.dart';
import 'package:focus_story/features/generations/presentation/generation_detail_screen.dart';
import 'package:focus_story/features/generations/presentation/timeline_screen.dart';
import 'package:focus_story/features/search/presentation/search_screen.dart';
import 'package:focus_story/features/settings/presentation/settings_screen.dart';
import 'package:focus_story/features/versions/presentation/version_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// O roteador do app, entregue pelo Riverpod.
///
/// Ser um provider (e não uma variável global) permite trocá-lo nos testes
/// com `overrides` e garante o `dispose` junto com o `ProviderScope`.
final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.timeline,
    routes: _routes,
    errorBuilder: (_, _) => const NotFoundScreen(),
  );
  ref.onDispose(router.dispose);
  return router;
});

final _routes = <RouteBase>[
  GoRoute(path: '/', redirect: (_, _) => AppRoutes.timeline),

  // Deep link curto para compartilhar uma ficha: /version/<id>.
  // Abre a ficha dentro da aba Gerações, com a barra inferior visível.
  GoRoute(
    path: '/version/:versionId',
    redirect: (_, state) =>
        AppRoutes.timelineVersion(state.pathParameters['versionId']!),
  ),

  StatefulShellRoute.indexedStack(
    builder: (_, _, navigationShell) =>
        AppShell(navigationShell: navigationShell),
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.timeline,
            builder: (_, _) => const TimelineScreen(),
            routes: [
              GoRoute(
                path: 'generation/:generationId',
                builder: (_, state) => _withValidId(
                  state.pathParameters['generationId'],
                  (id) => GenerationDetailScreen(generationId: id),
                ),
                routes: [_versionRoute()],
              ),
              _versionRoute(),
            ],
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.compare,
            builder: (_, _) => const CompareScreen(),
            routes: [_versionRoute()],
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.ask,
            builder: (_, _) => const AssistantScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.favorites,
            builder: (_, _) => const FavoritesScreen(),
            routes: [_versionRoute()],
          ),
        ],
      ),
    ],
  ),

  // Fora das abas: abrem por cima da barra inferior.
  GoRoute(path: AppRoutes.search, builder: (_, _) => const SearchScreen()),
  GoRoute(path: AppRoutes.settings, builder: (_, _) => const SettingsScreen()),
];

/// A ficha da versão aparece em várias abas. Cada aba tem a própria cópia
/// da rota, para a ficha ser empilhada na aba em que o usuário está.
GoRoute _versionRoute() => GoRoute(
  path: 'version/:versionId',
  builder: (_, state) => _withValidId(
    state.pathParameters['versionId'],
    (id) => VersionScreen(versionId: id),
  ),
);

/// Só monta a tela se o ID da URL tiver o formato esperado.
Widget _withValidId(String? id, Widget Function(String id) build) =>
    isValidContentId(id) ? build(id!) : const NotFoundScreen();
