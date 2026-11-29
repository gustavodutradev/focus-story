import 'package:focus_story/core/content/json_object.dart';
import 'package:focus_story/features/generations/domain/generation.dart';

/// Converte um item de `generations.json` em [Generation].
///
/// Fica na camada de dados, e não no modelo: o domínio não sabe que o
/// conteúdo vem em JSON. Trocar a origem (uma API, por exemplo) muda só
/// esta camada.
Generation generationFromJson(JsonObject json) => Generation(
  id: json.id('id'),
  name: json.string('name'),
  yearStart: json.integer('yearStart'),
  yearEnd: json.integer('yearEnd'),
  summary: json.string('summary'),
  history: json.string('history'),
  milestones: [
    for (final milestone in json.objects('milestones'))
      Milestone(
        year: milestone.integer('year'),
        text: milestone.string('text'),
        sourceId: milestone.id('sourceId'),
      ),
  ],
  bodyStyles: [
    for (final (index, value) in json.strings('bodyStyles').indexed)
      _bodyStyle(value, '${json.path}.bodyStyles[$index]'),
  ],
  imageIds: json.strings('imageIds'),
  sourceIds: json.strings('sourceIds'),
);

BodyStyle _bodyStyle(String value, String path) =>
    BodyStyle.values.asNameMap()[value] ??
    (throw FormatException('$path: carroceria desconhecida'));
