import 'package:focus_story/core/content/content_loader.dart';
import 'package:focus_story/core/result.dart';
import 'package:focus_story/features/generations/data/generation_json.dart';
import 'package:focus_story/features/generations/domain/generation.dart';

/// Gerações do Focus (`assets/content/generations.json`).
final class GenerationsRepository {
  const new(this._load);

  final ContentLoader _load;

  Future<Result<List<Generation>>> fetchAll() =>
      loadContentList(_load, ContentPaths.generations, generationFromJson);
}
