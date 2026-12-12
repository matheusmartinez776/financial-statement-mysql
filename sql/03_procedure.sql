USE financial_statement_demo;
DROP PROCEDURE IF EXISTS EP_ExtratoConta;
DELIMITER //
CREATE PROCEDURE EP_ExtratoConta(
    IN p_id_conta INT,
    IN p_data_inicio DATE
)
BEGIN
    DECLARE saldo_atual DECIMAL(15,2);
    SELECT SUM(CASE WHEN tipo = 'CREDITO' THEN valor ELSE -valor END)
    INTO saldo_atual
    FROM Transacoes
    WHERE id_conta = p_id_conta;

    SELECT p_id_conta AS ID_Conta, IFNULL(saldo_atual, 0) AS Saldo_Atual;

    SELECT id_transacao AS ID_Transacao, tipo AS Tipo_Transacao,
           valor AS Valor_Transacao, data_transacao AS Data_Transacao
    FROM Transacoes
    WHERE id_conta = p_id_conta AND data_transacao >= p_data_inicio
    ORDER BY data_transacao DESC, id_transacao DESC
    LIMIT 10;
END //
DELIMITER ;
