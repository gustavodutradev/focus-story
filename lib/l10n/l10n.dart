import 'package:focus_story/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

export 'package:focus_story/l10n/app_localizations.dart';

/// Atalho: `context.l10n.appTitle`.
extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
