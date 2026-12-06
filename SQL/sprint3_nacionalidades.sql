
-- FutbolWebApp - Sprint 3
-- Validacion de nacionalidades
-- Requiere las tablas codetype y codemast existentes.

USE football;

START TRANSACTION;

-- Tipo de validacion
INSERT INTO codetype (Type, Description, Comment)
VALUES ('NACIONAL', 'Nacionalidades', 'Jugador y entrenador')
ON DUPLICATE KEY UPDATE
    Description = VALUES(Description),
    Comment = VALUES(Comment);

-- Nacionalidades admitidas
INSERT INTO codemast (Type, Code, Description)
VALUES
('NACIONAL', 'ALE', 'Alemán'),
('NACIONAL', 'ARG', 'Argentino'),
('NACIONAL', 'BEL', 'Belga'),
('NACIONAL', 'BRA', 'Brasileño'),
('NACIONAL', 'COL', 'Colombiano'),
('NACIONAL', 'EGI', 'Egipcio'),
('NACIONAL', 'ESC', 'Escocés'),
('NACIONAL', 'ESL', 'Esloveno'),
('NACIONAL', 'ESP', 'Español'),
('NACIONAL', 'FRA', 'Francés'),
('NACIONAL', 'HUN', 'Húngaro'),
('NACIONAL', 'ING', 'Inglés'),
('NACIONAL', 'ITA', 'Italiano'),
('NACIONAL', 'MOZ', 'Mozambiqueño'),
('NACIONAL', 'NEE', 'Neerlandés'),
('NACIONAL', 'NOR', 'Noruego'),
('NACIONAL', 'POL', 'Polaco'),
('NACIONAL', 'POR', 'Portugués'),
('NACIONAL', 'URU', 'Uruguayo')
ON DUPLICATE KEY UPDATE
    Description = VALUES(Description);

-- Convertir nacionalidades antiguas a codigos
UPDATE jugador AS j
INNER JOIN codemast AS c
    ON j.Nacionalidad = c.Description
SET j.Nacionalidad = c.Code
WHERE c.Type = 'NACIONAL';

UPDATE entrenador AS e
INNER JOIN codemast AS c
    ON e.Nacionalidad = c.Description
SET e.Nacionalidad = c.Code
WHERE c.Type = 'NACIONAL';

COMMIT;

-- Comprobaciones
SELECT COUNT(*) AS Nacionalidades
FROM codemast
WHERE Type = 'NACIONAL';

SELECT DISTINCT Nacionalidad
FROM jugador
WHERE Nacionalidad IS NOT NULL
AND Nacionalidad NOT IN (
    SELECT Code FROM codemast WHERE Type = 'NACIONAL'
);

SELECT DISTINCT Nacionalidad
FROM entrenador
WHERE Nacionalidad IS NOT NULL
AND Nacionalidad NOT IN (
    SELECT Code FROM codemast WHERE Type = 'NACIONAL'
);
