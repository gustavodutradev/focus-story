import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/routing/app_routes.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

Finder tab(String label) => find.widgetWithText(NavigationDestination, label);

/// Detalhe da geração aberto: o nome dela no título da app bar.
Finder generationDetail() => find.widgetWithText(AppBar, 'Geração de teste');

void main() {
  testWidgets('abre na aba Gerações com as 4 abas', (tester) async {
    await pumpApp(tester);

    expect(find.byType(NavigationBar), findsOneWidget);
    for (final label in ['Gerações', 'Comparar', 'Perguntar', 'Favoritos']) {
      expect(tab(label), findsOneWidget, reason: label);
    }
    expect(find.text('Geração de teste'), findsOneWidget);
  });

  testWidgets('cada aba guarda a própria pilha', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Geração de teste'));
    await tester.pumpAndSettle();
    expect(generationDetail(), findsOneWidget);

    await tester.tap(tab('Favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Suas versões favoritas aparecem aqui.'), findsOneWidget);

    await tester.tap(tab('Gerações'));
    await tester.pumpAndSettle();
    expect(generationDetail(), findsOneWidget);
  });

  testWidgets('tocar na aba atual volta para a raiz dela', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Geração de teste'));
    await tester.pumpAndSettle();

    await tester.tap(tab('Gerações'));
    await tester.pumpAndSettle();

    expect(generationDetail(), findsNothing);
    expect(find.text('Geração de teste'), findsOneWidget);
  });

  testWidgets('deep link /version/<id> abre a ficha dentro das abas', (
    tester,
  ) async {
    await pumpApp(tester, location: '/version/mk3-br-20-titanium');

    expect(find.text('Versão mk3-br-20-titanium'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('ID inválido na URL mostra "não encontrada"', (tester) async {
    await pumpApp(tester, location: '/version/Mk3_INVALIDO');

    expect(find.text('Página não encontrada'), findsOneWidget);
    expect(find.textContaining('Mk3_INVALIDO'), findsNothing);
  });

  testWidgets('rota desconhecida mostra "não encontrada"', (tester) async {
    await pumpApp(tester, location: '/nao-existe');

    expect(find.text('Página não encontrada'), findsOneWidget);
  });

  testWidgets('busca abre por cima das abas e o voltar retorna', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.byTooltip('Buscar versões'));
    await tester.pumpAndSettle();
    expect(find.text('Buscar'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    // Não usar tester.pageBack(): ele procura o BackButton do Material
    // embutido no SDK, e a AppBar do material_ui cria o BackButton do pacote
    // (classe diferente, mesmo nome). Este `BackButton` vem do material_ui.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('voltar do sistema (Android) desce a pilha da aba atual', (
    tester,
  ) async {
    // O detalhe ainda não lista versões (F3): o endereço aninhado monta a
    // pilha geração > ficha de uma vez, como um deep link faria.
    await pumpApp(
      tester,
      location: AppRoutes.generationVersion('mk1', 'mk1-teste'),
    );
    expect(find.text('Versão mk1-teste'), findsOneWidget);

    // Mesmo caminho do botão voltar do Android: o sistema pede um "pop" ao
    // roteador, que repassa ao Navigator da aba atual.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(generationDetail(), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Geração de teste'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
