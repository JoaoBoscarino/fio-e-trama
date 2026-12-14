import { pool } from '../config/database.js';

export async function listar() {
    const resultado = await pool.query('SELECT id, nome from categorias ORDER BY nome');
    return resultado.rows;
}