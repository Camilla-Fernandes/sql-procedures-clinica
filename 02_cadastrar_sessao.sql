CREATE OR REPLACE PROCEDURE cadastrar_sessao(
    p_paciente_id  INT,
    p_terapeuta_id INT,
    p_sala_id      INT,
    p_data_hora    TIMESTAMP,
    p_valor        NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pacientes WHERE id = p_paciente_id) THEN
        RAISE EXCEPTION 'Paciente % não encontrado.', p_paciente_id;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM terapeutas WHERE id = p_terapeuta_id) THEN
        RAISE EXCEPTION 'Terapeuta % não encontrado.', p_terapeuta_id;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM salas WHERE id = p_sala_id) THEN
        RAISE EXCEPTION 'Sala % não encontrada.', p_sala_id;
    END IF;

    IF p_data_hora IS NULL OR p_data_hora < NOW() THEN
        RAISE EXCEPTION 'A data/hora da sessão não pode ser anterior ao momento atual.';
    END IF;

    IF p_valor IS NULL OR p_valor <= 0 THEN
        RAISE EXCEPTION 'O valor da sessão deve ser maior que zero.';
    END IF;

    INSERT INTO sessoes (paciente_id, terapeuta_id, sala_id, data_hora, valor, status)
    VALUES (p_paciente_id, p_terapeuta_id, p_sala_id, p_data_hora, p_valor, 'agendada');
END;
$$;
