
# Abordar:
# somar
# média
# mínimo
# máximo
# mediana
# quartis
# moda

#%%
import pandas as pd

df = pd.read_parquet('../../data/pns_violencia_domestica_2019.parquet')

df.head()

# %%
md = df[['uf', 'idade', 'raca_cor', 'parceiro_intimo']]

# SOMA
md['idade'] = md['idade'].astype("int64")
soma = md['idade'].sum()
#  Média
media = soma / md['idade'].count()

# Mínimo
minimo = md['idade'].min()

# Máximo
maximo = md['idade'].max()

# mediana
mediana = md['idade'].median()

# Quartis
quartis = md['idade'].quantile(0.25)

# Moda
moda = md['idade'].mode().iloc[0]

moda
# %%
print(f'''IDADE:
A soma é {soma}
A média é {media}
A moda é {moda}
A mínima é {minimo}
O maximo é {maximo}
A mediana é {mediana}
O primeiro quartis é {quartis}
'''
)
# %%
