-- 0002: store amounts as NUMERIC(18,2) instead of integer cents,
-- and reject zero-amount entries
ALTER TABLE ledger_entries
  ALTER COLUMN amount TYPE NUMERIC(18,2) USING (amount::NUMERIC / 100.0);

ALTER TABLE ledger_entries
  ADD CONSTRAINT chk_ledger_nonzero CHECK (amount <> 0);
