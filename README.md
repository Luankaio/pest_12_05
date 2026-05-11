# Fatores que Influenciam o Aumento do Preco da Gasolina no Brasil (2019-2024)

Projeto da disciplina de Probabilidade e Estatistica do IFCE sobre os fatores associados ao preco da gasolina no Brasil entre 2019 e 2024, com analise em Python e relatorio final em LaTeX.

## Estrutura

- `analise_gasolina.ipynb`: notebook principal de coleta, limpeza, analise e geracao dos graficos.
- `latex/slides.tex`: documento LaTeX principal.
- `latex/`: ativos consumidos pelo LaTeX, como figuras, CSV consolidado e logo.
- `compile.sh`: compila o arquivo LaTeX de `latex/` e gera `slides.pdf` na raiz do projeto.
- `guia_estudo_pdf.txt`: guia de estudo para explicar o PDF e os conceitos estatisticos.

## Requisitos

- Python 3.10+
- `pdflatex` disponivel no sistema para compilar o PDF

Instalacao das dependencias Python:

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Como usar

Executar o notebook:

```bash
jupyter notebook analise_gasolina.ipynb
```

Compilar o PDF:

```bash
chmod +x compile.sh
./compile.sh
```

## Saidas do projeto

- `latex/dados_consolidados.csv`
- `latex/fig_*.png`
- `slides.pdf`

## Observacoes

- O notebook salva os artefatos consumidos pelo LaTeX diretamente em `latex/`.
- O `slides.pdf` final e gerado fora dessa pasta, na raiz do projeto.
- Os dados utilizados no trabalho foram obtidos de fontes publicas como ANP, Banco Central e IPEAData.
