import 'package:flutter_test/flutter_test.dart';

import 'content_bundle.dart';

/// Verifica o conteúdo que vai dentro do app. Se alguém (ou uma IA) colar
/// um número sem fonte ou uma referência quebrada, o CI recusa o PR.
void main() {
  late Json bundle;

  // Dentro do setUpAll: um JSON malformado vira falha de teste legível,
  // e não um erro na carga do arquivo de teste.
  setUpAll(() => bundle = loadContentBundle());

  test('o conteúdo empacotado segue o schema', () {
    final errors = schemaErrors(bundle);
    expect(errors, isEmpty, reason: errors.join('\n'));
  });

  test('todo valor da ficha técnica tem fonte', () {
    final errors = specValuesWithoutSource(bundle);
    expect(errors, isEmpty, reason: errors.join('\n'));
  });

  test('as referências entre os arquivos existem', () {
    final errors = integrityErrors(bundle);
    expect(errors, isEmpty, reason: errors.join('\n'));
  });
}
