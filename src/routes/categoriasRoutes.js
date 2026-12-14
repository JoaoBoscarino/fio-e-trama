import { Router } from "express";
import * as categoriasController from '../controllers/categoriasController.js';

export const categoriasRoutes = Router();

categoriasRoutes.get('/', categoriasController.listar);