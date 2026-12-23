CREATE TABLE IF NOT EXISTS stores (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    owner_user_id INTEGER NOT NULL UNIQUE,
    store_name TEXT NOT NULL DEFAULT 'فروشگاه من',
    site_url TEXT,
    wc_key TEXT,
    wc_secret TEXT,
    wp_user TEXT,
    wp_app_password TEXT,
    default_margin_pct REAL NOT NULL DEFAULT 25.0,
    is_active INTEGER NOT NULL DEFAULT 1,
    expires_at TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS pending_drafts (
    user_id INTEGER PRIMARY KEY,
    draft_type TEXT NOT NULL,          -- 'product' | 'bulk_update' | 'price_list'
    draft_json TEXT NOT NULL,
    image_path TEXT,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS activity_log (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    store_id INTEGER NOT NULL,
    action TEXT NOT NULL,
    details TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (store_id) REFERENCES stores(id)
);

CREATE TABLE IF NOT EXISTS oauth_pending (
    state_token TEXT PRIMARY KEY,
    owner_user_id INTEGER NOT NULL,
    site_url TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
