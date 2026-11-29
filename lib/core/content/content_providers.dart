import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_story/core/content/content_loader.dart';
import 'package:focus_story/core/content/credits_repository.dart';
import 'package:focus_story/core/content/image_credit.dart';
import 'package:focus_story/core/content/source.dart';
import 'package:focus_story/core/content/sources_repository.dart';
import 'package:focus_story/core/result.dart';

/// De onde o app lê o conteúdo. Os testes trocam por um leitor em memória
/// com `contentLoaderProvider.overrideWithValue(...)`.
final contentLoaderProvider = Provider<ContentLoader>(
  (ref) => assetContentLoader(rootBundle),
);

final creditsRepositoryProvider = Provider<CreditsRepository>(
  (ref) => CreditsRepository(ref.watch(contentLoaderProvider)),
);

final creditsProvider = FutureProvider<Result<List<ImageCredit>>>(
  (ref) => ref.watch(creditsRepositoryProvider).fetchAll(),
);

final sourcesRepositoryProvider = Provider<SourcesRepository>(
  (ref) => SourcesRepository(ref.watch(contentLoaderProvider)),
);

final sourcesProvider = FutureProvider<Result<List<Source>>>(
  (ref) => ref.watch(sourcesRepositoryProvider).fetchAll(),
);
