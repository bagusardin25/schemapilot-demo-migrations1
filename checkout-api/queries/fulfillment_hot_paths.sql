-- [READ Q1] Flash Sale Fulfillment Queue (Hot Path)
SELECT id, customer_id, total_cents, created_at
FROM orders
WHERE status = 'pending_payment'
  AND created_at >= NOW() - INTERVAL '7 days'
ORDER BY created_at DESC
LIMIT 50;

-- [READ Q2] High-Value Pending Revenue Rollup
SELECT status, COUNT(*) AS order_count, SUM(total_cents) AS gross_cents
FROM orders
WHERE status IN ('pending_payment', 'processing')
  AND created_at >= NOW() - INTERVAL '14 days'
GROUP BY status;

-- [WRITE W1] Checkout Order Insert (120 req/s peak)
INSERT INTO orders (customer_id, status, currency, total_cents, promo_code)
VALUES (42, 'pending_payment', 'USD', 14900, 'FLASH50')
RETURNING id;
