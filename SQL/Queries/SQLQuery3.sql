UPDATE factCall
SET avaliacao = 
    CASE 
        WHEN status_ticket = 'Resolvido' 
            THEN (ABS(CHECKSUM(NEWID())) % 3) + 3  -- 3 a 5
        ELSE 
            (ABS(CHECKSUM(NEWID())) % 3) + 1      -- 1 a 3
    END;