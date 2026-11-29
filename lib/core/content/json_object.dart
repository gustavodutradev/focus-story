import 'package:focus_story/core/routing/app_routes.dart';

/// Objeto JSON decodificado.
typedef Json = Map<String, Object?>;

/// Leitura de um objeto JSON com o tipo de cada campo conferido.
///
/// O conteúdo vem de arquivos do próprio app, já validados pelo schema nos
/// testes. Mesmo assim o app confere o formato ao ler: esta é a borda onde
/// o dado de fora vira objeto do app, e continua sendo se um dia o conteúdo
/// vier de uma API. Campo ausente ou de tipo errado vira [FormatException]
/// com o caminho do campo (`generations.json[1].milestones[0].year`), e não
/// um `TypeError` sem contexto.
final class JsonObject {
  /// [value] precisa ser um objeto JSON. [path] identifica o objeto nas
  /// mensagens de erro.
  factory parse(Object? value, String path) {
    if (value is Json) return JsonObject._(value, path);
    throw FormatException('$path: esperado um objeto');
  }

  const new _(this._json, this.path);

  final Json _json;
  final String path;

  String string(String key) => _read<String>(key, 'texto');

  int integer(String key) => _read<int>(key, 'inteiro');

  /// ID de conteúdo. IDs viram parte de URLs (rotas e deep links), então o
  /// formato é conferido aqui, com a mesma regra das rotas.
  String id(String key) {
    final value = string(key);
    if (isValidContentId(value)) return value;
    throw _error(key, 'ID no formato de rota');
  }

  /// URL que precisa ser `https`.
  Uri httpsUrl(String key) {
    final url = Uri.tryParse(string(key));
    if (url != null && url.isScheme('https') && url.host.isNotEmpty) {
      return url;
    }
    throw _error(key, 'URL https');
  }

  /// Data no formato `AAAA-MM-DD`, como no schema (`format: date`).
  DateTime date(String key) {
    final value = string(key);
    final date = _isoDate.hasMatch(value) ? DateTime.tryParse(value) : null;
    // O DateTime.parse aceita "2026-02-30" e vira 2 de março: a volta para
    // texto precisa bater com o original para a data ser de verdade.
    if (date != null && _toIsoDate(date) == value) return date;
    throw _error(key, 'data AAAA-MM-DD');
  }

  List<String> strings(String key) => [
    for (final (index, item) in _read<List<Object?>>(key, 'lista').indexed)
      if (item is String) item else throw _error('$key[$index]', 'texto'),
  ];

  List<JsonObject> objects(String key) => [
    for (final (index, item) in _read<List<Object?>>(key, 'lista').indexed)
      JsonObject.parse(item, '$path.$key[$index]'),
  ];

  T _read<T>(String key, String expected) {
    final value = _json[key];
    if (value is T) return value;
    throw _error(key, expected);
  }

  FormatException _error(String key, String expected) =>
      FormatException('$path.$key: esperado $expected');
}

final _isoDate = RegExp(r'^\d{4}-\d{2}-\d{2}$');

String _toIsoDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
