import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/content/credits_repository.dart';
import 'package:focus_story/core/content/image_credit.dart';
import 'package:focus_story/core/result.dart';
import 'package:focus_story/features/generations/data/generations_repository.dart';
import 'package:focus_story/features/generations/domain/generation.dart';
import 'package:focus_story/features/generations/presentation/timeline_item.dart';

import '../helpers/fake_content.dart';

/// O schema garante o formato do conteúdo; este teste garante que o código
/// do app consegue ler o conteúdo real. Os dois precisam concordar.
void main() {
  test('o app lê o conteúdo empacotado e toda geração tem capa', () async {
    final generations = await const GenerationsRepository(fileContentLoader)
        .fetchAll();
    final credits = await const CreditsRepository(fileContentLoader).fetchAll();

    expect(generations, isA<Success<List<Generation>>>());
    expect(credits, isA<Success<List<ImageCredit>>>());

    final timeline = buildTimeline(
      (generations as Success<List<Generation>>).value,
      (credits as Success<List<ImageCredit>>).value,
    );
    for (final item in timeline) {
      expect(item.cover, isNotNull, reason: item.generation.id);
    }
  });
}
