import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_story/app/router/app_router.dart';
import 'package:focus_story/app/theme/app_theme.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class FocusStoryApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // themeMode omitido: o padrão (ThemeMode.system) segue o sistema.
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      // Lista montada à mão, e não `AppLocalizations.localizationsDelegates`:
      // no Flutter 3.50 a lista gerada ainda usa os delegates obsoletos do
      // flutter_localizations, que falham em locales que não são inglês
      // (flutter/flutter#191072). Os de material_ui vêm pelo import acima.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
