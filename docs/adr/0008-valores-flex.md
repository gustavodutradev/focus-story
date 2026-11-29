# ADR 0008 — Valores com gasolina e etanol (versões flex)

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

O ADR 0007 definiu cada campo da ficha como `{value, unit, sourceId}`: um
valor por campo. Mas os Focus flex vendidos no Brasil têm dois valores
publicados para o mesmo campo. O 2.0 Duratec Flex, por exemplo, tem 143 cv
com gasolina e 148 cv com etanol. Guardar só um perde informação; guardar
o maior mistura combustíveis quando se compara com uma versão só a gasolina.

## Decisão

- Campo numérico ganha `valueEthanol` **opcional**. `value` continua sendo
  o valor com gasolina, que existe em todas as versões.
- A mesma `sourceId` vale para os dois valores: as fichas brasileiras
  publicam os dois lado a lado.
- O schema recusa `valueEthanol`:
  - quando `value` é nulo (etanol sem gasolina);
  - nos campos que não dependem do combustível (cilindrada, marchas,
    medidas, peso, porta-malas), pela definição `noEthanol`.
- O teste de integridade recusa `valueEthanol` em versão cujo `fuel` não
  seja `flex` (regra entre campos, que o schema não expressa bem).
- Na ficha: "143 / 148 cv" (gasolina / etanol). No comparador: o valor com
  gasolina, a única base comum a todas as versões.

## Alternativas consideradas

| Alternativa | Por que não |
|---|---|
| Um valor só, o do etanol (o maior) | O comparador passaria a comparar etanol de um carro com gasolina de outro |
| Uma versão por combustível | Duplica fichas, favoritos e resultados de busca para o mesmo carro |
| `{gasoline, ethanol}` em todo campo | Obriga a repetir o valor em campos que não mudam com o combustível |

## Consequências

- Nenhum dado existente muda: o conteúdo ainda está vazio.
- Não existe `original` para o valor com etanol. As fontes brasileiras já
  publicam em cv e kgfm; se aparecer um caso que precise, o schema ganha
  `originalEthanol`.
- O modelo Dart da ficha terá `valueEthanol` anulável.
