# ADR 0002 — Tema: tokens derivados para contraste, ColorScheme e fontes

- **Status:** aceito
- **Data:** 2026-11-29

## Contexto

O enunciado define 9 tokens de cor da marca e exige WCAG AA (4,5:1 para texto
normal, 3:1 para texto grande e componentes gráficos). Ao calcular o contraste
de todos os pares que o tema realmente usa, apareceram três casos que a tabela
do enunciado não cobria:

| Uso previsto | Contraste | Resultado |
|---|---|---|
| `primary` (#4C6BF8) em links e abas sobre `navy` | 3,59:1 | Reprova para texto |
| `action` (#2DBE5E) como ponto forte sobre branco | 2,43:1 | Reprova até para ícone |
| `accent` (#FF3167) como ponto fraco sobre `navy` | 4,43:1 | Reprova para texto |

## Decisão

1. **Tokens derivados:** mesmo matiz da cor de marca, luminosidade ajustada até
   passar 4,5:1 no pior fundo do tema (`AppColors`, seção "Derivados").
   As cores de marca originais continuam onde não há texto.
2. **ColorScheme:** `ColorScheme.fromSeed` + `copyWith` fixando os papéis de
   marca (`primary`, `secondary`, `tertiary`, `surface` e seus `on*`).
3. **Teste de contraste:** `test/app/theme/contrast_test.dart` lê as cores do
   tema montado (não dos tokens) e exige 4,5:1 em todos os pares.
4. **Tema:** segue o sistema (`ThemeMode.system`). O seletor manual entra com
   a persistência de preferências.
5. **Fontes:** Poppins e Inter estáticas empacotadas como assets.

## Alternativas consideradas

| Decisão | Alternativa | Por que não |
|---|---|---|
| Tokens derivados | Usar as cores da marca e restringir o uso (ex.: rosa só em ícone) | Regra que depende de disciplina em cada tela; o teste não teria como garantir |
| `fromSeed` + `copyWith` | `ColorScheme(...)` 100% manual | ~30 papéis para definir à mão; o que ficar de fora cai em padrão sem relação com a marca |
| `fromSeed` + `copyWith` | Só `fromSeed` | Gera tons próprios e altera as cores da marca (vetado pelo enunciado) |
| Segue o sistema | Escuro fixo como padrão | O enunciado cita os dois; seguir o sistema respeita a escolha de acessibilidade do usuário e é o requisito verificável |
| Fontes como assets | Pacote `google_fonts` | Baixa as fontes em tempo de execução: exige rede e expõe o IP do usuário a um terceiro |

## Consequências

- No tema escuro, o `primary` é claro (#6781F9) e o texto sobre ele é `navy`,
  o padrão do Material 3 para modo escuro.
- O botão verde de ação usa texto `navy` nos dois temas; texto branco sobre
  verde (2,43:1) é proibido.
- Mudar qualquer token ou mapeamento de papel quebra o teste se reduzir o
  contraste abaixo do mínimo.
- Fontes somam ~1,5 MB no APK; a licença OFL exige distribuir o texto da
  licença (assets/fonts/*-OFL.txt; registro no app na tela de créditos).
