-- ======================================================
-- PROYECTO: ALKE WALLET
-- OBJETIVO: Creación de base de datos, tablas y carga de datos
-- ======================================================

-- 1. CREACIÓN DEL ESQUEMA (DDL)
-- Nota: En SQL Fiddle no hace falta el CREATE DATABASE, pero lo dejo por si lo usas en otro lado.
-- CREATE DATABASE alke_wallet;
-- USE alke_wallet;

-- Tabla de Usuarios
-- Almacena la información personal y el saldo actual de cada cliente.
CREATE TABLE Usuario (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    contrasena VARCHAR(100) NOT NULL,
    saldo DECIMAL(15, 2) DEFAULT 0.00
);

-- Tabla de Monedas
-- Permite que la billetera maneje distintos tipos de divisas.
CREATE TABLE Moneda (
    currency_id INT PRIMARY KEY AUTO_INCREMENT,
    currency_name VARCHAR(50) NOT NULL,
    currency_symbol VARCHAR(10) NOT NULL
);

-- Tabla de Transacciones
-- Registra cada movimiento. Tiene dos llaves foráneas a Usuario (quién envía y quién recibe).
CREATE TABLE Transaccion (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    sender_user_id INT,
    receiver_user_id INT,
    importe DECIMAL(15, 2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    currency_id INT,
    FOREIGN KEY (sender_user_id) REFERENCES Usuario(user_id),
    FOREIGN KEY (receiver_user_id) REFERENCES Usuario(user_id),
    FOREIGN KEY (currency_id) REFERENCES Moneda(currency_id)
);

-- ======================================================
-- 2. INSERCIÓN DE DATOS (DML)
-- ======================================================

-- Insertamos las monedas disponibles
INSERT INTO Moneda (currency_name, currency_symbol) 
VALUES ('Dólar Estadounidense', 'USD'), 
       ('Peso Chileno', 'CLP'), 
       ('Euro', 'EUR');

-- Insertamos algunos usuarios de prueba
INSERT INTO Usuario (nombre, correo, contrasena, saldo) 
VALUES ('Juan Perez', 'juan.p@mail.com', 'p4ssword123', 5000.00),
       ('Maria Lopez', 'm.lopez@mail.com', 'maria.2024', 12500.50),
       ('Carlos Ruiz', 'cruiz@mail.com', 'segura123', 0.00);

-- Registramos transacciones de ejemplo
-- Ejemplo: Juan (ID 1) le envía 200 USD a Maria (ID 2)
INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, currency_id) 
VALUES (1, 2, 200.00, 1);

-- Ejemplo: Maria (ID 2) le envía 5000 CLP a Carlos (ID 3)
INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, currency_id) 
VALUES (2, 3, 5000.00, 2);

-- ======================================================
-- 3. CONSULTAS (QUERIES DE VERIFICACIÓN)
-- ======================================================

-- Consulta A: Ver todos los usuarios registrados y su saldo actual
SELECT nombre, correo, saldo FROM Usuario;

-- Consulta B: Ver el historial detallado de transacciones
-- (Esta es la que mejor se ve para la captura de pantalla del Word)
SELECT 
    t.transaction_id AS 'ID Transacción',
    u_send.nombre AS 'Remitente',
    u_rec.nombre AS 'Destinatario',
    t.importe AS 'Monto',
    m.currency_symbol AS 'Moneda',
    t.transaction_date AS 'Fecha/Hora'
FROM Transaccion t
INNER JOIN Usuario u_send ON t.sender_user_id = u_send.user_id
INNER JOIN Usuario u_rec ON t.receiver_user_id = u_rec.user_id
INNER JOIN Moneda m ON t.currency_id = m.currency_id;
