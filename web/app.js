const express = require('express');
const mysql = require('mysql2/promise');
const path = require('path');

const app = express();
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

const dbConfig = {
host: process.env.DB_HOST || 'localhost',
user: process.env.DB_USER || 'root',
password: process.env.DB_PASSWORD || 'root1234',
database: process.env.DB_NAME || 'hospital_db',
};

// GET - obtener todos los pacientes con sus citas
app.get('/api/pacientes', async (req, res) => {
try {
  const conn = await mysql.createConnection(dbConfig);
  const [rows] = await conn.execute(`
    SELECT p.id_paciente, p.nombre, p.fecha_nacimiento, p.genero,
           p.telefono, p.activo, p.peso_kg,
           COUNT(c.id_cita) AS total_citas
    FROM pacientes p
    LEFT JOIN citas c ON p.id_paciente = c.id_paciente
    GROUP BY p.id_paciente
    ORDER BY p.id_paciente DESC
  `);
  await conn.end();
  res.json(rows);
} catch (err) {
  res.status(500).json({ error: err.message });
}
});

// POST - registrar paciente y su primera cita
app.post('/api/pacientes', async (req, res) => {
const { nombre, fecha_nacimiento, genero, telefono, peso_kg,
        fecha_cita, hora_cita, motivo, costo } = req.body;
try {
  const conn = await mysql.createConnection(dbConfig);
  const [result] = await conn.execute(
    `INSERT INTO pacientes (nombre, fecha_nacimiento, genero, telefono, activo, peso_kg)
     VALUES (?, ?, ?, ?, true, ?)`,
    [nombre, fecha_nacimiento, genero, telefono, peso_kg]
  );
  const id_paciente = result.insertId;
  await conn.execute(
    `INSERT INTO citas (id_paciente, fecha_cita, hora_cita, motivo, atendido, costo)
     VALUES (?, ?, ?, ?, false, ?)`,
    [id_paciente, fecha_cita, hora_cita, motivo, costo]
  );
  await conn.end();
  res.json({ ok: true, id_paciente });
} catch (err) {
  res.status(500).json({ error: err.message });
}
});

app.listen(3000, () => console.log('Servidor corriendo en puerto 3000'));