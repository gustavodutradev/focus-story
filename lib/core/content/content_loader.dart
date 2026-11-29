import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:focus_story/core/content/json_object.dart';
import 'package:focus_story/core/errors/app_error.dart';
import 'package:focus_story/core/result.dart';

/// Caminhos dos arquivos de conteúdo (declarados no `pubspec.yaml`).
abstract final class ContentPaths {
  static const generations = 'assets/content/generations.json';
  static const credits = 'assets/images/credits.json';
  static const sources = 'assets/content/sources.json';
}

/// Lê o texto de um arquivo de conteúdo pelo caminho. Lança
/// [ContentLoadException] se o arquivo não existir.
///
/// É um tipo de função, e não uma classe: separa "de onde vem o texto" de
/// "como ele é lido". O app usa os assets; os testes, memória ou disco.
typedef ContentLoader = Future<String> Function(String path);

/// Arquivo de conteúdo não encontrado.
final class ContentLoadException implements Exception {
  const new(this.path);

  final String path;

  @override
  String toString() => 'ContentLoadException: $path não encontrado';
}

/// Leitor que usa os assets empacotados no app.
ContentLoader assetContentLoader(AssetBundle bundle) => (path) async {
  try {
    return await bundle.loadString(path);
    // O AssetBundle avisa "asset ausente" com FlutterError, que é um Error;
    // aqui ele vira exceção do app, tratada como falha prevista.
    // ignore: avoid_catching_errors
  } on FlutterError {
    throw ContentLoadException(path);
  }
};

/// Lê um arquivo de conteúdo que é uma lista de objetos e converte cada um
/// com [parse]. Qualquer problema de leitura ou formato vira [Failure].
Future<Result<List<T>>> loadContentList<T>(
  ContentLoader load,
  String path,
  T Function(JsonObject json) parse,
) async {
  try {
    final Object? decoded = jsonDecode(await load(path));
    if (decoded is! List<Object?>) {
      throw FormatException('$path: esperada uma lista');
    }
    return Success([
      for (final (index, item) in decoded.indexed)
        parse(JsonObject.parse(item, '$path[$index]')),
    ]);
  } on FormatException catch (error) {
    return Failure(ContentError(error.message));
  } on ContentLoadException catch (error) {
    return Failure(ContentError(error.toString()));
  }
}
