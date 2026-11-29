import 'package:flutter_test/flutter_test.dart';
import 'package:focus_story/core/formatting/dates.dart';

void main() {
  test('formata no padrão brasileiro, com zero à esquerda', () {
    expect(formatDateBr(DateTime(2026, 11, 29)), '29/11/2026');
    expect(formatDateBr(DateTime(2000, 1, 5)), '05/01/2000');
  });
}
