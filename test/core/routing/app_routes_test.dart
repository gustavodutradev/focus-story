import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/routing/app_routes.dart';

void main() {
  group('isValidContentId', () {
    test('aceita IDs no formato do conteúdo', () {
      expect(isValidContentId('mk3'), isTrue);
      expect(isValidContentId('mk3-br-20-titanium'), isTrue);
    });

    test('recusa nulo, vazio e longo demais', () {
      expect(isValidContentId(null), isFalse);
      expect(isValidContentId(''), isFalse);
      expect(isValidContentId('a' * 65), isFalse);
    });

    test('recusa maiúsculas, espaços, barras e tentativas de path', () {
      for (final id in [
        'Mk3',
        'mk3 br',
        'mk3/br',
        '../mk3',
        'mk3--br',
        '-mk3',
        'mk3-',
        'mk3_br',
        'mk3%2F',
      ]) {
        expect(isValidContentId(id), isFalse, reason: id);
      }
    });
  });

  group('AppRoutes', () {
    test('monta os caminhos aninhados da aba Gerações', () {
      expect(AppRoutes.generation('mk3'), '/timeline/generation/mk3');
      expect(
        AppRoutes.generationVersion('mk3', 'mk3-br-20-titanium'),
        '/timeline/generation/mk3/version/mk3-br-20-titanium',
      );
    });

    test('codifica o valor para não mudar a estrutura do caminho', () {
      expect(AppRoutes.timelineVersion('../x'), '/timeline/version/..%2Fx');
    });
  });
}
