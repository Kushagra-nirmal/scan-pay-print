-- D1 schema: wrangler d1 execute scan-pay-print-db --remote --file=schema.sql
CREATE TABLE IF NOT EXISTS counter (id INTEGER PRIMARY KEY, val INTEGER NOT NULL);
INSERT OR IGNORE INTO counter(id,val) VALUES(1,100);
CREATE TABLE IF NOT EXISTS orders (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  token TEXT UNIQUE NOT NULL, name TEXT, mobile TEXT,
  size TEXT DEFAULT 'A4', color TEXT DEFAULT 'bw',
  copies INTEGER DEFAULT 1, sides TEXT DEFAULT 'single', pages INTEGER DEFAULT 1,
  amount INTEGER NOT NULL, payment_method TEXT, payment_status TEXT,
  utr TEXT, razorpay_order_id TEXT, reject_reason TEXT,
  file_name TEXT, file_type TEXT, file_base64 TEXT,
  status TEXT DEFAULT 'waiting', printer_name TEXT, created_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_orders_status ON orders(status,payment_status);
CREATE TABLE IF NOT EXISTS printers (
  id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, type TEXT,
  connection TEXT, sizes TEXT, colour INTEGER DEFAULT 1,
  is_default INTEGER DEFAULT 0, online INTEGER DEFAULT 1
);
CREATE TABLE IF NOT EXISTS settings (key TEXT PRIMARY KEY, value TEXT);
INSERT OR IGNORE INTO settings(key,value) VALUES
 ('owner','Satish Chand Yadav'),('whatsapp','7309737309'),('upi','vsatishyadav7309-2@oksbi');
