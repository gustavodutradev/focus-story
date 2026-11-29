import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_story/core/content/content_providers.dart';
import 'package:focus_story/core/result.dart';
import 'package:focus_story/core/widgets/app_bar_actions.dart';
import 'package:focus_story/core/widgets/placeholder_view.dart';
import 'package:focus_story/features/generations/data/generations_providers.dart';
import 'package:focus_story/features/generations/presentation/timeline_item.dart';
import 'package:focus_story/features/generations/presentation/timeline_provider.dart';
import 'package:focus_story/features/generations/presentation/widgets/generation_card.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Linha do tempo das gerações (F1).
class TimelineScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appTitle),
        actions: const [SearchAction(), SettingsAction()],
      ),
      // O `switch` é exaustivo: `AsyncValue` e `Result` são `sealed`, então
      // esquecer um estado (carregando, erro, vazio) não compila.
      body: switch (ref.watch(timelineProvider)) {
        AsyncData(value: Success(value: final items)) when items.isEmpty =>
          PlaceholderView(message: context.l10n.timelineEmpty),
        AsyncData(value: Success(value: final items)) => _TimelineList(
          items: items,
        ),
        // Mensagem genérica: o detalhe técnico do erro nunca vai para a tela.
        AsyncData(value: Failure()) || AsyncError() => PlaceholderView(
          message: context.l10n.timelineError,
          action: FilledButton(
            // Recarrega a origem dos dados; a linha do tempo, que depende
            // dos dois, é recalculada em seguida.
            onPressed: () => ref
              ..invalidate(generationsProvider)
              ..invalidate(creditsProvider),
            child: Text(context.l10n.timelineRetry),
          ),
        ),
        AsyncLoading() => const _TimelineSkeleton(),
      },
    );
  }
}

class _TimelineList extends StatelessWidget {
  const new({required this.items});

  final List<TimelineItem> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (_, index) => GenerationCard(item: items[index]),
    );
  }
}

/// Esqueleto dos cards enquanto o conteúdo carrega. Para o leitor de tela,
/// é um único aviso de "carregando", e não blocos sem sentido.
class _TimelineSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    Widget bar(double width) => Container(
      width: width,
      height: 16,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );

    return Semantics(
      container: true,
      label: context.l10n.timelineLoading,
      child: ExcludeSemantics(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 2,
          separatorBuilder: (_, _) => const SizedBox(height: 16),
          itemBuilder: (_, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: ColoredBox(color: color),
              ),
              bar(200),
              bar(120),
            ],
          ),
        ),
      ),
    );
  }
}
