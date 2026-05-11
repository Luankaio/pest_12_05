# Esqueleto da Apresentação — Trabalho Final N1

> **Tema:** Fatores que Influenciam o Aumento do Preço da Gasolina no Brasil (2019–2024)
> **Formato sugerido:** Beamer (PDF) — 15–18 slides — duração ~12 min
> **Imagens:** todas geradas pelo `analise_gasolina.ipynb` na pasta de execução

---

## Estrutura geral (3 atos)

| Ato | Slides | Objetivo |
|---|---|---|
| **1. Contexto** | 1–6 | Apresentar o problema, justificativa e dados |
| **2. Análise** | 7–14 | Mostrar o que os dados dizem (descritiva + gráficos + correlações) |
| **3. Resposta** | 15–17 | Responder a pergunta de pesquisa e concluir |

---

## SLIDE 1 — Capa

**Conteúdo:**
- Título: *Fatores que Influenciam o Aumento do Preço da Gasolina no Brasil*
- Subtítulo: Análise estatística do período 2019–2024
- IFCE Fortaleza — Probabilidade e Estatística
- Prof. Valberto Feitosa
- Luan Kaio Silveira • Gustavo de Abreu Herculano
- Data da apresentação

**Falar:** *"Bom dia/tarde. Nosso trabalho investiga, com dados oficiais, o que explica o aumento do preço da gasolina no Brasil nos últimos 6 anos."*

---

## SLIDE 2 — Problema de pesquisa

**Conteúdo (texto curto, em destaque):**
> *Quais são os principais fatores que explicam o aumento do preço da gasolina no Brasil entre 2019 e 2024, e qual a força da influência de cada um?*

**Bullet abaixo da pergunta:**
- Petróleo Brent (matéria-prima)
- Câmbio dólar/real (gasolina é importada/cotada em US$)
- Carga tributária (ICMS, CIDE, PIS/COFINS)
- Diferenças regionais

**Falar:** *"O preço da gasolina afeta diretamente o transporte, o frete e o custo de quase tudo. Investigar o que move esse preço é entender uma das variáveis mais sensíveis da economia brasileira."*

---

## SLIDE 3 — Justificativa

**Conteúdo (3 bullets curtos):**
- **Impacto econômico:** combustível pesa no IPCA e no custo de vida das famílias
- **Volatilidade alta:** entre 2019 e 2024 o Brasil passou por COVID, guerra na Ucrânia e mudança na política de preços da Petrobras
- **Decisão informada:** entender os fatores ajuda consumidores, empresas e gestores públicos

**Falar:** *"Não estamos só descrevendo preço — estamos medindo quanto cada fator pesa."*

---

## SLIDE 4 — Hipóteses

**Conteúdo (tabela):**

| # | Hipótese |
|---|---|
| H1 | Gasolina sobe junto com o **Brent** |
| H2 | Gasolina sobe quando o **dólar valoriza** |
| H3 | Existe diferença **entre regiões** (ICMS, logística) |
| H4 | **Eventos macroeconômicos** mudam o patamar do preço |
| H5 | O **dólar tem mais peso** que o Brent (Brent já é em US$) |

**Falar:** *"São essas as cinco hipóteses que vamos testar com os dados."*

---

## SLIDE 5 — Dados utilizados

**Conteúdo (tabela):**

| Variável | Fonte | Frequência |
|---|---|---|
| Preço gasolina comum (R$/L) | ANP via IPEAData | Mensal |
| Petróleo Brent (US$/bbl) | EIA via IPEAData | Diária → mensal |
| Câmbio PTAX venda (R$/US$) | Banco Central — API SGS | Diária → mensal |
| Carga tributária | Petrobras / Confaz | Anual (referência) |

**Rodapé:** *Todas as séries baixadas via API pública. Período: jan/2019 a dez/2024.*

**Falar:** *"Tudo é dado oficial, de órgãos públicos brasileiros, baixado por API."*

---

## SLIDE 6 — Metodologia

**Conteúdo (fluxo, 4 caixas):**

```
[Coleta]  →  [Limpeza/Consolidação mensal]  →  [Análise estatística]  →  [Conclusões]
```

**Bullets das técnicas aplicadas:**
- Estatística descritiva (média, mediana, moda, desvio, variância, quartis, amplitude)
- Visualizações (linha, boxplot, histograma, dispersão)
- Correlação de Pearson + Coeficiente de determinação R²
- Comparação entre grupos (períodos macroeconômicos)

**Falar:** *"Aplicamos as técnicas vistas em sala: descritiva, dispersão, separatrizes e medidas de associação."*

---

## SLIDE 7 — Estatística descritiva (tabela)

**Imagem:** nenhuma — tabela direto no slide

**Conteúdo:** copiar a tabela `resumo` do notebook (seção 8). Aproximadamente:

| Medida | Gasolina (R$/L) | Brent (US$/bbl) | Câmbio (R$/US$) |
|---|---|---|---|
| Média    | ... | ... | ... |
| Mediana  | ... | ... | ... |
| Moda     | ... | ... | ... |
| Desvio-p | ... | ... | ... |
| Q1       | ... | ... | ... |
| Q3       | ... | ... | ... |
| Mín–Máx  | ... | ... | ... |

**Falar:** *"Esse é o resumo numérico. Em particular, repare que o preço da gasolina foi de R$X (mín) até R$Y (máx) — uma amplitude de R$Z em 6 anos."*

> **Dica:** destacar **3 números** em negrito (o mais marcante) — não tentar narrar a tabela inteira.

---

## SLIDE 8 — Evolução do preço da gasolina

**Imagem:** `fig_gasolina.png`

**O que mostrar:** série temporal mensal 2019–2024 com 3 linhas verticais marcando COVID-19, Guerra Ucrânia e Nova política Petrobras.

**Falar (narrativa em 3 movimentos):**
1. *"Em 2019, antes da pandemia, o preço estava estável em torno de R$4,5/L."*
2. *"A partir do início de 2021, com a recuperação econômica e o dólar alto, dispara — passa de R$7,5/L em meados de 2022."*
3. *"A partir de 2023 cai e estabiliza com a nova política da Petrobras."*

> **Esse é o slide âncora visual da apresentação.** É aqui que o professor vai entender 80% da história.

---

## SLIDE 9 — Os dois suspeitos: Brent e câmbio

**Imagem:** `fig_brent_cambio.png` (eixo duplo)

**Falar:** *"Esses são os dois principais candidatos a explicar o preço. O Brent oscilou bastante por motivos geopolíticos — caiu na pandemia, disparou com a guerra. O dólar tem um padrão mais regular de alta sustentada."*

**Conclusão visual:** apontar que **as duas curvas têm formas parecidas com a da gasolina**, mas o câmbio tem trajetória mais consistente de alta.

---

## SLIDE 10 — As 3 séries lado a lado (normalizadas)

**Imagem:** `fig_comparado.png`

**Falar:** *"Para comparar a intensidade de cada variação, colocamos as três séries na mesma base: 100 em janeiro de 2019. Assim conseguimos ver qual subiu mais."*

**Insight pra apontar com o dedo:**
- Brent oscilou mais (volatilidade)
- Câmbio subiu de forma mais constante
- Gasolina seguiu uma trajetória **intermediária** — mais próxima do câmbio do que do Brent

> Esse slide já dá um primeiro indício pra H5 (câmbio pesa mais que Brent).

---

## SLIDE 11 — Distribuição: boxplots e histogramas

**Imagem:** `fig_boxplots.png` (ou se couber, **lado a lado** com `fig_histogramas.png` em 2 colunas Beamer)

**Falar:** *"Os boxplots mostram a dispersão de cada variável. Repare nos quartis — a gasolina tem mediana em torno de R$X, mas com cauda superior longa, indicando os meses de pico em 2022."*

**Mencionar:**
- Existe **outlier**? (o boxplot mostra)
- Distribuição é simétrica ou enviesada?

---

## SLIDE 12 — Comparação por período

**Imagem:** `fig_periodos.png`
**+ tabela** ao lado (comp do notebook, seção 9)

**Falar:** *"Dividimos os 6 anos em 4 períodos macroeconômicos para testar a hipótese H4."*

| Período | Média (R$/L) | Desvio |
|---|---|---|
| Pré-pandemia (2019) | ... | ... |
| Pandemia (2020) | ... | ... |
| Pico inflacionário (2021–22) | ... | ... |
| Nova política Petrobras (2023–24) | ... | ... |

**Conclusão:** *"H4 confirmada — os patamares são claramente distintos. O pico de 2021–22 é estatisticamente diferente dos demais períodos."*

---

## SLIDE 13 — Gasolina × Brent (em reais)

**Imagem:** `fig_scatter_brent.png`

**Falar:** *"Aqui testamos H1. No eixo X, o Brent convertido para reais — isto é, US$ × câmbio, que é como ele realmente chega na refinaria brasileira. R² = X,XXX significa que o Brent em reais explica XX% da variação do preço da gasolina."*

**Apontar:** o R² no título do gráfico

---

## SLIDE 14 — Gasolina × Câmbio

**Imagem:** `fig_scatter_cambio.png`

**Falar:** *"Mesma análise para o câmbio (H2). R² = X,XXX — o câmbio sozinho explica XX% da variação."*

**Conexão com o próximo slide:** *"E qual dos dois pesa mais? Veremos a seguir."*

---

## SLIDE 15 — O veredito: comparação de R²

**Imagem:** `fig_r2.png` (barras horizontais)
**+** `fig_correlacao.png` (heatmap) — se quiser usar 2 colunas

**Falar (este é o slide do clímax):**
- *"Brent sozinho, em dólar: R² = ...."*
- *"Câmbio sozinho: R² = ...."*
- *"Brent em reais (combinação dos dois): R² = ...."*

**Conclusão clara:** *"O fator com maior poder explicativo individual é [X]. A combinação dos dois (Brent em reais) supera ambos isoladamente — confirmando que **gasolina é precificada com matéria-prima em dólar**."*

---

## SLIDE 16 — Diferenças regionais (sem dado quantitativo, só contextual)

**Conteúdo (sem imagem — texto + tabela):**

> A literatura aponta as seguintes causas para diferenças regionais nos preços:

| Fator | Efeito esperado |
|---|---|
| **ICMS** (17%–31% entre UFs) | Principal — define base tributária |
| **Distância das refinarias** | Frete encarece N e NE |
| **Logística fluvial** no Norte | Custo extra de distribuição |
| **Concentração de mercado** | Menos competição = margem maior |
| **Proximidade de etanol** (SP, GO, MT) | Pode reduzir preço final |

**Falar:** *"H3 (regiões) — não testamos quantitativamente nesta análise por escolha de escopo, mas a literatura confirma que as 5 regiões têm preços sistematicamente diferentes por esses fatores. ICMS é o principal."*

> Esse slide existe pra responder H3 de forma honesta: "decidimos não medir, mas explicamos por quê."

---

## SLIDE 17 — Resposta às hipóteses (resumo)

**Conteúdo (tabela):**

| Hipótese | Resultado | Evidência |
|---|---|---|
| **H1** Gasolina × Brent | ✅ Confirmada | r = ... R² = ... |
| **H2** Gasolina × Câmbio | ✅ Confirmada | r = ... R² = ... |
| **H3** Diferença regional | ↪ Não medida | ICMS varia 17–31% |
| **H4** Eventos macro alteram patamar | ✅ Confirmada | Médias diferem entre períodos |
| **H5** Câmbio pesa mais que Brent | ❓ depende | Brent em R$ ganha de ambos isolados |

**Falar:** *"Em resumo: o preço da gasolina é explicado principalmente pela combinação Brent × câmbio. Eventos macroeconômicos deslocam o patamar e as regiões adicionam variação cruzada via ICMS."*

---

## SLIDE 18 — Conclusão e referências

**Conteúdo (2 colunas):**

**Coluna 1 — Conclusões:**
- O preço da gasolina **+XX,X%** em 6 anos
- **Brent em reais** é o melhor preditor (R² ≈ 0,XX)
- Patamares macroeconômicos **são estatisticamente distintos**
- Dimensão regional **fica como trabalho futuro**

**Coluna 2 — Referências:**
- ANP / IPEAData — `gov.br/anp` e `ipeadata.gov.br`
- Banco Central — `bcb.gov.br` (API SGS série 1)
- EIA — preço Brent
- Petrobras — composição de preços

**Falar (fechamento):** *"Esse trabalho mostra que dá pra explicar quase toda a variação do preço da gasolina com duas variáveis bem escolhidas. Obrigado, perguntas?"*

---

# Mapa rápido: imagem → slide

| Arquivo PNG | Slide | Função |
|---|---|---|
| `fig_gasolina.png` | 8 | Slide âncora — narrativa principal |
| `fig_brent_cambio.png` | 9 | Apresenta os dois suspeitos |
| `fig_comparado.png` | 10 | Comparação de intensidade |
| `fig_boxplots.png` | 11 | Dispersão |
| `fig_histogramas.png` | 11 | Distribuição (opcional, ao lado) |
| `fig_periodos.png` | 12 | Comparação entre grupos |
| `fig_scatter_brent.png` | 13 | H1 — correlação Brent |
| `fig_scatter_cambio.png` | 14 | H2 — correlação câmbio |
| `fig_r2.png` | 15 | Slide do clímax |
| `fig_correlacao.png` | 15 | Apoio ao slide do clímax |

---

# Dicas finais

1. **Tempo:** 12 min ÷ 18 slides ≈ 40 s por slide. Não tente narrar tudo — destaque **1 ideia por slide**.
2. **Ensaio:** corra a apresentação inteira pelo menos 1× antes — vai descobrir slides que você "trava".
3. **Divisão de fala:** Luan fala 1–9, Gustavo fala 10–18 (ou inverso). Combine antes.
4. **Pergunta provável do professor:**
   - *"Por que vocês escolheram esses fatores?"* → resposta: justificativa do slide 3
   - *"Por que não testaram regiões?"* → resposta: escopo + slide 16
   - *"O que é R²?"* → "é o quadrado da correlação, mede quanto a variável X explica da variação de Y, de 0 a 1"
5. **Backup:** leve o PDF dos slides e o notebook **rodado** (com saídas) — se o projetor falhar, mostra do notebook.
