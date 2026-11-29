# ADR 0007 — Modelo e validação do conteúdo

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

A regra que vale para todas as telas é "nenhum dado inventado": todo número
da ficha técnica e todo ponto forte ou fraco tem fonte; dado não encontrado
aparece como "—", nunca como valor aproximado. Fichas técnicas são exatamente
o tipo de dado que um LLM inventa com confiança, e o conteúdo vai ser
pesquisado com ajuda de IA. A regra precisa ser garantida por máquina.

## Decisão

- Conteúdo em JSON empacotado (`assets/content/*.json` e
  `assets/images/credits.json`), versionado no Git.
- **Um JSON Schema** (`schemas/content.schema.json`, Draft 7) descreve os
  5 arquivos reunidos num objeto. Fica fora de `assets/`: não vai no APK.
- Cada campo da ficha é `{value, unit, sourceId, original?}`:
  - `value` não nulo **exige** `sourceId` (`if/then` no schema);
  - os 17 campos são obrigatórios: dado não encontrado é `value: null`
    declarado, nunca campo omitido;
  - `unit` fixa por campo, na unidade brasileira (cv, kgfm, km/l);
  - `original` guarda o valor como publicado (ex.: 110 kW, l/100 km).
- Ponto forte/fraco, marco histórico e geração sempre com fonte.
- Textos sem `<` nem `>` (markdown sem HTML); URLs só `https`; caminho de
  imagem restrito a `images/`; IDs no mesmo padrão validado nas rotas.
- **Teste Dart** (`test/content/`) com o pacote `json_schema`:
  1. conteúdo real segue o schema;
  2. todo valor da ficha tem fonte (a regra, explícita);
  3. integridade entre arquivos: fontes, gerações, alvos de pontos
     fortes/fracos e imagens citadas existem; IDs únicos; anos em ordem;
     arquivo de cada crédito de imagem existe.
  As regras são provadas com dados fictícios que só existem no teste.
- Conteúdo começa vazio: a pesquisa (com fontes) começa no Marco 2.

## Alternativas consideradas

| Decisão | Alternativa | Por que não |
|---|---|---|
| Validar no `flutter test` | `check-jsonschema` (Python) num passo do CI | Dois comandos para lembrar; o teste local e o CI rodariam coisas diferentes |
| Um schema para tudo | Um schema por arquivo | Referências `$ref` entre arquivos exigem resolver URLs; um objeto só dá o caminho completo do erro |
| Integridade em Dart | Só schema | JSON Schema não verifica se um ID citado existe em outro arquivo |
| `json_schema` (Draft 7) | Draft 2020-12 | O pacote suporta até o Draft 7, que cobre tudo o que usamos (`if/then/else`, `format`) |
| Fonte por campo | Fonte por versão | Fichas variam por mercado e ano-modelo; só a fonte por campo diz de onde veio cada número |

## Consequências

- Colar um número sem fonte, uma referência quebrada ou HTML no conteúdo
  quebra o CI, não o app.
- O app ainda não lê o conteúdo: os modelos (`freezed` +
  `json_serializable`) e a fonte local entram no Marco 2, e passam a ser
  testados contra os mesmos arquivos.
- Novos campos da ficha exigem mudar o schema e a lista de unidades do
  teste de regras.
