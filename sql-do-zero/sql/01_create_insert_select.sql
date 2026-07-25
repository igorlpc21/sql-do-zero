-- ============================================================
-- 01 - CREATE TABLE, INSERT INTO, SELECT E FROM
-- Projeto: SQL do Zero com Analogias
-- ============================================================


-- ============================================================
-- O QUE É UMA TABELA?
-- ============================================================

-- Imagine uma caixa de brinquedos.
-- Dentro dela, guardamos vários brinquedos de maneira organizada.
--
-- Em um banco de dados acontece algo parecido:
--
-- BANCO DE DADOS = um grande armário
-- TABELA         = uma caixa
-- COLUNAS        = etiquetas que dizem o que guardar
-- LINHAS         = os registros guardados


CREATE TABLE alunos (
    nome VARCHAR(50),
    idade INTEGER,
    cidade VARCHAR(50)
);


-- ============================================================
-- O QUE É UMA LINHA?
-- ============================================================

-- Cada linha representa um registro completo.
-- Neste exemplo, cada linha representa uma pessoa.


INSERT INTO alunos (nome, idade, cidade)
VALUES ('Igor', 33, 'Quixadá');


-- Resultado mental:
--
-- nome  | idade | cidade
-- ------|-------|---------
-- Igor  | 33    | Quixadá


-- ============================================================
-- O QUE É SELECT?
-- ============================================================

-- Imagine um álbum de figurinhas.
--
-- Você diz:
-- "Quero ver todas as figurinhas."
--
-- No SQL:

SELECT *
FROM alunos;


-- SELECT = informa o que queremos visualizar.
-- FROM   = informa de onde vamos buscar.
-- *      = significa todas as colunas.


-- ============================================================
-- EXEMPLO DA CAIXA ROSA PINK
-- ============================================================

CREATE TABLE caixa_rosa_pink (
    boneca VARCHAR(100),
    monster_high VARCHAR(100),
    ursinho VARCHAR(100)
);


INSERT INTO caixa_rosa_pink (boneca, monster_high, ursinho)
VALUES
    ('Barbie Sereia', 'Draculaura', 'Urso Caramelo'),
    ('Barbie Médica', 'Clawdeen Wolf', 'Urso Panda'),
    ('Barbie Bailarina', 'Frankie Stein', 'Urso Polar'),
    ('Barbie Princesa', 'Lagoona Blue', 'Urso Branco'),
    ('Barbie Fashionista', 'Cleo de Nile', 'Urso Marrom');


-- Quero visualizar todos os brinquedos:

SELECT *
FROM caixa_rosa_pink;


-- Quero visualizar somente as bonecas:

SELECT boneca
FROM caixa_rosa_pink;


-- Quero visualizar somente os ursinhos:

SELECT ursinho
FROM caixa_rosa_pink;


-- RESUMO:
--
-- SELECT = O QUE eu quero visualizar?
-- FROM   = DE ONDE eu quero buscar?
