USE hospital_db;
SET NAMES utf8mb4;

INSERT INTO pacientes (nombre, fecha_nacimiento, genero, telefono, activo, peso_kg) VALUES
('Carlos Andres Mejia',    '1985-03-12', 'M', '301-456-7890', true,  78.50),
('Laura Sofia Torres',     '1992-07-24', 'F', '312-345-6789', true,  62.30),
('Miguel Angel Rios',      '1978-11-05', 'M', '320-234-5678', true,  90.10),
('Valentina Cruz',         '2000-01-30', 'F', '315-678-9012', true,  55.80),
('Jorge Luis Herrera',     '1965-09-18', 'M', '310-789-0123', true,  82.40),
('Camila Perez Gomez',     '1995-04-22', 'F', '318-890-1234', true,  67.90),
('Andres Felipe Morales',  '1988-12-01', 'M', '300-901-2345', true,  74.20),
('Isabella Ramirez',       '2003-06-15', 'F', '321-012-3456', true,  50.60),
('Diego Alejandro Vargas', '1972-08-27', 'M', '311-123-4567', false, 95.30),
('Natalia Jimenez',        '1990-02-09', 'F', '314-234-5678', true,  61.75),
('Sebastian Lopez',        '1982-10-14', 'M', '317-345-6789', true,  88.00),
('Daniela Castillo',       '1998-05-03', 'F', '323-456-7890', true,  58.40),
('Ricardo Salazar',        '1975-07-19', 'M', '309-567-8901', false, 79.60),
('Paola Andrea Suarez',    '1987-03-28', 'F', '316-678-9012', true,  66.20),
('Tomas Eduardo Ruiz',     '2001-11-11', 'M', '313-789-0123', true,  70.00);

INSERT INTO citas (id_paciente, fecha_cita, hora_cita, motivo, atendido, costo) VALUES
(1,  '2026-03-05', '08:00', 'Control de presion arterial',    true,  45000.00),
(2,  '2026-03-05', '09:00', 'Revision ginecologica',          true,  80000.00),
(3,  '2026-03-06', '10:30', 'Dolor lumbar cronico',           true,  55000.00),
(4,  '2026-03-06', '11:00', 'Chequeo general anual',          false, 60000.00),
(5,  '2026-03-07', '08:30', 'Diabetes tipo 2 seguimiento',    true,  50000.00),
(6,  '2026-03-07', '14:00', 'Alergia estacional',             false, 40000.00),
(7,  '2026-03-08', '09:30', 'Gastritis aguda',                true,  45000.00),
(8,  '2026-03-08', '10:00', 'Revision pediatrica',            false, 55000.00),
(9,  '2026-03-09', '07:30', 'Hipertension arterial',          true,  50000.00),
(10, '2026-03-09', '11:30', 'Migrania recurrente',            true,  48000.00),
(11, '2026-03-10', '08:00', 'Control postoperatorio',         false, 70000.00),
(12, '2026-03-10', '13:00', 'Ansiedad y estres',              true,  65000.00),
(13, '2026-03-11', '09:00', 'Artritis reumatoide',            true,  60000.00),
(14, '2026-03-11', '10:30', 'Revision dermatologica',         false, 55000.00),
(15, '2026-03-12', '08:30', 'Chequeo general anual',          false, 60000.00);
