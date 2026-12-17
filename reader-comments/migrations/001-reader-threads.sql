-- For existing deployments using the original reader-comments/schema.sql. Apply exactly once.
ALTER TABLE reviews ADD COLUMN parent_id TEXT REFERENCES reviews(id);
ALTER TABLE reviews ADD COLUMN edit_hash TEXT;
ALTER TABLE reviews ADD COLUMN revision INTEGER NOT NULL DEFAULT 0 CHECK(revision >= 0);
CREATE INDEX IF NOT EXISTS reviews_thread ON reviews(work,parent_id,status,created_at,id);
