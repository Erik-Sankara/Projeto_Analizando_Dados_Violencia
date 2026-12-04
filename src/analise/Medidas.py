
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

df = pd.read_parquet('../../data/raw/pns_violencia_domestica_2019.parquet')
df['idade'] = pd.to_numeric(df['idade'])
df.head()

# %%

#MEDIDAS DE RESUMO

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

# MEDIDAS DE DISPERÇÃO

# variância
variancia = md['idade'].var()

# desvio padrão
desvio = md['idade'].std()    

# amplitude
amplitude = md['idade'].max() - md['idade'].min()
# %%
print(f'''
IDADE:

MEDIDAS DE RESUMO:
A soma é {soma}
A média é {media: .2f}
A moda é {moda}
A mínima é {minimo}
O maximo é {maximo}
A mediana é {mediana}
O primeiro quartis é {quartis}

MEDIDAS DE DISPERSÃO:
A variância é {variancia: .2f}
O desvio padrão é {desvio: .2f}
A amplitude é {amplitude}
'''
)
# %%
md['idade'].describe()
# %%
