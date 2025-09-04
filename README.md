Desafio de Projeto: Banco de Dados de E-commerce
Este repositório contém a implementação de um banco de dados para um cenário de e-commerce, como parte de um desafio de projeto. O objetivo foi criar um esquema lógico, persistir dados e realizar consultas analíticas complexas.

Modelo Lógico
O banco de dados foi modelado para suportar as seguintes funcionalidades e refinamentos:

Clientes: Suporte para clientes Pessoa Física (PF) e Pessoa Jurídica (PJ) através de um modelo de Generalização/Especialização.

Pedidos: Rastreamento de pedidos com status de entrega e código de rastreio.

Pagamentos: Permite que clientes cadastrem múltiplas formas de pagamento.

Produtos e Estoque: Gerenciamento de produtos, fornecedores e múltiplos locais de estoque.

Estrutura das Tabelas
clients: Armazena dados comuns a todos os clientes.

clients_pf / clients_pj: Tabelas especializadas para dados específicos de PF e PJ.

products: Catálogo de produtos.

orders: Registra os pedidos dos clientes.

suppliers: Fornecedores dos produtos.

storages: Locais de estoque.

product_order, product_supplier, product_storage: Tabelas associativas para os relacionamentos Muitos-para-Muitos.

Tecnologias Utilizadas
SGBD: MySQL

Como Utilizar
Criação do Banco de Dados: Execute o script contido no arquivo schema_ecommerce.sql para criar toda a estrutura do banco de dados e suas tabelas.

Inserção de Dados: Execute o script data_insertion.sql para popular o banco de dados com dados de exemplo.

Análise de Dados: O arquivo analysis_queries.sql contém diversas consultas que demonstram a extração de informações e insights do banco de dados, seguindo as diretrizes do desafio (uso de SELECT, WHERE, JOIN, GROUP BY, HAVING, etc.).
