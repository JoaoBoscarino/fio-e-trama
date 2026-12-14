import * as categoriasRepository from '../repositories/categoriasRepository.js';

export async function listar() {
    return categoriasRepository.listar();
}
