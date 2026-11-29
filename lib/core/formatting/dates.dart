/// Data no padrão brasileiro: `29/11/2026`.
///
/// Feito à mão, e não com `DateFormat` do `intl`: este formato é fixo e não
/// depende de carregar os dados de localização de datas.
String formatDateBr(DateTime date) =>
    '${_twoDigits(date.day)}/${_twoDigits(date.month)}/${date.year}';

String _twoDigits(int value) => value.toString().padLeft(2, '0');
