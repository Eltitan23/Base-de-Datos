PRAGMA foreign_keys = ON;

-- ==========================
-- CREACIÓN DE TABLAS
-- ==========================

CREATE TABLE Cliente (
    id_cliente INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    correo TEXT,
    telefono TEXT,
    direccion TEXT
);

CREATE TABLE Categoria (
    id_categoria INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    descripcion TEXT
);

CREATE TABLE Desarrolladora (
    id_desarrolladora INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    pais TEXT,
    fundacion INTEGER
);

CREATE TABLE Videojuego (
    id_videojuego INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    genero TEXT,
    plataforma TEXT,
    precio REAL,
    stock INTEGER,
    id_categoria INTEGER,
    id_desarrolladora INTEGER,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria),
    FOREIGN KEY (id_desarrolladora) REFERENCES Desarrolladora(id_desarrolladora)
);

CREATE TABLE Factura (
    id_factura INTEGER PRIMARY KEY,
    numero TEXT,
    fecha TEXT,
    impuesto REAL,
    total REAL
);

CREATE TABLE Compra (
    id_compra INTEGER PRIMARY KEY,
    fecha TEXT,
    total REAL,
    id_cliente INTEGER,
    id_factura INTEGER,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_factura) REFERENCES Factura(id_factura)
);

CREATE TABLE Detalle_Compra (
    id_detalle INTEGER PRIMARY KEY,
    id_compra INTEGER,
    id_videojuego INTEGER,
    cantidad INTEGER,
    subtotal REAL,
    FOREIGN KEY (id_compra) REFERENCES Compra(id_compra),
    FOREIGN KEY (id_videojuego) REFERENCES Videojuego(id_videojuego)
);

-- ==========================
-- INSERTAR DATOS
-- ==========================

INSERT INTO Categoria VALUES
(1,'Acción','Juegos de acción'),
(2,'Aventura','Juegos de aventura'),
(3,'Deportes','Juegos deportivos'),
(4,'Terror','Juegos de terror'),
(5,'Sandbox','Juegos de mundo abierto');

INSERT INTO Desarrolladora VALUES
(1,'Mojang Studios','Suecia',2009),
(2,'Capcom','Japón',1979),
(3,'Rockstar Games','Estados Unidos',1998),
(4,'EA Sports','Estados Unidos',1991),
(5,'Tarsier Studios','Suecia',2004);

INSERT INTO Cliente VALUES
(1,'Juan','Pérez','juan@gmail.com','8091111111','Santo Domingo'),
(2,'María','Gómez','maria@gmail.com','8092222222','Santiago'),
(3,'Carlos','Rodríguez','carlos@gmail.com','8093333333','La Vega'),
(4,'Ana','Martínez','ana@gmail.com','8094444444','San Pedro'),
(5,'Pedro','López','pedro@gmail.com','8095555555','Puerto Plata');

INSERT INTO Videojuego VALUES
(1,'Minecraft','Sandbox','PC',29.99,50,5,1),
(2,'Resident Evil 4','Terror','PC',39.99,20,4,2),
(3,'EA Sports FC 26','Deportes','PS5',69.99,15,3,4),
(4,'Grand Theft Auto V','Acción','PC',19.99,30,1,3),
(5,'Little Nightmares II','Aventura','PC',29.99,25,2,5);

INSERT INTO Factura VALUES
(1,'F001','2026-07-01',2.70,32.69),
(2,'F002','2026-07-02',3.60,43.59),
(3,'F003','2026-07-03',6.30,76.29),
(4,'F004','2026-07-04',1.80,21.79),
(5,'F005','2026-07-05',2.70,32.69);

INSERT INTO Compra VALUES
(1,'2026-07-01',32.69,1,1),
(2,'2026-07-02',43.59,2,2),
(3,'2026-07-03',76.29,3,3),
(4,'2026-07-04',21.79,4,4),
(5,'2026-07-05',32.69,5,5);

INSERT INTO Detalle_Compra VALUES
(1,1,1,1,29.99),
(2,2,2,1,39.99),
(3,3,3,1,69.99),
(4,4,4,1,19.99),
(5,5,5,1,29.99);

-- ==========================
-- CONSULTAS INNER JOIN
-- ==========================

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    v.nombre AS videojuego,
    co.fecha,
    dc.cantidad,
    dc.subtotal
FROM Cliente c
INNER JOIN Compra co
    ON c.id_cliente = co.id_cliente
INNER JOIN Detalle_Compra dc
    ON co.id_compra = dc.id_compra
INNER JOIN Videojuego v
    ON dc.id_videojuego = v.id_videojuego;

SELECT
    v.nombre AS videojuego,
    ca.nombre AS categoria,
    d.nombre AS desarrolladora,
    v.precio
FROM Videojuego v
INNER JOIN Categoria ca
    ON v.id_categoria = ca.id_categoria
INNER JOIN Desarrolladora d
    ON v.id_desarrolladora = d.id_desarrolladora;
