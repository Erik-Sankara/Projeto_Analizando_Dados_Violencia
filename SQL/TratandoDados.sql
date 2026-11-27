-- criando uma tabela somente com perfil das vítimas

-- DROP TABLE IF EXISTS perfil_vitima;
-- CREATE TABLE IF NOT EXISTS "perfil_vitima" AS
--     SELECT uf,
--            situacao_censitaria,
--            sexo,
--            idade,
--            raca_cor,
--            deixou_atividades,
--            parceiro_intimo
--     FROM Violencia_Domestica;

-- criando tabelas com tipos de violencias (psicologia, física e sexual)
-- DROP TABLE IF EXISTS violencia_Psi;
-- CREATE TABLE IF NOT EXISTS "violencia_Psi" AS
--     SELECT uf,
--         psi_ameaca_digital,
--         psi_ameaca_terceiro,
--         psi_destruiu_bem,
--         psi_frequencia,
--         psi_gritos,
--         psi_humilhacao_publica,
--         psi_local,
--         psi_agressor
--     FROM Violencia_Domestica;

-- tabelas com tipos de violencia

-- DROP TABLE IF EXISTS violencia_fis;
-- CREATE TABLE IF NOT EXISTS "violencia_fisi" AS
--     SELECT uf,
--         fis_agressor,
--         fis_arma,
--         fis_empurrao,
--         fis_soco_chute,
--         fis_estrangulamento,
--         fis_arma,
--         fis_agressor,
--         fis_local,
--         fis_frequencia
--     FROM Violencia_Domestica;

-- DROP TABLE IF EXISTS violencia_sex;
-- CREATE TABLE IF NOT EXISTS "violencia_sex" AS
--     SELECT uf,
--         sex_agressor,
--         sex_frequencia,
--         sex_local,
--         sex_relacao_forcada_12m,
--         sex_relacao_forcada_vida,
--         sex_toque_forcado_12m
--     FROM Violencia_Domestica;


