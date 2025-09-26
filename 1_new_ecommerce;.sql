-- drop database new_ecommerce;
create database new_ecommerce;
use new_ecommerce;

-- drop database ecommerce;
-- Clientes com informações robustas para mapear padrões e possibilitar estratégias de negócios futuros.
-- **ADCIONAR**
-- Address | comments: atributo composto por rua, bairro, complemento, cidade e estado

-- criar tabela cliente | creating customer table
create table if not exists clients(
	idClient int auto_increment primary key,
	Fname varchar(10),
	Minit char(3),
	Lname varchar(20),
	CPF char(11) not null,
	Address varchar(255),
	constraint unique_cpf_cliente unique (CPF)
);

alter table clients auto_increment=1;

-- size = dimensão do produto | comments

-- criar tabela produto | creating product table
create table if not exists product(
	idProduct int auto_increment primary key,
	Pname varchar(100) not null,
	classification_kids bool default false,
	category enum('Eletrônico','Vestuário','Brinquedos','Alimentos','Móveis') not null,
	avaliação float default 0,
	size varchar(10),
	preco DECIMAL(10,2) NOT NULL CHECK (preco > 0),
	estoque INT NOT NULL CHECK (estoque >= 0),
	constraint unique_Pname_ProductName unique (Pname)
);

alter table product auto_increment=1;

-- criar tabela pedido | creating order table
	create table if not exists orders(
		idOrder int auto_increment primary key,
    	idOrderClient int,
    	orderStatus enum('Cancelado','Confirmado','Em processamento') default 'Em processamento',
		orderDescription varchar(255),
		sendValue float default 10,
    	paymentCash boolean default false, 
    	constraint fk_ordes_client foreign key (idOrderClient) references clients(idClient)
		on update cascade
);

alter table orders auto_increment=1;
-- desc orders;

-- criar tabela pagamento | creating payment table

-- drop payments
-- drop table payments;
-- created new table payments

create table if not exists payments(
    idPayment int auto_increment primary key,
    idOrder int not null,
    typePayment enum('Boleto','Cartão','Dois cartões') not null,
    valor DECIMAL(10,2) NOT NULL CHECK (valor > 0),
    status ENUM('PENDENTE','APROVADO','RECUSADO') DEFAULT 'PENDENTE',
    limitAvailable float,
    constraint fk_payment_order foreign key (idOrder) 
        references orders(idOrder)
        on update cascade
        on delete cascade
);

-- Constraint: valor do pagamento deve ser > 0
-- criando tabela fornecedor | creating supllier table

create table if not exists supplier(
    idSupplier int auto_increment primary key,
    socialName varchar(255) not null,
    CNPJ char(14) not null,
    contact varchar(11) not null,
    address varchar(255),
    constraint unique_supplier unique (CNPJ)
);
alter table supplier auto_increment=1;

-- criando tabela vendedor | creating seller table
-- drop table seller;

create table if not exists seller(
    idSeller int auto_increment primary key,
    socialName varchar(255) not null,
    AbbreviationName varchar(255),
    CNPJ char(15),
    CPF char(9),
    location varchar(255),
    contact varchar(11) not null,
    constraint unique_cnpj_seller unique (CNPJ),
    constraint unique_cpf_seller unique (CPF)
);

alter table seller auto_increment=1;

-- criando tabela stock | creating store table

create table if not exists store(
    idStore int auto_increment primary key,
    location varchar(255)
);
alter table store auto_increment=1;

-- tabelas de relacionamentos M:N
-- Tabela de ligação pedido | produto N:N entre pedido e produto


-- Produto ↔ Vendedor

create table if not exists product_Seller(
    idPseller int,
    idPproduct int,
    prodQuantity int default 1,
    primary key (idPseller, idPproduct),
    constraint fk_product_seller_seller foreign key (idPseller) references seller(idSeller)
        on update cascade
        on delete cascade,
    constraint fk_product_product foreign key (idPproduct) references product(idProduct)
        on update cascade
        on delete cascade
);
-- desc product_Seller;

-- Produto ↔ Estoque

CREATE TABLE IF NOT EXISTS product_store (
    idPsStore INT AUTO_INCREMENT,              -- chave primária única da tabela
    idPsProduct INT NOT NULL,                  -- produto associado
    location VARCHAR(100) NOT NULL,            -- localização do estoque
    quantity INT DEFAULT 0,                    -- quantidade disponível
    PRIMARY KEY (idPsStore),
    CONSTRAINT fk_productstore_product FOREIGN KEY (idPsProduct)
        REFERENCES product(idProduct)          -- FK para tabela de produtos
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- Produto ↔ Pedido
-- drop table productOrder;

CREATE TABLE IF NOT EXISTS productOrder (
    idPOproduct INT,
    idPOorder INT,
    poQuantity INT DEFAULT 1,
    poStatus ENUM('Disponível', 'Sem estoque') DEFAULT 'Disponível',
    PRIMARY KEY (idPOproduct, idPOorder),
    CONSTRAINT fk_productorder_product FOREIGN KEY (idPOproduct) REFERENCES product(idProduct),
    CONSTRAINT fk_productorder_order FOREIGN KEY (idPOorder) REFERENCES orders(idOrder)
);

-- Produto ↔ Fornecedor

create table if not exists productSupplier(
    idPsSupplier int,
    idPsProduct int,
    quantity int not null check (quantity > 0),
    primary key (idPsSupplier, idPsProduct),
    constraint fk_ps_supplier foreign key (idPsSupplier) references supplier(idSupplier)
        on update cascade
        on delete cascade,
    constraint fk_ps_product foreign key (idPsProduct) references product(idProduct)
        on update cascade
        on delete cascade
);

show tables;

show databases;
use information_schema;
show tables;
desc referential_constraints;
select * from referential_constraints where constraint_schema = 'new_ecommerce';



