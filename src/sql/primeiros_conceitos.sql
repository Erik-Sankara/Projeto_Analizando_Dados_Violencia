-- linhas x colunas
-- linhas (ou registro): equivale as coisas dentro de uma lista: ex.: carne, arroz, feijão...
-- coluna (ou campo): seria a caracteristica da entidade
-- tabelas existem para representar entidades (coisa) do mundo real
-- banco de dados: conjunto de coisas - um sistema que representa algo na realidade
-- SGBD: Sistemas de Gerenciamento de banco de dados 
-- instância de banco de dados: software que gerência o banco de dados físicos/ o serviço que organiza - analogia: janela do google chrome
-- database: coleção de informações como tabelas / pode haver vários bancos dentro de uma mesma intância e dentro desses bancos, há as tabelas - analogia: abas do chrome que estão dentro da instância
-- structured query language (SQL): linguagem de consulta estruturada
-- existe comandos, clausulas, expressões, predicados, queries
-- comandos: executados resultam em efeito persistente sobre dados e estruturas, ou controlam transações, conexões, sessões, etc. 
• EX: SELECT, INSERT, UPDATE, DELETE, CREATE TABLE, GRANT, etc.
-- cláusulas: componentes dos comandos. Em muitos casos, alguns são opcionais. 
• Ex: FROM, WHERE, GROUP BY 
-- expressões: os quais produzem tanto valores escalares, como tabelas consistindo de colunas e linhas 
• Ex: A+B, A*ABS(B-20)
--  Predicados - especificam condições que podem ser avaliadas pela lógica, retornando verdadeiro, falso ou desconhecido
• Ex: A>B, C BETWEEN 20 AND 200 
--  Queries - que retornam dados baseados em critérios específicos
• Ex: SELECT COLUNA FROM TABELA
-- existem tipos de dados: int, float, string, boolean, date(data), timestamp(data-hora), null(vazio/nulo)
-- estruturas importantes: chaves primárias - cpf (primary key), referências (foreign key) - usadas para garantir a integridade e relacionamento consistente entre tabelas
-- primary key: é o ID do produto
-- foreign key: é como ter uma primary key (pk), dentro de outra tabela 
-- constraints: serve para garantir a integridade ex.:
    not null
-- sequências: Servem para garantir que informações únicas sejam criadas, com continuidade e unicidade - identificadores internos
-- ctrl + shift + q = run com o database.db

-- comentar mais de uma linha selecionada
    ctrl + k, ctrl + c 
    (ctrl + ;)

-- like: compara as linhas. faz o papel do 'contém'. problema de ser muito 'custoso' por comparar linha por linha ex.:
    LIKE '%palavra%' -- a posição do % indicará se busca uma palavra que começa com o que há entre aspas (%....), termina (.....%) ou que apenas existe (%......%)
-- existe o NOT LIKE, que 'esconde' o que não se deseja aparecer
    NOT LIKE '%palavra%'
-- chave estrangeira: ex.: quando existe 2 IDs, uma chave id para transação e uma chave ID para clientes. A chave de transação não pode repetir, mas o cliente pode fazer mais de uma transação - chave estrangeira = ID cliente naquela tabela de transações
-- 


-- ordernar de forma crescente a lista:
    ORDER BY <'nome da coluna desejada'> 
-- de forma decrescente:
    ORDER BY <n. c.> DESC
-- com mais de 1 critério:
    ORDER BY <n.c> ASC, <n.c> DESC
    ORDER BY <número> -- o número equivale a coluna do SELECT que está na posição


-- comando parecido com o IF - cada CASE cria uma coluna nova:
    CASE 
        WHEN <sintaxy> THEN <o que deve acontecer>
    END AS <nome da nova coluna>
-- basicamente: caso quando isso, faça isso. fim
-- Para mais de uma condição pode-se usar:
    ELSE <o que deve ser feito>


-- sumarização como média, variância, mínimo, máximo - FUNÇÕES DE AGREGAÇÃO:
-- Contagem de linhas: 
    count(*) -- conta registros
    count(1) -- corresponde a um campo que foi criado que e que se corresponde a tabela inteira
    count(IdCliente) -- conta os campos que não são nulos
-- sintaxy:
    SELECT count(*)
    FROM ...


-- Contagem de LINHAS distintas: 
    DISTINCT -- olha para todas as colunas que foi colocada na query, e vai trazer apenas valores distintos nessa combinação
    SELECT DISTINCT (coluna) -- mostra apenas o que há de distinto entre essas colunas
    
-- saber quantas linhas distintas há:    
    SELECT count(distinct column)

-- Soma: 
    sum(column)
-- Média: o mesmo que total dividido pela soma 
    avg(column)
-- Máximo: 
    max(column)
-- Mínimo
    min(column)
-- arredondamento de números para um quantidade definida
    round(<coluna>, <quantidade de casas decimais>)
    -- mais de uma condição:
        round(avg(<coluna>), 2)


-- 'expremendo' por COLUNA - agrupa por uma caracteristica (pode ser o id do cliente), individualiza as linhas (pega todas a vezes que o mesmo id aparece e junta os dados) e depois 'conta'
    GROUP BY <coluna>, <coluna>
    GROUP BY <número> -- o número equivale a coluna do SELECT que está na posição 

-- filtrar depois do group by:
    HAVING
    
-- informações da tabela
    PRAGMA table_info(coluna) 


-- 'JOIN' é basicamente uma forma de intersecção. O SELECT  - FROM  'puxa' uma tabela para a 'esquerda' que é a referência
    SELECT * FROM <tabela> LEFT JOIN <tabela2> ON <tabela.coluna> = <tabela.coluna> -- busca a coluna da tabela1 à esquerda que está especificada e procura os equivalentes da coluna na tabela2, pondo à direita
        -- a coluna da esquerda neste caso não se altera e o que o que estiver na esquerda e não for encontrado uma referência na direita, aparecerá como NULL
        LEFT JOIN
    SELECT * FROM <tabela> RIGHT JOIN <tabela2> ON <tabela.coluna> = <tabela.coluna> -- a tabela da direita passa a ser a referência
        RIGHT JOIN

    -- não mostra valores null, apagando a linha da query  
        INNER JOIN
    SELECT * FROM <tabela> INNER JOIN <tabela2> ON <tabela.coluna> = <tabela.coluna>
    -- considerado o mesmo, mas serve para momentos em que se faz mais de uma requisição dentro da mesma query:
        SELECT * FROM <tabela1> RIGHT JOIN <tabela2> ON <tabela.coluna> = <tabela.coluna>
        SELECT * FROM <tabela2> LEFT JOIN <tabela1> ON <tabela.coluna> = <tabela.coluna>

    -- pegar tudo de ambas as tabelas:
        FULL OUTER JOIN
        SELECT * FROM <tabela> FULL OUTER JOIN <tabela2> ON <tabela.coluna> = <tabela.coluna>


-- JULIANDAY: converte uma data ou timestamp em um número de ponto flutuante ou inteiro que representa a contagem de dias desde um ponto de referência fixo
    julianday('now') -- trata sobre do início até o dia de hoje

-- CAST: converter um valor de um tipo de dado para outro tipo de dado compatível:
    CAST(<expressão> AS INT/TEXT/REAL/NUMERIC/BLOB)
    -- ex: CAST(julianday('now') - julianday(substr(DtCriacao, 1, 19)) AS INT) as idadeBase


-- CTE: COMMON TABLE EXPRESSION: Criar tabelas temporárias ou tabela virtual
    WITH <NOME TABELA> AS (<QUERY>) 
    -- Para adicionar mais CTE, colocar ',' sem a necessidade de um novo 'WITH"

-- Ao dividir um número inteiro por outro número inteiro, o resultado será apresentado como inteiro. Para que se mostre o valor real:
    1. * -- torna um double. 

-- WINDOWS FUCTION:  realiza um cálculo em um conjunto de linhas relacionadas à linha atual, mas, diferentemente de uma função agregada comum, não agrupa as linhas em um único resultado
    row_number() OVER (PARTITION BY idCliente ORDER BY qtdeInteracoes DESC) AS rn             -- pega todas as linhas e ordena, partionando por clientes e ordernando por quantidade de interações, colocando uma coluna enumerada
    ROW_NUMBER() -- atribui um número inteiro sequencial e único a cada linha em um conjunto de resultados ou partição, começando em 1. Ela é comumente usada para paginação, classificação e eliminação de duplicatas. 
    OVER (PARTITION BY <cláusula> ORDER BY <cláusula>) -- o que determina a ordem de atribuição
    lag(<coluna>, <n de linhas anteriores <opcional>>, <valor que retorna nos espaços vazios< opcional padrão: null>>,) OVER (ORDER BY <coluna>) -- pega o resultado da linha anterior e pôem para baixo
    -- PARTITION BY : cria um subconjunto dentro do conjunto de resultados da query.
    

-- criar uma tabela com um query pré definida:
    CREATE TABLE <nome nova tabela> AS 
            <QUERY>
--Apagar tabela:
    DROP TABLE <nome da tabela existente>;
--Atualizar tabela ao mesmo tempo:
    DROP TABLE IF EXISTS;
    CREATE TABLE IF NOT EXISTS <nome nova tabela> AS 
            <QUERY>;
-- deletar um tabela: o drop faz com que a tabela deixe de existir e isso pode dar problema com usuários já cadastrados
    DELETE FROM <tabela antiga>
-- inserir dados em uma tabela:      executar várias vezes duplicará os dados. Jeito de contornar: colocar um DELETE no início
    INSERT INTO <nome tabela>
    <ultimo SELECT>
    <SELECT * from nome tabela>
-- atualizar uma tabela e alterar uma coluna:       não há como voltar na alteração
    UPDATE <nome tabela>
    SET <nome coluna + alteração>
    WHERE <condição>;
    SELECT * ...


-- DASHBOARD (ou painel de controle): interface visual interativa que reúne indicadores-chave de desempenho (KPIs) e dados importantes de um negócio ou projeto em um único lugar
-- usando gráficos, tabelas e alertas para facilitar a compreensão rápida, monitoramento e tomada de decisões estratégicas baseadas em informações claras e objetivas
    -- ex: POWER BI


-- mostrar o esquema da tabela:
.schema <opcional: nome tabela>