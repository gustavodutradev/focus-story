# ADR 0009 — Conteúdo limitado ao Mk1 e Mk2 vendidos no Brasil

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

O enunciado pede as 4 gerações (1998–2025) com pelo menos 3 versões cada.
A pesquisa mostrou que montar fichas com fonte confiável dá muito trabalho:
as fontes divergem e os agregadores têm erros (ver `AI_USAGE.md`). O
objetivo do projeto é demonstrar Flutter, arquitetura, testes e CI, não
completar uma enciclopédia.

## Decisão

- O conteúdo cobre só as duas primeiras gerações vendidas no Brasil
  (Mk1, 2000–2009, e Mk2, 2008–2013), com hatch e sedã.
- O código não assume quantas gerações existem: tudo vem dos JSON.

## Consequências

- A linha do tempo mostra 2 gerações, não 4. O filtro Global/Brasil
  continua existindo, mas hoje os dois filtros mostram o mesmo resultado.
- Mk3 e Mk4 entram depois só com conteúdo (JSON + imagens), sem mudar
  telas nem modelos. O estado "geração sem versões cadastradas" já cobre
  uma geração cadastrada antes das fichas.

## Imagens provisórias

- As 4 imagens atuais (`assets/images/mk1-*.jpg`, `mk2-*.jpg`) vieram de
  sites de notícias e anúncios, sem licença verificada. O `credits.json`
  registra isso com honestidade: autor desconhecido, licença "não
  verificada" e a URL de origem.
- Ficam até serem trocadas por imagens com licença livre (Wikimedia
  Commons). A troca muda só os arquivos e o `credits.json`, não o código.
