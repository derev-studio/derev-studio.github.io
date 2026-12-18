CREATE TABLE IF NOT EXISTS reviews (id TEXT PRIMARY KEY, work TEXT NOT NULL, name TEXT NOT NULL, body TEXT NOT NULL, rating INTEGER NOT NULL CHECK(rating BETWEEN 0 AND 5), status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','approved','rejected')), reply TEXT NOT NULL DEFAULT '', created_at TEXT NOT NULL, moderated_at TEXT, parent_id TEXT REFERENCES reviews(id), edit_hash TEXT, revision INTEGER NOT NULL DEFAULT 0 CHECK(revision >= 0), deleted_at TEXT);
CREATE INDEX IF NOT EXISTS reviews_public ON reviews(work,status,created_at);
CREATE INDEX IF NOT EXISTS reviews_moderation ON reviews(status,created_at);
CREATE INDEX IF NOT EXISTS reviews_thread ON reviews(work,parent_id,status,created_at,id);
