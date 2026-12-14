-- Fio & Trama: estrutura do banco de dados
-- A ordem importa: uma tabela so pode apontar para outra que ja existe.

CREATE TABLE usuarios (
  id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nome        VARCHAR(100) NOT NULL,
  email       VARCHAR(255) NOT NULL UNIQUE,
  senha_hash  VARCHAR(255) NOT NULL,
  papel       VARCHAR(10)  NOT NULL DEFAULT 'cliente'
              CHECK (papel IN ('cliente', 'admin'))
);

CREATE TABLE enderecos (
  id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  usuario_id  INTEGER      NOT NULL REFERENCES usuarios(id),
  rua         VARCHAR(150) NOT NULL,
  numero      VARCHAR(10)  NOT NULL,
  cidade      VARCHAR(100) NOT NULL,
  estado      CHAR(2)      NOT NULL,
  cep         CHAR(8)      NOT NULL
);

CREATE TABLE categorias (
  id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nome  VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE produtos (
  id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  categoria_id  INTEGER       NOT NULL REFERENCES categorias(id),
  nome          VARCHAR(100)  NOT NULL,
  descricao     TEXT          NOT NULL,
  preco         NUMERIC(10,2) NOT NULL CHECK (preco > 0),
  ativo         BOOLEAN       NOT NULL DEFAULT TRUE
);

CREATE TABLE variantes (
  id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  produto_id  INTEGER     NOT NULL REFERENCES produtos(id),
  cor         VARCHAR(30) NOT NULL,
  tamanho     VARCHAR(10) NOT NULL,
  estoque     INTEGER     NOT NULL DEFAULT 0 CHECK (estoque >= 0),
  UNIQUE (produto_id, cor, tamanho)
);

-- UNIQUE em usuario_id: cada cliente tem um unico carrinho
CREATE TABLE carrinhos (
  id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  usuario_id  INTEGER NOT NULL UNIQUE REFERENCES usuarios(id)
);

CREATE TABLE itens_carrinho (
  id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  carrinho_id  INTEGER NOT NULL REFERENCES carrinhos(id) ON DELETE CASCADE,
  variante_id  INTEGER NOT NULL REFERENCES variantes(id),
  quantidade   INTEGER NOT NULL CHECK (quantidade > 0),
  UNIQUE (carrinho_id, variante_id)
);

-- O endereco e copiado para o pedido (snapshot)
CREATE TABLE pedidos (
  id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  usuario_id  INTEGER      NOT NULL REFERENCES usuarios(id),
  status      VARCHAR(15)  NOT NULL DEFAULT 'pendente'
              CHECK (status IN ('pendente', 'pago', 'preparando',
                                'enviado', 'entregue', 'cancelado')),
  criado_em   TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
  pago_em     TIMESTAMPTZ,
  rua         VARCHAR(150) NOT NULL,
  numero      VARCHAR(10)  NOT NULL,
  cidade      VARCHAR(100) NOT NULL,
  estado      CHAR(2)      NOT NULL,
  cep         CHAR(8)      NOT NULL
);

-- Nome, cor, tamanho e preco sao copiados (snapshot)
CREATE TABLE itens_pedido (
  id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  pedido_id       INTEGER       NOT NULL REFERENCES pedidos(id),
  variante_id     INTEGER       NOT NULL REFERENCES variantes(id),
  quantidade      INTEGER       NOT NULL CHECK (quantidade > 0),
  preco_unitario  NUMERIC(10,2) NOT NULL CHECK (preco_unitario > 0),
  nome_produto    VARCHAR(100)  NOT NULL,
  cor             VARCHAR(30)   NOT NULL,
  tamanho         VARCHAR(10)   NOT NULL,
  UNIQUE (pedido_id, variante_id)
);
