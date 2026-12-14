import * as categoriasService from '../services/categoriasService.js';

export async function listar(req, res) {
    const categorias = await categoriasService.listar();
    res.json(categorias);
}