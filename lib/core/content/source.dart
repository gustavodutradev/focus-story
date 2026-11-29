/// Fonte de um dado do conteúdo: de onde veio e quando foi consultada.
final class Source {
  const new({
    required this.id,
    required this.title,
    required this.publisher,
    required this.url,
    required this.accessedAt,
  });

  final String id;
  final String title;
  final String publisher;
  final Uri url;

  /// Data de acesso (só o dia).
  final DateTime accessedAt;
}
