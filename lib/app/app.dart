import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_story/app/router/app_router.dart';
import 'package:focus_story/app/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class FocusStoryApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // themeMode omitido: o padrão (ThemeMode.system) segue o sistema.
    return MaterialApp.router(
      title: 'Focus Story',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
