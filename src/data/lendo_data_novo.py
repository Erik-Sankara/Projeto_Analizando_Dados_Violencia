#%%
import pandas as pd
import sqlite3

df = pd.read_parquet('../../data/raw/pns_violencia_domestica_2019.parquet')
df.info(memory_usage='deep')
# %%
colunas = ['uf', 'situacao_censitaria', 'sexo', 'idade', 'raca_cor', 'parceiro_intimo']
df = pd.read_parquet('../../data/raw/pns_violencia_domestica_2019.parquet', columns=colunas)
df.head()
df.info(memory_usage='deep')
# %%
