import 'package:focus_story/core/routing/app_routes.dart';
import 'package:focus_story/features/generations/presentation/timeline_item.dart';
import 'package:focus_story/features/generations/presentation/widgets/content_image.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Card de uma geração na linha do tempo. O toque abre o detalhe.
class GenerationCard extends StatelessWidget {
  const new({required this.item, super.key});

  final TimelineItem item;

  @override
  Widget build(BuildContext context) {
    final generation = item.generation;
    final cover = item.cover;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(AppRoutes.generation(generation.id)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (cover != null) ContentImage(credit: cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(generation.name, style: textTheme.titleLarge),
                  Text(
                    context.l10n.generationYears(
                      '${generation.yearStart}',
                      '${generation.yearEnd}',
                    ),
                    style: textTheme.bodyMedium,
                  ),
                  Text(generation.summary, style: textTheme.bodyLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
