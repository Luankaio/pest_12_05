# Plano de Trabalho — Fatores que Influenciam o Aumento do Preço da Gasolina no Brasil

**Disciplina:** Probabilidade e Estatística — IFCE Fortaleza
**Professor:** Valberto Feitosa
**Equipe:** Luan Kaio Silveira e Gustavo de Abreu Herculano
**Opção escolhida:** Opção 01 — Análise de Base de Dados Existente

---

## 1. Pergunta de pesquisa

> Quais são os principais fatores que explicam o aumento do preço da gasolina no Brasil entre **2019 e 2024**, e qual a força da influência de cada um (petróleo Brent, câmbio dólar/real, carga tributária e região)?

## 2. Hipóteses que vamos testar

São essas hipóteses que dão direção à análise — cada etapa serve para confirmar ou refutar uma delas.

| # | Hipótese | Como vamos testar |
|---|----------|-------------------|
| H1 | O preço da gasolina sobe junto com o **petróleo Brent** | Correlação de Pearson + R² entre série mensal do Brent e do preço médio da gasolina |
| H2 | O preço da gasolina sobe quando o **dólar se valoriza** frente ao real | Correlação de Pearson + R² entre PTAX e preço médio da gasolina |
| H3 | Existem **diferenças significativas entre regiões** do Brasil | Comparação de médias e boxplots por região (N, NE, CO, SE, S) — explicada principalmente pela alíquota de ICMS |
| H4 | Eventos macroeconômicos (pandemia 2020, pico inflacionário 2021–2022, mudança na política da Petrobras em 2023) **alteram o patamar** dos preços | Análise temporal por períodos (subgrupos), comparação de média/mediana/desvio-padrão antes e depois |
| H5 | O **dólar tem maior poder explicativo do que o Brent** no preço final (porque o Brent já é cotado em US$) | Comparação dos R² de H1 e H2 |

## 3. Fatores a investigar (variáveis)

| Variável | Tipo | Unidade | Fonte |
|----------|------|---------|-------|
| Preço médio da gasolina comum | Quantitativa contínua | R$/litro | ANP |
| Preço do petróleo Brent | Quantitativa contínua | US$/barril | IPEAData / EIA |
| Taxa de câmbio (PTAX venda) | Quantitativa contínua | R$/US$ | Banco Central |
| Carga tributária sobre a gasolina | Quantitativa contínua | % do preço final | Petrobras / Ministério da Fazenda |
| Região do Brasil | Qualitativa nominal | N, NE, CO, SE, S | ANP |
| Período (mês/ano) | Quantitativa discreta | — | — |

---

## 4. Bases de dados — onde puxar (com links)

Você comentou com o professor que usariam **gov.br/ANP**. Está ótimo (é a fonte oficial e primária). Abaixo deixo a fonte oficial + algumas **alternativas que já vêm limpas em CSV** para economizar tempo.

### 4.1 Preço da gasolina — ANP (fonte oficial)

- **Portal oficial (lista de arquivos por semestre):**
  https://www.gov.br/anp/pt-br/centrais-de-conteudo/dados-abertos/serie-historica-de-precos-de-combustiveis
  Nessa página há links para arquivos CSV/XLSX de **preços semanais por município**, separados por semestre (ex.: `precos-semestrais-ca-2024-01.csv`). Você baixa um arquivo por semestre e concatena no Python.

- **Alternativa (já limpa, recomendada):** **Base dos Dados**
  https://basedosdados.org/dataset/br-anp-precos-combustiveis
  Mesmos dados da ANP, já normalizados, com colunas padronizadas e CSV pronto para download. Reduz muito o pré-processamento.

- **Alternativa (histórico longo, pronto):** **Kaggle — Gas Prices in Brazil**
  https://www.kaggle.com/datasets/matheusfreitag/gas-prices-in-brazil
  CSV consolidado por estado/região, 2004–2021. Ótimo se quisermos um pré-piloto rápido enquanto baixamos os dados da ANP.

### 4.2 Petróleo Brent

- **IPEAData (recomendado, CSV direto):**
  http://www.ipeadata.gov.br/Default.aspx → pesquisar **"Brent"** → série **EIA366_PBRENT366** (preço diário, US$/barril).
  Tem botão de download em CSV/XLS direto na página da série.

- **Alternativa internacional:** U.S. EIA
  https://www.eia.gov/dnav/pet/hist/RBRTEd.htm (série diária Europe Brent Spot Price, em US$/barril, exportável em CSV).

### 4.3 Câmbio (dólar / real) — Banco Central

- **API SGS do BCB (CSV direto via URL, sem login):**
  Série **1** (Dólar comercial — cotação de venda, PTAX). Exemplo de URL pronta para baixar:
  ```
  https://api.bcb.gov.br/dados/serie/bcdata.sgs.1/dados?formato=csv&dataInicial=01/01/2019&dataFinal=31/12/2024
  ```
  Basta abrir essa URL no navegador e salva o CSV.

- **Portal de séries temporais (para navegar):**
  https://www3.bcb.gov.br/sgspub/

### 4.4 Carga tributária da gasolina

- **Petrobras — Composição de Preços:**
  https://precos.petrobras.com.br/ (página com a decomposição: realização Petrobras + ICMS + CIDE + PIS/COFINS + distribuição/revenda + etanol anidro).
  Não tem CSV direto — vamos transcrever para uma planilha manualmente (são poucos pontos: ~5 valores por ano).

- **Confaz / Ministério da Fazenda — alíquotas de ICMS por UF:**
  https://www.confaz.fazenda.gov.br/ (tabelas de alíquotas por estado, em PDF/HTML).

> **Recomendação:** começamos com **ANP (via Base dos Dados) + IPEAData (Brent) + BCB (câmbio)**. Esse trio já fecha o trabalho com folga. A carga tributária entra como variável **complementar**, citada na discussão e em uma tabela resumo (sem virar série temporal).

---

## 5. Plano passo a passo (etapas de execução)

### Etapa 1 — Coleta dos dados (1ª semana)

1. Baixar da **Base dos Dados** o CSV `br_anp_precos_combustiveis` (preço da gasolina por município/semana, 2019–2024).
2. Baixar do **IPEAData** a série **EIA366_PBRENT366** em CSV (Brent diário).
3. Baixar do **BCB** a série 1 em CSV via a URL da API (PTAX diário, 2019–2024).
4. Transcrever para uma planilha simples a **composição de preço da gasolina** divulgada pela Petrobras (1 valor por ano, 2019–2024) — só para a tabela de impostos.

> Resultado da etapa: 4 arquivos brutos em `/dados/raw/`.

### Etapa 2 — Limpeza e organização (1ª–2ª semana)

1. Filtrar o CSV da ANP só para **gasolina comum**, descartar diesel/etanol/GNV.
2. Agregar preço da ANP por **mês × região** (média mensal). Saímos de ~milhões de linhas para ~360 (6 anos × 12 meses × 5 regiões).
3. Agregar Brent e câmbio também por **mês** (média mensal).
4. Fazer o **merge** das três séries em uma única planilha `dados_consolidados.csv` com colunas:
   `mes, ano, regiao, preco_gasolina, brent_usd, cambio_brl, carga_tributaria_pct`.

> Resultado da etapa: 1 CSV limpo e pronto para análise.

### Etapa 3 — Estatística descritiva (2ª semana)

Para cada variável quantitativa (`preco_gasolina`, `brent_usd`, `cambio_brl`), calcular:

- **Tendência central:** média, mediana, moda
- **Dispersão:** desvio-padrão, variância, amplitude
- **Separatrizes:** Q1, Q3, intervalo interquartil
- **Forma:** mínimo, máximo

Tudo isso **global** e também **quebrado por região** e **por ano** — é o que vai gerar a maior parte das tabelas dos slides.

### Etapa 4 — Análise gráfica (2ª–3ª semana)

| Pergunta | Gráfico |
|---------|---------|
| Como o preço evoluiu no tempo? | **Linha:** preço médio mensal Brasil 2019–2024 |
| Como Brent e câmbio evoluíram no mesmo período? | **Linha sobreposta** (eixo duplo) preço × Brent × câmbio |
| O preço varia muito entre regiões? | **Boxplot** por região |
| Em quais faixas de preço os dados se concentram? | **Histograma** do preço |
| Existe relação preço × Brent? | **Dispersão (scatter)** com reta de regressão |
| Existe relação preço × câmbio? | **Dispersão (scatter)** com reta de regressão |
| Qual fator pesa mais? | **Barras** comparando os R² de Brent vs câmbio |

### Etapa 5 — Análise de associação (3ª semana)

1. **Correlação de Pearson** entre:
   - preço da gasolina × Brent
   - preço da gasolina × câmbio
   - preço da gasolina × Brent×câmbio (variável combinada — "Brent em reais")
2. **Coeficiente de determinação R²** para cada par.
3. **Comparação de médias entre regiões:** preço médio por região + boxplot — interpretar diferença pela alíquota de ICMS.
4. **Comparação por períodos:** média/mediana antes e depois de eventos-chave:
   - Pré-pandemia (2019)
   - Pandemia (2020)
   - Pico inflacionário (2021–2022)
   - Pós-mudança da política da Petrobras (2023–2024)

### Etapa 6 — Conclusões e slides (4ª semana)

1. Responder cada hipótese (H1–H5) com base nos resultados.
2. Montar os slides com:
   - Descrição do dataset e fonte
   - Pergunta e hipóteses
   - 1 slide por gráfico/tabela principal
   - Slide final com a resposta à pergunta de pesquisa
3. Revisão final.

---

## 6. Ferramenta sugerida

**Python + pandas + matplotlib** (Jupyter Notebook ou Google Colab). Já usamos `pandas`/`fetch_ucirepo` na Lista 1 — o ferramental está no mesmo nível.

Estrutura mínima do projeto:
```
pest_12_05/
├── dados/
│   ├── raw/         # CSVs originais (ANP, Brent, BCB)
│   └── processed/   # dados_consolidados.csv
├── notebooks/
│   └── analise.ipynb
└── slides/
```

---

## 7. Decisões tomadas

- **Apresentação:** 12/05/2026 (amanhã)
- **Recorte temporal:** 2019–2024
- **Escopo regional:** **5 macrorregiões** (N, NE, CO, SE, S)
- **Carga tributária:** entra apenas como **tabela resumo** num slide de contexto (não vira série temporal — economia de tempo)
- **Divisão de tarefas:** definir entre Luan e Gustavo no início da execução

## 8. Influências externas regionais (a citar no slide de comparação por região)

Além do **ICMS** (alíquotas variam de ~17% a ~31% entre UFs — fator principal), outros fatores que justificam diferenças regionais nos boxplots:

| Fator | Efeito |
|---|---|
| Distância das refinarias (N/NE longe de RJ/SP) | Frete encarece preço final |
| Logística fluvial no Norte (balsas no rio) | Aumenta custo de distribuição |
| Concentração de distribuidoras no interior | Menos competição → margem maior |
| Proximidade de produtores de etanol (SP, GO, MT) | Pode reduzir preço final na SE/CO |

Esses pontos não precisam virar análise quantitativa — bastam como **legenda interpretativa** dos gráficos.

## 9. Formato de entrega

- **Análise:** Jupyter Notebook / Google Colab → matplotlib salva PNGs em `slides/figs/`
- **Slides:** Beamer (mantém o padrão LaTeX da Lista 1) com `\includegraphics` dos PNGs
- **Entregáveis finais:**
  - `slides.pdf` (Beamer compilado)
  - `analise.ipynb` (notebook com todo o código)
  - `dados/processed/dados_consolidados.csv` (base limpa)

## 10. Cronograma compactado (1 dia)

| Bloco | Tarefa | Tempo estimado |
|---|---|---|
| 1 | Coletar os 3 CSVs (ANP via Base dos Dados, Brent IPEA, câmbio BCB) | 30–60 min |
| 2 | Limpar e consolidar em 1 CSV mensal × região | 1–2 h |
| 3 | Estatística descritiva (média, mediana, moda, desvio, quartis) | 1 h |
| 4 | Gráficos (linha, boxplot, histograma, 2 scatters com R²) | 2 h |
| 5 | Análise de correlação + comparação regional + comparação por período | 1 h |
| 6 | Montar Beamer com os PNGs + texto curto | 2 h |
| 7 | Revisão e ensaio | 1 h |

> **Tempo total:** ~8–10 h. Dá pra fazer hoje + manhã de amanhã.
