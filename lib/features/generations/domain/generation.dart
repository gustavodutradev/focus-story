/// Uma geração do Focus. Domínio puro: sem Flutter e sem JSON.
final class Generation {
  const new({
    required this.id,
    required this.name,
    required this.yearStart,
    required this.yearEnd,
    required this.summary,
    required this.history,
    required this.milestones,
    required this.bodyStyles,
    required this.imageIds,
    required this.sourceIds,
  });

  final String id;
  final String name;
  final int yearStart;
  final int yearEnd;

  /// Uma frase, para o card da linha do tempo.
  final String summary;

  /// Texto da história, em markdown sem HTML.
  final String history;

  final List<Milestone> milestones;
  final List<BodyStyle> bodyStyles;

  /// IDs das imagens, na ordem de exibição. A primeira é a capa.
  final List<String> imageIds;

  final List<String> sourceIds;
}

/// Marco da história de uma geração (lançamento, reestilização...).
final class Milestone {
  const new({required this.year, required this.text, required this.sourceId});

  final int year;
  final String text;
  final String sourceId;
}

enum BodyStyle { hatch, sedan, wagon }
