/// Caminhos das rotas do app, num lugar só.
///
/// Fica em `core` (e não em `app/router`) para que as telas das features
/// possam navegar sem importar o roteador, que por sua vez importa as telas.
/// Assim a dependência vai num sentido só: app -> features -> core.
abstract final class AppRoutes {
  static const timeline = '/timeline';
  static const compare = '/compare';
  static const ask = '/ask';
  static const favorites = '/favorites';
  static const search = '/search';
  static const settings = '/settings';

  static String generation(String generationId) =>
      '$timeline/generation/${_segment(generationId)}';

  static String generationVersion(String generationId, String versionId) =>
      '${generation(generationId)}/version/${_segment(versionId)}';

  static String timelineVersion(String versionId) =>
      '$timeline/version/${_segment(versionId)}';

  /// Codifica o valor para que ele nunca altere a estrutura do caminho.
  static String _segment(String value) => Uri.encodeComponent(value);
}

final _contentIdPattern = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');

/// IDs de conteúdo chegam pela URL (inclusive por deep link) e são entrada
/// externa: só aceita o formato dos IDs do conteúdo, como
/// `mk3-br-20-titanium`, com no máximo 64 caracteres.
bool isValidContentId(String? id) =>
    id != null && id.length <= 64 && _contentIdPattern.hasMatch(id);
