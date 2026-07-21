CREATE TABLE dimClientes (
    cliente_id INT PRIMARY KEY,
    nome VARCHAR(100),
    data_nascimento DATE,
    email VARCHAR(100),
    cidade VARCHAR(50),
    estado VARCHAR(2),
    regiao VARCHAR(20),
    data_abertura DATE,
    patrimonio DECIMAL(18,2),
    faixa_patrimonio VARCHAR(20),
    assessor VARCHAR(50)
);