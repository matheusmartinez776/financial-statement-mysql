USE financial_statement_demo;
CALL EP_ExtratoConta(1, '2025-10-01');
CALL EP_ExtratoConta(2, '2025-10-01');
CALL EP_ExtratoConta(1, '2025-10-15');
EXPLAIN SELECT id_transacao, tipo, valor, data_transacao
FROM Transacoes
WHERE id_conta = 1 AND data_transacao >= '2025-10-01'
ORDER BY data_transacao DESC, id_transacao DESC LIMIT 10;
