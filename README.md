# Participação e Deliberação no Controle Concentrado de Constitucionalidade: relatório parcial de progresso

Apresentação desenvolvida pelo **Prof. Dr. Ulisses Levy Silvério dos Reis** (PPGD/UFERSA) para a reunião de acompanhamento dos pós-doutorandos do Centro de Estudos Constitucionais do Supremo Tribunal Federal (CESTF), em 14 de dezembro de 2026. Reúne, em cerca de dez minutos, o progresso da pesquisa sobre a participação de amici curiae e o volume deliberativo do STF no controle concentrado de constitucionalidade (2011-2025), com o resultado preliminar de um dos cinco testes de hipótese.

A pesquisa é desenvolvida no âmbito do Programa CAPES/STF de Apoio a Pesquisas Jurídicas Constitucionais (Edital nº 02/2026), sob supervisão da Profa. Dra. Juliana Neuenschwander Magalhães (PPGD/UFRJ).

## Acesso

- [Slides on-line](https://ulisseslsreis.github.io/apresentacao_relatorio_parcial_cestf_14.12.2026/)
- [Versão em PDF](relatorio_parcial_cestf_14.12.2026.pdf)

## Conteúdo

1. A participação da sociedade no STF por meio dos amici curiae
2. Por que a proposta original mudou
3. A pergunta da pesquisa e os quatro sinais de volume deliberativo
4. A base construída a partir do Corte Aberta e dos acórdãos
5. O teste apresentado: votos próprios de Ministros além do relator e os limiares de palavras
6. Como comparar casos parecidos (variáveis de controle)
7. Resultado preliminar com e sem amicus
8. Resultado preliminar pelo número de amici
9. O que o resultado diz e o que não diz
10. Próximos passos

Os resultados são preliminares e descrevem associações, não efeitos causais.

## Reprodução local

Requer [Quarto](https://quarto.org/) e, para a figura do slide 7, R com os pacotes `ggplot2` e `scales`.

```bash
Rscript codigos/1_figura_slide7_probabilidade_predita.R   # regera a figura do slide 7
quarto render                                              # gera os slides em docs/
```

As falas do apresentador estão nas notas de cada slide (tecla **S** no navegador). O PDF é gerado a partir da página servida localmente com `?print-pdf`, pelo script `codigos/2_imprimir_pdf.py`, que usa o Google Chrome e o pacote Python `websocket-client`.

## Estrutura

```
apresentacao_relatorio_parcial_cestf_14.12.2026/
├── index.qmd                                   # slides (Quarto + reveal.js) e falas
├── styles.css                                  # visual do site pessoal, tema claro
├── _quarto.yml                                 # saída em docs/ (GitHub Pages)
├── imagens/                                    # logo do CESTF e figura do slide 7
├── codigos/
│   ├── 1_figura_slide7_probabilidade_predita.R
│   └── 2_imprimir_pdf.py
├── relatorio_parcial_cestf_14.12.2026.pdf
└── docs/                                       # versão publicada
```

## Licença

O código (`codigos/`, `styles.css` e a estrutura dos slides) está sob a licença MIT. O texto, os dados apresentados e a marca do CESTF/STF não estão cobertos por ela.

## Autor

**Ulisses Levy Silvério dos Reis**  
Professor dos Cursos de Bacharelado e do Programa de Pós-Graduação em Direito da UFERSA. Pós-doutorando no Centro de Estudos Constitucionais do STF (CESTF).

[Site](https://ulisseslsreis.github.io/) | [ORCID](https://orcid.org/0000-0003-1476-416X) | [Lattes](https://lattes.cnpq.br/5041818002534490) | [Google Scholar](https://scholar.google.com/citations?user=6zJErcYAAAAJ&hl=pt-BR) | [ResearchGate](https://www.researchgate.net/profile/Ulisses-Reis-2) | [GitHub](https://github.com/ulisseslsreis) | [LinkedIn](https://www.linkedin.com/in/ulisses-reis-797919247/) | [Bluesky](https://bsky.app/profile/ulissesreis.bsky.social) | [Instagram](https://www.instagram.com/ulisseslsreis/)
