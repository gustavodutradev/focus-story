import 'package:flutter_riverpod/flutter_riverpod.dart';
// Tipos menos usados (como FutureProviderFamily) ficam no misc.dart desde
// o Riverpod 3; o flutter_riverpod.dart não os exporta.
import 'package:flutter_riverpod/misc.dart';
import 'package:focus_story/core/content/content_providers.dart';
import 'package:focus_story/core/result.dart';
import 'package:focus_story/features/generations/data/generations_providers.dart';
import 'package:focus_story/features/generations/presentation/generation_detail.dart';

/// Detalhe de uma geração pelo ID. `Success(null)`: a geração não existe.
///
/// `family`: um provider por ID, cada um com o próprio cache. Abrir o Mk1 e
/// depois o Mk2 não descarta o Mk1.
final FutureProviderFamily<Result<GenerationDetail?>, String>
generationDetailProvider =
    FutureProvider.family<Result<GenerationDetail?>, String>((ref, id) async {
      final generations = await ref.watch(generationsProvider.future);
      final credits = await ref.watch(creditsProvider.future);
      final sources = await ref.watch(sourcesProvider.future);
      return switch ((generations, credits, sources)) {
        (
          Success(value: final gens),
          Success(value: final creds),
          Success(value: final srcs),
        ) =>
          Success(buildGenerationDetail(id, gens, creds, srcs)),
        (Failure(:final error), _, _) ||
        (_, Failure(:final error), _) ||
        (_, _, Failure(:final error)) => Failure(error),
      };
    });
