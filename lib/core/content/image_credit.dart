/// Crédito de uma imagem empacotada no app (autor, licença e origem).
final class ImageCredit {
  const new({
    required this.id,
    required this.file,
    required this.author,
    required this.license,
    required this.originUrl,
  });

  final String id;

  /// Caminho relativo à pasta `assets/`, como `images/mk1-hatch.jpg`.
  final String file;

  final String author;
  final String license;
  final Uri originUrl;

  /// Caminho completo do asset, para o `Image.asset`.
  String get assetPath => 'assets/$file';
}
