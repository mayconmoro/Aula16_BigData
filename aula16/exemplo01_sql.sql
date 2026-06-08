SELECT 
	* 
FROM 
	tb_usuarios
JOIN 
	tb_alugados ON tb_alugados.id_usuario = tb_usuarios.id_usuario;
----------------------------------------------------------------------------------------------------
SELECT 
	tb_usuarios.id_usuario,
    tb_usuarios.nome,
    tb_alugados.id_usuario,
    tb_alugados.data_aluguel,
    tb_alugados.data_devolucao,
    tb_alugados.valor
FROM 
	tb_usuarios
JOIN 
	tb_alugados ON tb_alugados.id_usuario = tb_usuarios.id_usuario;
--------------------------------------------------------------------------------------
-- data aluguel, data de devolucao, valor do aluguel, id do livro, titulo do livro e codigo do aluguel

SELECT
	tb_usuarios.id_usuario, tb_usuarios.nome,
    tb_livros.id_livro, tb_livros.titulo,
    tb_alugados.id_aluguel, tb_alugados.data_aluguel, tb_alugados.data_devolucao,
    tb_alugados.valor
FROM
	tb_livros
JOIN
	tb_itens_alugados ON tb_itens_alugados.id_livro = tb_livros.id_livro
JOIN
	tb_alugados ON tb_alugados.id_aluguel = tb_itens_alugados.id_aluguel
JOIN
	tb_usuarios ON tb_usuarios.id_usuario = tb_alugados.id_usuario;
-------------------------------------------------    

    
    
    
