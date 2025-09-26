-- ACTIVITY FOR SUBMITTING THE ECOMMERCE CHALLENGE - ATIVIDADE PARA ENTREGA DO DESAFIO ECOMMERCE

-- Storytelling: Você é o Analista de Dados da loja virtual New E-commerce

-- O gerente comercial pediu alguns relatórios para acompanhar vendas, clientes e fornecedores. 
-- Sua missão é criar as queries SQL corretas e gerar as respostas para o gerente alinhar as estratégias do departamento.

use new_ecommerce;
show tables;

-- 1 "Quais são os produtos cadastrados no sistema."
-- Recuperações simples com SELECT

SELECT * FROM product;

-- 2 "Quem são os clientes de Vitória."
-- Filtro com WHERE

select * from Clients
	where Address like '%Vitória%';
    
-- 3 "Qual o preço de cada produto com desconto de 10%?"
-- Atributos derivados

select * from product;

SELECT 
    Pname,
    preco,
    preco * 0.9 AS preco_com_desconto
FROM product;

-- 4 "Liste os pedidos em ordem do mais caro para o mais barato."
-- Ordenação - ORDER BY

SELECT 
    idOrder,
    orderDescription,
    sendValue
from orders
order by sendValue desc;

-- 5 "Quero saber quais produtos já foram pedidos mais de 1 vez."
-- Filtros em grupos – HAVING

select 
    idPOproduct,
    COUNT(*) AS total_pedidos
from productOrder
group by idPOproduct
having count(*) > 1;

-- "Quero saber o nome dos clientes e os produtos que eles compraram."
-- Junções entre tabelas (JOIN)

select * from clients;
select * from product;
select * from orders;

SELECT 
    c.Fname,
    c.Lname,
    p.Pname,
    o.idOrder
FROM clients c
JOIN orders o ON c.idClient = o.idOrderClient
JOIN productOrder po ON o.idOrder = po.idPOorder
JOIN product p ON po.idPOproduct = p.idProduct
LIMIT 0, 1000;













