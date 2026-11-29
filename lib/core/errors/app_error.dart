/// Erros previstos do app.
///
/// `sealed`: um `switch` sobre [AppError] precisa tratar todos os tipos, e
/// um tipo novo quebra a compilação em todo lugar que esquecer de tratá-lo.
sealed class AppError {
  const new();
}

/// O conteúdo empacotado não pôde ser lido ou não tem o formato esperado.
final class ContentError extends AppError {
  const new(this.detail);

  /// Detalhe técnico, para logs e testes. Nunca aparece na tela: o usuário
  /// vê uma mensagem genérica.
  final String detail;

  @override
  String toString() => 'ContentError: $detail';
}
