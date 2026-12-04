-- Casos que devem FUNCIONAR
CALL aplicar_desconto_sessao(1, 10);
CALL cadastrar_sessao(1, 1, 1, NOW() + INTERVAL '2 days', 150.00);
CALL trocar_convenio(1, 2);

-- Casos que devem dar ERRO (cada um deve mostrar a mensagem de validação)
CALL aplicar_desconto_sessao(999, 10);   -- sessão inexistente
CALL aplicar_desconto_sessao(1, 150);    -- percentual inválido
CALL cadastrar_sessao(1, 1, 1, NOW() - INTERVAL '1 day', 150.00);  -- data no passado
CALL cadastrar_sessao(1, 1, 1, NOW() + INTERVAL '2 days', 0);      -- valor zero
CALL trocar_convenio(999, 2);            -- paciente inexistente