# Análise de Dados sobre Violência Doméstica

Projeto de análise de dados sobre violência doméstica no Brasil, com base na
Pesquisa Nacional de Saúde (PNS) 2019. O objetivo é colocar em prática os estudos de estatísticas, python (bibliotecas: pandas, matplotlib, seaborn), excel (tabelas, gráficos) e IA(apoio: gemini e deepseek), produzindo tabelas de frequência e de medida, intervalos de confiança, além de gráficos e outras análises técnicas.

## Fonte dos dados:

- **PNS 2019** — Pesquisa Nacional de Saúde, IBGE. https://www.kaggle.com/datasets/rafatrindade/feminicidio-br?select=flor-de-aco-metadados.csv
- O banco processado (`data/processed/Violencia_Domestica.db`) é gerado a
  partir dos dados brutos pelo script `src/data/lendo_data.py`.

## Estrutura do repositório:
...

├── data/  
│ ├── raw/ # Dados brutos (não versionados)  
│ └── processed/ # Banco SQLite processado (não versionado)  
├── notebooks/  
│ ├── demonstracoes.ipynb # Tabelas de frequência  
│ ├── graficos.ipynb # Gráficos  
│ └── intervalo_confianca.ipynb # IC e gráfico de intervalos  
├── reports/ # Gráficos (png) e tabelas (xlsx)  
├── src/  
│ ├── data/ # Extração  
│ ├── analise/ # Limpeza e análises  
│ └── sql/ # Tratamento de dados  
├── .gitignore  
└── README.md   
...

## Análises: 
- Em `src/analise/Medidas.py`, abordo: somar, média, mínimo, máximo, mediana, quartis e moda da idade.
- Em `src/analise/tb_frequencia_estatistica.py`, produzo uma tabela de frequência de ocorrência de raça e parceiro intimo.

## Uso de Inteligência Artificial:
Este projeto utilizou ferramentas de IA generativa (DeepSeek e Gemini) apenas como **apoio ao desenvolvimento**, não para conclusões ou para adicionar dados.
- Análises descritivas (`src/analise`): sintaxe, explicações de funções e métodos.
- Extração e limpeza (`src/data`): apoio na sintaxe de leitura e manipulação.
- Tabelas de frequência: diferenças, uso, sintaxes
- Gráficos (`notebooks/`): formatação, cores, sintaxes, bibliotecas matplotlib e seaborn
- Intervalo de confiança: fórmulas, sintaxes, correções e explicações.
- Organização: Formatação e estrutura do repositório, apoio na estrutura do `README.md` para melhor clareza.

### Limites e responsabilidade:

- Nenhum dado foi gerado ou alterado por IA. Os dados vêm exclusivamente da PNS 2019 (IBGE), conforme a seção *Fonte dos dados*.
- A interpretação dos resultados é de responsabilidade do autor.
- Todo código foi executado, testado e validado antes de compor os resultados em `reports/`.
- Em um tema sensível como violência doméstica, a IA não foi usada para inferir, extrapolar ou tirar conclusões sobre os dados, apenas para apoiar tarefas técnicas.

## Resultados:
- Em `reports/`,  está os resultados em formato `xlsx` e `png`.
  - Exemplos:  
    ![Gráfico de dispersão](reports/grafico_de_Dispersão.png)
    ![Concentração por idade](reports/histograma.png)
    ![Quantidade por raça](reports/graficoQtdxRaca.png)
- Em `notebooks/` está o passo a passo em formato `ipynb` para:
  - Chegar nas tabelas de medidas posteriormente colocadas em um `xlsx`.
  - Construir gráficos com bibliotecas `matplotlib` e `seaborn`.
  - Criar um intervalo de confiança, capturar amostras e apresentar em um `gráfico de intervalos`

## Referências e materiais de estudo
### Vídeos (YouTube)

- Estatística 2025. https://www.youtube.com/playlist?list=PLvlkVRRKOYFQGIZdz7BycJet9OncyXlbq — Téo Me Why  
  *Tema:* Curso de Estatística Básica para pessoas iniciantes na área de dados.
