import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/content/content_loader.dart';
import 'package:focus_story/core/errors/app_error.dart';
import 'package:focus_story/core/result.dart';
import 'package:focus_story/features/generations/data/generations_repository.dart';
import 'package:focus_story/features/generations/domain/generation.dart';

import '../../../helpers/fake_content.dart';

void main() {
  Future<Result<List<Generation>>> fetch(String generationsFile) =>
      GenerationsRepository(
        memoryContentLoader({ContentPaths.generations: generationsFile}),
      ).fetchAll();

  /// Falha com um [ContentError] cujo detalhe contém [detail].
  Matcher isFailure(String detail) => isA<Failure<List<Generation>>>().having(
    (failure) => failure.error,
    'error',
    isA<ContentError>().having((e) => e.detail, 'detail', contains(detail)),
  );

  test('converte as gerações do arquivo', () async {
    final result = await fetch(jsonEncode([generationJson()]));

    final generation = (result as Success<List<Generation>>).value.single;
    expect(generation.id, 'mk1');
    expect(generation.yearStart, 2000);
    expect(generation.bodyStyles, [BodyStyle.hatch, BodyStyle.sedan]);
    expect(generation.milestones.single.year, 2000);
  });

  test('JSON malformado vira falha, não exceção', () async {
    expect(await fetch('{ isso não é json'), isFailure(''));
  });

  test('arquivo que não é uma lista vira falha', () async {
    expect(await fetch('{}'), isFailure('esperada uma lista'));
  });

  test('campo com tipo errado vira falha com o caminho do campo', () async {
    final json = generationJson()..['yearStart'] = '2000';

    expect(
      await fetch(jsonEncode([json])),
      isFailure('generations.json[0].yearStart'),
    );
  });

  test('carroceria desconhecida vira falha', () async {
    final json = generationJson()..['bodyStyles'] = ['conversivel'];

    expect(await fetch(jsonEncode([json])), isFailure('bodyStyles[0]'));
  });

  test('arquivo ausente vira falha', () async {
    final repository = GenerationsRepository(memoryContentLoader({}));

    expect(await repository.fetchAll(), isFailure('não encontrado'));
  });
}
