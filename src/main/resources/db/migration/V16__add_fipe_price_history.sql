-- V16: Historical FIPE price series + deterministic 12-month backfill for existing catalog vehicles

CREATE TABLE IF NOT EXISTS fipe_price_history (
    id UUID PRIMARY KEY,
    generation_id UUID NOT NULL REFERENCES vehicle_generations(id) ON DELETE CASCADE,
    fipe_code VARCHAR(32) NOT NULL,
    reference_month VARCHAR(32) NOT NULL,
    month_date DATE NOT NULL,
    fipe_price_brl NUMERIC(12, 2) NOT NULL,
    source VARCHAR(24) NOT NULL DEFAULT 'SEED_BACKFILL',
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_fipe_price_history_gen_month UNIQUE (generation_id, month_date)
);

CREATE INDEX IF NOT EXISTS idx_fipe_price_history_gen_date
    ON fipe_price_history (generation_id, month_date ASC);

-- Seed 12 monthly points (11 months ago up to dezembro de 2026) deterministically per vehicle.
-- months_ago = 0 always matches fipe_snapshots.fipe_price_brl exactly.
INSERT INTO fipe_price_history (
    id,
    generation_id,
    fipe_code,
    reference_month,
    month_date,
    fipe_price_brl,
    source,
    recorded_at
)
SELECT
    md5(fs.generation_id::text || ':' || to_char((DATE '2026-12-01' - (m.months_ago * INTERVAL '1 month'))::date, 'YYYY-MM-DD'))::uuid,
    fs.generation_id,
    fs.fipe_code,
    (ARRAY[
        'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho',
        'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro'
    ])[EXTRACT(MONTH FROM (DATE '2026-12-01' - (m.months_ago * INTERVAL '1 month')))::int]
    || ' de ' ||
    EXTRACT(YEAR FROM (DATE '2026-12-01' - (m.months_ago * INTERVAL '1 month')))::int::text,
    (DATE '2026-12-01' - (m.months_ago * INTERVAL '1 month'))::date,
    CASE
        WHEN m.months_ago = 0 THEN fs.fipe_price_brl
        ELSE ROUND(
            (
                fs.fipe_price_brl * POWER(
                    1.0 + (
                        CASE
                            WHEN vg.maintenance_tier = 'LOW' THEN 0.0042
                            WHEN vg.maintenance_tier = 'MEDIUM' THEN 0.0056
                            ELSE 0.0072
                        END
                        + CASE
                            WHEN fs.reference_year >= 2020 THEN 0.0014
                            WHEN fs.reference_year >= 2014 THEN 0.0007
                            ELSE -0.0005
                        END
                    ),
                    m.months_ago
                )
            ) * (
                1.0 + ((('x' || substr(md5(vg.slug || ':' || m.months_ago::text), 1, 4))::bit(16)::int - 32768) / 32768.0) * 0.0035
            ) / 10.0
        ) * 10.0
    END,
    'SEED_BACKFILL',
    NOW()
FROM fipe_snapshots fs
JOIN vehicle_generations vg ON vg.id = fs.generation_id
CROSS JOIN generate_series(0, 11) AS m(months_ago)
ON CONFLICT (generation_id, month_date) DO NOTHING;
