import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/content/content_loader.dart';
import 'package:focus_story/features/generations/presentation/widgets/generation_card.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/fake_content.dart';
import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra as gerações em ordem de ano', (tester) async {
    await pumpApp(
      tester,
      loader: fakeContentLoader(
        generations: [
          generationJson(id: 'mk2', name: 'Segunda', yearStart: 2008),
          generationJson(name: 'Primeira'),
        ],
      ),
    );

    expect(find.byType(GenerationCard), findsNWidgets(2));
    expect(find.text('2000–2009'), findsOneWidget);
    final primeira = tester.getTopLeft(find.text('Primeira')).dy;
    final segunda = tester.getTopLeft(find.text('Segunda')).dy;
    expect(primeira, lessThan(segunda));
  });

  testWidgets('tocar no card abre o detalhe da geração', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Geração de teste'));
    await tester.pumpAndSettle();

    // O detalhe mostra o nome da geração na app bar (a linha do tempo tem
    // "Focus Story" ali; o nome no card fica fora de cena).
    expect(find.widgetWithText(AppBar, 'Geração de teste'), findsOneWidget);
  });

  testWidgets('sem gerações mostra o estado vazio', (tester) async {
    await pumpApp(tester, loader: fakeContentLoader(generations: []));

    expect(find.text('Nenhuma geração cadastrada ainda.'), findsOneWidget);
  });

  testWidgets('conteúdo ilegível mostra erro genérico, sem detalhe técnico', (
    tester,
  ) async {
    await pumpApp(
      tester,
      loader: memoryContentLoader({
        ContentPaths.generations: '{ quebrado',
        ContentPaths.credits: '[]',
      }),
    );

    expect(
      find.text('Não foi possível carregar o conteúdo do app.'),
      findsOneWidget,
    );
    expect(find.textContaining('FormatException'), findsNothing);
    expect(find.textContaining('generations.json'), findsNothing);
  });

  testWidgets('"Tentar de novo" lê o conteúdo outra vez', (tester) async {
    final files = {
      ContentPaths.generations: '{ quebrado',
      ContentPaths.credits: '[]',
    };
    await pumpApp(tester, loader: memoryContentLoader(files));
    expect(find.text('Tentar de novo'), findsOneWidget);

    files[ContentPaths.generations] = jsonEncode([generationJson()]);
    await tester.tap(find.text('Tentar de novo'));
    await tester.pumpAndSettle();

    expect(find.byType(GenerationCard), findsOneWidget);
  });

  testWidgets('enquanto carrega, mostra o esqueleto', (tester) async {
    // Leitura que nunca termina: a tela fica no estado "carregando".
    final pending = Completer<String>();
    await pumpApp(tester, loader: (_) => pending.future, settle: false);
    await tester.pump();

    expect(find.bySemanticsLabel('Carregando as gerações'), findsOneWidget);
    expect(find.byType(GenerationCard), findsNothing);
  });
}
