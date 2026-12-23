ALTER TABLE vehicle_generations
    ADD COLUMN IF NOT EXISTS owner_rating NUMERIC(3, 1);

ALTER TABLE vehicle_generations
    ADD COLUMN IF NOT EXISTS review_consensus TEXT;

CREATE TABLE IF NOT EXISTS owner_reviews (
    id UUID PRIMARY KEY,
    generation_id UUID NOT NULL REFERENCES vehicle_generations(id) ON DELETE CASCADE,
    author_label VARCHAR(120) NOT NULL,
    source_platform VARCHAR(40) NOT NULL,
    rating NUMERIC(3, 1) NOT NULL,
    quote TEXT NOT NULL,
    helpful_count INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_owner_reviews_generation
    ON owner_reviews (generation_id, helpful_count DESC);
