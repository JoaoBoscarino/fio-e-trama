import express from 'express';
import { pool } from './config/database.js';
import { categoriasRoutes } from './routes/categoriasRoutes.js';

const app = express();
app.use(express.json()); // permite receber dados em JSON

app.get('/saude', async (req, res) => {
  const resultado = await pool.query('SELECT NOW() AS agora');
  res.json({ status: 'ok', horaDoBanco: resultado.rows[0].agora });
});

app.use('/categorias', categoriasRoutes);

app.listen(3000, () => {
  console.log('Servidor em http://localhost:3000');
});