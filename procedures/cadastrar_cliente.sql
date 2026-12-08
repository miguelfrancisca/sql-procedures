-- Cadastra um cliente novo

CREATE PROCEDURE cadastrar_cliente(p_id INT, p_nome TEXT, p_cidade TEXT, p_limite INT)
LANGUAGE SQL
AS $$
  INSERT INTO clientes (id, nome, cidade, limite)
  VALUES (p_id, p_nome, p_cidade, p_limite);
$$;

-- Como usar:
-- CALL cadastrar_cliente(8, 'Helena Prado', 'Campinas', 500);
