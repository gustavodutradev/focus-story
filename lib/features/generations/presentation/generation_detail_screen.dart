import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_story/core/content/content_providers.dart';
import 'package:focus_story/core/content/source.dart';
import 'package:focus_story/core/formatting/dates.dart';
import 'package:focus_story/core/result.dart';
import 'package:focus_story/core/widgets/content_error_view.dart';
import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/features/generations/data/generations_providers.dart';
import 'package:focus_story/features/generations/domain/generation.dart';
import 'package:focus_story/features/generations/presentation/generation_detail.dart';
import 'package:focus_story/features/generations/presentation/generation_detail_provider.dart';
import 'package:focus_story/features/generations/presentation/widgets/generation_gallery.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Detalhe da geração (F2): fotos, carrocerias, história, marcos e fontes.
class GenerationDetailScreen extends ConsumerWidget {
  const new({required this.generationId, super.key});

  final String generationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(generationDetailProvider(generationId));
    final detail = switch (state) {
      AsyncData(value: Success(:final value)) => value,
      _ => null,
    };

    return Scaffold(
      appBar: AppBar(title: Text(detail?.generation.name ?? '')),
      body: switch (state) {
        AsyncData(value: Success(value: final loaded?)) => _DetailBody(
          detail: loaded,
        ),
        AsyncData(value: Success(value: null)) => PlaceholderView(
          message: context.l10n.generationNotFound,
        ),
        AsyncData(value: Failure()) || AsyncError() => ContentErrorView(
          onRetry: () => ref
            ..invalidate(generationsProvider)
            ..invalidate(creditsProvider)
            ..invalidate(sourcesProvider),
        ),
        AsyncLoading() => Center(
          child: CircularProgressIndicator(
            semanticsLabel: context.l10n.contentLoading,
          ),
        ),
      },
    );
  }
}

class _DetailBody extends StatelessWidget {
  const new({required this.detail});

  final GenerationDetail detail;

  @override
  Widget build(BuildContext context) {
    final generation = detail.generation;
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        if (detail.images.isNotEmpty) GenerationGallery(images: detail.images),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(
                    l10n.generationYears(
                      '${generation.yearStart}',
                      '${generation.yearEnd}',
                    ),
                    style: textTheme.titleMedium,
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final style in generation.bodyStyles)
                        Chip(label: Text(_bodyStyleLabel(l10n, style))),
                    ],
                  ),
                ],
              ),
              _Section(
                title: l10n.generationHistory,
                child: Text(generation.history, style: textTheme.bodyLarge),
              ),
              if (generation.milestones.isNotEmpty)
                _Section(
                  title: l10n.generationMilestones,
                  child: Column(
                    spacing: 16,
                    children: [
                      for (final milestone in generation.milestones)
                        _MilestoneTile(
                          milestone: milestone,
                          source: detail.sourceOf(milestone),
                        ),
                    ],
                  ),
                ),
              if (detail.sources.isNotEmpty)
                _Section(
                  title: l10n.generationSources,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 16,
                    children: [
                      for (final source in detail.sources)
                        _SourceTile(source: source),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// `switch` exaustivo: uma carroceria nova no enum sem texto não compila.
String _bodyStyleLabel(AppLocalizations l10n, BodyStyle style) =>
    switch (style) {
      BodyStyle.hatch => l10n.bodyStyleHatch,
      BodyStyle.sedan => l10n.bodyStyleSedan,
      BodyStyle.wagon => l10n.bodyStyleWagon,
    };

/// Título de seção, marcado como cabeçalho para o leitor de tela (o
/// TalkBack permite pular de cabeçalho em cabeçalho).
class _Section extends StatelessWidget {
  const new({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        child,
      ],
    );
  }
}

class _MilestoneTile extends StatelessWidget {
  const new({required this.milestone, required this.source});

  final Milestone milestone;
  final Source? source;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final source = this.source;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        Text('${milestone.year}', style: textTheme.titleMedium),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(milestone.text, style: textTheme.bodyLarge),
              if (source != null)
                Text(
                  context.l10n.milestoneSource(source.publisher),
                  style: textTheme.bodySmall,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SourceTile extends StatelessWidget {
  const new({required this.source});

  final Source source;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(source.title, style: textTheme.bodyLarge),
        Text(
          '${source.publisher} · ${source.url.host}',
          style: textTheme.bodySmall,
        ),
        Text(
          context.l10n.sourceAccessedAt(formatDateBr(source.accessedAt)),
          style: textTheme.bodySmall,
        ),
      ],
    );
  }
}
