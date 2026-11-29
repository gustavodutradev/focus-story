import 'package:focus_story/core/content/image_credit.dart';
import 'package:focus_story/features/generations/domain/generation.dart';

/// Um card da linha do tempo: a geração e a imagem de capa, se houver.
final class TimelineItem {
  const new({required this.generation, this.cover});

  final Generation generation;
  final ImageCredit? cover;
}

/// Ordena as gerações por ano de início. A capa é a primeira imagem da
/// geração que tenha crédito cadastrado: imagem sem crédito não aparece.
List<TimelineItem> buildTimeline(
  List<Generation> generations,
  List<ImageCredit> credits,
) {
  final creditsById = {for (final credit in credits) credit.id: credit};
  final sorted = [...generations]
    ..sort((a, b) => a.yearStart.compareTo(b.yearStart));
  return [
    for (final generation in sorted)
      TimelineItem(
        generation: generation,
        cover: generation.imageIds
            .map((id) => creditsById[id])
            .nonNulls
            .firstOrNull,
      ),
  ];
}
