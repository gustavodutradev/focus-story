import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_story/core/content/content_providers.dart';
import 'package:focus_story/core/result.dart';
import 'package:focus_story/features/generations/data/generations_providers.dart';
import 'package:focus_story/features/generations/presentation/timeline_item.dart';

/// Cards da linha do tempo: gerações + créditos das imagens de capa.
/// Se qualquer um dos dois falhar, a tela mostra o estado de erro.
final timelineProvider = FutureProvider<Result<List<TimelineItem>>>((
  ref,
) async {
  final generations = await ref.watch(generationsProvider.future);
  final credits = await ref.watch(creditsProvider.future);
  return switch ((generations, credits)) {
    (Success(value: final gens), Success(value: final creds)) => Success(
      buildTimeline(gens, creds),
    ),
    (Failure(:final error), _) || (_, Failure(:final error)) => Failure(error),
  };
});
