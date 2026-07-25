-- ============================================================
-- 04 - JOIN, LEFT JOIN E RIGHT JOIN
-- Projeto: SQL do Zero com Analogias
-- ============================================================


-- ============================================================
-- JOIN
-- ============================================================

-- Temos duas tabelas:
--
-- clientes
-- pedidos
--
-- O nome do cliente está em uma tabela.
-- A pizza está em outra.
--
-- O JOIN permite juntar essas informações.


SELECT
    c.nome,
    c.cidade,
    p.pizza
FROM clientes c
JOIN pedidos p
    ON c.id_cliente = p.id_cliente;


-- ============================================================
-- O QUE SÃO c E p?
-- ============================================================

-- Eles são aliases, ou seja, apelidos.
--
-- clientes c
-- significa:
-- "Durante esta consulta, vou chamar clientes de c."
--
-- pedidos p
-- significa:
-- "Durante esta consulta, vou chamar pedidos de p."
--
-- Assim:
--
-- c.nome
-- p.pizza
--
-- fica mais curto do que:
--
-- clientes.nome
-- pedidos.pizza


-- ============================================================
-- O QUE É O ON?
-- ============================================================

-- A ligação acontece aqui:

-- ON c.id_cliente = p.id_cliente

-- Estamos dizendo:
--
-- "Junte os registros quando o id_cliente da tabela clientes
-- for igual ao id_cliente da tabela pedidos."


-- ============================================================
-- LEFT JOIN
-- ============================================================

-- Agora queremos:
--
-- "Mostre TODOS os clientes, mesmo aqueles que nunca
-- fizeram um pedido."

SELECT
    c.nome,
    c.cidade,
    p.pizza
FROM clientes c
LEFT JOIN pedidos p
    ON c.id_cliente = p.id_cliente;


-- IMPORTANTE:
--
-- A tabela da esquerda é a tabela que aparece antes do
-- LEFT JOIN.
--
-- Neste caso:
--
-- FROM clientes c
-- LEFT JOIN pedidos p
--
-- clientes = esquerda
-- pedidos  = direita
--
-- Portanto, o LEFT JOIN preserva todos os clientes.
--
-- Quando não existir pedido correspondente,
-- a coluna pizza aparecerá como NULL.


-- ============================================================
-- RIGHT JOIN
-- ============================================================

-- O RIGHT JOIN preserva todos os registros da tabela
-- que está à direita.

SELECT
    c.nome,
    p.pizza
FROM clientes c
RIGHT JOIN pedidos p
    ON c.id_cliente = p.id_cliente;


-- Neste caso:
--
-- clientes = esquerda
-- pedidos  = direita
--
-- Portanto, todos os registros de pedidos são preservados.


-- ============================================================
-- RESUMO VISUAL
-- ============================================================

-- JOIN
-- Mostra registros que possuem correspondência entre as tabelas.
--
-- LEFT JOIN
-- Preserva os registros da tabela da esquerda.
--
-- RIGHT JOIN
-- Preserva os registros da tabela da direita.
--
-- ON
-- Define qual é a regra usada para relacionar as tabelas.


-- ============================================================
-- EXEMPLO COM FILTRO
-- ============================================================

-- Agora podemos juntar JOIN + WHERE:

SELECT
    c.nome,
    c.cidade,
    p.pizza
FROM clientes c
JOIN pedidos p
    ON c.id_cliente = p.id_cliente
WHERE c.cidade = 'Quixadá';


-- Podemos ler mentalmente:
--
-- SELECT = quero visualizar
-- FROM   = partindo de clientes
-- JOIN   = juntando com pedidos
-- ON     = quando os IDs forem correspondentes
-- WHERE  = somente clientes de Quixadá
