# Regras de Negócio — Loja Virtual de Roupas

Versão 1.0, aprovada em conversa.

## Decisões gerais
- Sistema: loja virtual de roupas, para estudo e portfólio (sem pagamento real).
- Perfis: `cliente` e `admin`.
- Back-end: Node.js (API). Banco: PostgreSQL. Front-end: site (decidido depois da API).
- Desenvolvimento incremental por MVP.

## Usuários e acesso
- RN01: O e-mail é único. Não existem duas contas com o mesmo e-mail.
- RN02: A senha é guardada apenas como hash, nunca em texto puro.
- RN03: Todo usuário tem um papel: `cliente` ou `admin`.
- RN04: Quem se cadastra pelo site é sempre `cliente`. O admin é criado por outro meio.
- RN05: O cliente só vê os próprios pedidos e endereços. O admin vê todos os pedidos.
- RN06: Só o admin gerencia produtos, categorias, estoque e o status dos pedidos.

## Endereços
- RN07: Cada cliente pode ter no máximo 3 endereços.
- RN08: O cliente pode editar e excluir endereços.
- RN09: O cliente deve manter pelo menos 1 endereço cadastrado.
- RN10: O endereço é exigido ao finalizar o pedido, não no cadastro.

## Produtos, variantes e estoque
- RN11: Um produto (modelo) pertence a uma categoria e tem nome, descrição e preço.
- RN12: Cada produto tem pelo menos 1 variante, com cor, tamanho e estoque próprio.
- RN13: Não podem existir duas variantes do mesmo produto com a mesma cor e tamanho.
- RN14: O estoque de uma variante nunca fica negativo.
- RN15: O preço deve ser maior que zero.
- RN16: Produtos não são apagados, apenas desativados (preserva pedidos antigos).

## Carrinho
- RN17: Cada cliente tem seu próprio carrinho.
- RN18: O carrinho guarda variantes com quantidade maior que zero, sem repetir a variante.
- RN19: Ao adicionar ao carrinho, o estoque da variante é conferido (1ª checagem).
- RN20: No carrinho, o preço acompanha o preço atual do produto.
- RN21: O carrinho não reserva estoque.

## Pedidos
- RN22: Não é possível finalizar um pedido com o carrinho vazio.
- RN23: Ao finalizar, o estoque é conferido de novo (2ª checagem), descontado, e o carrinho é esvaziado. Tudo acontece junto ou não acontece (transação).
- RN24: Ao finalizar, o pedido guarda cópia (snapshot) de preços, nomes e endereço. Esses dados não mudam mais, mesmo que o produto ou o endereço sejam alterados depois.
- RN25: Ao finalizar, é exibido um resumo do pedido (itens, total e endereço).

## Status do pedido
Fluxo: `pendente → pago → preparando → enviado → entregue`. Também existe `cancelado`.
- RN26: Todo pedido nasce `pendente`.
- RN27: Uma tarefa periódica muda para `pago` os pedidos `pendente` há mais de 3 minutos (pagamento simulado). O horário do pagamento é registrado.
- RN28: O admin muda manualmente `pago → preparando → enviado → entregue`.
- RN29: Não é permitido pular ou voltar etapas.

## Cancelamento
- RN30: Um pedido `pendente` pode ser cancelado.
- RN31: Um pedido `pago` pode ser cancelado até 30 minutos depois do horário do pagamento, desde que ainda esteja em `pago` (ainda não virou `preparando`).
- RN32: Depois disso, não é possível cancelar.
- RN33: Ao cancelar, os itens voltam ao estoque.
