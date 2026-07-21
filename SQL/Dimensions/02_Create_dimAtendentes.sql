CREATE TABLE dimAtendentes (
    atendente_id INT PRIMARY KEY,
    nome VARCHAR(50),
    data_nascimento DATE,
    email VARCHAR(100),
    nivel VARCHAR(20),
    equipe VARCHAR(30),
    data_admissao DATE
)