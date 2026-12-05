-- 0002: regional fulfillment routing, a guard on order totals,
-- and an index for the fulfillment queue
ALTER TABLE orders
  ADD COLUMN fulfillment_region TEXT NOT NULL DEFAULT 'us-east',
  ADD CONSTRAINT chk_positive_total CHECK (total_cents > 0);

CREATE INDEX idx_orders_status_created
  ON orders (status, created_at);
