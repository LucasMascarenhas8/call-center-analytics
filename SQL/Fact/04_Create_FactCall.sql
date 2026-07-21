IF OBJECT_ID('factCall') IS NOT NULL DROP TABLE factCall;

CREATE TABLE factCall (
    ticket_id INT PRIMARY KEY,
    cliente_id INT,
    atendente_id INT,
    data_abertura DATETIME,
    data_primeira_resposta DATETIME,
    data_fechamento DATETIME,
    tempo_resposta INT,
    tempo_resolucao INT,
    SLA_flag VARCHAR(15),
    status_ticket VARCHAR(20),
    canal VARCHAR(20),
    prioridade VARCHAR(10),
    motivo_contato VARCHAR(50)
);