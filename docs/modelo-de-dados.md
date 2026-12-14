# Modelo de Dados — Fio & Trama

Versão inicial (tabelas e ligações). Tipos e restrições serão definidos a seguir.

## Tabelas

| Tabela | Colunas |
|---|---|
| usuarios | id, nome, email, senha_hash, papel |
| enderecos | id, usuario_id, rua, numero, cidade, estado, cep |
| categorias | id, nome |
| produtos | id, categoria_id, nome, descricao, preco, ativo |
| variantes | id, produto_id, cor, tamanho, estoque |
| carrinhos | id, usuario_id |
| itens_carrinho | id, carrinho_id, variante_id, quantidade |
| pedidos | id, usuario_id, status, criado_em, pago_em, endereço copiado (rua, numero, cidade, estado, cep) |
| itens_pedido | id, pedido_id, variante_id, quantidade, preco_unitario, nome_produto, cor, tamanho |

## Ligações
- usuarios 1:N enderecos
- usuarios 1:1 carrinhos
- usuarios 1:N pedidos
- categorias 1:N produtos
- produtos 1:N variantes
- carrinhos N:N variantes (por itens_carrinho)
- pedidos N:N variantes (por itens_pedido)

## Decisões
- O carrinho não copia o preço (RN20). O pedido copia e congela (RN24).
- Adicionar uma variante que já está no carrinho soma a quantidade (RN18). O total precisa respeitar o estoque (RN19).
