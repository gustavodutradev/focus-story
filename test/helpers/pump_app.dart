import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/app/app.dart';
import 'package:focus_story/app/router/app_router.dart';
import 'package:focus_story/core/content/content_loader.dart';
import 'package:focus_story/core/content/content_providers.dart';

import 'fake_content.dart';

/// Sobe o app real (tema + roteador) com o conteúdo de [loader] (por
/// padrão, o conteúdo fictício de [fakeContentLoader]) e, se pedido,
/// navega para [location].
Future<ProviderContainer> pumpApp(
  WidgetTester tester, {
  String? location,
  ContentLoader? loader,
  bool settle = true,
}) async {
  final container = ProviderContainer(
    overrides: [
      contentLoaderProvider.overrideWithValue(loader ?? fakeContentLoader()),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const FocusStoryApp(),
    ),
  );
  if (location != null) container.read(routerProvider).go(location);
  if (settle) await tester.pumpAndSettle();
  return container;
}
