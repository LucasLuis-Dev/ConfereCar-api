INSERT INTO brands (id, name, slug, logo_url, active)
VALUES ('11111111-1111-1111-1111-111111111111', 'Renault', 'renault', NULL, TRUE)
ON CONFLICT (slug) DO NOTHING;

INSERT INTO vehicle_models (id, brand_id, name, slug, segment)
VALUES ('22222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111', 'Sandero', 'sandero', 'HATCH_COMPACTO')
ON CONFLICT (brand_id, slug) DO NOTHING;

INSERT INTO vehicle_generations (
    id,
    model_id,
    slug,
    display_name,
    engine_code,
    year_start,
    year_end,
    transmission,
    maintenance_tier,
    popularity_score,
    thumbnail_url,
    specs_json,
    pros_cons_json,
    consumption_json,
    usage_profiles_json,
    published,
    updated_at
)
VALUES (
    '33333333-3333-3333-3333-333333333333',
    '22222222-2222-2222-2222-222222222222',
    'sandero-1-0-16v-2012',
    'Sandero 1.0 16V D4D (2011–2014)',
    'D4D',
    2011,
    2014,
    'MANUAL',
    'LOW',
    95,
    NULL,
    '{
      "displacementCc": 999,
      "powerHp": 77,
      "torqueKgfm": 10.1,
      "fuelType": "FLEX",
      "timingType": "TIMING_BELT",
      "trunkCapacityLiters": 320
    }'::jsonb,
    '{
      "pros": [
        "Espaço interno e porta-malas de 320L acima da média dos hatches populares",
        "Suspensão robusta e boa altura livre do solo para ruas esburacadas",
        "Mecânica simples com ampla disponibilidade de peças no mercado paralelo"
      ],
      "cons": [
        "Acabamento interno simples com plásticos rígidos sujeitos a ruídos",
        "Desempenho modesto em subidas e ultrapassagens com ar-condicionado ligado",
        "Exige regulagem periódica de válvulas no motor D4D 16V"
      ]
    }'::jsonb,
    '{
      "urbanKmL": 9.8,
      "highwayKmL": 13.4,
      "notes": "Média real com gasolina em uso misto urbano/rodoviário."
    }'::jsonb,
    '["PRIMEIRO_CARRO", "URBANO"]'::jsonb,
    TRUE,
    NOW()
)
ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count)
VALUES
(
    '44444444-4444-4444-4444-444444444401',
    '33333333-3333-3333-3333-333333333333',
    'Vazamento na tampa de válvulas e coifa do semieixo',
    'Ressecamento da junta da tampa de válvulas e da coifa lado câmbio (que vaza óleo da transmissão e pode danificar a caixa se negligenciada).',
    'HIGH',
    0.82,
    650.00,
    18
),
(
    '44444444-4444-4444-4444-444444444402',
    '33333333-3333-3333-3333-333333333333',
    'Desregulagem de folga de válvulas (motor D4D 16V)',
    'Motor D4D não possui tuchos hidráulicos; ausência de regulagem periódica gera marcha lenta irregular, perda de força e aumento de consumo.',
    'MEDIUM',
    0.74,
    420.00,
    14
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order)
VALUES
(
    '55555555-5555-5555-5555-555555555501',
    '33333333-3333-3333-3333-333333333333',
    'MOTOR_VAZAMENTOS',
    'Inspecionar junta da tampa de válvulas e coifa do semieixo',
    'Verifique manchas de óleo na parte superior do motor e olhe por baixo atrás da roda dianteira esquerda se a coifa lado câmbio está seca.',
    'ESSENTIAL',
    1
),
(
    '55555555-5555-5555-5555-555555555502',
    '33333333-3333-3333-3333-333333333333',
    'MOTOR_VAZAMENTOS',
    'Avaliar marcha lenta a frio e histórico da correia dentada',
    'Ligue o motor frio e observe se a lenta estabiliza sem trepidações fortes; peça comprovação de troca da correia dentada a cada 60 mil km.',
    'ESSENTIAL',
    2
),
(
    '55555555-5555-5555-5555-555555555503',
    '33333333-3333-3333-3333-333333333333',
    'ELETRICA',
    'Testar comandos de seta, vidros e travas elétricas',
    'Acione faróis, setas e limpadores em sequência para descartar folga na chave de seta e falhas nos motores de trava.',
    'RECOMMENDED',
    3
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at)
VALUES (
    '33333333-3333-3333-3333-333333333333',
    2480.50,
    'LOW',
    '[
      {"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":165.00,"sampleSize":14,"trustedBrands":["Mann","Mahle","Tecfil"]},
      {"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":135.50,"sampleSize":11,"trustedBrands":["NGK","Bosch"]},
      {"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":140.00,"sampleSize":16,"trustedBrands":["Cobreq","Bosch","TRW"]},
      {"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":690.00,"sampleSize":12,"trustedBrands":["Cofap","Monroe","Nakata"]},
      {"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem (platô, disco, atuador)","medianPriceBrl":920.00,"sampleSize":9,"trustedBrands":["LuK","Valeo","Sachs"]},
      {"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":430.00,"sampleSize":13,"trustedBrands":["Gates","Contitech","Dayco"]}
    ]'::jsonb,
    NOW()
)
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333333',
    '025142-9',
    '2026-11',
    2012,
    28950.00,
    25500.00,
    27800.00,
    NOW()
)
ON CONFLICT (generation_id) DO NOTHING;
