import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/content/content_loader.dart';
import 'package:focus_story/core/routing/app_routes.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/fake_content.dart';
import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra anos, carrocerias, história, marcos e fontes', (
    tester,
  ) async {
    await pumpApp(tester, location: AppRoutes.generation('mk1'));

    expect(find.widgetWithText(AppBar, 'Geração de teste'), findsOneWidget);
    expect(find.text('2000–2009'), findsOneWidget);
    expect(find.text('Hatch'), findsOneWidget);
    expect(find.text('Sedã'), findsOneWidget);
    expect(find.text('História.'), findsOneWidget);
    expect(find.text('Lançamento.'), findsOneWidget);
    expect(find.text('Fonte: Editora de teste'), findsOneWidget);
    expect(find.text('Artigo de teste'), findsOneWidget);
    expect(find.text('Acesso em 29/11/2026'), findsOneWidget);
  });

  testWidgets('títulos de seção são cabeçalhos para o leitor de tela', (
    tester,
  ) async {
    await pumpApp(tester, location: AppRoutes.generation('mk1'));

    for (final title in ['História', 'Marcos', 'Fontes']) {
      expect(
        tester.getSemantics(find.text(title)),
        isSemantics(label: title, isHeader: true),
        reason: title,
      );
    }
  });

  testWidgets('galeria passa de foto e anuncia a posição', (tester) async {
    await pumpApp(
      tester,
      location: AppRoutes.generation('mk1'),
      loader: fakeContentLoader(
        generations: [
          generationJson(imageIds: ['mk1-hatch', 'mk1-sedan']),
        ],
        credits: [
          creditJson(),
          creditJson(id: 'mk1-sedan', file: 'images/mk1-sedan.jpg'),
        ],
      ),
    );

    expect(find.bySemanticsLabel('Foto 1 de 2'), findsOneWidget);
    await tester.drag(find.byType(PageView), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Foto 2 de 2'), findsOneWidget);
  });

  testWidgets('sem imagens, não mostra galeria', (tester) async {
    await pumpApp(tester, location: AppRoutes.generation('mk1'));

    expect(find.byType(PageView), findsNothing);
  });

  testWidgets('ID válido que não está no conteúdo mostra aviso', (
    tester,
  ) async {
    await pumpApp(tester, location: AppRoutes.generation('mk9'));

    expect(find.text('Esta geração não existe no app.'), findsOneWidget);
  });

  testWidgets('fontes ilegíveis mostram o erro genérico', (tester) async {
    await pumpApp(
      tester,
      location: AppRoutes.generation('mk1'),
      loader: memoryContentLoader({
        ContentPaths.generations: '[]',
        ContentPaths.credits: '[]',
        ContentPaths.sources: '{ quebrado',
      }),
    );

    expect(
      find.text('Não foi possível carregar o conteúdo do app.'),
      findsOneWidget,
    );
    expect(find.text('Tentar de novo'), findsOneWidget);
  });
}
