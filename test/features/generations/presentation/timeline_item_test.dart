import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/content/image_credit.dart';
import 'package:focus_story/features/generations/domain/generation.dart';
import 'package:focus_story/features/generations/presentation/timeline_item.dart';

void main() {
  Generation generation(String id, int yearStart, List<String> imageIds) =>
      Generation(
        id: id,
        name: id,
        yearStart: yearStart,
        yearEnd: yearStart + 5,
        summary: '',
        history: '',
        milestones: const [],
        bodyStyles: const [BodyStyle.hatch],
        imageIds: imageIds,
        sourceIds: const [],
      );

  ImageCredit credit(String id) => ImageCredit(
    id: id,
    file: 'images/$id.jpg',
    author: 'Autor',
    license: 'CC0',
    originUrl: Uri.parse('https://example.com'),
  );

  test('ordena por ano de início', () {
    final items = buildTimeline([
      generation('mk2', 2008, []),
      generation('mk1', 2000, []),
    ], []);

    expect([for (final item in items) item.generation.id], ['mk1', 'mk2']);
  });

  test('a capa é a primeira imagem que tem crédito', () {
    final items = buildTimeline(
      [
        generation('mk1', 2000, ['sem-credito', 'mk1-sedan', 'mk1-hatch']),
      ],
      [credit('mk1-hatch'), credit('mk1-sedan')],
    );

    expect(items.single.cover?.id, 'mk1-sedan');
  });

  test('geração sem imagem com crédito fica sem capa', () {
    final items = buildTimeline([
      generation('mk1', 2000, ['sem-credito']),
    ], []);

    expect(items.single.cover, isNull);
  });
}
