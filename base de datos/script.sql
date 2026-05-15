-- ============================================
-- GameVault DB - Script de Base de Datos
-- ============================================

-- 1. Crear la base de datos
CREATE DATABASE gamevault_db;
GO

USE gamevault_db;
GO

-- 2. Crear tabla principal
CREATE TABLE videojuegos (
    id              INT IDENTITY(1,1) PRIMARY KEY,
    titulo          NVARCHAR(150)   NOT NULL,
    desarrollador   NVARCHAR(100)   NOT NULL,
    plataforma      NVARCHAR(100),
    genero          NVARCHAR(50),
    precio          DECIMAL(8,2),
    url_imagen      NVARCHAR(300),
    fecha_creacion  DATETIME        DEFAULT GETDATE()
);
GO

-- 3. Datos de prueba
INSERT INTO videojuegos (titulo, desarrollador, plataforma, genero, precio, url_imagen) VALUES
('Elden Ring',              'FromSoftware',      'PC / PS5 / Xbox',  'RPG / Acción',    59.99, 'https://images.url/elden-ring'),
('The Legend of Zelda: TotK','Nintendo',         'Nintendo Switch',  'Aventura',        69.99, 'https://images.url/zelda-totk'),
('God of War Ragnarök',     'Santa Monica Studio','PS5 / PS4',       'Acción / Aventura',49.99, 'https://images.url/gow-ragnarok'),
('Cyberpunk 2077',          'CD Projekt Red',    'PC / PS5 / Xbox',  'RPG / Acción',    39.99, 'https://images.url/cyberpunk'),
('Hollow Knight',           'Team Cherry',       'PC / Switch',      'Metroidvania',    14.99, 'https://images.url/hollow-knight'),
('Baldur''s Gate 3',        'Larian Studios',    'PC / PS5',         'RPG',             59.99, 'https://images.url/bg3'),
('Hades',                   'Supergiant Games',  'PC / Switch / PS', 'Roguelike',       24.99, 'https://images.url/hades');
GO

-- 4. Verificar
SELECT * FROM videojuegos;
GO
