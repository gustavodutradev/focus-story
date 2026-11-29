# ADR 0010 — Camada de dados: leitura do conteúdo sem geração de código

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

O conteúdo (JSON em `assets/`) precisa virar objetos Dart para as telas.
São poucas classes (geração, marco, versão, ficha, ponto forte/fraco,
fonte, crédito), e o formato já é garantido pelo schema nos testes (ADR
0007). O app também precisa tratar o caso triste: arquivo ausente ou
ilegível vira o estado de erro da tela, nunca um crash.

## Decisão

- **`fromJson` escrito à mão**, na camada `data` de cada feature
  (`generation_json.dart`). O modelo de domínio não conhece JSON.
- **`JsonObject`** (`core/content`) lê cada campo com o tipo conferido. Erro
  vira `FormatException` com o caminho do campo
  (`generations.json[0].yearStart`). IDs são conferidos com a regra das
  rotas, URLs precisam ser `https` e caminhos de imagem ficam presos em
  `images/`: é a borda onde dado de fora vira objeto do app.
- **`Result<T>` (`sealed`)** para falhas previstas. O repositório devolve
  `Success` ou `Failure(ContentError)` e não lança. A tela faz um `switch`
  exaustivo sobre `AsyncValue` e `Result`: esquecer o estado de erro não
  compila.
- **`ContentLoader`** é um tipo de função (`Future<String> Function(String)`).
  O app lê dos assets; os testes, da memória ou do disco.
- Um repositório por arquivo (`GenerationsRepository`, `CreditsRepository`)
  e um `FutureProvider` para cada. A linha do tempo combina os dois.
- O detalhe técnico do erro fica no `ContentError` (logs e testes); a tela
  mostra só uma mensagem genérica e "Tentar de novo".

## Alternativas consideradas

| Alternativa | Por que não |
|---|---|
| `freezed` + `json_serializable` | `build_runner`, arquivos gerados e um passo a mais no CI para meia dúzia de classes; o código gerado esconde justamente a validação que interessa aqui |
| `fromJson` no próprio modelo | O domínio passaria a depender do formato de transporte; trocar JSON por API mudaria o domínio |
| Lançar exceção e usar o `AsyncError` do Riverpod | O Riverpod 3 tenta de novo automaticamente quando o provider falha; para um arquivo empacotado, nova tentativa não muda nada. E a falha prevista ficaria indistinguível de um bug |
| Classe abstrata `ContentLoader` | Interface de um método só (lint `one_member_abstracts`); um tipo de função faz o mesmo com menos código |

## Consequências

- Campo novo no conteúdo = schema + modelo + `fromJson` + teste. Sem
  geração de código, é preciso lembrar dos três; o teste
  `content_parsing_test.dart` lê o conteúdo real com o código do app e
  quebra se schema e código discordarem.
- `assets/content/` e `assets/images/` declarados no `pubspec.yaml`.
- Telas testadas com conteúdo fictício em memória (`test/helpers`), não com
  o conteúdo real, que muda com o tempo.
