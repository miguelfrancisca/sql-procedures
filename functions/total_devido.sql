-- Devolve quanto um cliente ainda deve (0 se nada)

CREATE OR REPLACE FUNCTION total_devido(p_cliente_id INT)
RETURNS INT
LANGUAGE SQL
AS $$
  SELECT COALESCE(SUM(valor), 0)
  FROM parcelas
  WHERE cliente_id = p_cliente_id
    AND status <> 'paga';
$$;

-- Como usar:
-- SELECT total_devido(4);
