CREATE OR REPLACE PROCEDURE aplicar_desconto_sessao(
	p_sessao_id INT,
	p_percentual NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
	v_status      VARCHAR;
	v_valor_atual NUMERIC(10,2);
	v_valor_final NUMERIC(10,2);
BEGIN
	-- A sessão existe? (já pega status e valor de uma vez)
	SELECT status, valor
	  INTO v_status, v_valor_atual
	  FROM sessoes
	 WHERE id = p_sessao_id;

	IF NOT FOUND THEN
		RAISE EXCEPTION 'Sessão % não encontrada.', p_sessao_id;
	END IF;

	-- Está agendada?
	IF v_status <> 'agendada' THEN
		RAISE EXCEPTION 'Só é possível dar desconto em sessão agendada (status atual: %).', v_status;
	END IF;

	-- Percentual entre 1 e 100?
	IF p_percentual IS NULL OR p_percentual < 1 OR p_percentual > 100 THEN
		RAISE EXCEPTION 'O percentual deve estar entre 1 e 100 (recebido: %).', p_percentual;
	END IF;

	-- Calcula o valor final
	v_valor_final := ROUND(v_valor_atual * (1 - p_percentual / 100), 2);

	-- Valor final não pode ser menor que R$ 50,00
	IF v_valor_final < 50 THEN
		RAISE EXCEPTION 'O valor final (R$ %) não pode ser menor que R$ 50,00.', v_valor_final;
	END IF;

	UPDATE sessoes
	   SET valor = v_valor_final
	 WHERE id = p_sessao_id;
END;
$$;
