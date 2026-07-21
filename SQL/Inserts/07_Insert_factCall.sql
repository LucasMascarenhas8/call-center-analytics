WITH numeros AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numeros WHERE n < 12000
)
INSERT INTO factCall
SELECT
    n,

    c.cliente_id,
    a.atendente_id,

    base_data,

    -- primeira resposta (sempre depois da abertura)
    DATEADD(MINUTE, tempo_resp, base_data),

    -- fechamento (sempre depois da resposta)
    CASE 
        WHEN status_ticket = 'Resolvido' 
        THEN DATEADD(MINUTE, tempo_resp + tempo_resol, base_data)
        ELSE NULL
    END,

    tempo_resp,
    tempo_resol,

    -- SLA por canal
    CASE 
        WHEN canal = 'Telefone' AND tempo_resp <= 10 THEN 'Dentro SLA'
        WHEN canal = 'Chat' AND tempo_resp <= 10 THEN 'Dentro SLA'
        WHEN canal = 'Email' AND tempo_resp <= 60 THEN 'Dentro SLA'
        ELSE 'Fora SLA'
    END,

    status_ticket,
    canal,
    prioridade,
    motivo

FROM numeros n

CROSS APPLY (
    SELECT ABS(CHECKSUM(NEWID())) % 800 + 1 AS cliente_id
) c

CROSS APPLY (
    SELECT ABS(CHECKSUM(NEWID())) % 10 + 1 AS atendente_id
) a

CROSS APPLY (
    SELECT DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 730, '2024-01-01') AS base_data
) d

CROSS APPLY (
    SELECT 
        ABS(CHECKSUM(NEWID())) % 120 AS tempo_resp,      -- minutos
        ABS(CHECKSUM(NEWID())) % 180 AS tempo_resol      -- minutos (ajustado!)
) t

CROSS APPLY (
    SELECT 
        CASE 
            WHEN ABS(CHECKSUM(NEWID())) % 100 < 70 THEN 'Resolvido'
            WHEN ABS(CHECKSUM(NEWID())) % 100 < 90 THEN 'Em andamento'
            ELSE 'Escalado'
        END AS status_ticket
) s

CROSS APPLY (
    SELECT 
        CASE 
            WHEN ABS(CHECKSUM(NEWID())) % 100 < 50 THEN 'Telefone'
            WHEN ABS(CHECKSUM(NEWID())) % 100 < 80 THEN 'Chat'
            ELSE 'Email'
        END AS canal
) c2

CROSS APPLY (
    SELECT 
        CASE 
            WHEN ABS(CHECKSUM(NEWID())) % 100 < 60 THEN 'Baixa'
            WHEN ABS(CHECKSUM(NEWID())) % 100 < 90 THEN 'Media'
            ELSE 'Alta'
        END AS prioridade
) p

CROSS APPLY (
    SELECT 
        CASE ABS(CHECKSUM(NEWID())) % 4
            WHEN 0 THEN 'Duvida'
            WHEN 1 THEN 'Problema tecnico'
            WHEN 2 THEN 'Investimentos'
            ELSE 'Reclamacao'
        END AS motivo
) m

OPTION (MAXRECURSION 15000);