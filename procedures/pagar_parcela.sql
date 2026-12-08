-- Marca uma parcela como paga

CREATE PROCEDURE pagar_parcela(p_id INT)
LANGUAGE SQL
AS $$
  UPDATE parcelas
  SET status = 'paga'
  WHERE id = p_id;
$$;

-- Como usar:
-- CALL pagar_parcela(2);
