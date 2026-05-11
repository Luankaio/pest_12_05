# CLAUDE.md — Projeto Final N1 · Probabilidade e Estatística

## Contexto geral

**Disciplina:** Probabilidade e Estatística — IFCE Fortaleza  
**Professor:** Valberto Feitosa  
**Equipe:** Luan Kaio Silveira e Gustavo de Abreu Herculano  
**Apresentação:** 12/05/2026 (hoje)  
**Opção escolhida:** Opção 01 — Análise de Base de Dados Existente  

---

## O que o professor pediu (requisitos do trabalho)

O trabalho é um **projeto de pesquisa estatística** com os seguintes requisitos obrigatórios:

- **Pergunta de pesquisa** clara e bem definida
- **Hipóteses** testáveis (pelo menos 3–5)
- **Coleta de dados reais** de fontes oficiais ou públicas
- **Estatística descritiva** completa: média, mediana, moda, desvio-padrão, variância, quartis (Q1 e Q3), amplitude, mínimo e máximo
- **Visualizações obrigatórias:** gráfico de linha (temporal), boxplot, histograma, dispersão (scatter) com reta de regressão
- **Medidas de associação:** Correlação de Pearson (r) e Coeficiente de determinação (R²)
- **Comparação entre grupos** (ex: regiões, períodos)
- **Conclusão** respondendo cada hipótese com evidência dos dados
- **Entrega:** slides em PDF + notebook/código com a análise

O professor confirmou que a fonte ANP (`gov.br/anp`) é adequada. O trabalho usa a **Opção 01**, que consiste em pegar uma base de dados existente e fazer análise estatística sobre ela — não é coleta primária.

---

## Tema escolhido

> **"Fatores que Influenciam o Aumento do Preço da Gasolina no Brasil (2019–2024)"**

### Pergunta de pesquisa

> Quais são os principais fatores que explicam o aumento do preço da gasolina no Brasil entre 2019 e 2024, e qual a força da influência de cada um (petróleo Brent, câmbio dólar/real, carga tributária e região)?

---

## Hipóteses (H1–H5)

| # | Hipótese | Como testar |
|---|---|---|
| **H1** | O preço da gasolina sobe junto com o **petróleo Brent** | Correlação de Pearson + R² entre Brent mensal e preço médio da gasolina |
| **H2** | O preço da gasolina sobe quando o **dólar se valoriza** frente ao real | Correlação de Pearson + R² entre PTAX e preço médio da gasolina |
| **H3** | Existem **diferenças entre regiões** do Brasil | Boxplot por região (N, NE, CO, SE, S) — principal causa: ICMS varia de 17% a 31% entre UFs |
| **H4** | **Eventos macroeconômicos** alteram o patamar dos preços | Análise por períodos: Pré-pandemia / Pandemia / Pico inflacionário / Nova política Petrobras |
| **H5** | O **dólar tem mais peso** que o Brent | Comparar os R² de H1 e H2; também testar Brent em R$ (= Brent × câmbio) |

---

## Variáveis do projeto

| Variável | Tipo | Unidade | Fonte |
|---|---|---|---|
| Preço médio da gasolina comum | Quantitativa contínua | R$/litro | ANP |
| Petróleo Brent | Quantitativa contínua | US$/barril | IPEAData (EIA366_PBRENT366) |
| Câmbio PTAX venda | Quantitativa contínua | R$/US$ | Banco Central (API SGS série 1) |
| Região | Qualitativa nominal | N, NE, CO, SE, S | ANP |
| Período | Temporal | mês/ano | — |

**Carga tributária:** entra apenas como tabela contextual em 1 slide (ICMS 17–31% por UF, CIDE, PIS/COFINS). Não vira série temporal — decisão de escopo.

---

## Arquivos do projeto

```
pest_12_05/
├── CLAUDE.md                    ← este arquivo
├── analise_gasolina.ipynb       ← notebook principal (código completo e funcionando)
├── plano_trabalho.md            ← plano detalhado com etapas, fontes, hipóteses
├── esqueleto_apresentacao.md    ← esqueleto completo dos 18 slides com script de fala
├── ca-2019-01.csv               ← arquivo ANP baixado durante testes (84 MB, pode deletar)
└── .venv/                       ← ambiente virtual Python com pandas, matplotlib, seaborn
```

**O que ainda NÃO existe e precisa ser criado:**
- `slides.tex` — template Beamer LaTeX com os 18 slides (ainda não criado)
- `fig_*.png` — os 12 gráficos (gerados rodando o notebook)
- `dados_consolidados.csv` — base limpa (gerada rodando o notebook)

---

## Notebook `analise_gasolina.ipynb` — estrutura e estado

O notebook está **completo e com código verificado**. As APIs foram testadas individualmente antes de escrever o código final. Ele ainda **não foi rodado de ponta a ponta** (os PNGs não existem ainda) porque os downloads da ANP demoram ~30–60 min.

### Estrutura do notebook (células em ordem):

1. `pip install` de dependências
2. Imports + configurações globais
3. **Câmbio** — BCB API SGS série 1
4. **Brent** — IPEA OData API (paginado, série EIA366_PBRENT366)
5. **ANP gasolina** — funções `baixar_bytes()` e `processar_anp()`
6. **ANP gasolina** — lista de URLs e download (bloco mais lento)
7. **Consolidação** — merge das 3 séries em `df` mensal + coluna `brent_brl`
8. `df.describe()`
9. Gráficos de evolução temporal (fig_gasolina, fig_brent_cambio, fig_comparado, fig_regioes)
10. Scatters com R² (fig_scatter_brent, fig_scatter_cambio)
11. Estatística descritiva (tabela `resumo`)
12. Boxplots (fig_boxplots) e histogramas (fig_histogramas)
13. Boxplot por região (fig_boxplot_regiao)
14. Comparação por período macroeconômico (fig_periodos)
15. Matriz de correlação Pearson (fig_correlacao)
16. Gráfico R² comparativo (fig_r2)
17. Lista de todos os PNGs salvos

### 12 figuras que o notebook gera:

| Arquivo | Conteúdo |
|---|---|
| `fig_gasolina.png` | Série temporal do preço + 3 marcos históricos (COVID, Guerra Ucrânia, Nova política Petrobras) |
| `fig_brent_cambio.png` | Brent e câmbio no mesmo período (eixo duplo) |
| `fig_comparado.png` | 3 séries normalizadas, base 100 = jan/2019 |
| `fig_regioes.png` | Preço por região ao longo do tempo |
| `fig_scatter_brent.png` | Scatter gasolina × Brent em R$ com r e R² |
| `fig_scatter_cambio.png` | Scatter gasolina × câmbio com r e R² |
| `fig_boxplots.png` | Boxplots das 3 variáveis principais |
| `fig_histogramas.png` | Histogramas das 3 variáveis com média e mediana marcadas |
| `fig_boxplot_regiao.png` | Boxplot do preço separado por região (N, NE, CO, SE, S) |
| `fig_periodos.png` | Boxplot por período macroeconômico |
| `fig_correlacao.png` | Heatmap de correlação de Pearson (4×4) |
| `fig_r2.png` | Barras horizontais comparando R² de Brent US$, Câmbio e Brent R$ |

---

## Detalhes técnicos críticos (coisas que deram problema e foram resolvidas)

### ANP — dois formatos de arquivo diferentes
- **2019–2021:** arquivos semestrais em `dsas/ca/ca-{ano}-0{sem}.csv` (~80 MB cada, 6 arquivos)
- **2022–2024:** arquivos mensais em `dsan/{ano}/precos-gasolina-etanol-{MM}.csv` (~9 MB cada, 36 arquivos)
- Encoding: `utf-8-sig` (tem BOM — NÃO usar `utf-8` ou `latin-1`)
- Separador: `;`, decimal: `,`
- Coluna do produto: `'GASOLINA'` (não `'GASOLINA COMUM'`)
- Colunas usadas: `'Regiao - Sigla'`, `'Produto'`, `'Data da Coleta'`, `'Valor de Venda'`

### ANP — download lento
Os arquivos de 80 MB precisam de download com streaming + retry. A função `baixar_bytes()` no notebook faz isso. Não usar `pd.read_csv(url)` direto — cai no meio.

### IPEA — biblioteca `ipeadatapy` está quebrada
A biblioteca `ipeadatapy` internamente chama `series_metadata['BIG THEME']` que não existe mais na API. **Não usar.** O notebook chama a API OData diretamente com `requests`:
```
http://www.ipeadata.gov.br/api/odata4/ValoresSerie(SERCODIGO='EIA366_PBRENT366')
```
A série tem ~14 mil registros e precisa paginação via `@odata.nextLink`.

### BCB câmbio — funciona perfeitamente
```
https://api.bcb.gov.br/dados/serie/bcdata.sgs.1/dados?formato=csv&dataInicial=01/01/2019&dataFinal=31/12/2024
```
Retorna 1508 observações diárias, de 3.65 a 6.20 R$/US$.

### IPEA não tem série de preço da gasolina ao consumidor
O IPEAData só tem dados de produção/preços na refinaria. Os dados de preço ao consumidor **só existem na ANP**. Por isso o notebook baixa os CSVs da ANP diretamente.

---

## Estrutura dos slides (18 slides, 3 atos)

O arquivo `esqueleto_apresentacao.md` tem o conteúdo completo de cada slide. Resumo:

| Ato | Slides | O que é |
|---|---|---|
| **1. Contexto** | 1–6 | Capa, pergunta, justificativa, hipóteses, dados, metodologia |
| **2. Análise** | 7–14 | Descritiva, gráficos temporais, dispersão, distribuição, comparações |
| **3. Resposta** | 15–18 | R², diferenças regionais, resposta às hipóteses, conclusão |

**Tempo:** ~12 min / 18 slides ≈ 40s por slide  
**Divisão sugerida:** Luan fala slides 1–9, Gustavo fala 10–18

---

## O que falta fazer

1. **Rodar o notebook** — gera os 12 PNGs e o `dados_consolidados.csv`  
   (demora ~30–60 min por causa dos downloads da ANP)

2. **Criar os slides no Overleaf** — Luan vai montar os 18 slides em LaTeX (Beamer) diretamente no Overleaf, usando o conteúdo do `esqueleto_apresentacao.md` e inserindo os PNGs gerados pelo notebook. **Não será feito pelo Claude — tarefa do Luan.**

3. **Preencher valores numéricos** nos slides (r, R², médias, amplitudes) — só depois de rodar o notebook

4. **Exportar o PDF** pelo próprio Overleaf

---

## Perguntas prováveis do professor (e respostas)

| Pergunta | Resposta |
|---|---|
| "Por que escolheram esses fatores?" | Brent e câmbio são os dois insumos que definem o preço de refinaria; eventos macroeconômicos explicam os saltos — slide 3 (justificativa) |
| "Por que não testaram regiões quantitativamente?" | Decisão de escopo — a literatura já explica a diferença pelo ICMS (17–31%), logística e etanol; slide 16 |
| "O que é R²?" | "Quadrado da correlação de Pearson — mede quanto a variação de X explica a variação de Y, escala de 0 a 1" |
| "Por que usaram correlação de Pearson?" | As variáveis são quantitativas contínuas e a relação esperada é linear — condições satisfeitas |
| "O que é a hipótese H5?" | Brent já é cotado em US$, então o câmbio dobra o efeito. Testamos comparando R² do Brent US$ vs R$ |

---

## Ambiente Python

```bash
cd /home/luansilvera/Downloads/Faculdade/pest_12_05
source .venv/bin/activate
jupyter notebook analise_gasolina.ipynb
```

Pacotes instalados no `.venv`: `requests`, `pandas`, `numpy`, `matplotlib`, `seaborn`, `jupyter`.

---

## Decisões de escopo já tomadas (não mudar)

- Período: **2019–2024** (jan a dez)
- Regiões: **5 macrorregiões** (N, NE, CO, SE, S) — não por UF
- Carga tributária: apenas **tabela contextual** (sem série temporal)
- Ferramenta: **Python + matplotlib** (não R, não Excel)
- Slides: **Beamer LaTeX via Overleaf** (feito pelo Luan, não gerado localmente)
- Frequência: **mensal** (médias mensais de dados diários/semanais)
