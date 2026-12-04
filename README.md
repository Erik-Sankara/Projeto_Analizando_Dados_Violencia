# Análise de Dados sobre Violência Doméstica

Projeto de análise de dados sobre violência doméstica no Brasil, com base na
Pesquisa Nacional de Saúde (PNS) 2019. O objetivo é colocar em pratica os estudos de estatísticas produzindo tabelas de frequência, além de produzir gráficos e outros
tipos de analises

## Fonte dos dados

- **PNS 2019** — Pesquisa Nacional de Saúde, IBGE. https://www.kaggle.com/datasets/rafatrindade/feminicidio-br?select=flor-de-aco-metadados.csv
- O banco processado (`data/processed/Violencia_Domestica.db`) é gerado a
  partir dos dados brutos pelo script `src/data/lendo_data.py`.

## Estrutura do repositório
├── data/  
│ ├── raw/ # Dados brutos (não versionados)  
│ └── processed/ # Banco SQLite processado (não versionado)  
├── src/  
│ └── data/ # Scripts de extração  
| └── analise/ # Scripts de limpeza  
| └── sql/ #tratamento de dados  
├── .gitignore  
└── README.md  

## Análises: 
- Em `src/analises/Medidas.py`, abordo: somar, média, mínimo, máximo, mediana, quartis e moda da idade.
- Em `src/analises/tb_frequencia_estatistica.py`, produzo uma tabela de frequência de ocorrência de raça e parceiro intimo.

## Resultados
- Em `reports/`,  está os resultados em formato `xlsx` e `png`
- Em `notebooks/` está o passo a passo em formato `ipynb` para chegar nas tabelas `xlsx`