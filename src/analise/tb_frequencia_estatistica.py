#%%
import pandas as pd
df = pd.read_parquet("../../data/raw/pns_violencia_domestica_2019.parquet")
# df= df.groupby(['uf', 'raca_cor']).count()
df.head(50)
#%%

#   FREQUÊNCIA ABSOLUTA: ARGUMENTO DEPENDE DO QUE QUERO PASSAR EX.: RACA_COR)
freq_raca = (df.groupby(["uf","raca_cor"])[['raca_cor']]
                 .count()
                 
)


# FREQUÊNCIA ACUMULADA 
freq_raca["freq. Abs. Acum."] = freq_raca["raca_cor"].cumsum()

# FREQUÊNCIA RELATIVA
freq_raca["freq. Rel"] = freq_raca["raca_cor"] / freq_raca["raca_cor"].sum()

# FREQUÊNCIA RELATIVA ACUMULADA
freq_raca["freq. Rel. acum."] = freq_raca["freq. Rel"].cumsum()



#FREQUENCIA ABSOLUTA POR PARCEIRO INTIMO
freq_parceiro = (df.groupby(["parceiro_intimo"]) [["parceiro_intimo"]]
                 .count()
                 .rename(columns={"parceiro_intimo": "freq. Abs"}))
# FREQUÊNCIA ACUMULADA
freq_parceiro["freq. Abs. Acum."] = freq_parceiro["freq. Abs"].cumsum()
# FREQUÊNCIA RELATIVA
freq_parceiro["freq. Rel"] = freq_parceiro["freq. Abs"] / freq_parceiro["freq. Abs"].sum()
# FREQUÊNCIA RELATIVA ACUMULADA
freq_parceiro["freq. Rel. acum."] = freq_parceiro["freq. Rel"].cumsum()

# TRANSPONDO PARA XLSX
# with pd.ExcelWriter("freq_parceiro.xlsx", engine="openpyxl") as writer:
#     freq_parceiro.to_excel(writer, sheet_name="PARCEIRO", index=True)
freq_parceiro, freq_raca
# %%

