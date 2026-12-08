-- Aumenta o limite de um cliente; recusa valor negativo

CREATE OR REPLACE PROCEDURE aumentar_limite(p_id INT, p_valor INT)
LANGUAGE SQL
AS $$
  UPDATE clientes
  SET limite = limite + p_valor
  WHERE id = p_id
    AND p_valor > 0;
$$;

-- Como usar:
-- CALL aumentar_limite(8, 100);
