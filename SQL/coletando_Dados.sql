-- Pardas em Goiás 
WITH Pardas AS(
    SELECT uf,
        count(raca_cor) AS pardas

    FROM perfil_vitima

    WHERE uf = "Goiás" AND raca_cor = "Parda"

    GROUP BY raca_cor
),
-- Pretas em Goiás
Pretas AS (
    SELECT uf,
        count(raca_cor) as pretas

    FROM perfil_vitima

    WHERE uf = "Goiás" AND raca_cor = "Preta"

    GROUP BY raca_cor
),
-- Contagem de parceiros
conta_Parc AS 
    (SELECT CASE
            WHEN parceiro_intimo = 0 THEN count(parceiro_intimo)
        END AS totalNao,
        CASE
            WHEN parceiro_intimo = 1 THEN count(parceiro_intimo)
        END AS TotalSim
    FROM perfil_vitima

GROUP BY parceiro_intimo

SELECT * FROM Violencia_Domestica
GROUP BY uf, raca_cor
),

-- TOTAL POR RACA_COR
Total_raca AS(
    SELECT raca_cor,
        count(raca_cor) AS Total
    FROM Violencia_Domestica
    GROUP BY raca_cor)



