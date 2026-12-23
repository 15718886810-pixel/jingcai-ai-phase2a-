PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS fixtures (
  official_id TEXT PRIMARY KEY,
  league TEXT NOT NULL,
  kickoff_beijing TEXT NOT NULL,
  home_team TEXT NOT NULL,
  away_team TEXT NOT NULL,
  source_url TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'scheduled'
    CHECK(status IN ('scheduled','live','finished','postponed')),
  data_note TEXT DEFAULT '',
  imported_at TEXT DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_fixtures_kickoff ON fixtures(kickoff_beijing);
CREATE INDEX IF NOT EXISTS idx_fixtures_league ON fixtures(league);
CREATE INDEX IF NOT EXISTS idx_fixtures_status ON fixtures(status);
