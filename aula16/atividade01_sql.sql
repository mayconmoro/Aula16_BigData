-- Utilizar os arquivos CSV e importar para o SQL criando um Banco de Dados => ok
-- Criar chave primaria e estrangeira => ok
-- Informações do cliente;
-- Código do pedido,
-- Data do pedido;
-- Informações do produto relacionado ao pedido;
-- Valor do pedido.

-- CHAVE ESTRANGEIRA
ALTER TABLE tb_pedidos
ADD CONSTRAINT fk_cliente
FOREIGN KEY (codigo_cliente) REFERENCES tb_clientes(codigo_cliente);

ALTER TABLE tb_itens
ADD CONSTRAINT fk_pedido
FOREIGN KEY (codigo_pedido) REFERENCES tb_pedidos(codigo_pedido);

ALTER TABLE tb_itens
ADD CONSTRAINT fk_produto
FOREIGN KEY (codigo_produto) REFERENCES tb_produtos(codigo_produto);

-------------------------------------------------------------------------------
SELECT
	tb_clientes.nome, tb_clientes.CPF, tb_clientes.cidade,
    tb_pedidos.codigo_pedido, tb_pedidos.data_pedido, tb_pedidos.valor,
    tb_produtos.produto
FROM
	tb_produtos
JOIN tb_itens ON tb_itens.codigo_produto = tb_produtos.codigo_produto
JOIN tb_pedidos ON tb_pedidos.codigo_pedido = tb_itens.codigo_pedido
JOIN tb_clientes ON tb_clientes.codigo_cliente = tb_pedidos.codigo_cliente
WHERE cidade = 'Sao Paulo';
