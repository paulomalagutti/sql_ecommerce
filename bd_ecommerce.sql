-- Apaga o banco de dados se ele já existir, para um começo limpo.
DROP DATABASE IF EXISTS ecommerce;

-- Cria o banco de dados.
CREATE DATABASE ecommerce;

-- Seleciona o banco de dados para os comandos seguintes.
USE ecommerce;

-- Tabela de Clientes (Generalização)
CREATE TABLE clients (
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(50) NOT NULL,
    Lname VARCHAR(50) NOT NULL,
    Address VARCHAR(255),
    client_type ENUM('PF', 'PJ') NOT NULL
);

-- Tabela Cliente Pessoa Física (Especialização)
CREATE TABLE clients_pf (
    idClient INT PRIMARY KEY,
    CPF CHAR(11) NOT NULL UNIQUE,
    CONSTRAINT fk_client_pf FOREIGN KEY (idClient) REFERENCES clients(idClient)
);

-- Tabela Cliente Pessoa Jurídica (Especialização)
CREATE TABLE clients_pj (
    idClient INT PRIMARY KEY,
    CNPJ CHAR(14) NOT NULL UNIQUE,
    CompanyName VARCHAR(100) NOT NULL,
    CONSTRAINT fk_client_pj FOREIGN KEY (idClient) REFERENCES clients(idClient)
);

-- Tabela de Produtos
CREATE TABLE products (
    idProduct INT AUTO_INCREMENT PRIMARY KEY,
    Pname VARCHAR(100) NOT NULL,
    Category ENUM('Eletrônicos', 'Vestuário', 'Brinquedos', 'Alimentos') NOT NULL,
    Description VARCHAR(255),
    Price FLOAT NOT NULL
);

-- Tabela de Formas de Pagamento
CREATE TABLE payments (
    idPayment INT AUTO_INCREMENT,
    idClient INT,
    PaymentType ENUM('Boleto', 'Cartão de Crédito', 'Pix') NOT NULL,
    CardNumber VARCHAR(25) UNIQUE,
    ExpiryDate DATE,
    PRIMARY KEY (idPayment, idClient),
    CONSTRAINT fk_payment_client FOREIGN KEY (idClient) REFERENCES clients(idClient)
);

-- Tabela de Pedidos
CREATE TABLE orders (
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idClient INT,
    OrderStatus ENUM('Em processamento', 'Enviado', 'Entregue', 'Cancelado') DEFAULT 'Em processamento',
    OrderDate DATE NOT NULL,
    ShippingCost FLOAT DEFAULT 10.00,
    delivery_status VARCHAR(50) DEFAULT 'Aguardando envio',
    tracking_code VARCHAR(50),
    CONSTRAINT fk_order_client FOREIGN KEY (idClient) REFERENCES clients(idClient)
);

-- Tabela de Estoque
CREATE TABLE storages (
    idStorage INT AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(100) NOT NULL
);

-- Tabela de Fornecedores
CREATE TABLE suppliers (
    idSupplier INT AUTO_INCREMENT PRIMARY KEY,
    CompanyName VARCHAR(100) NOT NULL,
    CNPJ CHAR(14) UNIQUE NOT NULL
);

-- Tabela associativa: Produtos em Estoque (N:M)
CREATE TABLE product_storage (
    idProduct INT,
    idStorage INT,
    Quantity INT NOT NULL,
    PRIMARY KEY (idProduct, idStorage),
    CONSTRAINT fk_ps_product FOREIGN KEY (idProduct) REFERENCES products(idProduct),
    CONSTRAINT fk_ps_storage FOREIGN KEY (idStorage) REFERENCES storages(idStorage)
);

-- Tabela associativa: Produtos por Fornecedor (N:M)
CREATE TABLE product_supplier (
    idProduct INT,
    idSupplier INT,
    PRIMARY KEY (idProduct, idSupplier),
    CONSTRAINT fk_psp_product FOREIGN KEY (idProduct) REFERENCES products(idProduct),
    CONSTRAINT fk_psp_supplier FOREIGN KEY (idSupplier) REFERENCES suppliers(idSupplier)
);

-- Tabela associativa: Produtos em um Pedido (N:M)
CREATE TABLE product_order (
    idProduct INT,
    idOrder INT,
    Quantity INT NOT NULL,
    PRIMARY KEY (idProduct, idOrder),
    CONSTRAINT fk_po_product FOREIGN KEY (idProduct) REFERENCES products(idProduct),
    CONSTRAINT fk_po_order FOREIGN KEY (idOrder) REFERENCES orders(idOrder)
);
