CREATE OR REPLACE PROCEDURE trocar_convenio(
	p_paciente_id      INT,
	p_convenio_novo_id INT
)
LANGUAGE plpgsql
AS $$
DECLARE
	v_convenio_atual INT;
BEGIN
	-- Paciente existe? (já pega o convênio atual)
	SELECT convenio_id
	  INTO v_convenio_atual
	  FROM pacientes
	 WHERE id = p_paciente_id;

	IF NOT FOUND THEN
		RAISE EXCEPTION 'Paciente % não encontrado.', p_paciente_id;
	END IF;

	-- Novo convênio existe?
	IF NOT EXISTS (SELECT 1 FROM convenios WHERE id = p_convenio_novo_id) THEN
		RAISE EXCEPTION 'Convênio % não encontrado.', p_convenio_novo_id;
	END IF;

	-- Já está nesse convênio?
	IF v_convenio_atual = p_convenio_novo_id THEN
		RAISE EXCEPTION 'O paciente % já está vinculado ao convênio %.', p_paciente_id, p_convenio_novo_id;
	END IF;

	UPDATE pacientes
	   SET convenio_id = p_convenio_novo_id
	 WHERE id = p_paciente_id;
END;
$$;
