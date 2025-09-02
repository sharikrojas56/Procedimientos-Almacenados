-- Tabla Ciudad
CREATE TABLE Ciudad (
    id_ciudad INT PRIMARY KEY,
    nombre VARCHAR(100),
    fecha_inicio DATE,
    fecha_fin DATE
);

-- Tabla Empresa
CREATE TABLE Empresa (
    id_empresa INT PRIMARY KEY,
    nombre VARCHAR(100)
);

-- Tabla Responsable
CREATE TABLE Responsable (
    id_responsable INT PRIMARY KEY,
    nombre VARCHAR(100)
);

-- Tabla Producto
CREATE TABLE Producto (
    id_producto INT PRIMARY KEY,
    nombre VARCHAR(100),
    id_responsable INT,
    FOREIGN KEY (id_responsable) REFERENCES Responsable(id_responsable)
);

-- Tabla Pabellon
CREATE TABLE Pabellon (
    id_pabellon INT PRIMARY KEY,
    nombre VARCHAR(100),
    tematica VARCHAR(100)
);

-- Tabla Stand
CREATE TABLE Stand (
    id_stand INT PRIMARY KEY,
    nombre VARCHAR(100),
    id_empresa INT,
    id_producto INT,
    id_pabellon INT,
    FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa),
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto),
    FOREIGN KEY (id_pabellon) REFERENCES Pabellon(id_pabellon)
);

-- Tabla Evento
CREATE TABLE Evento (
    id_evento INT PRIMARY KEY,
    nombre VARCHAR(100)
);

-- Tabla Charlas
CREATE TABLE Charlas (
    id_charla INT PRIMARY KEY,
    nombre VARCHAR(100),
    id_empresa INT,
    FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
);

-- Tabla Actividades
CREATE TABLE Actividades (
    id_actividad INT PRIMARY KEY,
    nombre VARCHAR(100),
    equipo VARCHAR(50),
    hora VARCHAR(15)
);

-- Tabla Comité
CREATE TABLE Comite (
    id_comite INT PRIMARY KEY,
    nombre VARCHAR(100),
    id_empresa INT,
    id_actividad INT,
    FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa),
    FOREIGN KEY (id_actividad) REFERENCES Actividades(id_actividad)
);

-- Tabla Visitantes
CREATE TABLE Visitantes (
    id_visitante INT PRIMARY KEY,
    nombre VARCHAR(100),
    correo VARCHAR(100),
    numero VARCHAR(12),
    direccion VARCHAR(100),
    tipo_entrada VARCHAR(100),
    fecha_entrada VARCHAR(15),
    id_evento INT,
    id_charla INT,
    FOREIGN KEY (id_evento) REFERENCES Evento(id_evento),
    FOREIGN KEY (id_charla) REFERENCES Charlas(id_charla)
);

