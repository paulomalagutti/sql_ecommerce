USE ecommerce;

-- =================================================================
-- 1. Recuperações simples com SELECT Statement
-- Pergunta: Quais são os nomes e preços de todos os produtos cadastrados?
-- =================================================================
SELECT Pname AS Nome_do_Produto, Price AS Preço
FROM products;

-- =================================================================
-- 2. Filtros com WHERE Statement
-- Pergunta: Quais produtos da categoria 'Eletrônicos' custam mais de R$ 3000?
-- =================================================================
SELECT Pname AS Nome_do_Produto, Price AS Preço
FROM products
WHERE Category = 'Eletrônicos' AND Price > 3000;

-- =================================================================
-- 3. Expressões para gerar atributos derivados
-- Pergunta: Qual seria o valor de cada pedido se cada item tivesse um desconto de 5%?
-- =================================================================
SELECT 
    po.idOrder AS ID_Pedido,
    p.Pname AS Produto,
    po.Quantity AS Quantidade,
    p.Price AS Preço_Unitário,
    (po.Quantity * p.Price) AS Valor_Total,
    ROUND((po.Quantity * p.Price) * 0.95, 2) AS Valor_com_Desconto
FROM product_order AS po
JOIN products AS p ON po.idProduct = p.idProduct;

-- =================================================================
-- 4. Ordenações dos dados com ORDER BY
-- Pergunta: Liste todos os clientes em ordem alfabética pelo primeiro nome.
-- =================================================================
SELECT Fname, Lname, Address
FROM clients
ORDER BY Fname ASC;

-- =================================================================
-- 5. Condições de filtros aos grupos – HAVING Statement
-- Pergunta: Quais clientes fizeram mais de um pedido?
-- =================================================================
SELECT 
    c.Fname, 
    c.Lname,
    COUNT(o.idOrder) AS Numero_de_Pedidos
FROM clients AS c
JOIN orders AS o ON c.idClient = o.idClient
GROUP BY c.idClient
HAVING Numero_de_Pedidos > 1;

-- =================================================================
-- 6. Junções entre tabelas para uma perspectiva mais complexa
-- Pergunta: Qual é a relação completa de produtos, seus fornecedores e a quantidade em cada estoque?
-- =================================================================
SELECT
    p.Pname AS Produto,
    s.CompanyName AS Fornecedor,
    st.Location AS Local_Estoque,
    ps.Quantity AS Quantidade_em_Estoque
FROM products AS p
JOIN product_supplier AS psp ON p.idProduct = psp.idProduct
JOIN suppliers AS s ON psp.idSupplier = s.idSupplier
JOIN product_storage AS ps ON p.idProduct = ps.idProduct
JOIN storages AS st ON ps.idStorage = st.idStorage
ORDER BY p.Pname;

-- =================================================================
-- EXTRA: Respondendo às perguntas sugeridas no desafio
-- =================================================================

-- Pergunta: Relação de nomes dos fornecedores e nomes dos produtos.
SELECT
    s.CompanyName AS Fornecedor,
    p.Pname AS Produto
FROM suppliers AS s
JOIN product_supplier AS ps ON s.idSupplier = ps.idSupplier
JOIN products AS p ON ps.idProduct = p.idProduct
ORDER BY Fornecedor;
