-- ============================================================
-- 02 - WHERE, UPDATE, SET E DELETE
-- Projeto: SQL do Zero com Analogias
-- ============================================================


-- ============================================================
-- O QUE É WHERE?
-- ============================================================

-- Imagine uma professora em uma sala com vários alunos.
--
-- Ela diz:
-- "Quero somente os alunos que possuem 10 anos."
--
-- O WHERE funciona como um filtro.


CREATE TABLE alunos_turma (
    nome VARCHAR(50),
    idade INTEGER
);


INSERT INTO alunos_turma (nome, idade)
VALUES
    ('João', 12),
    ('Maria', 11),
    ('Pedro', 7),
    ('Ana', 4),
    ('Lucas', 10);


-- Buscar somente quem possui 10 anos:

SELECT *
FROM alunos_turma
WHERE idade = 10;


-- Podemos ler assim:
--
-- SELECT *           = quero todas as colunas
-- FROM alunos_turma  = da tabela alunos_turma
-- WHERE idade = 10   = somente quem possui idade igual a 10


-- ============================================================
-- UPDATE
-- ============================================================

-- Imagine que Lucas tinha 10 anos e fez aniversário.
-- Agora ele possui 11 anos.

UPDATE alunos_turma
SET idade = 11
WHERE nome = 'Lucas';


-- UPDATE = informa qual tabela será atualizada.
-- SET    = informa qual valor será alterado.
-- WHERE  = informa qual registro será alterado.


-- ============================================================
-- BOA PRÁTICA ANTES DO UPDATE
-- ============================================================

-- Antes de alterar um registro, podemos verificar primeiro:

SELECT *
FROM alunos_turma
WHERE nome = 'Lucas';


-- Depois de confirmar que o filtro está correto,
-- executamos o UPDATE.


-- ============================================================
-- CUIDADO COM UPDATE SEM WHERE
-- ============================================================

-- Este comando mudaria a idade de TODOS os alunos:
--
-- UPDATE alunos_turma
-- SET idade = 11;
--
-- Por isso, sempre confira o filtro antes de atualizar dados.


-- ============================================================
-- DELETE
-- ============================================================

-- Imagine que Maria foi eliminada do BBB. 😂
-- Precisamos remover o registro dela da tabela.

DELETE FROM alunos_turma
WHERE nome = 'Maria';


-- DELETE FROM = remova registros da tabela.
-- WHERE       = define quais registros serão removidos.


-- ============================================================
-- CUIDADO COM DELETE SEM WHERE
-- ============================================================

-- O comando abaixo removeria TODOS os registros:
--
-- DELETE FROM alunos_turma;
--
-- Por isso, o WHERE é extremamente importante em
-- operações de UPDATE e DELETE.
