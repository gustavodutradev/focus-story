import 'package:focus_story/core/content/content_loader.dart';
import 'package:focus_story/core/content/image_credit.dart';
import 'package:focus_story/core/content/json_object.dart';
import 'package:focus_story/core/result.dart';

/// Créditos das imagens (`assets/images/credits.json`).
final class CreditsRepository {
  const new(this._load);

  final ContentLoader _load;

  Future<Result<List<ImageCredit>>> fetchAll() =>
      loadContentList(_load, ContentPaths.credits, imageCreditFromJson);
}

/// Mesmo formato exigido pelo schema: só arquivos dentro de `images/`.
final _imageFile = RegExp(r'^images/[a-z0-9]+(?:-[a-z0-9]+)*\.(jpg|png|webp)$');

ImageCredit imageCreditFromJson(JsonObject json) {
  final file = json.string('file');
  if (!_imageFile.hasMatch(file)) {
    throw FormatException('${json.path}.file: caminho de imagem inválido');
  }
  return ImageCredit(
    id: json.id('id'),
    file: file,
    author: json.string('author'),
    license: json.string('license'),
    originUrl: json.httpsUrl('originUrl'),
  );
}
