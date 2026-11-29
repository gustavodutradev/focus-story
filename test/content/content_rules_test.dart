import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/routing/app_routes.dart';

import 'content_bundle.dart';

/// Prova que as regras do conteúdo recusam o que devem, com dados fictícios
/// que existem só neste teste (nada daqui vai para o app).
void main() {
  test('conteúdo de exemplo válido passa no schema e na integridade', () {
    final bundle = _validBundle();
    expect(schemaErrors(bundle), isEmpty);
    expect(integrityErrors(bundle), isEmpty);
  });

  group('o schema recusa', () {
    final casos = <String, void Function(Json bundle)>{
      'valor da ficha sem fonte': (b) => _spec(b, 'powerCv')['sourceId'] = null,
      'campo da ficha omitido': (b) => _specs(b).remove('trunkL'),
      'etanol em campo que não depende do combustível': (b) =>
          _specs(b)['trunkL'] = <String, Object?>{
            'value': 300,
            'valueEthanol': 310,
            'unit': 'l',
            'sourceId': 'fonte-exemplo',
          },
      'etanol sem valor com gasolina': (b) =>
          _spec(b, 'torqueKgfm')['valueEthanol'] = 20,
      'unidade diferente da esperada': (b) =>
          _spec(b, 'powerCv')['unit'] = 'hp',
      'valor negativo': (b) => _spec(b, 'powerCv')['value'] = -1,
      'valor original sem valor convertido': (b) =>
          _spec(b, 'trunkL')['original'] = {'value': 1, 'unit': 'l'},
      'combustível fora da lista': (b) => _spec(b, 'fuel')['value'] = 'gnv',
      'link sem https': (b) => _first(b, 'sources')['url'] = 'http://a.com',
      'data em outro formato': (b) =>
          _first(b, 'sources')['accessedAt'] = '29/11/2026',
      'HTML em texto': (b) => _first(b, 'generations')['history'] = '<b>x</b>',
      'id fora do padrão': (b) => _first(b, 'versions')['id'] = 'Versao_X',
      'ponto forte sem fonte': (b) => _first(b, 'procons')['sourceId'] = null,
      'geração sem nenhuma fonte': (b) =>
          _first(b, 'generations')['sourceIds'] = <String>[],
      'caminho de imagem fora de images/': (b) =>
          (b['credits']! as List<Object?>).add(_credit('../segredo.png')),
    };

    for (final MapEntry(key: descricao, value: estraga) in casos.entries) {
      test(descricao, () {
        final bundle = _validBundle();
        estraga(bundle);
        expect(schemaErrors(bundle), isNotEmpty);
      });
    }
  });

  group('a checagem de integridade recusa', () {
    test('fonte citada que não existe', () {
      final bundle = _validBundle();
      _spec(bundle, 'powerCv')['sourceId'] = 'fonte-inexistente';
      expect(
        integrityErrors(bundle),
        anyElement(contains('fonte-inexistente')),
      );
    });

    test('versão de uma geração que não existe', () {
      final bundle = _validBundle();
      _first(bundle, 'versions')['generationId'] = 'mk9';
      expect(integrityErrors(bundle), anyElement(contains('"mk9"')));
    });

    test('ponto forte de uma versão que não existe', () {
      final bundle = _validBundle();
      _first(bundle, 'procons')['targetId'] = 'versao-inexistente';
      expect(
        integrityErrors(bundle),
        anyElement(contains('versao-inexistente')),
      );
    });

    test('id repetido', () {
      final bundle = _validBundle();
      final sources = bundle['sources']! as List<Object?>;
      sources.add(_copy(sources.first! as Json));
      expect(integrityErrors(bundle), anyElement(contains('id repetido')));
    });

    test('crédito de imagem cujo arquivo não existe', () {
      final bundle = _validBundle();
      (bundle['credits']! as List<Object?>).add(
        _credit('images/nao-existe.png'),
      );
      expect(integrityErrors(bundle), anyElement(contains('não existe')));
    });

    test('valor com etanol em versão que não é flex', () {
      final bundle = _validBundle();
      _spec(bundle, 'fuel')['value'] = 'gasoline';
      expect(integrityErrors(bundle), anyElement(contains('não é flex')));
    });

    test('anos fora de ordem', () {
      final bundle = _validBundle();
      _first(bundle, 'generations')['yearEnd'] = 1999;
      expect(integrityErrors(bundle), anyElement(contains('yearEnd')));
    });
  });

  test('o padrão de id do schema é o mesmo validado nas rotas', () {
    final schema = jsonDecode(
      File('schemas/content.schema.json').readAsStringSync(),
    ) as Json;
    final definitions = schema['definitions']! as Json;
    final pattern = (definitions['id']! as Json)['pattern']! as String;
    final schemaId = RegExp(pattern);

    for (final id in ['mk3', 'mk3-br-20', 'Mk3', 'mk3--br', '-mk3', 'a_b']) {
      expect(schemaId.hasMatch(id), isValidContentId(id), reason: id);
    }
  });
}

/// Unidade esperada de cada campo da ficha (null: campo de texto).
const _units = <String, String?>{
  'engine': null,
  'displacementCc': 'cm3',
  'fuel': null,
  'powerCv': 'cv',
  'torqueKgfm': 'kgfm',
  'transmission': null,
  'gears': 'gears',
  'acceleration0To100S': 's',
  'topSpeedKmh': 'km/h',
  'consumptionCityKmL': 'km/l',
  'consumptionHighwayKmL': 'km/l',
  'lengthMm': 'mm',
  'widthMm': 'mm',
  'heightMm': 'mm',
  'wheelbaseMm': 'mm',
  'curbWeightKg': 'kg',
  'trunkL': 'l',
};

/// Conteúdo fictício mínimo e coerente. Cópia nova a cada chamada.
Json _validBundle() {
  final specs = <String, Object?>{
    for (final MapEntry(key: field, value: unit) in _units.entries)
      field: <String, Object?>{'value': null, 'unit': unit, 'sourceId': null},
  };
  specs['powerCv'] = <String, Object?>{
    'value': 150,
    'valueEthanol': 155,
    'unit': 'cv',
    'sourceId': 'fonte-exemplo',
    'original': {'value': 110, 'unit': 'kW'},
  };
  specs['fuel'] = <String, Object?>{
    'value': 'flex',
    'unit': null,
    'sourceId': 'fonte-exemplo',
  };

  return _copy({
    'generations': [
      {
        'id': 'ger-exemplo',
        'name': 'Geração de exemplo',
        'yearStart': 2000,
        'yearEnd': 2005,
        'summary': 'Resumo.',
        'history': 'História em **markdown**.',
        'milestones': [
          {'year': 2000, 'text': 'Lançamento.', 'sourceId': 'fonte-exemplo'},
        ],
        'bodyStyles': ['hatch'],
        'imageIds': <String>[],
        'sourceIds': ['fonte-exemplo'],
      },
    ],
    'versions': [
      {
        'id': 'versao-exemplo',
        'generationId': 'ger-exemplo',
        'name': 'Versão de exemplo',
        'markets': ['BR'],
        'modelYears': {'from': 2001, 'to': null},
        'bodyStyle': 'hatch',
        'specs': specs,
        'sourceIds': ['fonte-exemplo'],
      },
    ],
    'procons': [
      {
        'id': 'ponto-exemplo',
        'kind': 'strength',
        'scope': 'version',
        'targetId': 'versao-exemplo',
        'text': 'Ponto forte.',
        'sourceId': 'fonte-exemplo',
      },
    ],
    'sources': [
      {
        'id': 'fonte-exemplo',
        'title': 'Fonte de exemplo',
        'publisher': 'Editora de exemplo',
        'url': 'https://example.com/artigo',
        'accessedAt': '2026-11-29',
      },
    ],
    'credits': <Json>[],
  });
}

Json _credit(String file) => {
  'id': 'imagem-exemplo',
  'file': file,
  'author': 'Autor',
  'license': 'CC BY-SA 4.0',
  'originUrl': 'https://commons.wikimedia.org/wiki/File:Exemplo.jpg',
};

/// Cópia profunda: cada teste altera a própria cópia.
Json _copy(Json json) => jsonDecode(jsonEncode(json)) as Json;

Json _first(Json bundle, String key) =>
    (bundle[key]! as List<Object?>).first! as Json;

Json _specs(Json bundle) => _first(bundle, 'versions')['specs']! as Json;

Json _spec(Json bundle, String field) => _specs(bundle)[field]! as Json;
