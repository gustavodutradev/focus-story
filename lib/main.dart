import 'package:focus_story/app/theme/app_theme.dart';
import 'package:focus_story/app/theme/focus_colors.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // themeMode omitido: o padrão (ThemeMode.system) segue o sistema.
    // O seletor manual entra junto com a persistência das preferências.
    return MaterialApp(
      title: 'Focus Story',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const _ThemePreview(),
    );
  }
}

/// Tela provisória para conferir o tema no aparelho. Sai na Etapa 3.
class _ThemePreview extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final scheme = theme.colorScheme;
    final focus = context.focusColors;

    return Scaffold(
      appBar: AppBar(title: const Text('Focus Story')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Título 32', style: text.headlineLarge),
          const SizedBox(height: 8),
          Text('Título 24', style: text.headlineSmall),
          const SizedBox(height: 8),
          Text('Título 20', style: text.titleLarge),
          const SizedBox(height: 8),
          Text('Corpo 14 em Inter: 1.998 cm³', style: text.bodyMedium),
          const SizedBox(height: 24),
          FilledButton(onPressed: () {}, child: const Text('Ação primária')),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: scheme.secondary,
              foregroundColor: scheme.onSecondary,
            ),
            child: const Text('Comparar'),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: () {}, child: const Text('Link')),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProConRow(
                    icon: Icons.check_circle,
                    color: focus.strength,
                    label: 'Ponto forte',
                    text: 'exemplo de item',
                  ),
                  const SizedBox(height: 8),
                  _ProConRow(
                    icon: Icons.cancel,
                    color: focus.weakness,
                    label: 'Ponto fraco',
                    text: 'exemplo de item',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Ícone + rótulo colorido + texto: a cor nunca é a única pista.
class _ProConRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.color,
    required this.label,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Sem semanticLabel: o rótulo em texto já é lido pelo TalkBack.
        Icon(icon, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '$label: ',
                  style: TextStyle(color: color, fontWeight: FontWeight.w600),
                ),
                TextSpan(text: text),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
