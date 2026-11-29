import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/content/json_object.dart';

void main() {
  JsonObject object(Map<String, Object?> json) =>
      JsonObject.parse(json, 'arquivo.json[0]');

  Matcher formatError(String path) => throwsA(
    isA<FormatException>().having((e) => e.message, 'message', contains(path)),
  );

  test('lê campos com o tipo certo', () {
    final json = object({
      'nome': 'Focus',
      'ano': 2000,
      'id': 'mk1',
      'url': 'https://example.com/a',
      'tags': ['a', 'b'],
      'itens': [
        {'x': 1},
      ],
    });

    expect(json.string('nome'), 'Focus');
    expect(json.integer('ano'), 2000);
    expect(json.id('id'), 'mk1');
    expect(json.httpsUrl('url').host, 'example.com');
    expect(json.strings('tags'), ['a', 'b']);
    expect(json.objects('itens').single.integer('x'), 1);
  });

  test('o erro diz o caminho do campo', () {
    expect(
      () => object({'ano': '2000'}).integer('ano'),
      formatError('arquivo.json[0].ano'),
    );
    expect(() => object({}).string('nome'), formatError('.nome'));
    expect(
      () => object({
        'tags': ['a', 1],
      }).strings('tags'),
      formatError('.tags[1]'),
    );
    expect(
      () => object({
        'itens': ['não é objeto'],
      }).objects('itens'),
      formatError('.itens[0]'),
    );
  });

  test('recusa ID fora do formato das rotas', () {
    for (final id in ['Mk1', 'mk1/../x', 'mk 1', '']) {
      expect(() => object({'id': id}).id('id'), formatError('.id'), reason: id);
    }
  });

  test('recusa URL que não é https', () {
    for (final url in ['http://a.com', 'javascript:alert(1)', 'https://']) {
      expect(
        () => object({'url': url}).httpsUrl('url'),
        formatError('.url'),
        reason: url,
      );
    }
  });

  test('lê data AAAA-MM-DD e recusa data inexistente ou em outro formato', () {
    expect(object({'d': '2026-11-29'}).date('d'), DateTime(2026, 11, 29));
    for (final date in ['2026-02-30', '29/11/2026', '2026-1-5', '']) {
      expect(
        () => object({'d': date}).date('d'),
        formatError('.d'),
        reason: date,
      );
    }
  });

  test('recusa valor que não é objeto', () {
    expect(() => JsonObject.parse([1], 'x'), formatError('x'));
  });
}
