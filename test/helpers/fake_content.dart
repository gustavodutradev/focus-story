import 'dart:convert';
import 'dart:io';

import 'package:focus_story/core/content/content_loader.dart';

/// Leitor de conteúdo em memória: caminho -> texto do arquivo.
/// Caminho que não está no mapa se comporta como arquivo ausente.
ContentLoader memoryContentLoader(Map<String, String> files) =>
    (path) async => files[path] ?? (throw ContentLoadException(path));

/// Leitor que lê do disco os arquivos reais do projeto (testes do conteúdo
/// empacotado, sem depender do AssetBundle do Flutter).
Future<String> fileContentLoader(String path) async {
  final file = File(path);
  if (!file.existsSync()) throw ContentLoadException(path);
  return await file.readAsString();
}

/// Conteúdo mínimo e válido para os testes de tela: as telas não dependem
/// do conteúdo real, que muda com o tempo.
ContentLoader fakeContentLoader({
  List<Map<String, Object?>>? generations,
  List<Map<String, Object?>> credits = const [],
  List<Map<String, Object?>>? sources,
}) => memoryContentLoader({
  ContentPaths.generations: jsonEncode(generations ?? [generationJson()]),
  ContentPaths.credits: jsonEncode(credits),
  ContentPaths.sources: jsonEncode(sources ?? [sourceJson()]),
});

/// Um item de `generations.json` com valores de teste.
Map<String, Object?> generationJson({
  String id = 'mk1',
  String name = 'Geração de teste',
  int yearStart = 2000,
  int yearEnd = 2009,
  List<String> imageIds = const [],
}) => {
  'id': id,
  'name': name,
  'yearStart': yearStart,
  'yearEnd': yearEnd,
  'summary': 'Resumo de $name.',
  'history': 'História.',
  'milestones': [
    {'year': yearStart, 'text': 'Lançamento.', 'sourceId': 'fonte-teste'},
  ],
  'bodyStyles': ['hatch', 'sedan'],
  'imageIds': imageIds,
  'sourceIds': ['fonte-teste'],
};

/// Um item de `credits.json` com valores de teste.
Map<String, Object?> creditJson({
  String id = 'mk1-hatch',
  String file = 'images/mk1-hatch.jpg',
}) => {
  'id': id,
  'file': file,
  'author': 'Autor',
  'license': 'CC BY-SA 4.0',
  'originUrl': 'https://commons.wikimedia.org/wiki/File:Exemplo.jpg',
};

/// Um item de `sources.json` com valores de teste.
Map<String, Object?> sourceJson({
  String id = 'fonte-teste',
  String publisher = 'Editora de teste',
}) => {
  'id': id,
  'title': 'Artigo de teste',
  'publisher': publisher,
  'url': 'https://example.com/artigo',
  'accessedAt': '2026-11-29',
};
