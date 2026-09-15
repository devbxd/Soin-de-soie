-- Flat delivery fee: always shown to the customer at checkout and added to
-- the order total automatically. Stored per-order (not just computed at
-- checkout time) so a future change to the fee doesn't rewrite past orders.
ALTER TABLE orders ADD COLUMN IF NOT EXISTS delivery_fee_cents INTEGER NOT NULL DEFAULT 500;
