CREATE TABLE IF NOT EXISTS fixtures (
 source_type TEXT NOT NULL CHECK(source_type IN ('JC','BD')),
 official_id TEXT NOT NULL,
 league TEXT, kickoff_beijing TEXT, home_team TEXT, away_team TEXT,
 sale_status TEXT DEFAULT 'unknown', match_status TEXT DEFAULT 'unknown',
 source_url TEXT, verified_status TEXT DEFAULT '待核验',
 last_checked_at TEXT, data_note TEXT,
 PRIMARY KEY(source_type, official_id)
);
CREATE TABLE IF NOT EXISTS source_registry (
 source_id TEXT PRIMARY KEY, source_type TEXT, source_name TEXT,
 source_url TEXT, source_level TEXT, access_method TEXT,
 permission_status TEXT, last_checked_at TEXT, notes TEXT
);
CREATE TABLE IF NOT EXISTS verification_log (
 id INTEGER PRIMARY KEY AUTOINCREMENT, source_type TEXT, official_id TEXT,
 checked_at TEXT, field_name TEXT, source_1_url TEXT, source_1_value TEXT,
 source_2_url TEXT, source_2_value TEXT, result TEXT, notes TEXT
);
