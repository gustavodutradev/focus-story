import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/content/image_credit.dart';
import 'package:focus_story/core/content/source.dart';
import 'package:focus_story/features/generations/domain/generation.dart';
import 'package:focus_story/features/generations/presentation/generation_detail.dart';

void main() {
  const generation = Generation(
    id: 'mk1',
    name: 'Mk1',
    yearStart: 2000,
    yearEnd: 2009,
    summary: '',
    history: '',
    milestones: [
      Milestone(year: 2000, text: 'a', sourceId: 'fonte-a'),
      Milestone(year: 2003, text: 'b', sourceId: 'fonte-marco'),
    ],
    bodyStyles: [BodyStyle.hatch],
    imageIds: ['foto-sem-credito', 'mk1-sedan', 'mk1-hatch'],
    sourceIds: ['fonte-a', 'fonte-b', 'fonte-inexistente'],
  );

  ImageCredit credit(String id) => ImageCredit(
    id: id,
    file: 'images/$id.jpg',
    author: 'Autor',
    license: 'CC0',
    originUrl: Uri.parse('https://example.com'),
  );

  Source source(String id) => Source(
    id: id,
    title: id,
    publisher: 'Editora $id',
    url: Uri.parse('https://example.com'),
    accessedAt: DateTime(2026, 11, 29),
  );

  final credits = [credit('mk1-hatch'), credit('mk1-sedan')];
  final sources = [source('fonte-b'), source('fonte-marco'), source('fonte-a')];

  test('geração que não existe devolve null', () {
    expect(
      buildGenerationDetail('mk9', [generation], credits, sources),
      isNull,
    );
  });

  test('imagens: só as que têm crédito, na ordem da geração', () {
    final detail = buildGenerationDetail(
      'mk1',
      [generation],
      credits,
      sources,
    )!;

    expect(
      [for (final image in detail.images) image.id],
      ['mk1-sedan', 'mk1-hatch'],
    );
  });

  test('fontes: da geração e dos marcos, sem repetir e sem inexistentes', () {
    final detail = buildGenerationDetail(
      'mk1',
      [generation],
      credits,
      sources,
    )!;

    expect(
      [for (final s in detail.sources) s.id],
      ['fonte-a', 'fonte-b', 'fonte-marco'],
    );
    expect(
      detail.sourceOf(generation.milestones.last)?.publisher,
      'Editora fonte-marco',
    );
  });
}
