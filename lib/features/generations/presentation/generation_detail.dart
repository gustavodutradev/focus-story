import 'package:focus_story/core/content/image_credit.dart';
import 'package:focus_story/core/content/source.dart';
import 'package:focus_story/features/generations/domain/generation.dart';

/// Tudo o que o detalhe da geração mostra, já resolvido: as imagens e as
/// fontes citadas pela geração, prontas para exibir.
final class GenerationDetail {
  const new({
    required this.generation,
    required this.images,
    required this.sources,
  });

  final Generation generation;

  /// Imagens com crédito cadastrado, na ordem da geração.
  final List<ImageCredit> images;

  /// Fontes da geração e dos marcos, sem repetição, na ordem em que
  /// aparecem no conteúdo.
  final List<Source> sources;

  /// Fonte de um marco, se estiver cadastrada.
  Source? sourceOf(Milestone milestone) =>
      sources.where((source) => source.id == milestone.sourceId).firstOrNull;
}

/// Monta o detalhe da geração [id]. `null`: a geração não existe.
///
/// Imagem sem crédito e fonte não cadastrada ficam de fora em vez de
/// quebrar a tela. O teste de integridade do conteúdo já impede os dois.
GenerationDetail? buildGenerationDetail(
  String id,
  List<Generation> generations,
  List<ImageCredit> credits,
  List<Source> sources,
) {
  final generation = generations.where((g) => g.id == id).firstOrNull;
  if (generation == null) return null;

  final creditsById = {for (final credit in credits) credit.id: credit};
  final sourcesById = {for (final source in sources) source.id: source};
  // Set literal mantém a ordem de inserção e descarta repetidos.
  final sourceIds = {
    ...generation.sourceIds,
    for (final milestone in generation.milestones) milestone.sourceId,
  };

  return GenerationDetail(
    generation: generation,
    images: [for (final imageId in generation.imageIds) ?creditsById[imageId]],
    sources: [for (final sourceId in sourceIds) ?sourcesById[sourceId]],
  );
}
