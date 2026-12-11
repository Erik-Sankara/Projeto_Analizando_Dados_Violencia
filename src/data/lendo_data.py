# %%

# CRIANDO UM NOVO BANCO DE DADOS
import pandas as pd
import sqlite3

df = pd.read_parquet('../../data/processed/pns_violencia_domestica_2019.parquet')

with sqlite3.connect("data/Violencia_domestica.db") as conn:
    df.to_sql('Tb_nova', conn, if_exists="replace", index=False)

df.head()

# %%
