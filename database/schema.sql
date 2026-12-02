
CREATE DATABASE IF NOT EXISTS storefinal;
USE storefinal;

CREATE TABLE productos (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  categoria   VARCHAR(50) NOT NULL,
  marca       VARCHAR(50) NOT NULL,
  modelo      VARCHAR(80) NOT NULL,
  descripcion VARCHAR(255),
  garantia    INT NOT NULL DEFAULT 12,
  stock       INT NOT NULL DEFAULT 0,
  fotografia  VARCHAR(255),
  metodopago  VARCHAR(20) NOT NULL DEFAULT 'efectivo',
  precio      DECIMAL(10,2) NOT NULL,
  disponible  TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE especificaciones (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  idproducto     INT NOT NULL,
  especificacion VARCHAR(60) NOT NULL,
  valor          VARCHAR(100) NOT NULL,
  FOREIGN KEY (idproducto) REFERENCES productos(id) ON DELETE CASCADE
);

CREATE TABLE consultados (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  idproducto INT NOT NULL,
  fechahora  DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (idproducto) REFERENCES productos(id) ON DELETE CASCADE
);

/*SELECT TABLE_NAME, ENGINE, TABLE_COLLATION
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'storefinal';*/