-- ============================================================
-- 03 - PRIMARY KEY E FOREIGN KEY
-- Projeto: SQL do Zero com Analogias
-- ============================================================


-- ============================================================
-- CONTEXTO: UMA PIZZARIA
-- ============================================================

-- Toda pizzaria precisa responder duas perguntas:
--
-- 1. Quem comprou?
-- 2. O que essa pessoa pediu?
--
-- Para isso, vamos criar duas tabelas:
--
-- clientes
-- pedidos


-- ============================================================
-- TABELA CLIENTES
-- ============================================================

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(100)
);


-- PRIMARY KEY
--
-- Podemos imaginar a chave primária como um RG do registro.
--
-- Mesmo que existam dois clientes chamados Igor,
-- cada um terá um id_cliente diferente.
--
-- Exemplo:
--
-- id_cliente | nome
-- -----------|--------------
-- 1          | Igor
-- 2          | Igor
--
-- Os nomes são iguais, mas os registros são diferentes.


INSERT INTO clientes (nome, cidade)
VALUES
    ('Carlos', 'Quixadá'),
    ('Ana', 'Fortaleza'),
    ('João', 'Quixeramobim'),
    ('Maria', 'Banabuiú');


-- ============================================================
-- TABELA PEDIDOS
-- ============================================================

CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INTEGER,
    pizza VARCHAR(100),

    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente)
);


-- FOREIGN KEY
--
-- A chave estrangeira cria uma relação entre tabelas.
--
-- Neste caso:
--
-- clientes.id_cliente
--          |
--          v
-- pedidos.id_cliente
--
-- Isso permite saber qual cliente fez determinado pedido.


INSERT INTO pedidos (id_cliente, pizza)
VALUES
    (1, 'Calabresa'),
    (3, 'Frango'),
    (2, 'Portuguesa'),
    (1, 'Quatro Queijos');


-- ============================================================
-- RESUMO
-- ============================================================

-- PRIMARY KEY
-- Identifica cada registro de forma única.
--
-- FOREIGN KEY
-- Usa o identificador de outra tabela para criar uma relação.
--
-- Neste exemplo:
--
-- CLIENTES
-- id_cliente = PRIMARY KEY
--
-- PEDIDOS
-- id_cliente = FOREIGN KEY
