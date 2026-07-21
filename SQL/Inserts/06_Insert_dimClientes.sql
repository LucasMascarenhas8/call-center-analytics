WITH numeros AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numeros WHERE n < 800
),
geo AS (
    SELECT * FROM (VALUES
        (1,'São Paulo','SP','Sudeste'),
        (2,'Rio de Janeiro','RJ','Sudeste'),
        (3,'Belo Horizonte','MG','Sudeste'),
        (4,'Curitiba','PR','Sul'),
        (5,'Porto Alegre','RS','Sul'),
        (6,'Florianópolis','SC','Sul'),
        (7,'Salvador','BA','Nordeste'),
        (8,'Recife','PE','Nordeste'),
        (9,'Fortaleza','CE','Nordeste'),
        (10,'Brasília','DF','Centro-Oeste'),
        (11,'Goiânia','GO','Centro-Oeste'),
        (12,'Manaus','AM','Norte')
    ) AS g(id, cidade, estado, regiao)
)

INSERT INTO dimClientes
SELECT 
    n,
    CONCAT('Cliente ', n),

    DATEADD(DAY, - (18*365 + ABS(CHECKSUM(NEWID())) % (40*365)), GETDATE()),

    CONCAT('cliente', n, '@email.com'),

    g.cidade,
    g.estado,
    g.regiao,

    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 2000, GETDATE()),

    CAST(ABS(CHECKSUM(NEWID())) % 50000000 AS DECIMAL(18,2)),

    CASE 
        WHEN ABS(CHECKSUM(NEWID())) % 100 < 60 THEN '0-100k'
        WHEN ABS(CHECKSUM(NEWID())) % 100 < 90 THEN '100k-1M'
        WHEN ABS(CHECKSUM(NEWID())) % 100 < 99 THEN '1M-10M'
        ELSE '10M+'
    END,

    CONCAT('Assessor ', ABS(CHECKSUM(NEWID())) % 12 + 1)

FROM numeros n
JOIN geo g
    ON g.id = (ABS(CHECKSUM(n)) % 12) + 1

OPTION (MAXRECURSION 1000);