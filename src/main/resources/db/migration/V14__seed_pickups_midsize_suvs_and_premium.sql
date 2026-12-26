-- V14: All 4 expansion packs (Pickups, Midsize SUVs, Compact Turbos, High-Value Raio-X) - 31 new vehicles (79 -> 110 vehicles)

-- New brands: Mitsubishi, Kia
INSERT INTO brands (id, name, slug, logo_url, active) VALUES
('11111111-1111-1111-1111-111111111115', 'Mitsubishi', 'mitsubishi', NULL, TRUE),
('11111111-1111-1111-1111-111111111116', 'Kia', 'kia', NULL, TRUE)
ON CONFLICT (slug) DO NOTHING;

-- New vehicle models
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222256', '11111111-1111-1111-1111-111111111102', 'S10', 's10', 'PICAPE_MEDIA'),
('22222222-2222-2222-2222-222222222257', '11111111-1111-1111-1111-111111111108', 'Ranger', 'ranger', 'PICAPE_MEDIA'),
('22222222-2222-2222-2222-222222222258', '11111111-1111-1111-1111-111111111109', 'Frontier', 'frontier', 'PICAPE_MEDIA'),
('22222222-2222-2222-2222-222222222259', '11111111-1111-1111-1111-111111111107', 'Hilux', 'hilux', 'PICAPE_MEDIA'),
('22222222-2222-2222-2222-222222222260', '11111111-1111-1111-1111-111111111106', 'Toro', 'toro', 'PICAPE_INTERMEDIARIA'),
('22222222-2222-2222-2222-222222222261', '11111111-1111-1111-1111-111111111105', 'Amarok', 'amarok', 'PICAPE_MEDIA'),
('22222222-2222-2222-2222-222222222262', '11111111-1111-1111-1111-111111111115', 'L200 Triton', 'l200-triton', 'PICAPE_MEDIA'),
('22222222-2222-2222-2222-222222222263', '11111111-1111-1111-1111-111111111113', 'Compass', 'compass', 'SUV_MEDIO'),
('22222222-2222-2222-2222-222222222264', '11111111-1111-1111-1111-111111111102', 'Captiva', 'captiva', 'SUV_MEDIO'),
('22222222-2222-2222-2222-222222222265', '11111111-1111-1111-1111-111111111104', 'ix35', 'ix35', 'SUV_MEDIO'),
('22222222-2222-2222-2222-222222222266', '11111111-1111-1111-1111-111111111104', 'Tucson', 'tucson', 'SUV_MEDIO'),
('22222222-2222-2222-2222-222222222267', '11111111-1111-1111-1111-111111111103', 'CR-V', 'cr-v', 'SUV_MEDIO'),
('22222222-2222-2222-2222-222222222268', '11111111-1111-1111-1111-111111111107', 'RAV4', 'rav4', 'SUV_MEDIO'),
('22222222-2222-2222-2222-222222222269', '11111111-1111-1111-1111-111111111116', 'Sportage', 'sportage', 'SUV_MEDIO'),
('22222222-2222-2222-2222-222222222270', '11111111-1111-1111-1111-111111111115', 'ASX', 'asx', 'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222271', '11111111-1111-1111-1111-111111111105', 'T-Cross', 't-cross', 'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222272', '11111111-1111-1111-1111-111111111105', 'Nivus', 'nivus', 'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222273', '11111111-1111-1111-1111-111111111106', 'Pulse', 'pulse', 'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222274', '11111111-1111-1111-1111-111111111111', 'Duster Oroch', 'duster-oroch', 'PICAPE_INTERMEDIARIA'),
('22222222-2222-2222-2222-222222222275', '11111111-1111-1111-1111-111111111108', 'Fusion', 'fusion', 'SEDA_GRANDE'),
('22222222-2222-2222-2222-222222222276', '11111111-1111-1111-1111-111111111105', 'Tiguan', 'tiguan', 'SUV_MEDIO'),
('22222222-2222-2222-2222-222222222277', '11111111-1111-1111-1111-111111111114', 'C4 Lounge', 'c4-lounge', 'SEDA_MEDIO'),
('22222222-2222-2222-2222-222222222278', '11111111-1111-1111-1111-111111111115', 'Pajero TR4', 'pajero-tr4', 'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222279', '11111111-1111-1111-1111-111111111102', 'Equinox', 'equinox', 'SUV_MEDIO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 81. S10 LT / LTZ 2.8 CTDI Diesel AT 4x4 (2014-2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333081', '22222222-2222-2222-2222-222222222256', 's10-2-8-diesel-2016', 'S10 LT / LTZ 2.8 CTDI Diesel AT 4x4 (2014-2018)', 'Duramax 2.8 CTDI', 2014, 2018, 'AUTOMATIC', 'HIGH', 95, '/images/cars/s10-2-8-diesel-2016.jpg', 8.9,
    'Referência em robustez e revenda entre as picapes médias! O 2.8 Duramax de 200 cv empurra muito forte, com manutenção bem conhecida no interior do Brasil. Na compra, investigue uso severo em fazenda, saúde dos bicos injetores, turbina e folgas de suspensão.',
    '{"displacementCc":2776,"powerHp":200,"torqueKgfm":51.0,"fuelType":"DIESEL","timingType":"TIMING_BELT","trunkCapacityLiters":1061}'::jsonb,
    '{"pros":["Torque abundante de 51 kgfm e ótimo desempenho carregada","Rede de peças e mecânicos muito ampla no Brasil","Excelente valor de revenda e tração 4x4 robusta"],"cons":["Custo alto de revisões diesel, bicos e turbina","Suspensão traseira pula quando vazia","Seguro e IPVA elevados frente a SUVs compactos"]}'::jsonb,
    '{"urbanKmL":8.4,"highwayKmL":11.2,"notes":"Média real com diesel S10; prefira exemplares com troca de correia documentada."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0081-0000-0000-000000000001', '33333333-3333-3333-3333-333333333081', 'Desgaste de bicos injetores e válvula EGR por diesel ruim', 'Fumaça preta, perda de força e partida difícil indicam manutenção cara.', 'HIGH', 0.62, 6500.00, 34),
('44444444-0081-0000-0000-000000000002', '33333333-3333-3333-3333-333333333081', 'Folga em pivôs, buchas de bandeja e batentes de suspensão', 'Uso em estrada de terra acelera o desgaste do conjunto dianteiro.', 'MEDIUM', 0.68, 2200.00, 31),
('44444444-0081-0000-0000-000000000003', '33333333-3333-3333-3333-333333333081', 'Vazamento em mangueiras de intercooler e turbina', 'Assobio alto ou óleo em excesso nas mangueiras pede revisão imediata.', 'HIGH', 0.50, 4200.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0081-0000-0000-000000000001', '33333333-3333-3333-3333-333333333081', 'MOTOR_VAZAMENTOS', 'Avaliar fumaça a frio, turbina e correia dentada', 'Peça histórico de troca da correia dentada e confira se há fumaça excessiva.', 'ESSENTIAL', 1),
('55555555-0081-0000-0000-000000000002', '33333333-3333-3333-3333-333333333081', 'SUSPENSAO_FREIOS', 'Testar tração 4x4 reduzida e inspecionar chassi', 'Verifique marcas de lama endurecida, ferrugem e pancadas sob a carroceria.', 'ESSENTIAL', 2),
('55555555-0081-0000-0000-000000000003', '33333333-3333-3333-3333-333333333081', 'CARROCERIA_DOC', 'Checar sinais de uso severo e quilometragem real', 'Laudo cautelar e desgaste de caçamba e pedais denunciam picape de trabalho pesado.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333081', 7110.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":490.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1450.0,"sampleSize":18,"trustedBrands":["Bosch","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":340.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1450.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2400.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":980.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333081', '004425-3', 'dezembro de 2026', 2016, 118900.00, 107000.00, 114100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0081-0000-0000-000000000001', '33333333-3333-3333-3333-333333333081', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=8lJzoood_z4', 9.1, 'Picape bruta e muito forte na estrada. Se usar diesel S10 e fizer filtro em dia, é difícil dar dor de cabeça.', 48, NOW() - INTERVAL '8 days'),
('66666666-0081-0000-0000-000000000002', '33333333-3333-3333-3333-333333333081', 'Uso misto cidade/estrada', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=S10%20LT%20/%20LTZ%202.8%20CTDI%20Diesel%20AT%204x4&restrict_sr=1', 8.8, 'Ótima revenda e mecânica fácil de achar. O segredo é fugir de unidade moída em fazenda.', 33, NOW() - INTERVAL '16 days'),
('66666666-0081-0000-0000-000000000003', '33333333-3333-3333-3333-333333333081', 'Proprietário LTZ', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.7, 'Consumo honesto pelo peso; manutenção diesel cobra caro se negligenciada.', 26, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0081-0000-0000-000000000001', '33333333-3333-3333-3333-333333333081', '8lJzoood_z4', 'Carros do Xenão', 'Chevrolet S10 LTZ Diesel 2022 - Potente e confortável mas o acabamento decepciona!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o S10 LT / LTZ 2.8 CTDI Diesel AT 4x4.', 'RECOMENDADO', 1),
('77777777-0081-0000-0000-000000000002', '33333333-3333-3333-3333-333333333081', 'ymNZOjCsF70', 'Carros do Xenão', 'Chevrolet S-10 LT Diesel 4x4 Manual 2013 - Uma das melhores camionetes a diesel do mercado!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o S10 LT / LTZ 2.8 CTDI Diesel AT 4x4.', 'RECOMENDADO', 2),
('77777777-0081-0000-0000-000000000003', '33333333-3333-3333-3333-333333333081', 'l6xyBC68tt4', 'Explore Carros', 'GUIA DEFINITIVO: S10 2.8 DIESEL MWM USADA! - O QUE VERIFICAR ANTES DE COMPRAR?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o S10 LT / LTZ 2.8 CTDI Diesel AT 4x4.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 82. S10 Advantage / LT 2.4 FlexPower MT (2012-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333082', '22222222-2222-2222-2222-222222222256', 's10-2-4-flex-2014', 'S10 Advantage / LT 2.4 FlexPower MT (2012-2016)', 'Família II 2.4 Flex', 2012, 2016, 'MANUAL', 'MEDIUM', 86, '/images/cars/s10-2-4-flex-2014.jpg', 8.0,
    'Porta de entrada acessível para ter picape média com manutenção barata! O motor GM 2.4 Família II tem peças em qualquer esquina e custo bem inferior ao diesel. O preço cobrado é o desempenho modesto e o consumo alto na cidade.',
    '{"displacementCc":2405,"powerHp":147,"torqueKgfm":24.1,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":1061}'::jsonb,
    '{"pros":["Manutenção simples e peças baratas da família GM","Preço bem mais acessível que as versões diesel","Boa caçamba e posição alta de dirigir"],"cons":["Consumo alto tanto na gasolina quanto no etanol","Desempenho fraco em subidas carregada","Apenas tração 4x2 e câmbio manual"]}'::jsonb,
    '{"urbanKmL":6.2,"highwayKmL":8.8,"notes":"Média real com gasolina; ideal para quem roda pouco e quer picape robusta."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0082-0000-0000-000000000001', '33333333-3333-3333-3333-333333333082', 'Vazamento de óleo na tampa de válvulas e cárter', 'Clássico da linha Família II GM acima de 80 mil km.', 'LOW', 0.69, 480.00, 35),
('44444444-0082-0000-0000-000000000002', '33333333-3333-3333-3333-333333333082', 'Desgaste prematuro de embreagem e pivôs dianteiros', 'Peso da picape cobra mais da embreagem em trânsito urbano.', 'MEDIUM', 0.57, 1350.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0082-0000-0000-000000000001', '33333333-3333-3333-3333-333333333082', 'MOTOR_VAZAMENTOS', 'Checar vazamentos e histórico da correia dentada', 'Troca preventiva de correia e bomba d''água evita prejuízo grande.', 'ESSENTIAL', 1),
('55555555-0082-0000-0000-000000000002', '33333333-3333-3333-3333-333333333082', 'CAMBIO', 'Testar embreagem e engates em saída de ladeira', 'Embreagem pesada ou patinando indica troca próxima.', 'ESSENTIAL', 2),
('55555555-0082-0000-0000-000000000003', '33333333-3333-3333-3333-333333333082', 'SUSPENSAO_FREIOS', 'Inspecionar amortecedores, feixe de molas e buchas', 'Ouça rangidos e confira desgaste irregular dos pneus.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333082', 3965.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":230.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":195.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":290.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1280.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1380.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":590.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333082', '004386-9', 'dezembro de 2026', 2014, 74500.00, 67000.00, 71500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0082-0000-0000-000000000001', '33333333-3333-3333-3333-333333333082', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=fNT8vq5ehQM', 8.2, 'Para rodar pouco e carregar carga leve no fim de semana, vale muito mais que pagar o dobro na diesel.', 39, NOW() - INTERVAL '8 days'),
('66666666-0082-0000-0000-000000000002', '33333333-3333-3333-3333-333333333082', 'Uso urbano e sítio', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=S10%20Advantage%20/%20LT%202.4%20FlexPower%20MT&restrict_sr=1', 7.9, 'Mecânica simples de manter, mas tem que fazer as pazes com o posto de gasolina.', 28, NOW() - INTERVAL '16 days'),
('66666666-0082-0000-0000-000000000003', '33333333-3333-3333-3333-333333333082', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.0, 'Confiável e robusta, só não espere agilidade em ultrapassagens.', 21, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0082-0000-0000-000000000001', '33333333-3333-3333-3333-333333333082', 'fNT8vq5ehQM', 'Carros do Xenão', 'Chevrolet S10 Executive 2.4 Flex 2011. Defasada, feia e cara mas todo mundo quer!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o S10 Advantage / LT 2.4 FlexPower MT.', 'RECOMENDADO', 1),
('77777777-0082-0000-0000-000000000002', '33333333-3333-3333-3333-333333333082', 'ZuGSQE3ZIW8', 'Carros do Xenão', 'Chevrolet S-10 LTZ 2.4 Flex 2014: A CAMIONETE FLEX MAIS VENDIDA!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o S10 Advantage / LT 2.4 FlexPower MT.', 'COM_RESSALVAS', 2),
('77777777-0082-0000-0000-000000000003', '33333333-3333-3333-3333-333333333082', 'gVwGbkIiv34', 'Carros do Xenão', 'ME ARRASTANDO DE CHEVROLET S10 FLEX', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o S10 Advantage / LT 2.4 FlexPower MT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 83. Ranger XLT / Limited 3.2 TDCi 5cc Diesel AT 4x4 (2014-2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333083', '22222222-2222-2222-2222-222222222257', 'ranger-3-2-diesel-2016', 'Ranger XLT / Limited 3.2 TDCi 5cc Diesel AT 4x4 (2014-2018)', 'Duratorq 3.2 5cc', 2014, 2018, 'AUTOMATIC', 'HIGH', 93, '/images/cars/ranger-3-2-diesel-2016.jpg', 8.4,
    'Uma das picapes médias mais fortes e prazerosas na estrada graças ao 5 cilindros 3.2 de 200 cv e ótimo pacote tecnológico. Por outro lado, exige cuidado rigoroso com arrefecimento, válvula EGR e bicos injetores para não virar conta salgada.',
    '{"displacementCc":3198,"powerHp":200,"torqueKgfm":47.9,"fuelType":"DIESEL","timingType":"TIMING_CHAIN","trunkCapacityLiters":1180}'::jsonb,
    '{"pros":["Motor 5 cilindros forte, elástico e muito confortável na estrada","Bom pacote de segurança, acabamento e direção elétrica (2017+)","Ótima capacidade de carga e caçamba ampla"],"cons":["Manutenção diesel exigente e peças mais caras que a S10","Casos recorrentes de superaquecimento, EGR e bicos injetores","Câmbio automático pede troca preventiva de fluido"]}'::jsonb,
    '{"urbanKmL":8.0,"highwayKmL":10.6,"notes":"Média real com diesel S10; prefira linha 2017+ atualizada."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0083-0000-0000-000000000001', '33333333-3333-3333-3333-333333333083', 'Entupimento de EGR, DPF e falha nos bicos injetores', 'Pode causar perda de potência, fumaça e travamento de bico danificando pistão.', 'CRITICAL', 0.64, 9500.00, 38),
('44444444-0083-0000-0000-000000000002', '33333333-3333-3333-3333-333333333083', 'Falha no sistema de arrefecimento e trocador de calor', 'Acompanhar nível de água e ventoinha é essencial neste motor 5cc.', 'HIGH', 0.56, 4800.00, 27),
('44444444-0083-0000-0000-000000000003', '33333333-3333-3333-3333-333333333083', 'Trancos ou vazamento no câmbio automático 6R80', 'Histórico de troca de fluido do câmbio faz toda a diferença.', 'HIGH', 0.45, 5200.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0083-0000-0000-000000000001', '33333333-3333-3333-3333-333333333083', 'MOTOR_VAZAMENTOS', 'Passar scanner e inspecionar correção de bicos e EGR', 'Em picape diesel 3.2, avaliação pré-compra com scanner é obrigatória.', 'ESSENTIAL', 1),
('55555555-0083-0000-0000-000000000002', '33333333-3333-3333-3333-333333333083', 'CAMBIO', 'Testar trocas a quente e conferir fluido do 6R80', 'Não aceite trancos ou atrasos ao engatar ré e drive.', 'ESSENTIAL', 2),
('55555555-0083-0000-0000-000000000003', '33333333-3333-3333-3333-333333333083', 'SUSPENSAO_FREIOS', 'Avaliar arrefecimento, ventoinha viscosa e mangueiras', 'Procure marcas de aditivo vazado ou óleo no reservatório.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333083', 7610.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":540.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1650.0,"sampleSize":18,"trustedBrands":["Bosch","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":360.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1620.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2650.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":790.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333083', '003382-0', 'dezembro de 2026', 2016, 119500.00, 107500.00, 114700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0083-0000-0000-000000000001', '33333333-3333-3333-3333-333333333083', 'Dono de XLT 2017', 'YouTube', 'https://www.youtube.com/watch?v=au1i5Y54pF0', 8.8, 'Conforto e tecnologia acima da média da época. Fazendo revisão de bico e água em dia, anda demais.', 44, NOW() - INTERVAL '8 days'),
('66666666-0083-0000-0000-000000000002', '33333333-3333-3333-3333-333333333083', 'Uso rodoviário', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Ranger%20XLT%20/%20Limited%203.2%20TDCi%205cc%20Diesel%20AT%204x4&restrict_sr=1', 8.2, 'Picape espetacular de dirigir, mas exige mecânico que conheça o 3.2 e diesel de procedência.', 31, NOW() - INTERVAL '16 days'),
('66666666-0083-0000-0000-000000000003', '33333333-3333-3333-3333-333333333083', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.3, 'Custa caro para arrumar se comprar descuidada; priorize carro de histórico comprovado.', 22, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0083-0000-0000-000000000001', '33333333-3333-3333-3333-333333333083', 'au1i5Y54pF0', 'Opinião Sincera', 'Ford Ranger 3.2 diesel - Problemas, preço, consumo, qualidades e defeitos. Avaliação completa', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ranger XLT / Limited 3.2 TDCi 5cc Diesel AT 4x4.', 'COM_RESSALVAS', 1),
('77777777-0083-0000-0000-000000000002', '33333333-3333-3333-3333-333333333083', 'RmQDAzCVZEc', 'Carros do Xenão', 'Avaliação Ford Ranger 3.2 Limited 2020. O Marea das camionetes. Vale a pena? Opinião sincera!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ranger XLT / Limited 3.2 TDCi 5cc Diesel AT 4x4.', 'RECOMENDADO', 2),
('77777777-0083-0000-0000-000000000003', '33333333-3333-3333-3333-333333333083', 'T9GmJ7ZyXho', 'Pedro Arthur', 'Ranger 3.2 Limited 2017: vale a pena em 2025?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ranger XLT / Limited 3.2 TDCi 5cc Diesel AT 4x4.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 84. Ranger XLS / XLT 2.5 Duratec Flex MT (2013-2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333084', '22222222-2222-2222-2222-222222222257', 'ranger-2-5-flex-2016', 'Ranger XLS / XLT 2.5 Duratec Flex MT (2013-2018)', 'Duratec 2.5 16V', 2013, 2018, 'MANUAL', 'MEDIUM', 85, '/images/cars/ranger-2-5-flex-2016.jpg', 8.6,
    'Alternativa muito inteligente para quem quer picape média e roda pouco! O motor 2.5 Duratec usa corrente de comando, é bem mais confiável e barato de manter que o diesel 3.2. Apenas fique atento ao consumo elevado na cidade.',
    '{"displacementCc":2488,"powerHp":173,"torqueKgfm":25.0,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":1180}'::jsonb,
    '{"pros":["Motor 2.5 Duratec robusto com corrente de comando","Custo de compra e manutenção muito menor que a diesel","Ótimo acabamento e bom espaço de cabine dupla"],"cons":["Consumo alto no trânsito urbano","Somente 4x2 com câmbio manual","Desempenho apenas ok carregada em serra"]}'::jsonb,
    '{"urbanKmL":6.5,"highwayKmL":9.3,"notes":"Média real com gasolina; excelente custo-benefício para baixa quilometragem anual."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0084-0000-0000-000000000001', '33333333-3333-3333-3333-333333333084', 'Desgaste de bobinas, cabos e velas de ignição', 'Falhas em aceleração costumam ser resolvidas no conjunto de ignição.', 'LOW', 0.52, 690.00, 21),
('44444444-0084-0000-0000-000000000002', '33333333-3333-3333-3333-333333333084', 'Folga em coxins e buchas de suspensão dianteira', 'Peso da carroceria acelera o desgaste em ruas esburacadas.', 'MEDIUM', 0.58, 1380.00, 18)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0084-0000-0000-000000000001', '33333333-3333-3333-3333-333333333084', 'MOTOR_VAZAMENTOS', 'Ouvir corrente de comando a frio e checar aditivo', 'Motor deve manter marcha lenta firme sem aquecer além do normal.', 'ESSENTIAL', 1),
('55555555-0084-0000-0000-000000000002', '33333333-3333-3333-3333-333333333084', 'CAMBIO', 'Testar embreagem e sincronizadores de 2a e 3a', 'Verifique ruídos ao soltar o pedal da embreagem.', 'ESSENTIAL', 2),
('55555555-0084-0000-0000-000000000003', '33333333-3333-3333-3333-333333333084', 'CARROCERIA_DOC', 'Inspecionar caçamba e desgaste interno', 'Confirme histórico sem sinistro grave ou uso severo.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333084', 4165.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":245.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":220.0,"sampleSize":18,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":310.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1350.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1480.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":560.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333084', '003379-0', 'dezembro de 2026', 2016, 82400.00, 74200.00, 79100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0084-0000-0000-000000000001', '33333333-3333-3333-3333-333333333084', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=TA0UDIhPMog', 8.9, 'Fugi dos problemas caros do diesel e não me arrependo. O 2.5 Duratec é muito valente e confiável.', 37, NOW() - INTERVAL '8 days'),
('66666666-0084-0000-0000-000000000002', '33333333-3333-3333-3333-333333333084', 'Uso diário moderado', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Ranger%20XLS%20/%20XLT%202.5%20Duratec%20Flex%20MT&restrict_sr=1', 8.5, 'Melhor custo-benefício para quem quer cabine dupla e roda até 10 mil km por ano.', 26, NOW() - INTERVAL '16 days'),
('66666666-0084-0000-0000-000000000003', '33333333-3333-3333-3333-333333333084', 'Proprietário XLS', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Bebe um pouco, mas compensa na tranquilidade de oficina.', 19, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0084-0000-0000-000000000001', '33333333-3333-3333-3333-333333333084', 'TA0UDIhPMog', 'Carros do Xenão', 'Ford Ranger XLT 2.5 Flex 2015 - Dizem que ela faz o dono RANGER os dentes de raiva 😡😱', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ranger XLS / XLT 2.5 Duratec Flex MT.', 'RECOMENDADO', 1),
('77777777-0084-0000-0000-000000000002', '33333333-3333-3333-3333-333333333084', 'D8sekB2voeA', 'Explore Carros', 'AVALIAÇÃO FORD RANGER XLT 2.5 FLEX MANUAL 2015! UMA PICAPE MUITO BOA, MAS COM PONTOS NEGATIVOS!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ranger XLS / XLT 2.5 Duratec Flex MT.', 'RECOMENDADO', 2),
('77777777-0084-0000-0000-000000000003', '33333333-3333-3333-3333-333333333084', 'ZGgWGKGMTIE', 'Pessin Veículos', 'Ford Ranger Flex 2.5 2017: Consumo, pontos POSITIVOS e NEGATIVOS, e OPINIÃO SINCERA!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ranger XLS / XLT 2.5 Duratec Flex MT.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 85. Frontier SV / SL 2.5 Turbodiesel AT 4x4 (2013-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333085', '22222222-2222-2222-2222-222222222258', 'frontier-2-5-diesel-2015', 'Frontier SV / SL 2.5 Turbodiesel AT 4x4 (2013-2016)', 'YD25 2.5 dCi', 2013, 2016, 'AUTOMATIC', 'HIGH', 87, '/images/cars/frontier-2-5-diesel-2015.jpg', 8.2,
    'Ótimo custo-benefício entre as picapes diesel usadas na faixa dos R$ 90 mil! O motor 2.5 dCi de 190 cv entrega muita força e bom desempenho. Na vistoria, verifique corrente de comando, radiador de óleo e sistema de injeção.',
    '{"displacementCc":2488,"powerHp":190,"torqueKgfm":45.8,"fuelType":"DIESEL","timingType":"TIMING_CHAIN","trunkCapacityLiters":1012}'::jsonb,
    '{"pros":["Ótimo preço de compra frente a Hilux e S10 do mesmo ano","Motor 2.5 forte (190 cv) com corrente de comando","Câmbio automático confiável e boa dirigibilidade"],"cons":["Peças de acabamento e suspensão mais caras e menos comuns","Risco de falha no radiador de óleo misturando fluido ao câmbio (checar)","Bancos traseiros com encosto reto em viagens longas"]}'::jsonb,
    '{"urbanKmL":8.2,"highwayKmL":10.9,"notes":"Média real com diesel; atenção redobrada ao estado do arrefecimento."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0085-0000-0000-000000000001', '33333333-3333-3333-3333-333333333085', 'Contaminação de água no óleo do câmbio (radiador)', 'Defeito clássico da plataforma D40 se o radiador não foi revisado ou isolado.', 'CRITICAL', 0.54, 7800.00, 29),
('44444444-0085-0000-0000-000000000002', '33333333-3333-3333-3333-333333333085', 'Desgaste de corrente/tensor e bicos injetores', 'Ruído metálico na partida a frio pede inspeção urgente.', 'HIGH', 0.58, 5600.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0085-0000-0000-000000000001', '33333333-3333-3333-3333-333333333085', 'CAMBIO', 'Verificar se há água/borra no fluido do câmbio automático', 'Confira se já foi instalado trocador de calor externo ou radiador novo.', 'ESSENTIAL', 1),
('55555555-0085-0000-0000-000000000002', '33333333-3333-3333-3333-333333333085', 'MOTOR_VAZAMENTOS', 'Ouvir corrente de comando e checar fumaça dos bicos', 'Barulho metálico a frio indica tensor fatigado.', 'ESSENTIAL', 2),
('55555555-0085-0000-0000-000000000003', '33333333-3333-3333-3333-333333333085', 'SUSPENSAO_FREIOS', 'Inspecionar buchas, pivôs e amortecedores dianteiros', 'Faça teste em piso irregular para detectar folgas.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333085', 7120.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":480.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Nippon"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1520.0,"sampleSize":18,"trustedBrands":["Denso","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":350.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1580.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2450.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":740.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333085', '023107-0', 'dezembro de 2026', 2015, 93800.00, 84400.00, 90000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0085-0000-0000-000000000001', '33333333-3333-3333-3333-333333333085', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=OBNr9BqgoLs', 8.5, 'Entrega muito desempenho pelo preço que custa. Resolvendo a prevenção do radiador do câmbio, fica excelente.', 35, NOW() - INTERVAL '8 days'),
('66666666-0085-0000-0000-000000000002', '33333333-3333-3333-3333-333333333085', 'Uso em estrada', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Frontier%20SV%20/%20SL%202.5%20Turbodiesel%20AT%204x4&restrict_sr=1', 8.0, 'Bem mais barata que Hilux e anda tão forte quanto. Só escolha com histórico limpo.', 24, NOW() - INTERVAL '16 days'),
('66666666-0085-0000-0000-000000000003', '33333333-3333-3333-3333-333333333085', 'Ex-proprietário SL', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.1, 'Forte e confortável na frente, mas peça cara em concessionária.', 18, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0085-0000-0000-000000000001', '33333333-3333-3333-3333-333333333085', 'OBNr9BqgoLs', 'Opinião Sincera', 'Nissan Frontier SV Attack 2014 - Preço, problemas, consumo, qualidades, defeitos,avaliação completa', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Frontier SV / SL 2.5 Turbodiesel AT 4x4.', 'COM_RESSALVAS', 1),
('77777777-0085-0000-0000-000000000002', '33333333-3333-3333-3333-333333333085', 'OldwqOLfThI', 'Carros do Xenão', 'Nissan Frontier SV 2013, prós e contras, é uma boa opção? #carrosdoxenao', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Frontier SV / SL 2.5 Turbodiesel AT 4x4.', 'RECOMENDADO', 2),
('77777777-0085-0000-0000-000000000003', '33333333-3333-3333-3333-333333333085', 'q5qkeQgA4Uw', 'Made In Urupês', 'Não Presta? Avaliação Nissan Frontier Diesel 2013', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Frontier SV / SL 2.5 Turbodiesel AT 4x4.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 86. Frontier Attack / XE / LE 2.3 Biturbo Diesel AT 4x4 (2018-2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333086', '22222222-2222-2222-2222-222222222258', 'frontier-2-3-biturbo-2019', 'Frontier Attack / XE / LE 2.3 Biturbo Diesel AT 4x4 (2018-2020)', 'YS23 2.3 Biturbo', 2018, 2020, 'AUTOMATIC', 'HIGH', 92, '/images/cars/frontier-2-3-biturbo-2019.jpg', 9.0,
    'Uma das picapes médias mais confortáveis da categoria graças à suspensão traseira multilink com molas helicoidais! O motor 2.3 biturbo com corrente de comando é econômico e silencioso, mantendo bom custo-benefício entre as seminovas.',
    '{"displacementCc":2298,"powerHp":190,"torqueKgfm":45.9,"fuelType":"DIESEL","timingType":"TIMING_CHAIN","trunkCapacityLiters":1054}'::jsonb,
    '{"pros":["Suspensão traseira multilink muito mais confortável vazia","Bom consumo rodoviário e motor 2.3 biturbo silencioso","Ótimo custo-benefício frente a Hilux e Ranger do mesmo ano"],"cons":["Rede de concessionárias e liquidez menores que S10/Hilux","Cuidado com qualidade do diesel no sistema DPF e biturbo","Caçamba um pouco mais rasa que concorrentes"]}'::jsonb,
    '{"urbanKmL":9.0,"highwayKmL":11.8,"notes":"Média real excelente para uma picape média 4x4 automática."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0086-0000-0000-000000000001', '33333333-3333-3333-3333-333333333086', 'Sensores do DPF e regeneração em uso só urbano', 'Uso curto sem estrada pode exigir regeneração forçada ou limpeza.', 'MEDIUM', 0.51, 3200.00, 21),
('44444444-0086-0000-0000-000000000002', '33333333-3333-3333-3333-333333333086', 'Vazamento em mangueira do intercooler e desgaste de buchas', 'Checar sinais de óleo no sistema de admissão em alta km.', 'HIGH', 0.44, 3800.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0086-0000-0000-000000000001', '33333333-3333-3333-3333-333333333086', 'MOTOR_VAZAMENTOS', 'Avaliar luz de DPF, turbinas e resposta em retomadas', 'Scanner deve estar limpo sem falhas de pressão de turbo.', 'ESSENTIAL', 1),
('55555555-0086-0000-0000-000000000002', '33333333-3333-3333-3333-333333333086', 'SUSPENSAO_FREIOS', 'Inspecionar buchas da suspensão traseira multilink', 'Conforto superior exige que as buchas estejam íntegras.', 'ESSENTIAL', 2),
('55555555-0086-0000-0000-000000000003', '33333333-3333-3333-3333-333333333086', 'ELETRICA', 'Testar câmeras 360 (LE), multimídia e tração 4x4', 'Acione seletor 4H e 4LO em piso de terra.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333086', 7500.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":520.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Nippon"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1580.0,"sampleSize":18,"trustedBrands":["Denso","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":360.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1650.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2600.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":790.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333086', '023154-2', 'dezembro de 2026', 2019, 134500.00, 121000.00, 129100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0086-0000-0000-000000000001', '33333333-3333-3333-3333-333333333086', 'Dono de LE 2019', 'YouTube', 'https://www.youtube.com/watch?v=4sDtUN6c0V8', 9.3, 'Não parece picape pulando na cidade por causa da multilink. Muito econômica na estrada.', 42, NOW() - INTERVAL '8 days'),
('66666666-0086-0000-0000-000000000002', '33333333-3333-3333-3333-333333333086', 'Comparativo Hilux/S10', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Frontier%20Attack%20/%20XE%20/%20LE%202.3%20Biturbo%20Diesel%20AT%204x4&restrict_sr=1', 8.9, 'Pela diferença de preço para uma Hilux do mesmo ano, entrega conforto imbatível.', 29, NOW() - INTERVAL '16 days'),
('66666666-0086-0000-0000-000000000003', '33333333-3333-3333-3333-333333333086', 'Proprietário XE', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Silenciosa, forte e sem sustos fazendo revisão com óleo correto.', 21, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0086-0000-0000-000000000001', '33333333-3333-3333-3333-333333333086', '4sDtUN6c0V8', 'Marcos Camargo - autos tv', 'FRONTIER USADA? Veja estas dicas antes de comprar: problemas, falhas, motor, consumo e muito mais', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Frontier Attack / XE / LE 2.3 Biturbo Diesel AT 4x4.', 'RECOMENDADO', 1),
('77777777-0086-0000-0000-000000000002', '33333333-3333-3333-3333-333333333086', 'Ffjgor3qU18', 'Carros do Xenão', 'Nissan Frontier XE Diesel 2019 - A camionete mais confortável do Brasil', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Frontier Attack / XE / LE 2.3 Biturbo Diesel AT 4x4.', 'RECOMENDADO', 2),
('77777777-0086-0000-0000-000000000003', '33333333-3333-3333-3333-333333333086', '6CQS32Oxn08', 'Dash Performance', 'FRONTIER 2.3 BITURBO - SOLUÇÕES DOS PROBLEMAS CRÔNICOS +ECONOMIA E +POTÊNCIA - NA INTEGRA', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Frontier Attack / XE / LE 2.3 Biturbo Diesel AT 4x4.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 87. Hilux SRV 3.0 D-4D Diesel AT 4x4 (2012-2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333087', '22222222-2222-2222-2222-222222222259', 'hilux-3-0-diesel-2014', 'Hilux SRV 3.0 D-4D Diesel AT 4x4 (2012-2015)', '1KD-FTV 3.0 D-4D', 2012, 2015, 'AUTOMATIC', 'HIGH', 97, '/images/cars/hilux-3-0-diesel-2014.jpg', 9.1,
    'Líder absoluta de liquidez e confiança entre as picapes médias usadas! Mecânica extremamente resistente e fácil de revender. O maior risco na compra é preço inflacionado, quilometragem adulterada e histórico de bicos injetores.',
    '{"displacementCc":2982,"powerHp":171,"torqueKgfm":36.7,"fuelType":"DIESEL","timingType":"TIMING_BELT","trunkCapacityLiters":1000}'::jsonb,
    '{"pros":["Maior liquidez e menor desvalorização do mercado brasileiro","Durabilidade consagrada do conjunto 3.0 D-4D","Excelente disponibilidade de peças paralelas e originais"],"cons":["Preço muito elevado para o ano e nível de conforto","Alto índice de roubo/seguro e risco de km adulterada","Estabilidade e frenagem datadas frente a gerações novas"]}'::jsonb,
    '{"urbanKmL":8.6,"highwayKmL":11.0,"notes":"Média real com diesel; sempre confira histórico de troca da correia dentada."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0087-0000-0000-000000000001', '33333333-3333-3333-3333-333333333087', 'Desgaste de bicos injetores e válvula SCV', 'Sinais de batida metálica ou perda de força exigem teste de retorno dos bicos.', 'HIGH', 0.56, 6800.00, 39),
('44444444-0087-0000-0000-000000000002', '33333333-3333-3333-3333-333333333087', 'Desgaste de buchas de suspensão e cruzetas de cardan', 'Uso em estradas ruins gera vibrações e folgas no conjunto.', 'MEDIUM', 0.61, 2100.00, 29)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0087-0000-0000-000000000001', '33333333-3333-3333-3333-333333333087', 'CARROCERIA_DOC', 'Auditar quilometragem, procedência e chassi', 'Hilux é alvo frequente de adulteração de odômetro e sinistro.', 'ESSENTIAL', 1),
('55555555-0087-0000-0000-000000000002', '33333333-3333-3333-3333-333333333087', 'MOTOR_VAZAMENTOS', 'Checar correção dos bicos D-4D e etiqueta da correia', 'A cada 100/150 mil km a troca da correia dentada é mandatória.', 'ESSENTIAL', 2),
('55555555-0087-0000-0000-000000000003', '33333333-3333-3333-3333-333333333087', 'SUSPENSAO_FREIOS', 'Inspecionar amortecedores, freios traseiros e tração 4x4', 'Faça test-drive em estrada procurando vibração no cardan.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333087', 7120.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":460.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Denso"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1480.0,"sampleSize":18,"trustedBrands":["Denso","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":340.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1520.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2400.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":920.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333087', '002087-7', 'dezembro de 2026', 2014, 138900.00, 125000.00, 133300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0087-0000-0000-000000000001', '33333333-3333-3333-3333-333333333087', 'Dono há 5 anos', 'YouTube', 'https://www.youtube.com/watch?v=Fh8LIoEZ2QA', 9.3, 'Não é a mais confortável, mas nunca te deixa na mão e vende em uma semana quando precisar.', 56, NOW() - INTERVAL '8 days'),
('66666666-0087-0000-0000-000000000002', '33333333-3333-3333-3333-333333333087', 'Uso rural e estrada', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Hilux%20SRV%203.0%20D-4D%20Diesel%20AT%204x4&restrict_sr=1', 8.9, 'Confiabilidade lendária. O difícil é achar uma íntegra sem km baixada e com preço justo.', 38, NOW() - INTERVAL '16 days'),
('66666666-0087-0000-0000-000000000003', '33333333-3333-3333-3333-333333333087', 'Proprietário SRV', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 9.0, 'Manutenção previsível e paz de espírito em qualquer lugar do país.', 29, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0087-0000-0000-000000000001', '33333333-3333-3333-3333-333333333087', 'Fh8LIoEZ2QA', 'Carros do Xenão', 'Toyota Hilux SRV Diesel 2013: CONFIÁVEL, ÓTIMA REVENDA MAS POUCO EQUIPADA!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hilux SRV 3.0 D-4D Diesel AT 4x4.', 'RECOMENDADO', 1),
('77777777-0087-0000-0000-000000000002', '33333333-3333-3333-3333-333333333087', '7dnyN_epngM', 'Carros do Xenão', 'Toyota Hilux SW4 SRV Diesel 2012 - FALAM MAL MAS É UM SUCESSO DE VENDAS', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hilux SRV 3.0 D-4D Diesel AT 4x4.', 'RECOMENDADO', 2),
('77777777-0087-0000-0000-000000000003', '33333333-3333-3333-3333-333333333087', 'eCkzEeYPQZo', 'Carros do Alexandre', 'Avaliação Toyota Hilux 2012 SRV topo de linha, detalhes, defeitos, pros, contras, ainda vale a pena?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hilux SRV 3.0 D-4D Diesel AT 4x4.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 88. Toro Freedom 1.8 E.torQ AT6 (2017-2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333088', '22222222-2222-2222-2222-222222222260', 'toro-1-8-etorq-2018', 'Toro Freedom 1.8 E.torQ AT6 (2017-2020)', 'E.torQ Evo 1.8', 2017, 2020, 'AUTOMATIC', 'MEDIUM', 94, '/images/cars/toro-1-8-etorq-2018.jpg', 7.9,
    'Campeã de buscas por unir visual moderno, conforto de SUV e caçamba prática. Porém, o motor 1.8 é justo para o peso (beberrão e lento) e o ponto crítico obrigatório é o trocador de calor do câmbio automático Aisin de 6 marchas.',
    '{"displacementCc":1747,"powerHp":139,"torqueKgfm":19.3,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":820}'::jsonb,
    '{"pros":["Rodar confortável de SUV e ótima ergonomia urbana","Boa disponibilidade de peças da linha FCA","Caçamba prática com abertura lateral de portas"],"cons":["Alerta clássico do trocador de calor do câmbio automático AT6","Motor 1.8 fraco em retomadas e consumo urbano elevado","Acabamento plástico risca fácil e espaço traseiro justo"]}'::jsonb,
    '{"urbanKmL":6.7,"highwayKmL":9.4,"notes":"Média real com gasolina; prefira exemplares que já trocaram o trocador de calor."}'::jsonb,
    '["URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0088-0000-0000-000000000001', '33333333-3333-3333-3333-333333333088', 'Vazamento interno no trocador de calor do câmbio AT6', 'Mistura água do radiador no óleo do câmbio, podendo condenar a transmissão.', 'CRITICAL', 0.72, 11000.00, 49),
('44444444-0088-0000-0000-000000000002', '33333333-3333-3333-3333-333333333088', 'Consumo elevado de óleo e coxim do motor desgastado', 'Acompanhe o nível de óleo regularmente e observe vibrações em marcha lenta.', 'MEDIUM', 0.54, 1100.00, 25),
('44444444-0088-0000-0000-000000000003', '33333333-3333-3333-3333-333333333088', 'Desgaste de bieletas e buchas dianteiras', 'Ruídos secos em lombadas e paralelepípedos são frequentes.', 'LOW', 0.60, 820.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0088-0000-0000-000000000001', '33333333-3333-3333-3333-333333333088', 'CAMBIO', 'Checar histórico e aspecto do reservatório de arrefecimento', 'Se houver borra tipo café com leite no reservatório, desista na hora.', 'ESSENTIAL', 1),
('55555555-0088-0000-0000-000000000002', '33333333-3333-3333-3333-333333333088', 'MOTOR_VAZAMENTOS', 'Verificar nível de óleo e marcas de consumo', 'Peça comprovante da troca preventiva do trocador de calor por peça reforçada.', 'ESSENTIAL', 2),
('55555555-0088-0000-0000-000000000003', '33333333-3333-3333-3333-333333333088', 'SUSPENSAO_FREIOS', 'Testar suspensão e travas da tampa bipartida da caçamba', 'Verifique alinhamento das portas traseiras e vedação.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333088', 4130.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":260.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":210.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":290.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1280.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1550.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":540.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333088', '001449-4', 'dezembro de 2026', 2018, 84900.00, 76400.00, 81500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0088-0000-0000-000000000001', '33333333-3333-3333-3333-333333333088', 'Dono há 2 anos', 'YouTube', 'https://www.youtube.com/watch?v=uD_LkatHQks', 8.2, 'Super confortável no dia a dia. Troquei o trocador de calor preventivamente logo que comprei e nunca tive susto.', 45, NOW() - INTERVAL '8 days'),
('66666666-0088-0000-0000-000000000002', '33333333-3333-3333-3333-333333333088', 'Uso urbano', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Toro%20Freedom%201.8%20E.torQ%20AT6&restrict_sr=1', 7.6, 'Visual e conforto ótimos, mas bebe bastante e o AT6 sem manutenção preventiva é roleta russa.', 34, NOW() - INTERVAL '16 days'),
('66666666-0088-0000-0000-000000000003', '33333333-3333-3333-3333-333333333088', 'Proprietário Freedom', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.9, 'Para cidade é imbatível, mas na estrada carregada o 1.8 sofre.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0088-0000-0000-000000000001', '33333333-3333-3333-3333-333333333088', 'uD_LkatHQks', 'Carro Chefe', 'Avaliação Fiat TORO 1.8 Flex Automática', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toro Freedom 1.8 E.torQ AT6.', 'COM_RESSALVAS', 1),
('77777777-0088-0000-0000-000000000002', '33333333-3333-3333-3333-333333333088', 'iSTh_8aI1XE', 'Opinião Sincera', 'Fiat Toro Freedom 1.8 Flex - Será que é boa? O motor é fraco? Consumo alto? Descubra tudo sobre ela', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toro Freedom 1.8 E.torQ AT6.', 'COM_RESSALVAS', 2),
('77777777-0088-0000-0000-000000000003', '33333333-3333-3333-3333-333333333088', '4Kptg-7WhOE', 'Carros do Xenão', 'Fiat Toro Freedom 1.8 Flex 2021 - Todo mundo CRITICA mas é SUCESSO de vendas!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toro Freedom 1.8 E.torQ AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 89. Toro Volcano 2.0 Multijet Diesel AT9 4x4 (2017-2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333089', '22222222-2222-2222-2222-222222222260', 'toro-2-0-diesel-2018', 'Toro Volcano 2.0 Multijet Diesel AT9 4x4 (2017-2020)', 'Multijet 2.0 Turbo', 2017, 2020, 'AUTOMATIC', 'HIGH', 95, '/images/cars/toro-2-0-diesel-2018.jpg', 9.0,
    'A melhor configuração da Fiat Toro usada! O motor 2.0 Multijet diesel com câmbio AT9 e tração 4x4 transforma a picape: forte, econômica na estrada e livre dos dramas de desempenho do 1.8 Flex. Atenção ao DPF, EGR e correia dentada.',
    '{"displacementCc":1956,"powerHp":170,"torqueKgfm":35.7,"fuelType":"DIESEL","timingType":"TIMING_BELT","trunkCapacityLiters":820}'::jsonb,
    '{"pros":["Excelente equilíbrio entre conforto de SUV, força e economia","Câmbio AT9 com tração 4x4 sob demanda muito competente","Livre do trocador de calor problemático do 1.8 AT6"],"cons":["Manutenção diesel mais cara (correia, EGR, DPF e bicos)","Uso só urbano entope o filtro DPF rapidamente","Espaço traseiro limitado para adultos altos"]}'::jsonb,
    '{"urbanKmL":9.4,"highwayKmL":12.8,"notes":"Média real excelente com diesel; ideal para quem viaja com frequência."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0089-0000-0000-000000000001', '33333333-3333-3333-3333-333333333089', 'Saturação do DPF e válvula EGR em uso urbano', 'Acende luz de injeção e força regeneração em trajetos curtos.', 'HIGH', 0.62, 3900.00, 31),
('44444444-0089-0000-0000-000000000002', '33333333-3333-3333-3333-333333333089', 'Troca cara da correia dentada e bomba d''água', 'Item obrigatório a cada 120 mil km ou 5 anos sem margem para atraso.', 'MEDIUM', 0.55, 2900.00, 23)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0089-0000-0000-000000000001', '33333333-3333-3333-3333-333333333089', 'MOTOR_VAZAMENTOS', 'Passar scanner para checar saturação do DPF e EGR', 'Confirme se a correia dentada já foi trocada com nota fiscal.', 'ESSENTIAL', 1),
('55555555-0089-0000-0000-000000000002', '33333333-3333-3333-3333-333333333089', 'CAMBIO', 'Testar trocas do câmbio AT9 e acionamento do 4x4', 'Trocas devem ser suaves sem trancos entre 1a, 2a e 3a.', 'ESSENTIAL', 2),
('55555555-0089-0000-0000-000000000003', '33333333-3333-3333-3333-333333333089', 'SUSPENSAO_FREIOS', 'Inspecionar amortecedores e vedação da caçamba', 'Cheque também alinhamento das portas traseiras.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333089', 6760.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":450.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Mopar"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1280.0,"sampleSize":18,"trustedBrands":["Bosch","NGK"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":320.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1480.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2250.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":980.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333089', '001453-2', 'dezembro de 2026', 2018, 108900.00, 98000.00, 104500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0089-0000-0000-000000000001', '33333333-3333-3333-3333-333333333089', 'Dono de Volcano 2019', 'YouTube', 'https://www.youtube.com/watch?v=Py1Q74veYAo', 9.2, 'A Toro diesel é outro carro comparado à 1.8. Faz quase 13 km/l na estrada e sobe qualquer serra fácil.', 46, NOW() - INTERVAL '8 days'),
('66666666-0089-0000-0000-000000000002', '33333333-3333-3333-3333-333333333089', 'Uso rodoviário', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Toro%20Volcano%202.0%20Multijet%20Diesel%20AT9%204x4&restrict_sr=1', 9.0, 'Excelente escolha se você pega estrada toda semana para regenerar o DPF naturalmente.', 32, NOW() - INTERVAL '16 days'),
('66666666-0089-0000-0000-000000000003', '33333333-3333-3333-3333-333333333089', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Confortável como carro de passeio, só reserve verba para manutenção diesel.', 25, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0089-0000-0000-000000000001', '33333333-3333-3333-3333-333333333089', 'Py1Q74veYAo', 'Carro Chefe', 'Avaliação Fiat Toro Ranch 4x4 Diesel - será que essa Toro anda bem ou é porta de shopping?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toro Volcano 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 1),
('77777777-0089-0000-0000-000000000002', '33333333-3333-3333-3333-333333333089', 'oJkQeHLUNyw', 'Carro Chefe', 'Avaliação Nova Fiat TORO Diesel 4x4 2022 - MAIS BRUTA DO QUE RANGER E HILUX?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toro Volcano 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 2),
('77777777-0089-0000-0000-000000000003', '33333333-3333-3333-3333-333333333089', '5fmvLwKodOo', 'ComprecarTV', 'Fiat Toro Diesel 4x4 - Revisão e Manutenção', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toro Volcano 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 90. Amarok Trendline / Highline 2.0 Bi-Turbo Diesel AT8 4x4 (2013-2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333090', '22222222-2222-2222-2222-222222222261', 'amarok-2-0-biturbo-2015', 'Amarok Trendline / Highline 2.0 Bi-Turbo Diesel AT8 4x4 (2013-2017)', 'EA189 2.0 BiTDI', 2013, 2017, 'AUTOMATIC', 'HIGH', 90, '/images/cars/amarok-2-0-biturbo-2015.jpg', 7.7,
    'Referência absoluta em dirigibilidade e estabilidade entre picapes médias com câmbio ZF de 8 marchas. Porém, o motor 2.0 Bi-Turbo exige Raio-X extremamente rigoroso: bomba de alta, EGR, correia e contaminação de fluido são caríssimos.',
    '{"displacementCc":1968,"powerHp":180,"torqueKgfm":42.8,"fuelType":"DIESEL","timingType":"TIMING_BELT","trunkCapacityLiters":1280}'::jsonb,
    '{"pros":["Dirigibilidade e estabilidade de SUV na estrada","Excelente câmbio automático ZF 8 marchas","Caçamba muito larga e ótimo conforto de cabine"],"cons":["Risco elevado de bomba de alta CP4, EGR e correia rompida","Custo de reparo altíssimo fora de revisão preventiva rigorosa","Revenda mais difícil e preconceito forte no mercado usado"]}'::jsonb,
    '{"urbanKmL":8.8,"highwayKmL":11.4,"notes":"Média real com diesel S10; nunca compre sem histórico completo e scanner."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0090-0000-0000-000000000001', '33333333-3333-3333-3333-333333333090', 'Quebra da bomba de alta pressão CP4 (limalhas)', 'Contamina todo o sistema de combustível exigindo limpeza e troca de bicos.', 'CRITICAL', 0.65, 18000.00, 44),
('44444444-0090-0000-0000-000000000002', '33333333-3333-3333-3333-333333333090', 'Entupimento de EGR, DPF e correia de acessórios', 'Correia de acessórios desfiada pode invadir a correia dentada e empenar válvulas.', 'CRITICAL', 0.68, 9500.00, 39),
('44444444-0090-0000-0000-000000000003', '33333333-3333-3333-3333-333333333090', 'Falha no atuador dos turbos e bomba d''água', 'Perda de potência repentina em estrada exige revisão de turbo.', 'HIGH', 0.50, 5800.00, 23)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0090-0000-0000-000000000001', '33333333-3333-3333-3333-333333333090', 'MOTOR_VAZAMENTOS', 'Exigir comprovação de troca de correia dentada, acessórios e bomba', 'Peça nota fiscal recente e verifique se há limalhas no filtro de combustível.', 'ESSENTIAL', 1),
('55555555-0090-0000-0000-000000000002', '33333333-3333-3333-3333-333333333090', 'CAMBIO', 'Avaliar trocas do ZF 8 e histórico de fluido', 'Câmbio ZF é excelente, mas exige óleo correto e inspeção de vazamento.', 'ESSENTIAL', 2),
('55555555-0090-0000-0000-000000000003', '33333333-3333-3333-3333-333333333090', 'ELETRICA', 'Passar scanner completo para falhas de EGR, DPF e pressão rail', 'Qualquer código de pressão baixa no rail é sinal vermelho.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333090', 8360.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":530.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Hengst"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1720.0,"sampleSize":18,"trustedBrands":["Bosch","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":380.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1680.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2800.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + acessórios","medianPriceBrl":1250.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333090', '005341-4', 'dezembro de 2026', 2015, 98900.00, 89000.00, 94900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0090-0000-0000-000000000001', '33333333-3333-3333-3333-333333333090', 'Dono de Highline 2015', 'YouTube', 'https://www.youtube.com/watch?v=O4C9cJBuw7A', 8.2, 'Nenhuma outra picape anda e faz curva igual. Mas tem que ser chato com diesel S10 e correias.', 41, NOW() - INTERVAL '8 days'),
('66666666-0090-0000-0000-000000000002', '33333333-3333-3333-3333-333333333090', 'Opinião técnica', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Amarok%20Trendline%20/%20Highline%202.0%20Bi-Turbo%20Diesel%20AT8%204x4&restrict_sr=1', 7.2, 'Excelente carro na mão de dono zeloso e pesadelo total se pegar uma barata de loja duvidosa.', 37, NOW() - INTERVAL '16 days'),
('66666666-0090-0000-0000-000000000003', '33333333-3333-3333-3333-333333333090', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.7, 'Conforto sem igual, porém reserva de emergência obrigatória.', 21, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0090-0000-0000-000000000001', '33333333-3333-3333-3333-333333333090', 'O4C9cJBuw7A', 'Carro Chefe', 'Avaliação Volkswagen Amarok 2014  Turbo Diesel - Não é a Amarok V6, mas mesmo assim merece respeito', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Amarok Trendline / Highline 2.0 Bi-Turbo Diesel AT8 4x4.', 'COM_RESSALVAS', 1),
('77777777-0090-0000-0000-000000000002', '33333333-3333-3333-3333-333333333090', 'oKavcwIm3jQ', 'Carros do Xenão', 'Amarok 2013 SE, a camionete mais odiada do mercado', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Amarok Trendline / Highline 2.0 Bi-Turbo Diesel AT8 4x4.', 'CAUTELA', 2),
('77777777-0090-0000-0000-000000000003', '33333333-3333-3333-3333-333333333090', '8QOzLyZRCyU', 'Oficina Royal Motor Sport', 'VW AMAROK Bi-turbo - Vale a pena? (opinião do mecânico)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Amarok Trendline / Highline 2.0 Bi-Turbo Diesel AT8 4x4.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 91. L200 Triton HPE 3.2 Diesel AT 4x4 (2013-2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333091', '22222222-2222-2222-2222-222222222262', 'l200-triton-3-2-diesel-2015', 'L200 Triton HPE 3.2 Diesel AT 4x4 (2013-2017)', '4M41 3.2 DI-D', 2013, 2017, 'AUTOMATIC', 'HIGH', 89, '/images/cars/l200-triton-3-2-diesel-2015.jpg', 8.6,
    'Uma das picapes mais valentes fora de estrada, com tração Super Select (4x4 permanente no asfalto na HPE). Conjunto mecânico robusto com corrente de comando; o cuidado principal está no arrefecimento para proteger o cabeçote.',
    '{"displacementCc":3200,"powerHp":180,"torqueKgfm":38.0,"fuelType":"DIESEL","timingType":"TIMING_CHAIN","trunkCapacityLiters":788}'::jsonb,
    '{"pros":["Tração Super Select excelente na chuva, terra e estrada","Motor 3.2 forte com corrente de comando e robustez de chassi","Bom preço frente a Hilux do mesmo ano"],"cons":["Sistema de arrefecimento sensível: superaquecimento trinca cabeçote","Caçamba menor que concorrentes diretas","Manutenção e peças de acabamento mais caras"]}'::jsonb,
    '{"urbanKmL":8.0,"highwayKmL":10.6,"notes":"Média real com diesel; revisão preventiva de radiador é ouro na Triton."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0091-0000-0000-000000000001', '33333333-3333-3333-3333-333333333091', 'Superaquecimento e trinca no cabeçote', 'Radiador obstruído ou bomba d''água fraca causam prejuízo alto no 4M41.', 'CRITICAL', 0.59, 12500.00, 32),
('44444444-0091-0000-0000-000000000002', '33333333-3333-3333-3333-333333333091', 'Folga em buchas, pivôs e amortecedores dianteiros', 'Picapes muito usadas em trilha pedem revisão completa de suspensão.', 'MEDIUM', 0.58, 2300.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0091-0000-0000-000000000001', '33333333-3333-3333-3333-333333333091', 'MOTOR_VAZAMENTOS', 'Inspecionar radiador, mangueiras, aditivo e tampa', 'Sinal de água fervente ou óleo no reservatório condena a compra.', 'ESSENTIAL', 1),
('55555555-0091-0000-0000-000000000002', '33333333-3333-3333-3333-333333333091', 'SUSPENSAO_FREIOS', 'Testar modos da tração Super Select e checar chassi', 'Observe sinais de trilha pesada, amassados no protetor e ferrugem.', 'ESSENTIAL', 2),
('55555555-0091-0000-0000-000000000003', '33333333-3333-3333-3333-333333333091', 'CAMBIO', 'Avaliar trocas suaves do automático de 5 marchas', 'Confira se já houve troca de fluido da caixa.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333091', 7260.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":490.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Nippon"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1540.0,"sampleSize":18,"trustedBrands":["Denso","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":350.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1620.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2500.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":760.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333091', '022106-6', 'dezembro de 2026', 2015, 108400.00, 97600.00, 104100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0091-0000-0000-000000000001', '33333333-3333-3333-3333-333333333091', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=2u6dA-00ic4', 8.9, 'Na terra e na chuva ninguém bate a tração dela. Cuidando da água do radiador é tanque de guerra.', 38, NOW() - INTERVAL '8 days'),
('66666666-0091-0000-0000-000000000002', '33333333-3333-3333-3333-333333333091', 'Uso misto', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=L200%20Triton%20HPE%203.2%20Diesel%20AT%204x4&restrict_sr=1', 8.5, 'Muito mais honesta no preço que Hilux. Só confira se não rodou em trilha pesada sem manutenção.', 26, NOW() - INTERVAL '16 days'),
('66666666-0091-0000-0000-000000000003', '33333333-3333-3333-3333-333333333091', 'Proprietário HPE', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Robusta e confiável, mas exige mecânico experiente em diesel.', 19, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0091-0000-0000-000000000001', '33333333-3333-3333-3333-333333333091', '2u6dA-00ic4', 'Opinião Sincera', 'Mitsubishi L200 Triton 3.2 diesel - Vale a pena? Consumo, características, problemas, preço e mais!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o L200 Triton HPE 3.2 Diesel AT 4x4.', 'RECOMENDADO', 1),
('77777777-0091-0000-0000-000000000002', '33333333-3333-3333-3333-333333333091', 'KGfvkQ1iPsA', 'Carros do Alexandre', 'Avaliação Mitsubishi L200 3.2 HPE diesel 2009, problemas, defeitos, vantagens, será que vale a pena?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o L200 Triton HPE 3.2 Diesel AT 4x4.', 'RECOMENDADO', 2),
('77777777-0091-0000-0000-000000000003', '33333333-3333-3333-3333-333333333091', '65wojyT203E', 'Carros do Alexandre', 'Mitsubishi L200 Triton 3.2 diesel manual 2013 GLX - Vale a pena? Consumo, características, problemas', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o L200 Triton HPE 3.2 Diesel AT 4x4.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 92. Jeep Compass Sport / Longitude 2.0 Tigershark Flex AT6 (2017-2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333092', '22222222-2222-2222-2222-222222222263', 'compass-2-0-flex-2019', 'Jeep Compass Sport / Longitude 2.0 Tigershark Flex AT6 (2017-2020)', 'Tigershark 2.0', 2017, 2020, 'AUTOMATIC', 'MEDIUM', 98, '/images/cars/compass-2-0-flex-2019.jpg', 8.0,
    'SUV médio líder absoluto de vendas e buscas no Brasil! Entrega ótimo acabamento, conforto e presença de categoria superior. Porém, atenção máxima ao famoso trocador de calor do câmbio AT6, consumo urbano alto e bateria fraca.',
    '{"displacementCc":1995,"powerHp":166,"torqueKgfm":20.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":410}'::jsonb,
    '{"pros":["Acabamento interno refinado, conforto e boa lista de equipamentos","Forte presença de mercado e grande oferta de exemplares","Dirigibilidade segura e ótima estabilidade rodoviária"],"cons":["Alerta clássico do trocador de calor do câmbio automático AT6","Consumo urbano alto e desempenho contido na gasolina","Bateria e eletrônica sensíveis a baixa voltagem"]}'::jsonb,
    '{"urbanKmL":6.8,"highwayKmL":9.8,"notes":"Média real com gasolina; prefira unidades com trocador de calor revisado."}'::jsonb,
    '["URBANO","ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0092-0000-0000-000000000001', '33333333-3333-3333-3333-333333333092', 'Vazamento interno no trocador de calor do câmbio AT6', 'Mistura fluido de transmissão e arrefecimento com reparo muito caro.', 'CRITICAL', 0.74, 11500.00, 56),
('44444444-0092-0000-0000-000000000002', '33333333-3333-3333-3333-333333333092', 'Descarga prematura de bateria e alertas elétricos', 'Sistema start-stop e sensores geram falhas diversas com bateria cansada.', 'MEDIUM', 0.62, 1200.00, 34),
('44444444-0092-0000-0000-000000000003', '33333333-3333-3333-3333-333333333092', 'Desgaste de coxins, bieletas e bomba de óleo', 'Atenção a ruídos secos na suspensão e histórico de troca de óleo.', 'MEDIUM', 0.50, 1450.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0092-0000-0000-000000000001', '33333333-3333-3333-3333-333333333092', 'CAMBIO', 'Inspecionar reservatório de arrefecimento e nota do trocador', 'Qualquer sinal de óleo no líquido de arrefecimento é alerta vermelho imediato.', 'ESSENTIAL', 1),
('55555555-0092-0000-0000-000000000002', '33333333-3333-3333-3333-333333333092', 'ELETRICA', 'Testar bateria AGM, painel digital, sensores e start-stop', 'Bateria antiga costuma causar falsos alertas de freio e injeção.', 'ESSENTIAL', 2),
('55555555-0092-0000-0000-000000000003', '33333333-3333-3333-3333-333333333092', 'SUSPENSAO_FREIOS', 'Testar em lombadas e checar desgaste de pneus traseiros', 'Ruídos nos coxins e bieletas são fáceis de identificar no test-drive.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333092', 4410.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":280.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Mopar"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":230.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":310.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1380.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1650.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":560.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333092', '017048-8', 'dezembro de 2026', 2019, 98400.00, 88600.00, 94500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0092-0000-0000-000000000001', '33333333-3333-3333-3333-333333333092', 'Dono de Longitude 2019', 'YouTube', 'https://www.youtube.com/watch?v=OulOmQ2Hc4E', 8.4, 'Acabamento e conforto de outro nível para a faixa de preço. Coloquei trocador de calor reforçado e rodo em paz.', 59, NOW() - INTERVAL '8 days'),
('66666666-0092-0000-0000-000000000002', '33333333-3333-3333-3333-333333333092', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Jeep%20Compass%20Sport%20/%20Longitude%202.0%20Tigershark%20Flex%20AT6&restrict_sr=1', 7.8, 'Bebe bem na cidade e pede atenção na bateria e no câmbio, mas a família adora viajar nele.', 41, NOW() - INTERVAL '16 days'),
('66666666-0092-0000-0000-000000000003', '33333333-3333-3333-3333-333333333092', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.9, 'SUV excelente se você fizer a lição de casa na pré-compra.', 29, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0092-0000-0000-000000000001', '33333333-3333-3333-3333-333333333092', 'OulOmQ2Hc4E', 'Meu Carro LifeStyle', 'NÃO RECOMENDO? JEEP COMPASS! O SUV MUITO MAL FALADO que MUITA GENTE GOSTA! VALE A PENA? (avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Compass Sport / Longitude 2.0 Tigershark Flex AT6.', 'COM_RESSALVAS', 1),
('77777777-0092-0000-0000-000000000002', '33333333-3333-3333-3333-333333333092', 'DeWMbrw5uvE', 'Opinião Sincera', 'Jeep Compass Flex 2018 - Vale a pena uma versão usada do SUV médio mais vendido? Consumo, problemas', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Compass Sport / Longitude 2.0 Tigershark Flex AT6.', 'COM_RESSALVAS', 2),
('77777777-0092-0000-0000-000000000003', '33333333-3333-3333-3333-333333333092', 's66WzhTAuYk', 'Carros do Xenão', 'Jeep Compass Longitude Flex 2021 - Vale a pena? Pontos positivos e negativos. Problemas crônicos!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Compass Sport / Longitude 2.0 Tigershark Flex AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 93. Jeep Compass Longitude / Limited 2.0 Multijet Diesel AT9 4x4 (2017-2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333093', '22222222-2222-2222-2222-222222222263', 'compass-2-0-diesel-2019', 'Jeep Compass Longitude / Limited 2.0 Multijet Diesel AT9 4x4 (2017-2020)', 'Multijet 2.0 Turbo', 2017, 2020, 'AUTOMATIC', 'HIGH', 96, '/images/cars/compass-2-0-diesel-2019.jpg', 9.1,
    'A compra definitiva para quem ama o Compass e pega estrada com frequência! Motor 2.0 diesel de 170 cv com câmbio AT9 e tração 4x4 entrega autonomia gigante, ótimo torque e foge do trocador de calor do 2.0 Flex.',
    '{"displacementCc":1956,"powerHp":170,"torqueKgfm":35.7,"fuelType":"DIESEL","timingType":"TIMING_BELT","trunkCapacityLiters":410}'::jsonb,
    '{"pros":["Excelente economia e autonomia rodoviária","Tração 4x4 e câmbio AT9 confiável","Acabamento refinado e bem mais desempenho que o Flex"],"cons":["Revisões diesel, correia dentada e seguro mais caros","Uso exclusivamente urbano entope DPF e EGR","Bateria AGM custa caro na troca"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":13.6,"notes":"Média real com diesel S10; ótimo SUV médio estradeiro."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0093-0000-0000-000000000001', '33333333-3333-3333-3333-333333333093', 'Saturação do DPF e carbonização da válvula EGR', 'Quem só anda em trânsito travado costuma ter luz de regeneração acesa.', 'HIGH', 0.59, 3900.00, 32),
('44444444-0093-0000-0000-000000000002', '33333333-3333-3333-3333-333333333093', 'Correia dentada e bomba d''água com prazo rígido', 'Troca preventiva aos 120 mil km evita quebra grave de motor.', 'HIGH', 0.52, 3100.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0093-0000-0000-000000000001', '33333333-3333-3333-3333-333333333093', 'MOTOR_VAZAMENTOS', 'Checar scanner para DPF/EGR e histórico da correia dentada', 'Peça nota fiscal de serviços e confirme uso de óleo especificado.', 'ESSENTIAL', 1),
('55555555-0093-0000-0000-000000000002', '33333333-3333-3333-3333-333333333093', 'CAMBIO', 'Testar trocas do câmbio AT9 e modo 4WD Lock', 'Conduza em velocidade de estrada para checar suavidade.', 'ESSENTIAL', 2),
('55555555-0093-0000-0000-000000000003', '33333333-3333-3333-3333-333333333093', 'ELETRICA', 'Conferir saúde da bateria AGM e eletrônica embarcada', 'Teste multimídia, freio eletrônico e painel digital.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333093', 6940.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":470.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Mopar"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1320.0,"sampleSize":18,"trustedBrands":["Bosch","NGK"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":340.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1520.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2300.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":990.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333093', '017050-0', 'dezembro de 2026', 2019, 118500.00, 106700.00, 113800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0093-0000-0000-000000000001', '33333333-3333-3333-3333-333333333093', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=4VLVgk0xoLI', 9.3, 'Faz mais de 13 km/l na estrada com muito conforto e tração. Muito melhor que a Flex.', 47, NOW() - INTERVAL '8 days'),
('66666666-0093-0000-0000-000000000002', '33333333-3333-3333-3333-333333333093', 'Uso rodoviário', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Jeep%20Compass%20Longitude%20/%20Limited%202.0%20Multijet%20Diesel%20AT9%204x4&restrict_sr=1', 9.1, 'Se você roda bastante em rodovia, o diesel se paga em autonomia e tranquilidade.', 35, NOW() - INTERVAL '16 days'),
('66666666-0093-0000-0000-000000000003', '33333333-3333-3333-3333-333333333093', 'Proprietário Limited', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'SUV espetacular, só exige não negligenciar óleo nem correia.', 26, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0093-0000-0000-000000000001', '33333333-3333-3333-3333-333333333093', '4VLVgk0xoLI', 'Opinião Sincera', 'Jeep COMPASS Trailhawk: Ainda VALE a PENA diesel 4x4? Desempenho, consumo, problemas. Avaliação', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Compass Longitude / Limited 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 1),
('77777777-0093-0000-0000-000000000002', '33333333-3333-3333-3333-333333333093', 'aBnuwxiyfyk', 'Marcos Camargo - autos tv', 'COMPASS DIESEL usado 4x4: custo de manutenção e problemas comuns (2.0 Multijet e câmbio AT9)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Compass Longitude / Limited 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 2),
('77777777-0093-0000-0000-000000000003', '33333333-3333-3333-3333-333333333093', 'wH3_-dFsnbE', 'Opinião Sincera', 'Jeep Compass Longitude Diesel 4x4', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Compass Longitude / Limited 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 94. Captiva Sport 2.4 Ecotec AT6 (2011-2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333094', '22222222-2222-2222-2222-222222222264', 'captiva-2-4-ecotec-2013', 'Captiva Sport 2.4 Ecotec AT6 (2011-2015)', 'Ecotec 2.4 SIDI', 2011, 2015, 'AUTOMATIC', 'HIGH', 89, '/images/cars/captiva-2-4-ecotec-2013.jpg', 7.1,
    'O clássico ''SUV grande barato'' na OLX! Entrega espaço generoso, visual imponente e ótimo conforto por preço de carro popular. Porém, é essencial entrar ciente dos riscos: câmbio automático 6T45 frágil, injeção direta sensível e consumo alto.',
    '{"displacementCc":2384,"powerHp":185,"torqueKgfm":23.8,"fuelType":"GASOLINE","timingType":"TIMING_CHAIN","trunkCapacityLiters":430}'::jsonb,
    '{"pros":["Preço muito baixo pelo porte, conforto e nível de equipamentos","Bom espaço interno e isolamento acústico agradável","Visual envelheceu bem e boa segurança para a época"],"cons":["Câmbio automático 6T45 com histórico frequente de quebra cara","Injeção direta sensível à gasolina ruim e consumo elevado","Peças de acabamento e carroceria mais caras e raras"]}'::jsonb,
    '{"urbanKmL":6.4,"highwayKmL":9.4,"notes":"Média real com gasolina; só compre após avaliação de câmbio especializado."}'::jsonb,
    '["FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0094-0000-0000-000000000001', '33333333-3333-3333-3333-333333333094', 'Quebra do câmbio automático 6T45 (anel trava / corpo)', 'Trancos, patinação ou perda da ré podem gerar reparo muito alto.', 'CRITICAL', 0.78, 13000.00, 52),
('44444444-0094-0000-0000-000000000002', '33333333-3333-3333-3333-333333333094', 'Falha na bomba de alta pressão e injeção direta SIDI', 'Marcha lenta irregular ou dificuldade na partida com gasolina ruim.', 'HIGH', 0.61, 4600.00, 29),
('44444444-0094-0000-0000-000000000003', '33333333-3333-3333-3333-333333333094', 'Vazamento de óleo e corrente/variadores de fase', 'Barulho metálico a frio indica desgaste nos guias da corrente.', 'HIGH', 0.52, 3400.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0094-0000-0000-000000000001', '33333333-3333-3333-3333-333333333094', 'CAMBIO', 'Testar câmbio 6T45 frio e quente com atenção a trancos', 'Engate D e R várias vezes; pergunte se o câmbio já foi retificado.', 'ESSENTIAL', 1),
('55555555-0094-0000-0000-000000000002', '33333333-3333-3333-3333-333333333094', 'MOTOR_VAZAMENTOS', 'Ouvir corrente na partida a frio e checar bomba de alta', 'Scanner ajuda a detectar códigos de pressão de combustível e fase.', 'ESSENTIAL', 2),
('55555555-0094-0000-0000-000000000003', '33333333-3333-3333-3333-333333333094', 'SUSPENSAO_FREIOS', 'Inspecionar vazamento na caixa de direção e buchas', 'Peças pesadas e caras exigem inspeção no elevador.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333094', 5000.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":310.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":320.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":320.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1480.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1950.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":620.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333094', '004357-5', 'dezembro de 2026', 2013, 47900.00, 42100.00, 45900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0094-0000-0000-000000000001', '33333333-3333-3333-3333-333333333094', 'Dono ciente dos riscos', 'YouTube', 'https://www.youtube.com/watch?v=DYHNg5Gc6Pg', 7.6, 'Carro maravilhoso pelo preço de um hatch 1.0 velho, mas separe 10 mil de reserva pro câmbio se não tiver sido feito.', 51, NOW() - INTERVAL '8 days'),
('66666666-0094-0000-0000-000000000002', '33333333-3333-3333-3333-333333333094', 'Alerta de compra', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Captiva%20Sport%202.4%20Ecotec%20AT6&restrict_sr=1', 6.5, 'Muito confortável, mas não é carro para quem está no limite do orçamento. Câmbio 6T45 não perdoa.', 42, NOW() - INTERVAL '16 days'),
('66666666-0094-0000-0000-000000000003', '33333333-3333-3333-3333-333333333094', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.2, 'A minha já tinha o câmbio refeito e foi só alegria; sem histórico é loteria.', 27, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0094-0000-0000-000000000001', '33333333-3333-3333-3333-333333333094', 'DYHNg5Gc6Pg', 'Carro Chefe', 'Avaliação Chevrolet Captiva 2.4 ecotec - um SUV de luxo por preço de popular!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Captiva Sport 2.4 Ecotec AT6.', 'CAUTELA', 1),
('77777777-0094-0000-0000-000000000002', '33333333-3333-3333-3333-333333333094', 'pGEIt7AncZw', 'Opinião Sincera', 'Chevrolet Captiva Sport - Vale a pena? Dá muito problema? Bebe muito? Tudo o que você precisa saber', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Captiva Sport 2.4 Ecotec AT6.', 'CAUTELA', 2),
('77777777-0094-0000-0000-000000000003', '33333333-3333-3333-3333-333333333094', 'koT4hc3hnuE', 'Carros do Xenão', 'Comprei um Chevrolet Captiva 2014, sou louco? #carrosdoxenao', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Captiva Sport 2.4 Ecotec AT6.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 95. Hyundai ix35 2.0 16V Flex AT6 (2014-2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333095', '22222222-2222-2222-2222-222222222265', 'ix35-2-0-flex-2016', 'Hyundai ix35 2.0 16V Flex AT6 (2014-2018)', 'Nu 2.0 16V', 2014, 2018, 'AUTOMATIC', 'MEDIUM', 93, '/images/cars/ix35-2-0-flex-2016.jpg', 9.0,
    'Um dos SUVs médios usados mais equilibrados e confiáveis do Brasil! Mecânica robusta com corrente de comando, câmbio automático confiável, amplo espaço familiar e ótimo custo de manutenção para a categoria.',
    '{"displacementCc":1999,"powerHp":167,"torqueKgfm":20.6,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":465}'::jsonb,
    '{"pros":["Excelente confiabilidade mecânica de motor e câmbio AT6","Ótimo espaço interno e porta-malas amplo (465L)","Manutenção previsível e boa liquidez de revenda"],"cons":["Consumo urbano moderado a alto","Desempenho progressivo sem apelo esportivo","Acabamento interno com bastante plástico rígido"]}'::jsonb,
    '{"urbanKmL":7.5,"highwayKmL":10.6,"notes":"Média real com gasolina; excelente opção familiar racional."}'::jsonb,
    '["URBANO","ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0095-0000-0000-000000000001', '33333333-3333-3333-3333-333333333095', 'Folga em bieletas, buchas de bandeja e coxins', 'Ruídos leves na suspensão aparecem em piso irregular após 70 mil km.', 'LOW', 0.56, 980.00, 27),
('44444444-0095-0000-0000-000000000002', '33333333-3333-3333-3333-333333333095', 'Rangido ou folga na coluna de direção elétrica', 'Acoplamento elástico da coluna é peça barata e conhecida.', 'LOW', 0.49, 450.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0095-0000-0000-000000000001', '33333333-3333-3333-3333-333333333095', 'MOTOR_VAZAMENTOS', 'Ouvir motor Nu 2.0 a frio e checar aditivo', 'Procure ruídos metálicos de tuchos ou corrente em unidades descuidadas.', 'ESSENTIAL', 1),
('55555555-0095-0000-0000-000000000002', '33333333-3333-3333-3333-333333333095', 'SUSPENSAO_FREIOS', 'Testar direção elétrica e suspensão em calçamento', 'Gire o volante parado ouvindo estalos leves na coluna.', 'ESSENTIAL', 2),
('55555555-0095-0000-0000-000000000003', '33333333-3333-3333-3333-333333333095', 'CAMBIO', 'Avaliar trocas suaves do automático de 6 marchas', 'Trocas devem ocorrer sem hesitação.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333095', 3770.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":240.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Mobis"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":220.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":260.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1180.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1380.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":490.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333095', '015075-4', 'dezembro de 2026', 2016, 73800.00, 66400.00, 70800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0095-0000-0000-000000000001', '33333333-3333-3333-3333-333333333095', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=BqoX-MN5JdY', 9.2, 'Zero dor de cabeça. Espaçoso, confortável e bem mais barato de manter que SUVs médios europeus.', 44, NOW() - INTERVAL '8 days'),
('66666666-0095-0000-0000-000000000002', '33333333-3333-3333-3333-333333333095', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Hyundai%20ix35%202.0%2016V%20Flex%20AT6&restrict_sr=1', 9.0, 'Compra racional perfeita até 75 mil. Não emociona mas também não dá prejuízo.', 31, NOW() - INTERVAL '16 days'),
('66666666-0095-0000-0000-000000000003', '33333333-3333-3333-3333-333333333095', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Mecânica confiável e excelente porta-malas para viagens.', 23, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0095-0000-0000-000000000001', '33333333-3333-3333-3333-333333333095', 'BqoX-MN5JdY', 'Carro Chefe', 'Avaliação Hyundai IX35 2019 - O MELHOR SUV DO MUNDO POR VÁRIOS ANOS E NÃO FOI A TOA!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hyundai ix35 2.0 16V Flex AT6.', 'RECOMENDADO', 1),
('77777777-0095-0000-0000-000000000002', '33333333-3333-3333-3333-333333333095', 'hKltZ58Ij8s', 'Carro Chefe', 'Avaliação Hyundai Ix35 2011 2.0 tração integral - PQ TODO MUNDO GOSTA DESSE SUV?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hyundai ix35 2.0 16V Flex AT6.', 'RECOMENDADO', 2),
('77777777-0095-0000-0000-000000000003', '33333333-3333-3333-3333-333333333095', 'aTDKdAzYCuI', 'Meu Carro LifeStyle', 'SUV DE VERDADE MUITO CONFIÁVEL mas TEM UM PROBLEMA: HYUNDAI IX35! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hyundai ix35 2.0 16V Flex AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 96. Hyundai Tucson GLS 2.0 16V Flex AT4 (2012-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333096', '22222222-2222-2222-2222-222222222266', 'tucson-2-0-at-2014', 'Hyundai Tucson GLS 2.0 16V Flex AT4 (2012-2016)', 'Beta II 2.0 16V', 2012, 2016, 'AUTOMATIC', 'MEDIUM', 91, '/images/cars/tucson-2-0-at-2014.jpg', 8.6,
    'Clássico ''tanque de guerra'' para quem busca SUV familiar gastando menos de R$ 50 mil! Mecânica muito simples, peças fáceis e ótima durabilidade. O único ponto fraco real é o consumo elevado por causa do câmbio de 4 marchas.',
    '{"displacementCc":1975,"powerHp":146,"torqueKgfm":19.7,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":528}'::jsonb,
    '{"pros":["Mecânica simples, robusta e muito confiável","Porta-malas gigante (528L) e ótima posição de dirigir","Excelente custo-benefício abaixo dos R$ 50 mil"],"cons":["Consumo muito elevado na cidade e em estradas rápidas","Câmbio automático de apenas 4 marchas","Visual e multimídia datados"]}'::jsonb,
    '{"urbanKmL":6.2,"highwayKmL":8.8,"notes":"Média real com gasolina; ideal para famílias que rodam pouco."}'::jsonb,
    '["URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0096-0000-0000-000000000001', '33333333-3333-3333-3333-333333333096', 'Vazamento na tampa de válvulas e coxins do motor', 'Fácil de resolver na oficina independente com custo baixo.', 'LOW', 0.58, 620.00, 29),
('44444444-0096-0000-0000-000000000002', '33333333-3333-3333-3333-333333333096', 'Desgaste de buchas traseiras e amortecedores', 'SUV pesado costuma pedir revisão de suspensão acima de 90 mil km.', 'MEDIUM', 0.54, 1180.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0096-0000-0000-000000000001', '33333333-3333-3333-3333-333333333096', 'MOTOR_VAZAMENTOS', 'Confirmar data da última troca da correia dentada', 'Troca preventiva do kit evita risco de quebra cara.', 'ESSENTIAL', 1),
('55555555-0096-0000-0000-000000000002', '33333333-3333-3333-3333-333333333096', 'CAMBIO', 'Testar câmbio AT4 em subidas e reduções', 'Caixa é bem confiável desde que o óleo tenha sido cuidado.', 'ESSENTIAL', 2),
('55555555-0096-0000-0000-000000000003', '33333333-3333-3333-3333-333333333096', 'SUSPENSAO_FREIOS', 'Inspecionar buchas traseiras e desgaste irregular de pneus', 'Verifique ruídos em piso irregular.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333096', 3595.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":210.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":195.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":240.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1090.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1280.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":580.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333096', '015058-4', 'dezembro de 2026', 2014, 48200.00, 42400.00, 46200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0096-0000-0000-000000000001', '33333333-3333-3333-3333-333333333096', 'Dono há 5 anos', 'YouTube', 'https://www.youtube.com/watch?v=QV2YNEK5UIc', 8.9, 'Bebe igual carro V6 mas não quebra nunca. Para família e cidade curta, é achado.', 43, NOW() - INTERVAL '8 days'),
('66666666-0096-0000-0000-000000000002', '33333333-3333-3333-3333-333333333096', 'Orçamento até 50k', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Hyundai%20Tucson%20GLS%202.0%2016V%20Flex%20AT4&restrict_sr=1', 8.4, 'Melhor opção barata de SUV automático confiável, desde que você rode pouco por mês.', 30, NOW() - INTERVAL '16 days'),
('66666666-0096-0000-0000-000000000003', '33333333-3333-3333-3333-333333333096', 'Proprietário GLS', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Porta-malas enorme e mecânica simples que qualquer oficina resolve.', 22, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0096-0000-0000-000000000001', '33333333-3333-3333-3333-333333333096', 'QV2YNEK5UIc', 'Carro Chefe', 'Avaliação Hyundai Tucson 2.0 2012 automática - SUV usados 2019', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hyundai Tucson GLS 2.0 16V Flex AT4.', 'RECOMENDADO', 1),
('77777777-0096-0000-0000-000000000002', '33333333-3333-3333-3333-333333333096', 'g8bSzHHAAQE', 'Meu Carro LifeStyle', 'HYUNDAI TUCSON - EXCELENTE SUV que PODE TE DECEPCIONAR! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hyundai Tucson GLS 2.0 16V Flex AT4.', 'COM_RESSALVAS', 2),
('77777777-0096-0000-0000-000000000003', '33333333-3333-3333-3333-333333333096', 'HCqIi7-XQig', 'Opinião Sincera', 'Hyundai Tucson - História, detalhes, números...', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Hyundai Tucson GLS 2.0 16V Flex AT4.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 97. Honda CR-V LX / EXL 2.0 i-VTEC AT5 (2012-2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333097', '22222222-2222-2222-2222-222222222267', 'cr-v-2-0-at-2014', 'Honda CR-V LX / EXL 2.0 i-VTEC AT5 (2012-2015)', 'R20A 2.0 i-VTEC', 2012, 2015, 'AUTOMATIC', 'MEDIUM', 92, '/images/cars/cr-v-2-0-at-2014.jpg', 9.3,
    'Uma das referências máximas em confiabilidade, espaço e durabilidade entre SUVs médios usados! Motor 2.0 i-VTEC com corrente de comando e câmbio automático de 5 marchas dificilmente dão dor de cabeça quando mantidos corretamente.',
    '{"displacementCc":1997,"powerHp":155,"torqueKgfm":19.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":589}'::jsonb,
    '{"pros":["Confiabilidade mecânica exemplar da Honda","Espaço interno enorme e porta-malas de 589L","Ótima liquidez e conforto rodoviário para família"],"cons":["Desempenho modesto carregado em serra","Seguro e peças de lataria/acabamento mais caros","Consumo urbano apenas razoável"]}'::jsonb,
    '{"urbanKmL":8.0,"highwayKmL":11.2,"notes":"Média real com gasolina; manutenção preventiva barata para o porte."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0097-0000-0000-000000000001', '33333333-3333-3333-3333-333333333097', 'Desgaste de coxim hidráulico do motor e buchas de suspensão', 'Vibração parada no semáforo indica coxim direito cansado.', 'LOW', 0.51, 950.00, 22),
('44444444-0097-0000-0000-000000000002', '33333333-3333-3333-3333-333333333097', 'Compressor do ar-condicionado em unidades muito rodadas', 'Teste a refrigeração em marcha lenta durante a visita.', 'MEDIUM', 0.39, 1900.00, 15)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0097-0000-0000-000000000001', '33333333-3333-3333-3333-333333333097', 'MOTOR_VAZAMENTOS', 'Avaliar coxins e histórico de óleo do motor e câmbio', 'Peça comprovante de uso de fluido Honda DW-1 no câmbio.', 'ESSENTIAL', 1),
('55555555-0097-0000-0000-000000000002', '33333333-3333-3333-3333-333333333097', 'SUSPENSAO_FREIOS', 'Testar amortecedores e folgas em direção elétrica', 'Procure ruídos em valetas e lombadas.', 'ESSENTIAL', 2),
('55555555-0097-0000-0000-000000000003', '33333333-3333-3333-3333-333333333097', 'ELETRICA', 'Testar ar-condicionado dual zone e câmera de ré', 'Confirme funcionamento de todos os comandos no volante.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333097', 4070.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":260.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Honda"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":240.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":280.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1320.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1450.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":520.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333097', '014072-4', 'dezembro de 2026', 2014, 81900.00, 73700.00, 78600.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0097-0000-0000-000000000001', '33333333-3333-3333-3333-333333333097', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=xivHyHCB34E', 9.5, 'SUV para comprar e ficar tranquilo por anos. Espaço de sobra para família e manutenção previsível.', 49, NOW() - INTERVAL '8 days'),
('66666666-0097-0000-0000-000000000002', '33333333-3333-3333-3333-333333333097', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Honda%20CR-V%20LX%20/%20EXL%202.0%20i-VTEC%20AT5&restrict_sr=1', 9.2, 'Prefiro muito mais um CR-V bem cuidado que um compacto 0km pelado. Outro nível.', 35, NOW() - INTERVAL '16 days'),
('66666666-0097-0000-0000-000000000003', '33333333-3333-3333-3333-333333333097', 'Proprietário EXL', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 9.2, 'Só óleo, filtro e pneus. Confiabilidade acima da média.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0097-0000-0000-000000000001', '33333333-3333-3333-3333-333333333097', 'xivHyHCB34E', 'Carro Chefe', 'AINDA VALE A PENA UM HONDA CR-V 2011 EM 2026? Avaliação Honda Cr-V', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Honda CR-V LX / EXL 2.0 i-VTEC AT5.', 'RECOMENDADO', 1),
('77777777-0097-0000-0000-000000000002', '33333333-3333-3333-3333-333333333097', '97V8ZLq0AFo', 'Opinião Sincera', 'Honda CR-V 2014 - SUV grande para a família e BARATO. Consumo, problemas, detalhes. Ainda vale hoje?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Honda CR-V LX / EXL 2.0 i-VTEC AT5.', 'RECOMENDADO', 2),
('77777777-0097-0000-0000-000000000003', '33333333-3333-3333-3333-333333333097', 'pO3bYNAl2Tk', 'Opinião Sincera', 'Honda CR-V EXL 4x4 2015 - Detalhes, características, problemas, consumo, preço. Tudo sobre!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Honda CR-V LX / EXL 2.0 i-VTEC AT5.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 98. Toyota RAV4 2.0 16V CVT (2014-2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333098', '22222222-2222-2222-2222-222222222268', 'rav4-2-0-cvt-2015', 'Toyota RAV4 2.0 16V CVT (2014-2017)', '3ZR-FE 2.0 Dual VVT-i', 2014, 2017, 'CVT', 'MEDIUM', 90, '/images/cars/rav4-2-0-cvt-2015.jpg', 9.3,
    'SUV médio com a famosa tranquilidade Toyota! Acabamento superior aos compactos, amplo espaço traseiro e conjunto motor 2.0 + CVT extremamente confiável e econômico para o porte. Ideal para quem prioriza zero dor de cabeça.',
    '{"displacementCc":1987,"powerHp":145,"torqueKgfm":19.1,"fuelType":"GASOLINE","timingType":"TIMING_CHAIN","trunkCapacityLiters":547}'::jsonb,
    '{"pros":["Confiabilidade mecânica Toyota com baixíssimo índice de quebras","Amplo espaço interno e porta-malas de 547L","Consumo honesto na estrada graças ao CVT"],"cons":["Desempenho comportado, sem pegada esportiva","Peças de acabamento externo e lanternas caras","Somente gasolina e oferta menor no mercado usado"]}'::jsonb,
    '{"urbanKmL":8.8,"highwayKmL":11.8,"notes":"Média real com gasolina; excelente eficiência para SUV médio."}'::jsonb,
    '["URBANO","ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0098-0000-0000-000000000001', '33333333-3333-3333-3333-333333333098', 'Troca preventiva de fluido do CVT negligenciada', 'Embora muito durável, exige troca periódica do fluido especificado.', 'LOW', 0.35, 1100.00, 14),
('44444444-0098-0000-0000-000000000002', '33333333-3333-3333-3333-333333333098', 'Desgaste natural de buchas e bieletas dianteiras', 'Inspecionar em piso irregular em carros acima de 80 mil km.', 'LOW', 0.42, 920.00, 16)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0098-0000-0000-000000000001', '33333333-3333-3333-3333-333333333098', 'CAMBIO', 'Verificar suavidade do CVT e histórico de troca do fluido', 'Aceleração deve ser linear sem solavancos ou zumbidos.', 'ESSENTIAL', 1),
('55555555-0098-0000-0000-000000000002', '33333333-3333-3333-3333-333333333098', 'CARROCERIA_DOC', 'Inspecionar faróis, lanternas e para-choques', 'Peças de carroceria importadas têm custo elevado.', 'ESSENTIAL', 2),
('55555555-0098-0000-0000-000000000003', '33333333-3333-3333-3333-333333333098', 'SUSPENSAO_FREIOS', 'Testar amortecedores e folga de direção em lombadas', 'Avalie estabilidade e alinhamento em estrada.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333098', 4235.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":275.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Denso"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":260.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":290.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1380.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1520.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":510.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333098', '002124-5', 'dezembro de 2026', 2015, 92400.00, 83200.00, 88700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0098-0000-0000-000000000001', '33333333-3333-3333-3333-333333333098', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=4uP5LYw5NGU', 9.4, 'Conforto e paz de espírito total. Mecânica simples e ótimo consumo na rodovia.', 39, NOW() - INTERVAL '8 days'),
('66666666-0098-0000-0000-000000000002', '33333333-3333-3333-3333-333333333098', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Toyota%20RAV4%202.0%2016V%20CVT&restrict_sr=1', 9.3, 'Não dá susto nenhum. Se encontrar unidade revisada, pode abraçar.', 28, NOW() - INTERVAL '16 days'),
('66666666-0098-0000-0000-000000000003', '33333333-3333-3333-3333-333333333098', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 9.1, 'Acabamento sólido e zero ruídos internos mesmo depois de 100 mil km.', 20, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0098-0000-0000-000000000001', '33333333-3333-3333-3333-333333333098', '4uP5LYw5NGU', 'Carro Chefe', 'Avaliação Toyota RAV4 4x4 2015 - O VERDADEIRO COROLLA CROSS! NÃO COMPRE RENEGADE FLEX SEM VER ELE', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toyota RAV4 2.0 16V CVT.', 'RECOMENDADO', 1),
('77777777-0098-0000-0000-000000000002', '33333333-3333-3333-3333-333333333098', 'RaFHWkinaYM', 'Meu Carro LifeStyle', 'TOYOTA RAV4 - SUV CASCA GROSSA mas PODE DECEPCIONAR! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toyota RAV4 2.0 16V CVT.', 'RECOMENDADO', 2),
('77777777-0098-0000-0000-000000000003', '33333333-3333-3333-3333-333333333098', 'DiaaVjn5ZaI', 'Opinião Sincera', 'Teste Toyota RAV4 na prática! Consumo, desempenho, espaço para malas na viagem com a família', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Toyota RAV4 2.0 16V CVT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 99. Kia Sportage LX / EX 2.0 16V Flex AT6 (2014-2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333099', '22222222-2222-2222-2222-222222222269', 'sportage-2-0-flex-2016', 'Kia Sportage LX / EX 2.0 16V Flex AT6 (2014-2017)', 'Nu 2.0 16V', 2014, 2017, 'AUTOMATIC', 'MEDIUM', 90, '/images/cars/sportage-2-0-flex-2016.jpg', 9.0,
    'Irmão mecânico do Hyundai ix35 com visual mais marcante e acabamento levemente mais caprichado! Usa o mesmo confiável motor 2.0 Nu com corrente de comando e câmbio AT6 robusto, entregando ótimo valor nos usados.',
    '{"displacementCc":1999,"powerHp":178,"torqueKgfm":21.8,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":564}'::jsonb,
    '{"pros":["Design que envelheceu muito bem e ótima ergonomia","Conjunto mecânico confiável compartilhado com o ix35","Excelente espaço interno e porta-malas generoso"],"cons":["Peças de acabamento externo Kia são mais caras que Hyundai","Consumo urbano moderado a alto","Revenda ligeiramente mais lenta fora das capitais"]}'::jsonb,
    '{"urbanKmL":7.4,"highwayKmL":10.5,"notes":"Média real com gasolina; ótima alternativa ao ix35."}'::jsonb,
    '["URBANO","ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0099-0000-0000-000000000001', '33333333-3333-3333-3333-333333333099', 'Desgaste de buchas, bieletas e amortecedores', 'Suspensão firme sofre em ruas esburacadas.', 'LOW', 0.54, 1020.00, 23),
('44444444-0099-0000-0000-000000000002', '33333333-3333-3333-3333-333333333099', 'Acoplamento da coluna de direção elétrica', 'Estalos ao esterçar são resolvidos com peça simples.', 'LOW', 0.46, 460.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0099-0000-0000-000000000001', '33333333-3333-3333-3333-333333333099', 'CARROCERIA_DOC', 'Inspecionar faróis, lanternas e teto panorâmico (EX)', 'Acabamento externo Kia é caro; verifique histórico de batidas.', 'ESSENTIAL', 1),
('55555555-0099-0000-0000-000000000002', '33333333-3333-3333-3333-333333333099', 'MOTOR_VAZAMENTOS', 'Ouvir motor Nu 2.0 a frio e conferir aditivo', 'Procure funcionamento suave e sem vazamentos.', 'ESSENTIAL', 2),
('55555555-0099-0000-0000-000000000003', '33333333-3333-3333-3333-333333333099', 'SUSPENSAO_FREIOS', 'Testar direção elétrica e suspensão em piso irregular', 'Confira ruídos e alinhamento.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333099', 3845.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":245.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Mobis"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":225.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":265.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1210.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1400.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":500.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333099', '018082-3', 'dezembro de 2026', 2016, 76900.00, 69200.00, 73800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0099-0000-0000-000000000001', '33333333-3333-3333-3333-333333333099', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=dNLEzz3vQMk', 9.1, 'Visual ainda chama atenção e compartilha a mecânica tanque de guerra do ix35.', 36, NOW() - INTERVAL '8 days'),
('66666666-0099-0000-0000-000000000002', '33333333-3333-3333-3333-333333333099', 'Comparativo ix35', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Kia%20Sportage%20LX%20/%20EX%202.0%2016V%20Flex%20AT6&restrict_sr=1', 9.0, 'Normalmente mais bonito e bem equipado que o ix35 pelo mesmo preço. Só cuide do seguro.', 27, NOW() - INTERVAL '16 days'),
('66666666-0099-0000-0000-000000000003', '33333333-3333-3333-3333-333333333099', 'Proprietário EX', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Super confortável em viagens e manutenção tranquila.', 19, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0099-0000-0000-000000000001', '33333333-3333-3333-3333-333333333099', 'dNLEzz3vQMk', 'Carro Chefe', 'Avaliação KIA SPORTAGE 2015 - O MELHOR SUV QUE TEM E MAIS BARATO QUE CITROEN C3', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Kia Sportage LX / EX 2.0 16V Flex AT6.', 'RECOMENDADO', 1),
('77777777-0099-0000-0000-000000000002', '33333333-3333-3333-3333-333333333099', 'lZYxstnOCec', 'Opinião Sincera', 'Kia Sportage LX 2015 - Um SUV Bom, Bonito e Barato! Preço, consumo, problemas e todos os detalhes', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Kia Sportage LX / EX 2.0 16V Flex AT6.', 'RECOMENDADO', 2),
('77777777-0099-0000-0000-000000000003', '33333333-3333-3333-3333-333333333099', '59tbKsqi098', 'Generoso TV', 'MAIS BARATO e MELHOR que TUCSON? O SUV com 2 TETOS SOLARES e MUITO LUXO😱 Kia Sportage', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Kia Sportage LX / EX 2.0 16V Flex AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 100. Mitsubishi ASX 2.0 16V CVT (2014-2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333100', '22222222-2222-2222-2222-222222222270', 'asx-2-0-cvt-2016', 'Mitsubishi ASX 2.0 16V CVT (2014-2018)', '4B11 2.0 MIVEC', 2014, 2018, 'CVT', 'MEDIUM', 89, '/images/cars/asx-2-0-cvt-2016.jpg', 8.7,
    'SUV robusto, ágil na cidade e de mecânica durável com motor 2.0 MIVEC (corrente de comando). Pede atenção especial ao histórico de troca do fluido do câmbio CVT e a possíveis ruídos internos de acabamento.',
    '{"displacementCc":1998,"powerHp":160,"torqueKgfm":20.1,"fuelType":"GASOLINE","timingType":"TIMING_CHAIN","trunkCapacityLiters":409}'::jsonb,
    '{"pros":["Conjunto mecânico robusto e durável (4B11 com corrente)","Ótima dirigibilidade e estabilidade em curvas","Preço competitivo frente a HR-V e Creta usados"],"cons":["Câmbio CVT pode aquecer se o fluido estiver vencido","Acabamento interno simples com ruídos plásticos","Consumo urbano apenas mediano e peças Mitsubishi mais caras"]}'::jsonb,
    '{"urbanKmL":8.1,"highwayKmL":11.2,"notes":"Média real com gasolina; prefira unidades 2015+ com radiador de CVT."}'::jsonb,
    '["URBANO","ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0100-0000-0000-000000000001', '33333333-3333-3333-3333-333333333100', 'Superaquecimento do CVT por falta de troca de fluido', 'Algumas unidades mais antigas sem radiador extra sentem em serra forte.', 'HIGH', 0.56, 4800.00, 26),
('44444444-0100-0000-0000-000000000002', '33333333-3333-3333-3333-333333333100', 'Desgaste de coxins e barulhos internos de plástico', 'Incomoda mais no conforto acústico que na mecânica.', 'LOW', 0.53, 880.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0100-0000-0000-000000000001', '33333333-3333-3333-3333-333333333100', 'CAMBIO', 'Verificar histórico de fluido CVT e presença de radiador', 'Teste em ladeira prolongada atento a avisos no painel.', 'ESSENTIAL', 1),
('55555555-0100-0000-0000-000000000002', '33333333-3333-3333-3333-333333333100', 'SUSPENSAO_FREIOS', 'Inspecionar amortecedores, bieletas e buchas traseiras', 'Conforto rígido sofre mais em buracos.', 'ESSENTIAL', 2),
('55555555-0100-0000-0000-000000000003', '33333333-3333-3333-3333-333333333100', 'MOTOR_VAZAMENTOS', 'Checar marcha lenta e vazamentos na tampa de válvulas', 'Motor 4B11 deve girar liso e silencioso.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333100', 4195.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":275.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Nippon"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":250.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":290.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1340.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1520.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":520.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333100', '022114-7', 'dezembro de 2026', 2016, 71500.00, 64400.00, 68600.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0100-0000-0000-000000000001', '33333333-3333-3333-3333-333333333100', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=fnxA65nKvQs', 8.9, 'Excelente carro de dirigir e muito robusto. Trocando o fluido do CVT em dia, é tranquilidade.', 37, NOW() - INTERVAL '8 days'),
('66666666-0100-0000-0000-000000000002', '33333333-3333-3333-3333-333333333100', 'Uso urbano e estrada', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Mitsubishi%20ASX%202.0%2016V%20CVT&restrict_sr=1', 8.6, 'Bom achado na casa dos 70 mil com motor 2.0 confiável e preço mais justo que Honda.', 25, NOW() - INTERVAL '16 days'),
('66666666-0100-0000-0000-000000000003', '33333333-3333-3333-3333-333333333100', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Acabamento simples mas mecânica muito honesta.', 18, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0100-0000-0000-000000000001', '33333333-3333-3333-3333-333333333100', 'fnxA65nKvQs', 'Carro Chefe', 'Avaliação Mitsubishi ASX 2019 4x4 - SUV raiz com preço de SUV de shopping', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Mitsubishi ASX 2.0 16V CVT.', 'RECOMENDADO', 1),
('77777777-0100-0000-0000-000000000002', '33333333-3333-3333-3333-333333333100', 'WUS3cJXI8f8', 'Meu Carro LifeStyle', 'O SUV BRUTO e ESQUECIDO que AGORA TODO MUNDO QUER? MITSUBISH ASX! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Mitsubishi ASX 2.0 16V CVT.', 'COM_RESSALVAS', 2),
('77777777-0100-0000-0000-000000000003', '33333333-3333-3333-3333-333333333100', 'vV820peHSaU', 'Opinião Sincera', 'Mitsubishi ASX- Vale a pena? Detalhes, características, consumo, preço, problemas história do modelo', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Mitsubishi ASX 2.0 16V CVT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 101. T-Cross Sense / Comfortline 1.0 200 TSI AT6 (2020-2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333101', '22222222-2222-2222-2222-222222222271', 't-cross-200-tsi-2021', 'T-Cross Sense / Comfortline 1.0 200 TSI AT6 (2020-2022)', 'EA211 1.0 200 TSI', 2020, 2022, 'AUTOMATIC', 'MEDIUM', 97, '/images/cars/t-cross-200-tsi-2021.jpg', 9.1,
    'Um dos seminovos mais procurados do Brasil! Une o ótimo motor 1.0 turbo EA211 (bom desempenho e baixo consumo) ao câmbio automático Aisin confiável e excelente espaço traseiro. Atenção a acabamento simples e histórico de locadora.',
    '{"displacementCc":999,"powerHp":128,"torqueKgfm":20.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":373}'::jsonb,
    '{"pros":["Ótimo desempenho e consumo do conjunto 200 TSI + AT6","Excelente entre-eixos e espaço para quem vai atrás","Alta liquidez de revenda e bom pacote de segurança"],"cons":["Muito plástico rígido no acabamento interno","Porta-malas apenas mediano (373L)","Muitas unidades ex-locadora no mercado (exige cautelar)"]}'::jsonb,
    '{"urbanKmL":10.6,"highwayKmL":14.0,"notes":"Média real excelente com gasolina em uso misto."}'::jsonb,
    '["URBANO","ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0101-0000-0000-000000000001', '33333333-3333-3333-3333-333333333101', 'Desgaste de discos/pastilhas e ruídos internos de acabamento', 'Barulhos no painel e portas são reclamação frequente de donos.', 'LOW', 0.56, 650.00, 29),
('44444444-0101-0000-0000-000000000002', '33333333-3333-3333-3333-333333333101', 'Falha em bicos injetores ou bomba d''água/arrefecimento', 'Gasolina adulterada e atraso na troca de fluido afetam o TSI.', 'MEDIUM', 0.44, 1850.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0101-0000-0000-000000000001', '33333333-3333-3333-3333-333333333101', 'CARROCERIA_DOC', 'Checar histórico de locadora, frota ou aplicativo', 'Laudo cautelar e revisões carimbadas agregam muita segurança.', 'ESSENTIAL', 1),
('55555555-0101-0000-0000-000000000002', '33333333-3333-3333-3333-333333333101', 'MOTOR_VAZAMENTOS', 'Verificar vazamentos de arrefecimento e estado das bobinas', 'Peça histórico de óleo 508.88 especificado pela VW.', 'ESSENTIAL', 2),
('55555555-0101-0000-0000-000000000003', '33333333-3333-3333-3333-333333333101', 'CAMBIO', 'Testar respostas do AT6 em saídas e retomadas', 'Trocas devem ser rápidas e suaves.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333101', 4115.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":245.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Bosch"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":290.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":250.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1120.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1420.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":790.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333101', '005510-7', 'dezembro de 2026', 2021, 94900.00, 85400.00, 91100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0101-0000-0000-000000000001', '33333333-3333-3333-3333-333333333101', 'Dono há 2 anos', 'YouTube', 'https://www.youtube.com/watch?v=jQENHxJ-pKA', 9.2, 'Anda muito bem, gasta pouco e o espaço traseiro é excelente. Só o acabamento deixa a desejar.', 48, NOW() - INTERVAL '8 days'),
('66666666-0101-0000-0000-000000000002', '33333333-3333-3333-3333-333333333101', 'Uso diário', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=T-Cross%20Sense%20/%20Comfortline%201.0%20200%20TSI%20AT6&restrict_sr=1', 9.1, 'Um dos conjuntos mais redondos da categoria. Fuja apenas de unidade de locadora mal cuidada.', 34, NOW() - INTERVAL '16 days'),
('66666666-0101-0000-0000-000000000003', '33333333-3333-3333-3333-333333333101', 'Proprietário Comfortline', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Seguro honesto, boa revenda e mecânica muito bem resolvida.', 25, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0101-0000-0000-000000000001', '33333333-3333-3333-3333-333333333101', 'jQENHxJ-pKA', 'Carro Chefe', 'Avaliação NOVO T-Cross T200 2025 - O MELHOR 1.0 TURBO DO MERCADO DE SUV?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o T-Cross Sense / Comfortline 1.0 200 TSI AT6.', 'RECOMENDADO', 1),
('77777777-0101-0000-0000-000000000002', '33333333-3333-3333-3333-333333333101', 'dyPS-7XOW7U', 'Carro Chefe', 'T-CROSS TSI É MAIS BARATO DA LINHA E O PIOR NEGÓCIO POR 150 MIL - Avaliação T-CROSS TSI 2026', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o T-Cross Sense / Comfortline 1.0 200 TSI AT6.', 'RECOMENDADO', 2),
('77777777-0101-0000-0000-000000000003', '33333333-3333-3333-3333-333333333101', 'dDxSUeghNzs', 'Opinião Sincera', 'VW T Cross 200 TSI: SUV básico USADO vale a pena? Bom ou ruim? Preço, consumo, problemas, avaliação', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o T-Cross Sense / Comfortline 1.0 200 TSI AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 102. Nivus Comfortline / Highline 1.0 200 TSI AT6 (2021-2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333102', '22222222-2222-2222-2222-222222222272', 'nivus-200-tsi-2021', 'Nivus Comfortline / Highline 1.0 200 TSI AT6 (2021-2022)', 'EA211 1.0 200 TSI', 2021, 2022, 'AUTOMATIC', 'MEDIUM', 96, '/images/cars/nivus-200-tsi-2021.jpg', 9.2,
    'Visual cupê desejado, ótimo porta-malas (415L), multimídia VW Play e o consagrado conjunto 200 TSI + AT6. Excelente compra seminova, perdendo apenas em espaço traseiro para o T-Cross e no acabamento rígido.',
    '{"displacementCc":999,"powerHp":128,"torqueKgfm":20.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":415}'::jsonb,
    '{"pros":["Ótimo porta-malas (415L) e visual moderno","Motor 200 TSI econômico com câmbio AT6 confiável","Pacote tecnológico com ACC e VW Play na Highline"],"cons":["Espaço para pernas no banco traseiro mais apertado","Acabamento interno simples pelo preço cobrado","Cuidado com unidades de locadora e uso de combustível ruim"]}'::jsonb,
    '{"urbanKmL":10.9,"highwayKmL":14.4,"notes":"Aerodinâmica ajuda a render excelente consumo na rodovia."}'::jsonb,
    '["URBANO","ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0102-0000-0000-000000000001', '33333333-3333-3333-3333-333333333102', 'Travamentos ocasionais da central VW Play', 'Atualizações de software resolvem a maioria dos casos.', 'LOW', 0.48, 350.00, 22),
('44444444-0102-0000-0000-000000000002', '33333333-3333-3333-3333-333333333102', 'Bomba d''água / vazamento leve de arrefecimento', 'Acompanhar nível no reservatório nas revisões preventivas.', 'MEDIUM', 0.41, 1400.00, 16)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0102-0000-0000-000000000001', '33333333-3333-3333-3333-333333333102', 'ELETRICA', 'Testar VW Play, câmera de ré, ACC e painel digital', 'Verifique funcionamento dos sensores frontais sem alertas.', 'ESSENTIAL', 1),
('55555555-0102-0000-0000-000000000002', '33333333-3333-3333-3333-333333333102', 'MOTOR_VAZAMENTOS', 'Checar nível de arrefecimento e histórico de óleo correto', 'Óleo fora da norma VW prejudica turbo e bicos.', 'ESSENTIAL', 2),
('55555555-0102-0000-0000-000000000003', '33333333-3333-3333-3333-333333333102', 'CARROCERIA_DOC', 'Confirmar histórico cautelar e ausência de sinistro', 'Frente baixa e para-choque exigem atenção a raspões.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333102', 4135.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":245.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Bosch"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":290.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":250.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1140.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1420.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":790.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333102', '005525-5', 'dezembro de 2026', 2021, 99800.00, 89800.00, 95800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0102-0000-0000-000000000001', '33333333-3333-3333-3333-333333333102', 'Dono de Highline 2021', 'YouTube', 'https://www.youtube.com/watch?v=Xb6hrY3MIrU', 9.4, 'Design lindo, anda super bem e faz mais de 14 km/l na estrada. Compra muito acertada.', 46, NOW() - INTERVAL '8 days'),
('66666666-0102-0000-0000-000000000002', '33333333-3333-3333-3333-333333333102', 'Uso urbano e viagem', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Nivus%20Comfortline%20/%20Highline%201.0%20200%20TSI%20AT6&restrict_sr=1', 9.1, 'Se não leva adultos altos atrás toda hora, prefiro o Nivus ao T-Cross pelo porta-malas e visual.', 31, NOW() - INTERVAL '16 days'),
('66666666-0102-0000-0000-000000000003', '33333333-3333-3333-3333-333333333102', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 9.0, 'Confiável, econômico e vende muito rápido.', 23, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0102-0000-0000-000000000001', '33333333-3333-3333-3333-333333333102', 'Xb6hrY3MIrU', 'Carro Chefe', 'Avaliação VW Nivus 2021 Highline - MOTOR PROBLEMÁTICO e PLÁSTICO DE GOL!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Nivus Comfortline / Highline 1.0 200 TSI AT6.', 'RECOMENDADO', 1),
('77777777-0102-0000-0000-000000000002', '33333333-3333-3333-3333-333333333102', 'mDc3W75woIk', 'Opinião Sincera', 'Nivus Highline 2021: É o melhor SUV do mercado? Vale a pena comprar? Preço, detalhes, ficha técnica', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Nivus Comfortline / Highline 1.0 200 TSI AT6.', 'RECOMENDADO', 2),
('77777777-0102-0000-0000-000000000003', '33333333-3333-3333-3333-333333333102', '2dUOAIgG5KQ', 'Marcos Camargo - autos tv', 'VOLKSWAGEN NIVUS USADO: é caro manter? E as peças? Quais os problemas comuns?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Nivus Comfortline / Highline 1.0 200 TSI AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 103. Tracker 1.0 Turbo AT6 (2021-2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333103', '22222222-2222-2222-2222-222222222251', 'tracker-1-0-turbo-2021', 'Tracker 1.0 Turbo AT6 (2021-2022)', 'CSS Prime 1.0T', 2021, 2022, 'AUTOMATIC', 'MEDIUM', 95, '/images/cars/tracker-1-0-turbo-2021.jpg', 8.4,
    'SUV compacto moderno, econômico e confortável, muito diferente da geração anterior 2017-2019. O ponto de atenção obrigatório na pré-compra é a **correia dentada banhada a óleo**: só vale a pena com histórico comprovado de óleo Dexos1.',
    '{"displacementCc":999,"powerHp":116,"torqueKgfm":16.8,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":393}'::jsonb,
    '{"pros":["Excelente consumo urbano e rodoviário","Boa lista de segurança (6 airbags de série) e conforto","Preço competitivo frente a T-Cross e Nivus"],"cons":["**Correia banhada a óleo**: óleo fora da especificação causa falha grave","Acabamento interno simples e vibração leve do 3 cilindros","Troca preventiva da correia custa mais caro que sistema seco"]}'::jsonb,
    '{"urbanKmL":11.2,"highwayKmL":14.3,"notes":"Atenção absoluta ao histórico de trocas de óleo Dexos1 Gen 2/3."}'::jsonb,
    '["URBANO","ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0103-0000-0000-000000000001', '33333333-3333-3333-3333-333333333103', 'Degradação prematura da correia banhada a óleo', 'Uso de óleo errado esfarela a correia e entope o pescador de óleo e vácuo.', 'CRITICAL', 0.67, 7800.00, 46),
('44444444-0103-0000-0000-000000000002', '33333333-3333-3333-3333-333333333103', 'Falha em sensores de pressão de pneus e multimídia', 'Alertas eletrônicos simples podem aparecer com bateria baixa.', 'LOW', 0.44, 520.00, 18)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0103-0000-0000-000000000001', '33333333-3333-3333-3333-333333333103', 'MOTOR_VAZAMENTOS', 'Exigir notas fiscais comprovando óleo Dexos1 em todas as trocas', 'Sem comprovação de óleo correto, inclua orçamento de troca imediata da correia.', 'ESSENTIAL', 1),
('55555555-0103-0000-0000-000000000002', '33333333-3333-3333-3333-333333333103', 'CAMBIO', 'Avaliar trocas suaves do automático de 6 marchas', 'Faça test-drive em trânsito urbano e subida.', 'ESSENTIAL', 2),
('55555555-0103-0000-0000-000000000003', '33333333-3333-3333-3333-333333333103', 'CARROCERIA_DOC', 'Conferir passagem por locadora ou recall pendente', 'Verifique se houve atendimento de recalls da linha Tracker.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333103', 4395.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":235.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":250.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":240.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1140.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1380.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia banhada a óleo","medianPriceBrl":1150.0,"sampleSize":16,"trustedBrands":["GM Original","Gates"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333103', '004523-3', 'dezembro de 2026', 2021, 91200.00, 82100.00, 87600.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0103-0000-0000-000000000001', '33333333-3333-3333-3333-333333333103', 'Dono atento à revisão', 'YouTube', 'https://www.youtube.com/watch?v=-m-hkHldd94', 8.8, 'Carro super econômico e confortável. Fazendo todas as trocas com Dexos1 na concessionária, é excelente.', 44, NOW() - INTERVAL '8 days'),
('66666666-0103-0000-0000-000000000002', '33333333-3333-3333-3333-333333333103', 'Alerta correia úmida', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Tracker%201.0%20Turbo%20AT6&restrict_sr=1', 7.9, 'Só compre de primeiro dono com manual carimbado. Carro de locadora sem nota de óleo é risco alto.', 39, NOW() - INTERVAL '16 days'),
('66666666-0103-0000-0000-000000000003', '33333333-3333-3333-3333-333333333103', 'Proprietário LT', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Adoro o carro no dia a dia; o medo é só o dono anterior ter economizado no óleo.', 27, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0103-0000-0000-000000000001', '33333333-3333-3333-3333-333333333103', '-m-hkHldd94', 'Meu Carro LifeStyle', 'NOVA GM TRACKER LT - NEM TÃO COMPLETA mas NEM TÃO BASICA! VALE A PENA? (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Tracker 1.0 Turbo AT6.', 'COM_RESSALVAS', 1),
('77777777-0103-0000-0000-000000000002', '33333333-3333-3333-3333-333333333103', 'f04B9weoe-o', 'Opinião Sincera', 'GM Tracker LT 1.0 turbo 2021: Preço, características, consumo, problemas, manutenção. Vale a pena?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Tracker 1.0 Turbo AT6.', 'COM_RESSALVAS', 2),
('77777777-0103-0000-0000-000000000003', '33333333-3333-3333-3333-333333333103', 'iWeaDuloR0s', 'AutoTech BR', 'AVALIAÇÃO completa CHEVROLET TRAKER 2021 - Cuidado ao escolher esse carro, pode sair caro $$$$$', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Tracker 1.0 Turbo AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 104. Fiat Pulse Audace / Impetus 1.0 T200 CVT (2022-2023)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333104', '22222222-2222-2222-2222-222222222273', 'pulse-1-0-t200-2022', 'Fiat Pulse Audace / Impetus 1.0 T200 CVT (2022-2023)', 'GSE Turbo T200', 2022, 2023, 'CVT', 'MEDIUM', 94, '/images/cars/pulse-1-0-t200-2022.jpg', 8.9,
    'SUV de entrada muito procurado pelo ótimo desempenho do motor T200 (130 cv) com corrente de comando e câmbio CVT ágil e econômico. Destaque positivo para a mecânica sem correia banhada a óleo; perde pontos apenas no espaço traseiro compacto.',
    '{"displacementCc":999,"powerHp":130,"torqueKgfm":20.4,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":370}'::jsonb,
    '{"pros":["Motor T200 muito ágil com corrente de comando","Câmbio CVT responsivo e excelente consumo urbano","Bom pacote de equipamentos e conectividade"],"cons":["Espaço traseiro apertado (base derivada do Argo)","Acabamento interno simples com bastante plástico duro","Atenção ao nível de óleo em algumas unidades iniciais"]}'::jsonb,
    '{"urbanKmL":11.4,"highwayKmL":14.5,"notes":"Média real excelente com gasolina em uso urbano e estrada."}'::jsonb,
    '["URBANO","ESTRADA","PRIMEIRO_CARRO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0104-0000-0000-000000000001', '33333333-3333-3333-3333-333333333104', 'Consumo acima do normal de óleo em unidades iniciais', 'Conferir vareta e histórico de recalls/atualizações da Fiat.', 'MEDIUM', 0.45, 950.00, 21),
('44444444-0104-0000-0000-000000000002', '33333333-3333-3333-3333-333333333104', 'Ruídos de acabamento interno e atualização de multimídia', 'Trincos e plásticos podem estalar em piso ruim.', 'LOW', 0.48, 420.00, 18)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0104-0000-0000-000000000001', '33333333-3333-3333-3333-333333333104', 'MOTOR_VAZAMENTOS', 'Verificar nível de óleo e histórico de revisões em concessionária', 'Óleo especificado 0W30 é obrigatório para o sistema MultiAir/Turbo.', 'ESSENTIAL', 1),
('55555555-0104-0000-0000-000000000002', '33333333-3333-3333-3333-333333333104', 'CAMBIO', 'Avaliar respostas lineares do câmbio CVT', 'Simule retomadas e partidas em subida.', 'ESSENTIAL', 2),
('55555555-0104-0000-0000-000000000003', '33333333-3333-3333-3333-333333333104', 'ELETRICA', 'Testar multimídia, painel digital e assistentes ADAS', 'Verifique funcionamento dos alertas de faixa e frenagem.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333104', 3710.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":235.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Mopar"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":275.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":240.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1080.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1360.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":520.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333104', '001544-0', 'dezembro de 2026', 2022, 89900.00, 80900.00, 86300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0104-0000-0000-000000000001', '33333333-3333-3333-3333-333333333104', 'Dono de Audace 2022', 'YouTube', 'https://www.youtube.com/watch?v=2EcwyExK3oA', 9.0, 'Muito gostoso de guiar na cidade, anda forte e bebe pouco. Gostei de ter corrente em vez de correia úmida.', 42, NOW() - INTERVAL '8 days'),
('66666666-0104-0000-0000-000000000002', '33333333-3333-3333-3333-333333333104', 'Uso urbano', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fiat%20Pulse%20Audace%20/%20Impetus%201.0%20T200%20CVT&restrict_sr=1', 8.8, 'Ótimo substituto para hatches topo de linha se você não precisa de muito espaço atrás.', 28, NOW() - INTERVAL '16 days'),
('66666666-0104-0000-0000-000000000003', '33333333-3333-3333-3333-333333333104', 'Proprietário Impetus', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Econômico e moderno; só o porta-malas e o banco traseiro são pequenos.', 21, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0104-0000-0000-000000000001', '33333333-3333-3333-3333-333333333104', '2EcwyExK3oA', 'Carro Chefe', 'Avaliação Fiat Pulse TURBO 1.0 - É só um Argo bombado ou melhor que o NIVUS?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fiat Pulse Audace / Impetus 1.0 T200 CVT.', 'RECOMENDADO', 1),
('77777777-0104-0000-0000-000000000002', '33333333-3333-3333-3333-333333333104', 'hRltpUb1URE', 'Carro Chefe', 'Avaliação Fiat Pulse IMPETUS - É MELHOR QUE O NIVUS EM ALGUMAS COISAS SIM, MAS EM OUTRAS...', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fiat Pulse Audace / Impetus 1.0 T200 CVT.', 'RECOMENDADO', 2),
('77777777-0104-0000-0000-000000000003', '33333333-3333-3333-3333-333333333104', 'xEJNKsvzw3w', 'Opinião Sincera', 'Fiat Pulse Audace 2023 - Novo motor 1.0 turbo mais forte, preço, consumo, problemas. Vale a pena?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fiat Pulse Audace / Impetus 1.0 T200 CVT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 105. Jeep Renegade Longitude / Trailhawk 2.0 Multijet Diesel AT9 4x4 (2016-2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333105', '22222222-2222-2222-2222-222222222232', 'renegade-2-0-diesel-2018', 'Jeep Renegade Longitude / Trailhawk 2.0 Multijet Diesel AT9 4x4 (2016-2019)', 'Multijet 2.0 Turbo', 2016, 2019, 'AUTOMATIC', 'HIGH', 93, '/images/cars/renegade-2-0-diesel-2018.jpg', 9.0,
    'Totalmente diferente do Renegade 1.8 Flex! Com motor 2.0 Multijet diesel, câmbio AT9 e tração 4x4 real, o Renegade vira um compacto imbatível na estrada e na terra, sem o problema do trocador de calor do modelo Flex.',
    '{"displacementCc":1956,"powerHp":170,"torqueKgfm":35.7,"fuelType":"DIESEL","timingType":"TIMING_BELT","trunkCapacityLiters":320}'::jsonb,
    '{"pros":["Desempenho forte e economia rodoviária excelente","Capacidade 4x4 de verdade (especialmente na Trailhawk)","Livre do trocador de calor problemático do 1.8 AT6"],"cons":["Porta-malas pequeno (320L) para viagens em família","Revisões diesel e correia dentada mais caras","Uso só em cidade curta entope DPF/EGR"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":13.8,"notes":"Excelente autonomia para viagens; evite se rodar apenas trajetos curtos."}'::jsonb,
    '["ESTRADA","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0105-0000-0000-000000000001', '33333333-3333-3333-3333-333333333105', 'Saturação de DPF e válvula EGR em uso urbano', 'Requer estrada periódica para regeneração limpa.', 'HIGH', 0.58, 3800.00, 29),
('44444444-0105-0000-0000-000000000002', '33333333-3333-3333-3333-333333333105', 'Prazo rígido da correia dentada e bomba d''água', 'Troca preventiva aos 120 mil km evita quebra de motor.', 'HIGH', 0.51, 2950.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0105-0000-0000-000000000001', '33333333-3333-3333-3333-333333333105', 'MOTOR_VAZAMENTOS', 'Passar scanner para DPF/EGR e checar nota da correia dentada', 'Confirme manutenção em dia e óleo especificado.', 'ESSENTIAL', 1),
('55555555-0105-0000-0000-000000000002', '33333333-3333-3333-3333-333333333105', 'SUSPENSAO_FREIOS', 'Inspecionar parte inferior em unidades Trailhawk', 'Verifique riscos profundos e sinais de trilha severa.', 'ESSENTIAL', 2),
('55555555-0105-0000-0000-000000000003', '33333333-3333-3333-3333-333333333105', 'ELETRICA', 'Conferir saúde da bateria AGM e freio eletrônico', 'Teste também o seletor de terrenos 4x4.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333105', 6750.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":460.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Mopar"]},{"partCategory":"VELAS","partName":"Jogo 4 velas aquecedoras / revisão bicos","medianPriceBrl":1300.0,"sampleSize":18,"trustedBrands":["Bosch","NGK"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":320.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1460.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2250.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":960.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333105', '017037-2', 'dezembro de 2026', 2018, 86900.00, 78200.00, 83400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0105-0000-0000-000000000001', '33333333-3333-3333-3333-333333333105', 'Dono de Trailhawk', 'YouTube', 'https://www.youtube.com/watch?v=QlUd9gp3EaI', 9.2, 'Um mini jipe que anda forte na estrada e faz quase 14 km/l. Melhor compra da linha Renegade.', 45, NOW() - INTERVAL '8 days'),
('66666666-0105-0000-0000-000000000002', '33333333-3333-3333-3333-333333333105', 'Comparativo com 1.8', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Jeep%20Renegade%20Longitude%20/%20Trailhawk%202.0%20Multijet%20Diesel%20AT9%204x4&restrict_sr=1', 9.0, 'Outro patamar de motor, consumo e confiabilidade perto do 1.8 flex.', 33, NOW() - INTERVAL '16 days'),
('66666666-0105-0000-0000-000000000003', '33333333-3333-3333-3333-333333333105', 'Proprietário Longitude', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Único ponto fraco mesmo é o porta-malas pequeno.', 23, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0105-0000-0000-000000000001', '33333333-3333-3333-3333-333333333105', 'QlUd9gp3EaI', 'Carro Chefe', 'Avaliação Jeep Renegade Diesel 4x4 Trailhawk - SUV de shopping ou SUV raiz? - Carro Chefe', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Renegade Longitude / Trailhawk 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 1),
('77777777-0105-0000-0000-000000000002', '33333333-3333-3333-3333-333333333105', 'LjYBxaFBYKI', 'Opinião Sincera', 'Jeep Renegade Moab - O SUV diesel mais barato do mercado! Preço, consumo, problemas, equipamentos', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Renegade Longitude / Trailhawk 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 2),
('77777777-0105-0000-0000-000000000003', '33333333-3333-3333-3333-333333333105', 'ZO6TcE9zuaQ', 'Vrum', 'Jeep Renegade 2.0 turbodiesel 2019: vale a pena o investimento?/ Programa Vrum', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jeep Renegade Longitude / Trailhawk 2.0 Multijet Diesel AT9 4x4.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 106. Duster Oroch Expression / Dynamique 1.6 SCe MT (2016-2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333106', '22222222-2222-2222-2222-222222222274', 'duster-oroch-1-6-2018', 'Duster Oroch Expression / Dynamique 1.6 SCe MT (2016-2019)', 'SCe 1.6 16V', 2016, 2019, 'MANUAL', 'LOW', 88, '/images/cars/duster-oroch-1-6-2018.jpg', 8.7,
    'Picape intermediária honesta, espaçosa e de manutenção barata! A suspensão traseira multilink entrega conforto superior às picapes leves com feixe de molas, e o motor 1.6 SCe (2017+) traz corrente de comando e ótimo custo-benefício.',
    '{"displacementCc":1597,"powerHp":120,"torqueKgfm":16.2,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":683}'::jsonb,
    '{"pros":["Manutenção simples e peças baratas compartilhadas com Duster","Suspensão traseira multilink confortável na cidade e terra","Cabine dupla real com bom preço frente à Toro"],"cons":["Acabamento interno bem simples e espartano","Desempenho contido carregada em subidas","Caçamba relativamente curta (683L)"]}'::jsonb,
    '{"urbanKmL":9.2,"highwayKmL":11.4,"notes":"Média real com gasolina; nas 2016 K4M há correia dentada (troca preventiva)."}'::jsonb,
    '["ESTRADA","FAMILIA","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0106-0000-0000-000000000001', '33333333-3333-3333-3333-333333333106', 'Desgaste de buchas da suspensão traseira multilink e bieletas', 'Ruídos secos em pisos ruins indicam troca de buchas.', 'LOW', 0.54, 980.00, 23),
('44444444-0106-0000-0000-000000000002', '33333333-3333-3333-3333-333333333106', 'Infiltração de água ou desalinhamento na tampa da caçamba', 'Checar estado da vedação e capota marítima.', 'LOW', 0.43, 450.00, 16)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0106-0000-0000-000000000001', '33333333-3333-3333-3333-333333333106', 'MOTOR_VAZAMENTOS', 'Identificar se é K4M (correia) ou SCe (corrente)', 'Se for 2016 K4M, peça nota de troca da correia dentada.', 'ESSENTIAL', 1),
('55555555-0106-0000-0000-000000000002', '33333333-3333-3333-3333-333333333106', 'SUSPENSAO_FREIOS', 'Inspecionar buchas traseiras e amortecedores', 'Teste em calçamento atento a batidas secas.', 'ESSENTIAL', 2),
('55555555-0106-0000-0000-000000000003', '33333333-3333-3333-3333-333333333106', 'CARROCERIA_DOC', 'Checar histórico de trabalho pesado ou frotista', 'Verifique desgaste interno e caçamba.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333106', 3085.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":180.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":210.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":980.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1080.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":440.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333106', '025236-0', 'dezembro de 2026', 2018, 69400.00, 62500.00, 66600.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0106-0000-0000-000000000001', '33333333-3333-3333-3333-333333333106', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=lfnMn1oPURU', 8.9, 'Conforto de SUV com caçamba e revisão preço de carro popular. Compra muito racional.', 37, NOW() - INTERVAL '8 days'),
('66666666-0106-0000-0000-000000000002', '33333333-3333-3333-3333-333333333106', 'Uso trabalho leve', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Duster%20Oroch%20Expression%20/%20Dynamique%201.6%20SCe%20MT&restrict_sr=1', 8.6, 'Sem susto de trocador de calor nem preço de Toro. Ótima picape para quem quer sossego.', 26, NOW() - INTERVAL '16 days'),
('66666666-0106-0000-0000-000000000003', '33333333-3333-3333-3333-333333333106', 'Proprietário Dynamique', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Simples por dentro mas robusta e confiável.', 19, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0106-0000-0000-000000000001', '33333333-3333-3333-3333-333333333106', 'lfnMn1oPURU', 'Carro Chefe', 'Avaliação Renault OROCH MANUAL - BEM MELHOR QUE SAVEIRO E STRADA E PELO MESMO PREÇO', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Duster Oroch Expression / Dynamique 1.6 SCe MT.', 'RECOMENDADO', 1),
('77777777-0106-0000-0000-000000000002', '33333333-3333-3333-3333-333333333106', 'W_3yZIi9pVs', 'Meu Carro LifeStyle', 'ESQUECIDA e MELHOR QUE FIAT TORO! RENAULT OROCH: O FRACASSO que VALE A PENA?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Duster Oroch Expression / Dynamique 1.6 SCe MT.', 'RECOMENDADO', 2),
('77777777-0106-0000-0000-000000000003', '33333333-3333-3333-3333-333333333106', 'VA-rMmvz5K8', 'Meu Carro LifeStyle', 'REJEITADA e MELHOR QUE A TORO? RENAULT OROCH: MAIS BARATA QUE KWID e PAU PRA TODA OBRA! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Duster Oroch Expression / Dynamique 1.6 SCe MT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 107. Ford Fusion 2.5 Flex AT6 (2013-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333107', '22222222-2222-2222-2222-222222222275', 'fusion-2-5-flex-2015', 'Ford Fusion 2.5 Flex AT6 (2013-2016)', 'Duratec 2.5 16V', 2013, 2016, 'AUTOMATIC', 'MEDIUM', 93, '/images/cars/fusion-2-5-flex-2015.jpg', 9.1,
    'Sedã grande com visual de carro de luxo e mecânica muito mais tranquila que o 2.0 EcoBoost! O motor 2.5 Duratec com corrente de comando e o câmbio automático 6F35 entregam conforto premium por preço de sedã compacto.',
    '{"displacementCc":2488,"powerHp":175,"torqueKgfm":24.2,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":514}'::jsonb,
    '{"pros":["Conforto, isolamento acústico e presença de sedã de luxo","Motor 2.5 Duratec muito mais simples e confiável que o EcoBoost","Excelente espaço interno e porta-malas de 514L"],"cons":["Consumo urbano elevado pelo porte e peso","Frente muito baixa raspa com facilidade em valetas e rampas","Seguro e peças de lataria/faróis têm preço de sedã grande"]}'::jsonb,
    '{"urbanKmL":7.0,"highwayKmL":10.6,"notes":"Média real com gasolina; excelente opção racional acima dos compactos."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0107-0000-0000-000000000001', '33333333-3333-3333-3333-333333333107', 'Troca preventiva negligenciada no fluido do câmbio 6F35', 'Trocas de fluido em dia mantêm o câmbio suave e longe de trancos.', 'MEDIUM', 0.54, 2400.00, 26),
('44444444-0107-0000-0000-000000000002', '33333333-3333-3333-3333-333333333107', 'Raspões sob o para-choque e buchas dianteiras cansadas', 'Peso do sedã exige cuidado em valetas e revisão de suspensão.', 'LOW', 0.59, 1380.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0107-0000-0000-000000000001', '33333333-3333-3333-3333-333333333107', 'CAMBIO', 'Testar trocas do automático 6F35 a quente e frio', 'Observe qualquer atraso ou tranco entre 2a e 3a marchas.', 'ESSENTIAL', 1),
('55555555-0107-0000-0000-000000000002', '33333333-3333-3333-3333-333333333107', 'SUSPENSAO_FREIOS', 'Inspecionar parte inferior, para-choque e bandejas', 'Cheque marcas de raspão severo e desgaste de pneus.', 'ESSENTIAL', 2),
('55555555-0107-0000-0000-000000000003', '33333333-3333-3333-3333-333333333107', 'CARROCERIA_DOC', 'Confirmar origem, recalls e estado dos faróis', 'Peças de acabamento Ford importadas são caras.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333107', 4380.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":260.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":240.0,"sampleSize":18,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":290.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1380.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1650.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":560.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333107', '003388-0', 'dezembro de 2026', 2015, 62900.00, 56600.00, 60400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0107-0000-0000-000000000001', '33333333-3333-3333-3333-333333333107', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=0HbPqVmJMpA', 9.3, 'Entregou conforto de BMW pagando preço de Onix usado. O 2.5 Flex é muito seguro de manter.', 52, NOW() - INTERVAL '8 days'),
('66666666-0107-0000-0000-000000000002', '33333333-3333-3333-3333-333333333107', 'Escolha racional', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Ford%20Fusion%202.5%20Flex%20AT6&restrict_sr=1', 9.1, 'Fugi do risco do EcoBoost e peguei o 2.5. Bebe na cidade mas na estrada é um tapete voador.', 36, NOW() - INTERVAL '16 days'),
('66666666-0107-0000-0000-000000000003', '33333333-3333-3333-3333-333333333107', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Conforto e segurança absurdos pelo valor de mercado.', 27, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0107-0000-0000-000000000001', '33333333-3333-3333-3333-333333333107', '0HbPqVmJMpA', 'Carro Chefe', 'Avaliação Ford Fusion FLEX - O MELHOR FUSION QUE EXISTE QUANDO VC FOR FAZER MANUTENÇÃO', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ford Fusion 2.5 Flex AT6.', 'RECOMENDADO', 1),
('77777777-0107-0000-0000-000000000002', '33333333-3333-3333-3333-333333333107', 'JoHrXDcgId4', 'Meu Carro LifeStyle', 'FORD FUSION 2.5 - MUITO LUXO e BARATO SEM SER BOMBA! DEFEITOS, CONSUMO e PREÇO! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ford Fusion 2.5 Flex AT6.', 'RECOMENDADO', 2),
('77777777-0107-0000-0000-000000000003', '33333333-3333-3333-3333-333333333107', '1UpR5t_Kyo4', 'Carros do Xenão', 'Avaliação Ford Fusion 2.5 Flex 2014: presta ou não presta o motor de Ranger?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ford Fusion 2.5 Flex AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 108. VW Tiguan 2.0 TSI AT6 4Motion (2012-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333108', '22222222-2222-2222-2222-222222222276', 'tiguan-2-0-tsi-2014', 'VW Tiguan 2.0 TSI AT6 4Motion (2012-2016)', 'EA888 2.0 TSI', 2012, 2016, 'AUTOMATIC', 'HIGH', 92, '/images/cars/tiguan-2-0-tsi-2014.jpg', 7.9,
    'SUV com alma esportiva e tração 4Motion que entrega muito desempenho por cerca de R$ 65 mil. O motor EA888 é excelente quando bem cuidado, mas exige orçamento de reserva para bomba d''água, bicos, tensor da corrente e carbonização.',
    '{"displacementCc":1984,"powerHp":200,"torqueKgfm":28.5,"fuelType":"GASOLINE","timingType":"TIMING_CHAIN","trunkCapacityLiters":470}'::jsonb,
    '{"pros":["Desempenho empolgante (200 cv) com tração integral 4Motion","Excelente qualidade de construção, conforto e segurança","Grande oferta de oficinas especializadas em linha TSI"],"cons":["Bomba d''água, bicos, PVC e tensor da corrente são caros","Carbonização natural das válvulas na injeção direta","Consumo alto e risco de unidades mal preparadas/chipadas"]}'::jsonb,
    '{"urbanKmL":6.8,"highwayKmL":10.2,"notes":"Média real com gasolina podium/aditivada; evite unidades remapeadas sem histórico."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0108-0000-0000-000000000001', '33333333-3333-3333-3333-333333333108', 'Vazamento na bomba d''água plástica e carcaça', 'Defeito mais famoso do EA888; versão em alumínio resolve definitivamente.', 'HIGH', 0.72, 2900.00, 44),
('44444444-0108-0000-0000-000000000002', '33333333-3333-3333-3333-333333333108', 'Falha no tensor da corrente de comando', 'Em anos iniciais pode pular dentes e atropelar válvulas se não atualizado.', 'CRITICAL', 0.58, 8500.00, 36),
('44444444-0108-0000-0000-000000000003', '33333333-3333-3333-3333-333333333108', 'Bicos injetores travando abertos e carbonização', 'Descarbonização e revisão de bicos são comuns acima de 80 mil km.', 'HIGH', 0.61, 3800.00, 29)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0108-0000-0000-000000000001', '33333333-3333-3333-3333-333333333108', 'MOTOR_VAZAMENTOS', 'Inspecionar vazamento na bomba d''água e histórico do tensor', 'Exija comprovante de troca da bomba e revisão de corrente/tensor.', 'ESSENTIAL', 1),
('55555555-0108-0000-0000-000000000002', '33333333-3333-3333-3333-333333333108', 'CAMBIO', 'Verificar suavidade do Tiptronic 6M e fluido Haldex', 'Tração 4Motion precisa de óleo do Haldex trocado periodicamente.', 'ESSENTIAL', 2),
('55555555-0108-0000-0000-000000000003', '33333333-3333-3333-3333-333333333108', 'CARROCERIA_DOC', 'Confirmar se o carro é original sem remap agressivo', 'Prefira carro de dono cuidadoso e fuja de modificações amadoras.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333108', 5360.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":340.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Hengst"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":390.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":330.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1520.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":2100.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":680.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333108', '005334-1', 'dezembro de 2026', 2014, 65800.00, 59200.00, 63200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0108-0000-0000-000000000001', '33333333-3333-3333-3333-333333333108', 'Dono entusiasta', 'YouTube', 'https://www.youtube.com/watch?v=BW1N1skwyMc', 8.5, 'SUV divertidíssimo de guiar. Com bomba de alumínio, tensor novo e bicos revisados, vira um foguete confiável.', 47, NOW() - INTERVAL '8 days'),
('66666666-0108-0000-0000-000000000002', '33333333-3333-3333-3333-333333333108', 'Aviso de compra', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=VW%20Tiguan%202.0%20TSI%20AT6%204Motion&restrict_sr=1', 7.4, 'Manutenção de carro de 200 mil reais, mesmo custando 65 mil. Reserve verba de preventiva.', 39, NOW() - INTERVAL '16 days'),
('66666666-0108-0000-0000-000000000003', '33333333-3333-3333-3333-333333333108', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.8, 'Conforto e desempenho sem rival nessa faixa, mas zero espaço para dono desleixado.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0108-0000-0000-000000000001', '33333333-3333-3333-3333-333333333108', 'BW1N1skwyMc', 'Carro Chefe', 'Avaliação Volkswagen Tiguan 2013 - Custa metade de um Argo e é uma NAVE! Mas a manutenção...', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o VW Tiguan 2.0 TSI AT6 4Motion.', 'COM_RESSALVAS', 1),
('77777777-0108-0000-0000-000000000002', '33333333-3333-3333-3333-333333333108', 'qgGl4IW0E9k', 'Opinião Sincera', 'VW Tiguan 2.0 TSI', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o VW Tiguan 2.0 TSI AT6 4Motion.', 'CAUTELA', 2),
('77777777-0108-0000-0000-000000000003', '33333333-3333-3333-3333-333333333108', 'bBnOlhO4UXQ', 'Carros do Xenão', 'Volkswwagen Tiguan 2015 - SUV barato, potente e bem equipado', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o VW Tiguan 2.0 TSI AT6 4Motion.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 109. C4 Lounge Tendance / Exclusive 1.6 THP Flex AT6 (2015-2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333109', '22222222-2222-2222-2222-222222222277', 'c4-lounge-1-6-thp-2017', 'C4 Lounge Tendance / Exclusive 1.6 THP Flex AT6 (2015-2018)', 'EP6CDTM 1.6 THP Flex', 2015, 2018, 'AUTOMATIC', 'MEDIUM', 90, '/images/cars/c4-lounge-1-6-thp-2017.jpg', 8.7,
    'Muito carro por menos de R$ 60 mil! A fase **THP Flex** (2015+) corrigiu grande parte dos crônicos antigos do motor mono gasolina, mantendo câmbio automático Aisin AT6 confiável, ótimo acabamento e desempenho forte de 173 cv.',
    '{"displacementCc":1598,"powerHp":173,"torqueKgfm":24.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":450}'::jsonb,
    '{"pros":["Desempenho forte (173 cv) e ótimo câmbio automático Aisin AT6","Acabamento refinado, conforto e lista farta de itens","Excelente preço nos usados pela versão THP Flex corrigida"],"cons":["Tampa de válvulas e bomba de alta ainda pedem atenção","Revenda mais lenta que Corolla e Civic","Suspensão traseira sente mais em buracos profundos"]}'::jsonb,
    '{"urbanKmL":8.9,"highwayKmL":12.8,"notes":"Média real com gasolina; fuja do THP antigo mono gasolina (2014)."}'::jsonb,
    '["ESTRADA","FAMILIA","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0109-0000-0000-000000000001', '33333333-3333-3333-3333-333333333109', 'Vazamento/membrana na tampa de válvulas e tubo da turbina', 'Sinal clássico de apito fino, consumo de óleo ou fumaça leve.', 'MEDIUM', 0.56, 1650.00, 29),
('44444444-0109-0000-0000-000000000002', '33333333-3333-3333-3333-333333333109', 'Bomba de alta pressão de combustível em alta km', 'Dificuldade na partida a frio e modo de segurança indicam revisão.', 'HIGH', 0.49, 2900.00, 25)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0109-0000-0000-000000000001', '33333333-3333-3333-3333-333333333109', 'MOTOR_VAZAMENTOS', 'Confirmar motor THP Flex (173 cv) e testar partida a frio', 'Verifique se não é a versão mono gasolina antiga (165 cv).', 'ESSENTIAL', 1),
('55555555-0109-0000-0000-000000000002', '33333333-3333-3333-3333-333333333109', 'CAMBIO', 'Testar trocas suaves do Aisin AT6', 'Câmbio japonês de 6 marchas é muito mais confiável que o antigo AL4.', 'ESSENTIAL', 2),
('55555555-0109-0000-0000-000000000003', '33333333-3333-3333-3333-333333333109', 'ELETRICA', 'Testar ar dual zone, central multimídia e sensores', 'Confira histórico de trocas de óleo especificado PSA.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333109', 4020.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":265.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Purflux"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":295.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":240.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1180.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1480.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":560.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333109', '011143-0', 'dezembro de 2026', 2017, 54900.00, 49400.00, 52700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0109-0000-0000-000000000001', '33333333-3333-3333-3333-333333333109', 'Dono de Exclusive 2017', 'YouTube', 'https://www.youtube.com/watch?v=P8go8wIKICI', 9.0, 'Um foguete super confortável pelo preço de um Onix pelado. O THP Flex evoluiu muito.', 46, NOW() - INTERVAL '8 days'),
('66666666-0109-0000-0000-000000000002', '33333333-3333-3333-3333-333333333109', 'Comparativo Civic/Corolla', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=C4%20Lounge%20Tendance%20/%20Exclusive%201.6%20THP%20Flex%20AT6&restrict_sr=1', 8.6, 'Para quem sabe escolher e faz manutenção preventiva em especialista PSA, é imbatível em custo-benefício.', 34, NOW() - INTERVAL '16 days'),
('66666666-0109-0000-0000-000000000003', '33333333-3333-3333-3333-333333333109', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Câmbio Aisin excelente, motor sobra na estrada e acabamento premium.', 22, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0109-0000-0000-000000000001', '33333333-3333-3333-3333-333333333109', 'P8go8wIKICI', 'Carro Chefe', 'Avaliação Citroen C4 Lounge TURBO - BOMBA OU MELHOR QUE CIVIC E COROLLA?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o C4 Lounge Tendance / Exclusive 1.6 THP Flex AT6.', 'RECOMENDADO', 1),
('77777777-0109-0000-0000-000000000002', '33333333-3333-3333-3333-333333333109', '3KeFFZJS3wU', 'Tudo de carro', 'Avaliação Citroën C4 Lounge THP Flex 2015 - Vale a pena comprar ou é melhor um Corolla ou Civic?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o C4 Lounge Tendance / Exclusive 1.6 THP Flex AT6.', 'RECOMENDADO', 2),
('77777777-0109-0000-0000-000000000003', '33333333-3333-3333-3333-333333333109', 'iibFQiJ-SFY', 'Meu Carro LifeStyle', 'CITROEN C4 LOUNGE THP - NAVE por MENOS DE 50MIL mas PODE INCOMODAR! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o C4 Lounge Tendance / Exclusive 1.6 THP Flex AT6.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 110. Mitsubishi Pajero TR4 2.0 16V Flex AT4 4x4 (2012-2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333110', '22222222-2222-2222-2222-222222222278', 'pajero-tr4-2-0-at-2014', 'Mitsubishi Pajero TR4 2.0 16V Flex AT4 4x4 (2012-2015)', '4G94 2.0 16V', 2012, 2015, 'AUTOMATIC', 'MEDIUM', 88, '/images/cars/pajero-tr4-2-0-at-2014.jpg', 8.4,
    'SUV 4x4 compacto raiz com legião de fãs fiéis! Robusto fora de estrada, com tração reduzida verdadeira e mecânica confiável. Os pontos de atenção são o consumo bem alto, o espaço interno compacto e o risco de infiltração/ferrugem por uso em trilha.',
    '{"displacementCc":1999,"powerHp":140,"torqueKgfm":22.0,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":288}'::jsonb,
    '{"pros":["Capacidade fora de estrada real com tração 4x4 reduzida","Mecânica confiável e excelente liquidez de nicho","Compacto e valente para ruas ruins e viagens de aventura"],"cons":["Consumo muito alto na cidade e estrada","Espaço interno e porta-malas pequenos (288L)","Unidades usadas em trilha podem esconder infiltração e folgas"]}'::jsonb,
    '{"urbanKmL":6.4,"highwayKmL":8.9,"notes":"Média real com gasolina; excelente opção de nicho para uso misto."}'::jsonb,
    '["ESTRADA","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0110-0000-0000-000000000001', '33333333-3333-3333-3333-333333333110', 'Desgaste de suspensão, coxins e vazamento em caixa de transferência', 'Uso em trilha acelera desgaste de retentores e buchas.', 'MEDIUM', 0.57, 1850.00, 26),
('44444444-0110-0000-0000-000000000002', '33333333-3333-3333-3333-333333333110', 'Infiltração de água pelas borrachas e ressecamento de mangueiras', 'Checar carpete úmido e cheiro de mofo durante a visita.', 'LOW', 0.46, 750.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0110-0000-0000-000000000001', '33333333-3333-3333-3333-333333333110', 'SUSPENSAO_FREIOS', 'Testar modos 4x4 e reduzida e olhar o assoalho por baixo', 'Procure marcas de lama, ferrugem e pancadas no chassi.', 'ESSENTIAL', 1),
('55555555-0110-0000-0000-000000000002', '33333333-3333-3333-3333-333333333110', 'MOTOR_VAZAMENTOS', 'Conferir troca da correia dentada e vazamentos no motor', 'Motor 4G94 é resistente, mas pede correia em dia.', 'ESSENTIAL', 2),
('55555555-0110-0000-0000-000000000003', '33333333-3333-3333-3333-333333333110', 'CARROCERIA_DOC', 'Levantar carpetes e checar sinais de infiltração', 'Unidades que cruzaram alagamentos exigem atenção redobrada.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333110', 4085.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":245.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Nippon"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":220.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":260.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1240.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1480.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":640.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333110', '022108-2', 'dezembro de 2026', 2014, 61900.00, 55700.00, 59400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0110-0000-0000-000000000001', '33333333-3333-3333-3333-333333333110', 'Dono aventureiro', 'YouTube', 'https://www.youtube.com/watch?v=RrBfcSu6rxo', 8.8, 'Passa onde nenhum SUV moderno sonha em passar. Bebe muito, mas entrega sorriso garantido.', 41, NOW() - INTERVAL '8 days'),
('66666666-0110-0000-0000-000000000002', '33333333-3333-3333-3333-333333333110', 'Uso diário + sítio', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Mitsubishi%20Pajero%20TR4%202.0%2016V%20Flex%20AT4%204x4&restrict_sr=1', 8.2, 'Tanque de guerra compacto. Só procure unidade de cidade sem histórico de trilha pesada.', 29, NOW() - INTERVAL '16 days'),
('66666666-0110-0000-0000-000000000003', '33333333-3333-3333-3333-333333333110', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.2, 'Porta-malas pequeno e consumo alto, porém confiabilidade ótima.', 21, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0110-0000-0000-000000000001', '33333333-3333-3333-3333-333333333110', 'RrBfcSu6rxo', 'Carro Chefe', 'Avaliação Mitsubishi Pajero TR4 2011 Flex 4x4 SUV com o melhor custo benefício', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Mitsubishi Pajero TR4 2.0 16V Flex AT4 4x4.', 'RECOMENDADO', 1),
('77777777-0110-0000-0000-000000000002', '33333333-3333-3333-3333-333333333110', 'ZOPsXLO6mDQ', 'Carro Chefe', 'Avaliação Pajero Tr4 - O MONSTRO DO OFFROAD', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Mitsubishi Pajero TR4 2.0 16V Flex AT4 4x4.', 'COM_RESSALVAS', 2),
('77777777-0110-0000-0000-000000000003', '33333333-3333-3333-3333-333333333110', 'tKYtJ4hNI0A', 'Opinião Sincera', 'Mitsubishi Pajero TR4 - SUV valente, 4x4 raiz! Preço, consumo, problemas, história. Vale a pena?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Mitsubishi Pajero TR4 2.0 16V Flex AT4 4x4.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 111. Chevrolet Equinox Premier 2.0 Turbo AT9 AWD (2018-2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333111', '22222222-2222-2222-2222-222222222279', 'equinox-2-0-turbo-2018', 'Chevrolet Equinox Premier 2.0 Turbo AT9 AWD (2018-2019)', 'LTG 2.0 Turbo', 2018, 2019, 'AUTOMATIC', 'HIGH', 91, '/images/cars/equinox-2-0-turbo-2018.jpg', 9.0,
    'SUV familiar com motor de esportivo! O 2.0 Turbo de 262 cv com câmbio AT9 e tração integral entrega desempenho absurdo, espaço generoso e acabamento superior por cerca de R$ 100 mil. Cuidado principal com custo de peças externas e consumo.',
    '{"displacementCc":1998,"powerHp":262,"torqueKgfm":37.0,"fuelType":"GASOLINE","timingType":"TIMING_CHAIN","trunkCapacityLiters":468}'::jsonb,
    '{"pros":["Desempenho brutal (262 cv) com ótimo conforto familiar","Excelente pacote de segurança ativa e acabamento","Custo-benefício impressionante frente a rivais premium"],"cons":["Consumo urbano elevado pelo porte e potência","Peças de acabamento externo e faróis muito caros","Seguro e pneus aro 19 pesam no custo anual"]}'::jsonb,
    '{"urbanKmL":7.6,"highwayKmL":11.4,"notes":"Média real com gasolina; exige pneus e combustível de boa procedência."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0111-0000-0000-000000000001', '33333333-3333-3333-3333-333333333111', 'Custo elevado de faróis, lanternas e sensores ADAS', 'Pequenas colisões urbanas podem gerar orçamentos altos.', 'MEDIUM', 0.52, 4200.00, 19),
('44444444-0111-0000-0000-000000000002', '33333333-3333-3333-3333-333333333111', 'Sensores de pressão e bobinas em gasolina ruim', 'Mantenha manutenção de ignição e óleo Dexos1 em dia.', 'LOW', 0.43, 1250.00, 15)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0111-0000-0000-000000000001', '33333333-3333-3333-3333-333333333111', 'CARROCERIA_DOC', 'Inspecionar faróis LED, para-choques e teto panorâmico', 'Confirme histórico de sinistro em seguradora.', 'ESSENTIAL', 1),
('55555555-0111-0000-0000-000000000002', '33333333-3333-3333-3333-333333333111', 'MOTOR_VAZAMENTOS', 'Checar notas de óleo Dexos1 e resposta limpa do turbo', 'Motor LTG é forte e confiável quando bem lubrificado.', 'ESSENTIAL', 2),
('55555555-0111-0000-0000-000000000003', '33333333-3333-3333-3333-333333333111', 'ELETRICA', 'Testar alerta de colisão, assistente de faixa e som Bose', 'Verifique todos os módulos eletrônicos no painel.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333111', 5180.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":340.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":320.0,"sampleSize":18,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":340.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1580.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1950.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":650.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333111', '004480-6', 'dezembro de 2026', 2018, 102900.00, 92600.00, 98800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0111-0000-0000-000000000001', '33333333-3333-3333-3333-333333333111', 'Dono de Premier 2019', 'YouTube', 'https://www.youtube.com/watch?v=ajMiFV63Zb4', 9.3, 'SUV familiar com alma de Camaro. Muito espaço, muito conforto e uma delícia de acelerar na estrada.', 43, NOW() - INTERVAL '8 days'),
('66666666-0111-0000-0000-000000000002', '33333333-3333-3333-3333-333333333111', 'Uso em estrada', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Chevrolet%20Equinox%20Premier%202.0%20Turbo%20AT9%20AWD&restrict_sr=1', 9.0, 'Um dos melhores custo-benefício em torno dos 100 mil para quem quer força e segurança.', 29, NOW() - INTERVAL '16 days'),
('66666666-0111-0000-0000-000000000003', '33333333-3333-3333-3333-333333333111', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Seguro e peças de lataria exigem atenção, mas o carro entrega demais.', 20, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0111-0000-0000-000000000001', '33333333-3333-3333-3333-333333333111', 'ajMiFV63Zb4', 'Carro Chefe', 'Avaliação Equinox Premier 2018 - o SUV de luxo 2.0 turbo da Chevrolet GM', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Chevrolet Equinox Premier 2.0 Turbo AT9 AWD.', 'RECOMENDADO', 1),
('77777777-0111-0000-0000-000000000002', '33333333-3333-3333-3333-333333333111', 'CAJZky3pQB4', 'Opinião Sincera', 'Chevrolet Equinox Premier 2.0: A melhor versão? Consumo, problemas, preço, avaliação completa. Vale?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Chevrolet Equinox Premier 2.0 Turbo AT9 AWD.', 'RECOMENDADO', 2),
('77777777-0111-0000-0000-000000000003', '33333333-3333-3333-3333-333333333111', 'gFOF-OimObY', 'Opinião Sincera', 'Nova Chevrolet Equinox Premier 2022: Consumo, problemas, preço, avaliação completa. Vale a pena?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Chevrolet Equinox Premier 2.0 Turbo AT9 AWD.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

