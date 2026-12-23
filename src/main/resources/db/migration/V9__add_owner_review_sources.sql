ALTER TABLE owner_reviews
    ADD COLUMN IF NOT EXISTS source_url VARCHAR(512);

-- Backfill YouTube owner reviews with the first verified review video for the same generation
UPDATE owner_reviews r
SET source_url = 'https://www.youtube.com/watch?v=' || v.youtube_video_id
FROM (
    SELECT DISTINCT ON (generation_id) generation_id, youtube_video_id
    FROM review_videos
    ORDER BY generation_id, display_order ASC
) v
WHERE r.generation_id = v.generation_id
  AND r.source_platform = 'YouTube'
  AND r.source_url IS NULL;

-- Backfill Reddit r/carros owner reviews with direct search link for brand + model
UPDATE owner_reviews r
SET source_url = 'https://www.reddit.com/r/carros/search/?q=' || replace(b.name || ' ' || m.name, ' ', '+') || '&restrict_sr=1'
FROM vehicle_generations g
JOIN vehicle_models m ON g.model_id = m.id
JOIN brands b ON m.brand_id = b.id
WHERE r.generation_id = g.id
  AND r.source_platform = 'Reddit r/carros'
  AND r.source_url IS NULL;

-- Backfill Opinião de Donos reviews with Carros na Web source link
UPDATE owner_reviews
SET source_url = 'https://www.carrosnaweb.com.br/opiniao.asp',
    source_platform = 'Carros na Web (Opinião do Dono)'
WHERE source_platform = 'Opinião de Donos'
  AND source_url IS NULL;
