CREATE DATABASE IF NOT EXISTS hospital_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hospital_db;
SET NAMES utf8mb4;

-- Tabla 1: pacientes
CREATE TABLE pacientes (
  id_paciente     INT             AUTO_INCREMENT PRIMARY KEY,
  nombre          VARCHAR(100)    NOT NULL,
  fecha_nacimiento DATE           NOT NULL,
  genero          CHAR(1)         NOT NULL,
  telefono        VARCHAR(15),
  activo          BOOLEAN         DEFAULT TRUE,
  peso_kg         DECIMAL(5,2),
  fecha_registro  DATETIME        DEFAULT CURRENT_TIMESTAMP
);

-- Tabla 2: citas (depende de pacientes)
CREATE TABLE citas (
  id_cita         INT             AUTO_INCREMENT PRIMARY KEY,
  id_paciente     INT             NOT NULL,
  fecha_cita      DATE            NOT NULL,
  hora_cita       TIME            NOT NULL,
  motivo          VARCHAR(200),
  atendido        BOOLEAN         DEFAULT FALSE,
  costo           DECIMAL(8,2),
  fecha_creacion  DATETIME        DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente)
);