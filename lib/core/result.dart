import 'package:focus_story/core/errors/app_error.dart';

/// Resultado de uma operação que pode falhar de um jeito previsto.
///
/// Falha prevista (conteúdo ilegível) vira valor, não exceção. Assim:
/// - quem chama é obrigado pelo `switch` a tratar sucesso e falha;
/// - o provider do Riverpod não entra em estado de erro, que no Riverpod 3
///   dispara novas tentativas automáticas, inúteis para um arquivo que vem
///   empacotado no app.
sealed class Result<T> {
  const new();
}

final class Success<T> extends Result<T> {
  const new(this.value);

  final T value;
}

final class Failure<T> extends Result<T> {
  const new(this.error);

  final AppError error;
}
