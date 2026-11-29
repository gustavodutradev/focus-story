import 'package:focus_story/core/content/content_loader.dart';
import 'package:focus_story/core/content/json_object.dart';
import 'package:focus_story/core/content/source.dart';
import 'package:focus_story/core/result.dart';

/// Fontes do conteúdo (`assets/content/sources.json`).
final class SourcesRepository {
  const new(this._load);

  final ContentLoader _load;

  Future<Result<List<Source>>> fetchAll() =>
      loadContentList(_load, ContentPaths.sources, sourceFromJson);
}

Source sourceFromJson(JsonObject json) => Source(
  id: json.id('id'),
  title: json.string('title'),
  publisher: json.string('publisher'),
  url: json.httpsUrl('url'),
  accessedAt: json.date('accessedAt'),
);
