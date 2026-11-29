import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_story/core/content/content_providers.dart';
import 'package:focus_story/core/result.dart';
import 'package:focus_story/features/generations/data/generations_repository.dart';
import 'package:focus_story/features/generations/domain/generation.dart';

final generationsRepositoryProvider = Provider<GenerationsRepository>(
  (ref) => GenerationsRepository(ref.watch(contentLoaderProvider)),
);

final generationsProvider = FutureProvider<Result<List<Generation>>>(
  (ref) => ref.watch(generationsRepositoryProvider).fetchAll(),
);
