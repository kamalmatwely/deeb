
-- DEEB Database - Cloudflare D1 - No Errors Version
-- Run this once in Cloudflare > D1 > Console

CREATE TABLE IF NOT EXISTS users (
  telegram_id TEXT PRIMARY KEY,
  username TEXT,
  first_name TEXT,
  balance REAL NOT NULL DEFAULT 0,
  referrer_id TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  last_tap_at TEXT,
  last_seen_at TEXT
);

CREATE TABLE IF NOT EXISTS referrals (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  inviter_id TEXT NOT NULL,
  invited_id TEXT NOT NULL,
  earned REAL NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  UNIQUE(inviter_id, invited_id)
);

CREATE TABLE IF NOT EXISTS user_tasks (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  telegram_id TEXT NOT NULL,
  task_id TEXT NOT NULL,
  reward REAL NOT NULL DEFAULT 0,
  completed_at TEXT NOT NULL DEFAULT (datetime('now')),
  UNIQUE(telegram_id, task_id)
);

CREATE TABLE IF NOT EXISTS ads_views (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  telegram_id TEXT NOT NULL,
  ad_type TEXT NOT NULL DEFAULT 'binocular',
  reward REAL NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS activity_log (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  telegram_id TEXT NOT NULL,
  action TEXT NOT NULL,
  detail TEXT,
  reward REAL NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS withdrawals (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  telegram_id TEXT NOT NULL,
  wallet TEXT NOT NULL,
  amount REAL NOT NULL,
  fee REAL NOT NULL DEFAULT 7,
  receive REAL NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending',
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS user_wallets (
  telegram_id TEXT PRIMARY KEY,
  wallet TEXT NOT NULL,
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS security_log (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  telegram_id TEXT,
  event TEXT NOT NULL,
  detail TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS admin_sessions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  token TEXT NOT NULL UNIQUE,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  expires_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS settings (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_users_referrer ON users(referrer_id);
CREATE INDEX IF NOT EXISTS idx_referrals_inviter ON referrals(inviter_id);
CREATE INDEX IF NOT EXISTS idx_activity_user ON activity_log(telegram_id);
CREATE INDEX IF NOT EXISTS idx_ads_user ON ads_views(telegram_id);
CREATE INDEX IF NOT EXISTS idx_withdrawals_user ON withdrawals(telegram_id);

INSERT OR IGNORE INTO settings (key, value) VALUES ('tap_reward', '0.0001');
INSERT OR IGNORE INTO settings (key, value) VALUES ('ad_reward', '1');
INSERT OR IGNORE INTO settings (key, value) VALUES ('referral_percent', '0.05');
INSERT OR IGNORE INTO settings (key, value) VALUES ('withdraw_fee', '7');
INSERT OR IGNORE INTO settings (key, value) VALUES ('min_withdraw', '1000');
