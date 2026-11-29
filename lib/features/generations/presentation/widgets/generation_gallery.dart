import 'package:focus_story/core/content/image_credit.dart';
import 'package:focus_story/features/generations/presentation/widgets/content_image.dart';
import 'package:focus_story/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Fotos da geração, uma por página, com a posição atual embaixo.
class GenerationGallery extends StatefulWidget {
  const new({required this.images, super.key});

  final List<ImageCredit> images;

  @override
  State<GenerationGallery> createState() => _GenerationGalleryState();
}

class _GenerationGalleryState extends State<GenerationGallery> {
  final _controller = PageController();
  var _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.images;
    return Column(
      spacing: 8,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: PageView.builder(
            controller: _controller,
            itemCount: images.length,
            onPageChanged: (page) => setState(() => _page = page),
            itemBuilder: (_, index) => ContentImage(credit: images[index]),
          ),
        ),
        if (images.length > 1)
          _PageDots(
            count: images.length,
            current: _page,
            label: context.l10n.galleryPosition(
              '${_page + 1}',
              '${images.length}',
            ),
          ),
      ],
    );
  }
}

/// Indicador de página. Para o leitor de tela, vira "Foto 1 de 2".
class _PageDots extends StatelessWidget {
  const new({required this.count, required this.current, required this.label});

  final int count;
  final int current;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      label: label,
      child: ExcludeSemantics(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            for (var index = 0; index < count; index++)
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == current
                      ? scheme.primary
                      : scheme.outlineVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
