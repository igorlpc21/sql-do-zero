# 🧠 SQL do Zero — Aprendendo com Analogias do Dia a Dia

![SQL Básico com Analogias](images/basico.png)

Este repositório nasceu durante meus estudos de **SQL e Análise de Dados**.

Em vez de apenas decorar comandos, decidi fazer algo diferente:

> **Tentar explicar SQL da forma mais simples possível, usando situações do cotidiano.**

Caixas de brinquedos, alunos em uma sala de aula e pedidos de uma pizzaria são alguns dos exemplos utilizados para entender conceitos que, no início, podem parecer complicados.

A proposta deste projeto é mostrar que SQL não precisa começar complicado.

---

# 🗄️ 1. O que é um banco de dados?

Imagine um grande armário.

Dentro desse armário existem várias caixas organizadas.

Podemos pensar assim:

```text
🗄️ BANCO DE DADOS
│
├── 📦 Caixa de alunos
├── 📦 Caixa de produtos
├── 📦 Caixa de clientes
└── 📦 Caixa de pedidos
```

O **banco de dados** seria o armário.

As **tabelas** seriam as caixas onde armazenamos informações.

---

# 📦 2. O que é uma tabela?

Imagine uma caixa de brinquedos.

Dentro dela podemos guardar vários brinquedos de maneira organizada.

Em um banco de dados acontece algo parecido:

```text
Banco de Dados
      │
      └── Tabela alunos
             │
             ├── nome
             ├── idade
             └── cidade
```

Criando nossa primeira tabela:

```sql
CREATE TABLE alunos (
    nome VARCHAR(50),
    idade INTEGER,
    cidade VARCHAR(50)
);
```

Aqui criamos uma tabela chamada `alunos`.

Ela possui três colunas:

```text
nome
idade
cidade
```

Podemos imaginar essas colunas como **etiquetas que dizem qual tipo de informação deve ser guardada em cada espaço**.

---

# 📊 3. Colunas e linhas

Imagine esta tabela:

| nome | idade | cidade       |
| ---- | ----: | ------------ |
| Igor |    33 | Quixadá      |
| Ana  |    25 | Fortaleza    |
| João |    30 | Quixeramobim |

As **colunas** representam características:

```text
nome
idade
cidade
```

As **linhas** representam registros.

Por exemplo:

```text
Igor | 33 | Quixadá
```

Essa linha representa uma pessoa.

---

# ➕ 4. INSERT INTO — colocando informações na tabela

Agora queremos colocar Igor dentro da nossa tabela.

```sql
INSERT INTO alunos (nome, idade, cidade)
VALUES ('Igor', 33, 'Quixadá');
```

Uma maneira simples de interpretar:

```text
INSERT  → inserir
INTO    → dentro de
alunos  → tabela
VALUES  → valores que serão inseridos
```

Ou seja:

> "Insira dentro da tabela `alunos` estes valores."

---

# 🔎 5. SELECT — buscando informações

Imagine um álbum de figurinhas.

Você fala:

> "Quero ver todas as minhas figurinhas."

No SQL podemos fazer:

```sql
SELECT *
FROM alunos;
```

O `SELECT` responde:

> **O que eu quero visualizar?**

O `FROM` responde:

> **De onde quero buscar?**

E o `*` significa:

> **Todas as colunas.**

Portanto:

```sql
SELECT *
FROM alunos;
```

pode ser lido como:

> "Selecione todas as colunas da tabela alunos."

---

# 🎀 6. Entendendo SELECT e FROM com brinquedos

Vamos criar uma caixa chamada `caixa_rosa_pink`.

```sql
CREATE TABLE caixa_rosa_pink (
    boneca VARCHAR(100),
    monster_high VARCHAR(100),
    ursinho VARCHAR(100)
);
```

Agora vamos guardar alguns brinquedos:

```sql
INSERT INTO caixa_rosa_pink (boneca, monster_high, ursinho)
VALUES
    ('Barbie Sereia', 'Draculaura', 'Urso Caramelo'),
    ('Barbie Médica', 'Clawdeen Wolf', 'Urso Panda'),
    ('Barbie Bailarina', 'Frankie Stein', 'Urso Polar'),
    ('Barbie Princesa', 'Lagoona Blue', 'Urso Branco'),
    ('Barbie Fashionista', 'Cleo de Nile', 'Urso Marrom');
```

Para pegar **todos os brinquedos**:

```sql
SELECT *
FROM caixa_rosa_pink;
```

Para visualizar somente as bonecas:

```sql
SELECT boneca
FROM caixa_rosa_pink;
```

Somente os ursinhos:

```sql
SELECT ursinho
FROM caixa_rosa_pink;
```

A lógica começa a aparecer:

```text
SELECT → O QUE eu quero?
FROM   → DE ONDE eu quero?
```

---

# 🎯 7. WHERE — filtrando informações

Agora imagine uma professora olhando para uma sala cheia de alunos.

Ela diz:

> "Quero somente os alunos que possuem 10 anos."

Vamos criar nossa turma:

```sql
CREATE TABLE alunos_turma (
    nome VARCHAR(50),
    idade INTEGER
);
```

Inserindo os alunos:

```sql
INSERT INTO alunos_turma (nome, idade)
VALUES
    ('João', 12),
    ('Maria', 11),
    ('Pedro', 7),
    ('Ana', 4),
    ('Lucas', 10);
```

Agora queremos encontrar somente quem possui 10 anos:

```sql
SELECT *
FROM alunos_turma
WHERE idade = 10;
```

Podemos interpretar assim:

```text
SELECT *          → Quero todas as colunas
FROM alunos_turma → da tabela alunos_turma
WHERE idade = 10  → somente quando a idade for igual a 10
```

O `WHERE` funciona como um **filtro**.

---

# 🔄 8. UPDATE — atualizando informações

Lucas tinha 10 anos.

Mas chegou o aniversário dele. 🎂

Agora Lucas possui 11 anos.

Precisamos atualizar a informação:

```sql
UPDATE alunos_turma
SET idade = 11
WHERE nome = 'Lucas';
```

Podemos pensar assim:

```text
UPDATE → Qual tabela quero atualizar?
SET    → Qual informação será alterada?
WHERE  → Qual registro será alterado?
```

---

## ⚠️ Cuidado com UPDATE sem WHERE

Imagine executar:

```sql
UPDATE alunos_turma
SET idade = 11;
```

Sem o `WHERE`, estamos dizendo:

> "Mude a idade de TODO MUNDO para 11."

Por isso, antes de executar um `UPDATE`, é importante verificar cuidadosamente o filtro.

Uma prática interessante é testar primeiro:

```sql
SELECT *
FROM alunos_turma
WHERE nome = 'Lucas';
```

Depois de confirmar que encontramos o registro correto, fazemos o `UPDATE`.

---

# 🗑️ 9. DELETE — removendo registros

Agora imagine que Maria foi eliminada do BBB. 😂

Precisamos retirar Maria da nossa tabela:

```sql
DELETE FROM alunos_turma
WHERE nome = 'Maria';
```

Traduzindo:

```text
DELETE FROM → remova da tabela
WHERE       → somente onde a condição for verdadeira
```

Novamente:

⚠️ **Muito cuidado com o WHERE.**

Executar:

```sql
DELETE FROM alunos_turma;
```

remove **todos os registros da tabela**.

---

# 🔑 10. PRIMARY KEY — o RG do registro

Agora vamos imaginar uma pizzaria.

Precisamos armazenar nossos clientes:

```sql
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(100)
);
```

Mas por que temos `id_cliente`?

Imagine que existem dois clientes:

```text
Igor Monteiro
Igor Monteiro
```

Como saber qual Igor realizou determinado pedido?

Utilizamos um identificador:

```text
id_cliente | nome
-----------|----------------
1          | Igor Monteiro
2          | Igor Monteiro
```

Mesmo possuindo o mesmo nome, eles são registros diferentes.

Podemos pensar na:

`PRIMARY KEY`

como uma espécie de **RG do registro**.

Ela identifica cada registro de maneira única.

---

# 🍕 11. Relacionamento entre tabelas

Nossa pizzaria precisa responder duas perguntas:

> **Quem comprou?**

e

> **O que essa pessoa pediu?**

Temos então:

```text
CLIENTES
----------------
id_cliente
nome
cidade
```

e:

```text
PEDIDOS
----------------
id_pedido
id_cliente
pizza
```

Inserindo clientes:

```sql
INSERT INTO clientes (nome, cidade)
VALUES
    ('Carlos', 'Quixadá'),
    ('Ana', 'Fortaleza'),
    ('João', 'Quixeramobim'),
    ('Maria', 'Banabuiú');
```

Agora criamos os pedidos:

```sql
CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INTEGER,
    pizza VARCHAR(100),

    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente)
);
```

Inserindo pedidos:

```sql
INSERT INTO pedidos (id_cliente, pizza)
VALUES
    (1, 'Calabresa'),
    (3, 'Frango'),
    (2, 'Portuguesa'),
    (1, 'Quatro Queijos');
```

---

# 🔗 12. FOREIGN KEY — criando a ligação

Observe que `id_cliente` aparece nas duas tabelas.

```text
CLIENTES                        PEDIDOS

id_cliente                      id_pedido
    1  ───────────────────────→ id_cliente = 1
nome                            pizza
cidade
```

Na tabela `clientes`, temos:

```sql
id_cliente SERIAL PRIMARY KEY
```

Na tabela `pedidos`, temos:

```sql
FOREIGN KEY (id_cliente)
REFERENCES clientes(id_cliente)
```

Podemos pensar assim:

> A `PRIMARY KEY` identifica o cliente.

> A `FOREIGN KEY` permite utilizar esse identificador para criar uma relação com outra tabela.

---

# 🤝 13. JOIN — juntando informações

Agora temos um problema.

O nome está na tabela `clientes`.

A pizza está na tabela `pedidos`.

```text
CLIENTES              PEDIDOS

Carlos                 Calabresa
Ana                    Portuguesa
João                   Frango
```

Como juntar essas informações?

Com `JOIN`.

```sql
SELECT
    c.nome,
    c.cidade,
    p.pizza
FROM clientes c
JOIN pedidos p
    ON c.id_cliente = p.id_cliente;
```

---

# 🏷️ 14. O que são `c` e `p`?

Aqui:

```sql
FROM clientes c
```

o `c` é um **alias**, ou seja, um apelido para `clientes`.

E:

```sql
JOIN pedidos p
```

o `p` é um apelido para `pedidos`.

Assim podemos escrever:

```sql
c.nome
p.pizza
```

em vez de:

```sql
clientes.nome
pedidos.pizza
```

---

# 🔗 15. Entendendo o ON

A parte mais importante do relacionamento acontece aqui:

```sql
ON c.id_cliente = p.id_cliente
```

Estamos dizendo:

> "Junte os registros quando o `id_cliente` da tabela clientes for igual ao `id_cliente` da tabela pedidos."

Visualmente:

```text
CLIENTES                         PEDIDOS

id_cliente = 1 ──────────────── id_cliente = 1
Carlos                           Calabresa

id_cliente = 2 ──────────────── id_cliente = 2
Ana                              Portuguesa

id_cliente = 3 ──────────────── id_cliente = 3
João                             Frango
```

O `id_cliente` funciona como a ponte entre as tabelas.

---

# ⬅️ 16. LEFT JOIN

Agora queremos responder:

> "Quero visualizar TODOS os clientes, mesmo aqueles que nunca pediram pizza."

Usamos:

```sql
SELECT
    c.nome,
    c.cidade,
    p.pizza
FROM clientes c
LEFT JOIN pedidos p
    ON c.id_cliente = p.id_cliente;
```

Imagine:

```text
CLIENTES                 PEDIDOS
   ⬅️                       ➡️

   LEFT
```

O `LEFT JOIN` preserva os registros da tabela que está **à esquerda do JOIN**.

Nesse exemplo:

```sql
FROM clientes c
LEFT JOIN pedidos p
```

`clientes` é a tabela da esquerda.

Portanto:

> **Todos os clientes serão mostrados.**

Se Maria nunca pediu pizza, teremos algo parecido com:

```text
Maria | Banabuiú | NULL
```

`NULL` indica que não existe um valor correspondente naquele relacionamento.

---

# ➡️ 17. RIGHT JOIN

Agora fazemos o contrário:

```sql
SELECT
    c.nome,
    p.pizza
FROM clientes c
RIGHT JOIN pedidos p
    ON c.id_cliente = p.id_cliente;
```

Nesse caso:

```text
CLIENTES                 PEDIDOS
                           RIGHT ➡️
```

O `RIGHT JOIN` preserva todos os registros da tabela localizada à **direita**.

Uma forma simples de memorizar:

```text
LEFT JOIN  → preserva a tabela da esquerda

RIGHT JOIN → preserva a tabela da direita
```

---

# 🧩 Juntando tudo

Quando começamos, SQL pode parecer apenas um conjunto de palavras em inglês:

```sql
SELECT
FROM
WHERE
JOIN
ON
```

Mas podemos tentar ler a consulta como uma frase:

```sql
SELECT
    c.nome,
    p.pizza
FROM clientes c
JOIN pedidos p
    ON c.id_cliente = p.id_cliente
WHERE c.cidade = 'Quixadá';
```

Mentalmente:

```text
SELECT → Quero visualizar

c.nome e p.pizza → o nome e a pizza

FROM clientes → partindo dos clientes

JOIN pedidos → juntando com os pedidos

ON → quando os IDs forem correspondentes

WHERE → somente para clientes de Quixadá
```

É quase como fazer uma pergunta ao banco de dados.

---

# 🧠 Mapa mental dos comandos

| Comando        | Pense assim                              |
| -------------- | ---------------------------------------- |
| `CREATE TABLE` | Crie uma nova caixa                      |
| `INSERT INTO`  | Coloque informações dentro dela          |
| `VALUES`       | Estes são os valores                     |
| `SELECT`       | O que quero visualizar?                  |
| `FROM`         | De onde quero buscar?                    |
| `WHERE`        | Qual é o filtro?                         |
| `UPDATE`       | Quero atualizar algo                     |
| `SET`          | Qual será o novo valor?                  |
| `DELETE`       | Quero remover algo                       |
| `PRIMARY KEY`  | Qual é o identificador único?            |
| `FOREIGN KEY`  | Como essa tabela se relaciona com outra? |
| `JOIN`         | Quais registros possuem correspondência? |
| `ON`           | Qual é a regra da ligação?               |
| `LEFT JOIN`    | Preserve os registros da esquerda        |
| `RIGHT JOIN`   | Preserve os registros da direita         |

---

# 🚀 Próximos passos

Este é apenas o começo.

Conforme avanço nos estudos, pretendo adicionar novos conteúdos ao repositório:

```text
01 → Fundamentos do SQL
02 → Operadores e filtros
03 → Funções de agregação
04 → GROUP BY e HAVING
05 → JOINs
06 → CASE WHEN
07 → Subqueries
08 → CTEs
09 → Window Functions
10 → Projeto prático
```

---

# 🎯 Objetivo

Mais do que decorar comandos, meu objetivo é entender **a lógica por trás do SQL**.

Este repositório também funciona como registro da minha evolução nos estudos de **Data Analytics**, permitindo revisitar conceitos e compartilhar explicações com outras pessoas que estejam começando.

> **Aprender → praticar → explicar → consolidar.**

---

## 🛠️ Tecnologias utilizadas

* PostgreSQL
* SQL
* pgAdmin

---

## 👨‍💻 Autor

**Igor Monteiro**

Estudante de Data Analytics com foco em:

`SQL` • `PostgreSQL` • `Power BI` • `ETL` • `Business Intelligence` • `Modelagem de Dados`
