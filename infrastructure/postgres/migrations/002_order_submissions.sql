CREATE TABLE order_submissions (
  id UUID PRIMARY KEY,
  customer_name TEXT NOT NULL CHECK (length(customer_name) BETWEEN 1 AND 120),
  delivery_address TEXT NOT NULL CHECK (length(delivery_address) BETWEEN 1 AND 500),
  items JSONB NOT NULL CHECK (
    jsonb_typeof(items) = 'array' AND jsonb_array_length(items) BETWEEN 1 AND 50
  ),
  total_dop NUMERIC(12,2) NOT NULL CHECK (total_dop >= 0 AND total_dop <= 100000000),
  status TEXT NOT NULL DEFAULT 'pending' CHECK (
    status IN ('pending', 'accepted', 'preparing', 'on_the_way', 'delivered', 'cancelled')
  ),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX order_submissions_created_at_idx ON order_submissions(created_at DESC);
