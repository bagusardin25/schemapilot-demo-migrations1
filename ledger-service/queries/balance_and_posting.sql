-- [READ Q1] Account Unsettled Balance Aggregation
SELECT account_id,
       SUM(CASE WHEN direction = 'credit' THEN amount ELSE -amount END) AS net_balance
FROM ledger_entries
WHERE account_id = 1042 AND settled = FALSE
GROUP BY account_id;

-- [WRITE W1] Real-Time Settlement Posting
INSERT INTO ledger_entries (account_id, direction, amount, settled)
VALUES (1042, 'credit', 25000, FALSE);
