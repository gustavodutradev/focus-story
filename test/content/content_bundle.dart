import 'dart:convert';
import 'dart:io';

import 'package:json_schema/json_schema.dart';

/// Objeto JSON decodificado.
typedef Json = Map<String, Object?>;

/// Reúne os arquivos de conteúdo num objeto só, no formato do schema.
/// Os caminhos são relativos à raiz do projeto (onde o `flutter test` roda).
Json loadContentBundle() => {
  'generations': _readJson('assets/content/generations.json'),
  'versions': _readJson('assets/content/versions.json'),
  'procons': _readJson('assets/content/procons.json'),
  'sources': _readJson('assets/content/sources.json'),
  'credits': _readJson('assets/images/credits.json'),
};

Object? _readJson(String path) => jsonDecode(File(path).readAsStringSync());

/// Erros de formato apontados pelo JSON Schema. Lista vazia: válido.
List<String> schemaErrors(Json bundle) {
  // `!`: o schema é um arquivo do projeto; se ele sumir, o teste deve quebrar.
  final schema = JsonSchema.create(_readJson('schemas/content.schema.json')!);
  final result = schema.validate(bundle, validateFormats: true);
  return [for (final error in result.errors) error.toString()];
}

/// Campos da ficha técnica com valor e sem fonte: a regra "nenhum dado
/// inventado". O schema já a garante; esta função a deixa explícita e é o
/// que o teste principal do conteúdo verifica.
List<String> specValuesWithoutSource(Json bundle) {
  final errors = <String>[];
  for (final version in _items(bundle, 'versions')) {
    final specs = version['specs']! as Json;
    for (final MapEntry(key: field, value: raw) in specs.entries) {
      final spec = raw! as Json;
      if (spec['value'] != null && spec['sourceId'] == null) {
        errors.add('${version['id']}.$field tem valor sem fonte');
      }
    }
  }
  return errors;
}

/// Regras que o JSON Schema não expressa: referências entre arquivos, IDs
/// únicos, anos em ordem, valor com etanol só em versão flex e arquivos de
/// imagem presentes.
/// Pressupõe que o bundle já passou no schema.
List<String> integrityErrors(Json bundle) {
  final errors = <String>[];
  final generations = _items(bundle, 'generations');
  final versions = _items(bundle, 'versions');
  final procons = _items(bundle, 'procons');
  final sources = _items(bundle, 'sources');
  final credits = _items(bundle, 'credits');

  Set<String> uniqueIds(String collection, List<Json> items) {
    final ids = <String>{};
    for (final item in items) {
      final id = item['id']! as String;
      if (!ids.add(id)) errors.add('$collection: id repetido "$id"');
    }
    return ids;
  }

  final generationIds = uniqueIds('generations', generations);
  final versionIds = uniqueIds('versions', versions);
  final sourceIds = uniqueIds('sources', sources);
  final imageIds = uniqueIds('credits', credits);
  uniqueIds('procons', procons);

  void mustExist(Object? id, Set<String> known, String where) {
    if (id is String && !known.contains(id)) {
      errors.add('$where: referência inexistente "$id"');
    }
  }

  for (final generation in generations) {
    final where = 'generation ${generation['id']}';
    for (final id in generation['sourceIds']! as List<Object?>) {
      mustExist(id, sourceIds, '$where.sourceIds');
    }
    for (final id in generation['imageIds']! as List<Object?>) {
      mustExist(id, imageIds, '$where.imageIds');
    }
    for (final raw in generation['milestones']! as List<Object?>) {
      final milestone = raw! as Json;
      mustExist(milestone['sourceId'], sourceIds, '$where.milestones');
    }
    final start = generation['yearStart']! as int;
    final end = generation['yearEnd']! as int;
    if (end < start) errors.add('$where: yearEnd antes de yearStart');
  }

  for (final version in versions) {
    final where = 'version ${version['id']}';
    mustExist(version['generationId'], generationIds, '$where.generationId');
    for (final id in version['sourceIds']! as List<Object?>) {
      mustExist(id, sourceIds, '$where.sourceIds');
    }
    final specs = version['specs']! as Json;
    final fuel = (specs['fuel']! as Json)['value'];
    for (final MapEntry(key: field, value: raw) in specs.entries) {
      final spec = raw! as Json;
      mustExist(spec['sourceId'], sourceIds, '$where.specs.$field');
      if (spec['valueEthanol'] != null && fuel != 'flex') {
        errors.add(
          '$where.specs.$field: valor com etanol em versão que não é flex',
        );
      }
    }
    final years = version['modelYears']! as Json;
    final from = years['from'] as int?;
    final to = years['to'] as int?;
    if (from != null && to != null && to < from) {
      errors.add('$where: modelYears.to antes de modelYears.from');
    }
  }

  for (final procon in procons) {
    final where = 'procon ${procon['id']}';
    final targets = procon['scope'] == 'generation'
        ? generationIds
        : versionIds;
    mustExist(procon['targetId'], targets, '$where.targetId');
    mustExist(procon['sourceId'], sourceIds, '$where.sourceId');
  }

  for (final image in credits) {
    final file = image['file']! as String;
    if (!File('assets/$file').existsSync()) {
      errors.add('credits ${image['id']}: arquivo assets/$file não existe');
    }
  }

  return errors..addAll(specValuesWithoutSource(bundle));
}

List<Json> _items(Json bundle, String key) => [
  for (final item in bundle[key]! as List<Object?>) item! as Json,
];
