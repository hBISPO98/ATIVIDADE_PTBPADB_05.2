-- Q01: Criação do SCHEMA
CREATE SCHEMA avaliacaocontinua;
GO

-- Q02: Criação da tabela company
CREATE TABLE avaliacaocontinua.company (
    company_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    CONSTRAINT PK_company PRIMARY KEY (company_name) -- A regra é que PK_company tem como chave primária (company_name).
);

-- Q03: Criação da tabela employee
CREATE TABLE avaliacaocontinua.employee (
    person_name VARCHAR(100) NOT NULL,
    street VARCHAR(150),
    city VARCHAR(100),
    CONSTRAINT PK_employee PRIMARY KEY (person_name)
);

-- Q04: Criação da tabela manages
CREATE TABLE avaliacaocontinua.manages (
    person_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100),
    CONSTRAINT PK_manages PRIMARY KEY (person_name)
);

-- Q05: Criação da tabela works
CREATE TABLE avaliacaocontinua.works (
    person_name VARCHAR(100) NOT NULL,
    company_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 2), -- Define um número com 10 dígitos no total, restringindo dois deles depois da vírgula.
    CONSTRAINT PK_works PRIMARY KEY (person_name)
);
GO

-- Q06: Integridade Referencial entre works e employee
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT FK_works_employee -- Adiciona nova restrição de chave estrangeira
FOREIGN KEY (person_name) REFERENCES avaliacaocontinua.employee(person_name) -- Coluna person_name da tabela works como FK aponta para a PK da tabela employee.
ON UPDATE CASCADE -- Se o cadastro principal for alterado, o banco atualiza automaticamente todos os registros vinculados
ON DELETE CASCADE; -- Se o cadastro principal for apagado, o banco limpa automaticamente todos os registros vinculados.

-- Q07: Integridade Referencial entre works e company
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT FK_works_company 
FOREIGN KEY (company_name) REFERENCES avaliacaocontinua.company(company_name)
ON UPDATE CASCADE
ON DELETE CASCADE;

-- Q08: Integridade Referencial entre manages e employee
ALTER TABLE avaliacaocontinua.manages
ADD CONSTRAINT FK_manages_employee 
FOREIGN KEY (person_name) REFERENCES avaliacaocontinua.employee(person_name)
ON UPDATE CASCADE
ON DELETE CASCADE;