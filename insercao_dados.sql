USE ecommerce;

-- Inserção de Clientes (geral)
INSERT INTO clients (Fname, Lname, Address, client_type) VALUES
('Maria', 'Silva', 'Rua das Flores, 123', 'PF'),
('João', 'Santos', 'Avenida Paulista, 456', 'PF'),
('Tech Solutions', '', 'Rua da Tecnologia, 789', 'PJ'),
('Global Comércio', '', 'Avenida do Comércio, 101', 'PJ');

-- Inserção de Clientes (PF)
INSERT INTO clients_pf (idClient, CPF) VALUES
(1, '11122233344'),
(2, '55566677788');

-- Inserção de Clientes (PJ)
INSERT INTO clients_pj (idClient, CNPJ, CompanyName) VALUES
(3, '11222333000144', 'Tech Solutions LTDA'),
(4, '55666777000188', 'Global Comércio e Importação');

-- Inserção de Produtos
INSERT INTO products (Pname, Category, Description, Price) VALUES
('Smartphone Ultra', 'Eletrônicos', 'Smartphone com câmera de 108MP', 2500.00),
('Notebook Pro', 'Eletrônicos', 'Notebook com 16GB RAM e SSD 512GB', 5500.00),
('Camiseta Básica', 'Vestuário', 'Camiseta de algodão', 80.00),
('Carrinho de Controle Remoto', 'Brinquedos', 'Carrinho off-road 4x4', 350.00);

-- Inserção de Estoques
INSERT INTO storages (Location) VALUES
('São Paulo - SP'),
('Rio de Janeiro - RJ');

-- Inserção de Produtos em Estoque
INSERT INTO product_storage (idProduct, idStorage, Quantity) VALUES
(1, 1, 100),
(2, 1, 50),
(3, 2, 300),
(4, 2, 80);

-- Inserção de Fornecedores
INSERT INTO suppliers (CompanyName, CNPJ) VALUES
('Eletrônicos Brasil', '12345678000190'),
('Vestuário & Cia', '87654321000191');

-- Inserção de Produtos por Fornecedor
INSERT INTO product_supplier (idProduct, idSupplier) VALUES
(1, 1),
(2, 1),
(3, 2);

-- Inserção de Pedidos
INSERT INTO orders (idClient, OrderDate, delivery_status, tracking_code) VALUES
(1, '2024-05-10', 'Entregue', 'BR123456789SP'),
(2, '2024-05-12', 'Enviado', 'BR987654321RJ'),
(1, '2024-05-15', 'Em processamento', NULL),
(3, '2024-05-16', 'Entregue', 'BR555444333SP');

-- Inserção de Produtos nos Pedidos
INSERT INTO product_order (idOrder, idProduct, Quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(3, 3, 5),
(4, 2, 10);
