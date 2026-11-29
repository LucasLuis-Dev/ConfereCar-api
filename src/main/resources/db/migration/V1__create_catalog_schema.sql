CREATE TABLE IF NOT EXISTS brands (
    id UUID PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    slug VARCHAR(120) NOT NULL UNIQUE,
    logo_url VARCHAR(512),
    active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS vehicle_models (
    id UUID PRIMARY KEY,
    brand_id UUID NOT NULL REFERENCES brands(id),
    name VARCHAR(120) NOT NULL,
    slug VARCHAR(120) NOT NULL,
    segment VARCHAR(80),
    CONSTRAINT uq_vehicle_models_brand_slug UNIQUE (brand_id, slug)
);

CREATE TABLE IF NOT EXISTS vehicle_generations (
    id UUID PRIMARY KEY,
    model_id UUID NOT NULL REFERENCES vehicle_models(id),
    slug VARCHAR(180) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    engine_code VARCHAR(80),
    year_start INTEGER NOT NULL,
    year_end INTEGER NOT NULL,
    transmission VARCHAR(32) NOT NULL,
    maintenance_tier VARCHAR(16) NOT NULL,
    popularity_score INTEGER NOT NULL DEFAULT 0,
    thumbnail_url VARCHAR(512),
    specs_json JSONB,
    pros_cons_json JSONB,
    consumption_json JSONB,
    usage_profiles_json JSONB,
    published BOOLEAN NOT NULL DEFAULT TRUE,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_vehicle_generations_published ON vehicle_generations (published, popularity_score DESC);
CREATE INDEX IF NOT EXISTS idx_vehicle_generations_filters ON vehicle_generations (transmission, maintenance_tier);

CREATE TABLE IF NOT EXISTS chronic_defects (
    id UUID PRIMARY KEY,
    generation_id UUID NOT NULL REFERENCES vehicle_generations(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    severity VARCHAR(16) NOT NULL,
    recurrence_score DOUBLE PRECISION NOT NULL,
    estimated_repair_cost_brl NUMERIC(12, 2),
    source_count INTEGER NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_chronic_defects_generation ON chronic_defects (generation_id);

CREATE TABLE IF NOT EXISTS checklist_items (
    id UUID PRIMARY KEY,
    generation_id UUID NOT NULL REFERENCES vehicle_generations(id) ON DELETE CASCADE,
    category VARCHAR(32) NOT NULL,
    title VARCHAR(200) NOT NULL,
    inspection_instruction TEXT NOT NULL,
    priority VARCHAR(16) NOT NULL,
    display_order INTEGER NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_checklist_items_generation ON checklist_items (generation_id, display_order);

CREATE TABLE IF NOT EXISTS maintenance_basket_snapshots (
    generation_id UUID PRIMARY KEY REFERENCES vehicle_generations(id) ON DELETE CASCADE,
    total_median_brl NUMERIC(12, 2) NOT NULL,
    maintenance_tier VARCHAR(16) NOT NULL,
    items_json JSONB NOT NULL,
    collected_at TIMESTAMPTZ NOT NULL
);

CREATE TABLE IF NOT EXISTS fipe_snapshots (
    generation_id UUID PRIMARY KEY REFERENCES vehicle_generations(id) ON DELETE CASCADE,
    fipe_code VARCHAR(32) NOT NULL,
    reference_month VARCHAR(16) NOT NULL,
    reference_year INTEGER NOT NULL,
    fipe_price_brl NUMERIC(12, 2) NOT NULL,
    recommended_cash_min_brl NUMERIC(12, 2) NOT NULL,
    recommended_cash_max_brl NUMERIC(12, 2) NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL
);

CREATE TABLE IF NOT EXISTS processed_events (
    event_id UUID PRIMARY KEY,
    event_type VARCHAR(80) NOT NULL,
    processed_at TIMESTAMPTZ NOT NULL
);
