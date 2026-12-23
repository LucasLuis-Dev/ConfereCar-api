-- Update existing Sandero seed with real photo, owner rating and community consensus
UPDATE vehicle_generations
SET thumbnail_url = '/images/cars/sandero-1-0-16v-2012.jpg',
    owner_rating = 8.1,
    review_consensus = 'Proprietários elogiam o espaço interno generoso, robustez da suspensão em ruas ruins e baixo custo de peças. As críticas recorrentes apontam desempenho limitado em subidas, acabamento simples e necessidade de regulagem periódica de válvulas no motor D4D.',
    updated_at = NOW()
WHERE slug = 'sandero-1-0-16v-2012';

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at)
VALUES
('66666666-0001-0000-0000-000000000001', '33333333-3333-3333-3333-333333333333', 'Dono há 3 anos', 'YouTube', 8.4, 'Carro honesto para o primeiro carro: não quebra fácil, cabe a família toda e aguenta lombada e buraco sem reclamar. Só peca nas retomadas com ar ligado.', 24, NOW() - INTERVAL '18 days'),
('66666666-0001-0000-0000-000000000002', '33333333-3333-3333-3333-333333333333', 'Ex-proprietário (92 mil km)', 'Reddit r/carros', 7.8, 'Fiquei 4 anos com um 2012. O único susto foi óleo na coifa do semieixo lado câmbio; depois que troquei e regulei válvulas, ficou perfeito.', 19, NOW() - INTERVAL '32 days'),
('66666666-0001-0000-0000-000000000003', '33333333-3333-3333-3333-333333333333', 'Dono há 2 anos', 'Opinião de Donos', 8.1, 'Acabamento simples e faz uns barulhos de plástico, mas em manutenção é imbatível na faixa dos R$ 26 mil.', 12, NOW() - INTERVAL '45 days')
ON CONFLICT (id) DO NOTHING;

-- Brands
INSERT INTO brands (id, name, slug, logo_url, active) VALUES
('11111111-1111-1111-1111-111111111102', 'Chevrolet',  'chevrolet',  NULL, TRUE),
('11111111-1111-1111-1111-111111111103', 'Honda',      'honda',      NULL, TRUE),
('11111111-1111-1111-1111-111111111104', 'Hyundai',    'hyundai',    NULL, TRUE),
('11111111-1111-1111-1111-111111111105', 'Volkswagen', 'volkswagen', NULL, TRUE),
('11111111-1111-1111-1111-111111111106', 'Fiat',       'fiat',       NULL, TRUE),
('11111111-1111-1111-1111-111111111107', 'Toyota',     'toyota',     NULL, TRUE),
('11111111-1111-1111-1111-111111111108', 'Ford',       'ford',       NULL, TRUE),
('11111111-1111-1111-1111-111111111109', 'Nissan',     'nissan',     NULL, TRUE)
ON CONFLICT (slug) DO NOTHING;

-- Models
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222202', '11111111-1111-1111-1111-111111111102', 'Onix',    'onix',    'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222203', '11111111-1111-1111-1111-111111111103', 'Fit',     'fit',     'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222204', '11111111-1111-1111-1111-111111111104', 'HB20',    'hb20',    'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222205', '11111111-1111-1111-1111-111111111105', 'Gol',     'gol',     'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222206', '11111111-1111-1111-1111-111111111106', 'Uno',     'uno',     'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222207', '11111111-1111-1111-1111-111111111107', 'Etios',   'etios',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222208', '11111111-1111-1111-1111-111111111108', 'Ka',      'ka',      'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222209', '11111111-1111-1111-1111-111111111109', 'March',   'march',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222210', '11111111-1111-1111-1111-111111111106', 'Palio',   'palio',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222211', '11111111-1111-1111-1111-111111111105', 'Fox',     'fox',     'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222212', '11111111-1111-1111-1111-111111111107', 'Corolla', 'corolla', 'SEDA_MEDIO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 1. Chevrolet Onix LT 1.4 8V SPE/4 (2013-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333302', '22222222-2222-2222-2222-222222222202', 'onix-1-4-spe4-2015', 'Onix LT 1.4 8V SPE/4 (2013–2016)', 'SPE/4', 2013, 2016, 'MANUAL', 'LOW', 98, '/images/cars/onix-1-4-spe4-2015.jpg', 8.4,
    'Um dos usados mais líquidos do Brasil. Donos destacam mecânica Família I confiável, bom acerto do câmbio manual e central MyLink prática. As ressalvas recaem sobre suspensão mais firme, tampa de válvula plástica e acabamento simples.',
    '{"displacementCc":1389,"powerHp":106,"torqueKgfm":13.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":280}'::jsonb,
    '{"pros":["Mecânica Família I barata e conhecida em qualquer oficina","Ótima liquidez de revenda no Brasil","Bom desempenho urbano com motor 1.4"],"cons":["Acabamento interno simples","Espaço traseiro apenas mediano","Porta-malas compacto de 280L"]}'::jsonb,
    '{"urbanKmL":9.6,"highwayKmL":13.2,"notes":"Média real com gasolina em uso misto."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0002-0000-0000-000000000001', '33333333-3333-3333-3333-333333333302', 'Vazamento na tampa de válvulas plástica', 'Junta e tampa empenam com ciclos térmicos, gerando cheiro de óleo queimado e sujeira na parte frontal do motor.', 'MEDIUM', 0.78, 380.00, 26),
('44444444-0002-0000-0000-000000000002', '33333333-3333-3333-3333-333333333302', 'Falha na bobina e desgaste precoce do sensor de nível', 'Bobina de ignição resseca e gera falhas de cilindro; marcador de combustível pode travar com etanol adulterado.', 'MEDIUM', 0.69, 490.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0002-0000-0000-000000000001', '33333333-3333-3333-3333-333333333302', 'MOTOR_VAZAMENTOS', 'Conferir tampa de válvulas e reservatório de arrefecimento', 'Verifique se há óleo ao redor da tampa de válvulas e confirme líquido de arrefecimento limpo (sem ferrugem).', 'ESSENTIAL', 1),
('55555555-0002-0000-0000-000000000002', '33333333-3333-3333-3333-333333333302', 'ELETRICA', 'Testar MyLink, travas e vidro elétrico', 'Teste resposta do touch screen e todos os vidros elétricos em sequência.', 'RECOMMENDED', 2),
('55555555-0002-0000-0000-000000000003', '33333333-3333-3333-3333-333333333302', 'SUSPENSAO_FREIOS', 'Ouvir bieletas e batentes em rua irregular', 'Dirija em piso irregular procurando batidas secas na dianteira.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333302', 2690.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":170.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":145.00,"sampleSize":15,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":155.00,"sampleSize":19,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":760.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":990.00,"sampleSize":12,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":470.00,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333302', '004424-5', 'dezembro de 2026', 2015, 44800.00, 39400.00, 43000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0002-0000-0000-000000000001', '33333333-3333-3333-3333-333333333302', 'Dono há 4 anos', 'YouTube', 8.6, 'Manutenção extremamente tranquila e o 1.4 anda bem melhor que o 1.0 na estrada. Revendi rápido quando precisei.', 31, NOW() - INTERVAL '12 days'),
('66666666-0002-0000-0000-000000000002', '33333333-3333-3333-3333-333333333302', 'Dono há 2 anos (78 mil km)', 'Reddit r/carros', 8.2, 'Único defeito chato foi a junta da tampa de válvulas que sujava de óleo, custou barato resolver. Excelente opção até 45 mil.', 22, NOW() - INTERVAL '25 days'),
('66666666-0002-0000-0000-000000000003', '33333333-3333-3333-3333-333333333302', 'Ex-proprietário', 'Opinião de Donos', 8.3, 'Carro bem acertado de direção e fácil de achar peça em qualquer cidade. Só senti falta de mais porta-malas.', 15, NOW() - INTERVAL '40 days')
ON CONFLICT (id) DO NOTHING;

-- 2. Honda Fit LX 1.4 16V i-VTEC Automático (2009-2014)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333303', '22222222-2222-2222-2222-222222222203', 'fit-1-4-ivtec-2012', 'Fit LX 1.4 16V i-VTEC Automático (2009–2014)', 'i-VTEC', 2009, 2014, 'AUTOMATIC', 'MEDIUM', 96, '/images/cars/fit-1-4-ivtec-2012.jpg', 8.7,
    'Referência absoluta de confiabilidade mecânica e modularidade interna (bancos Magic Seat). Donos destacam câmbio automático tradicional muito durável e baixo consumo. Pontos de atenção: frente baixa, bobinas individuais caras e coxim hidráulico do motor.',
    '{"displacementCc":1339,"powerHp":101,"torqueKgfm":13.0,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":384}'::jsonb,
    '{"pros":["Confiabilidade Honda acima da média","Modularidade interna incrível (Magic Seat)","Motor com corrente de comando"],"cons":["Peças originais mais caras que populares","Frente raspa com facilidade em valetas","Isolamento acústico apenas regular"]}'::jsonb,
    '{"urbanKmL":9.4,"highwayKmL":13.8,"notes":"Média real com gasolina e câmbio automático de 5 marchas."}'::jsonb,
    '["URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0003-0000-0000-000000000001', '33333333-3333-3333-3333-333333333303', 'Coxim hidráulico do motor rompido', 'Causa vibração excessiva no volante e painel ao engatar D ou R parado no semáforo.', 'MEDIUM', 0.76, 850.00, 29),
('44444444-0003-0000-0000-000000000002', '33333333-3333-3333-3333-333333333303', 'Falha em bobinas de ignição e regulagem de válvulas', 'Gera engasgos em baixa rotação; exige velas corretas e regulagem periódica para evitar falha prematura das bobinas.', 'HIGH', 0.68, 1100.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0003-0000-0000-000000000001', '33333333-3333-3333-3333-333333333303', 'CAMBIO', 'Testar trocas suaves e histórico de fluido do câmbio', 'Engate P-R-N-D parado e observe vibração ou trancos; peça comprovante de troca do fluido ATF original.', 'ESSENTIAL', 1),
('55555555-0003-0000-0000-000000000002', '33333333-3333-3333-3333-333333333303', 'MOTOR_VAZAMENTOS', 'Observar coxim superior direito e marcha lenta', 'Verifique trincas no coxim lado passageiro e se há falha/falta de força em baixa.', 'ESSENTIAL', 2),
('55555555-0003-0000-0000-000000000003', '33333333-3333-3333-3333-333333333303', 'CARROCERIA_DOC', 'Inspecionar parte inferior do para-choque e alinhamento', 'Por ser baixo, confira ralados profundos no radiador inferior e marcas de colisão traseira.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333303', 3540.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":240.00,"sampleSize":14,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":360.00,"sampleSize":11,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":210.00,"sampleSize":16,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":980.00,"sampleSize":12,"trustedBrands":["KYB","Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio automático (ATF)","medianPriceBrl":890.00,"sampleSize":9,"trustedBrands":["Honda Genuine","Idemitsu"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":860.00,"sampleSize":10,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333303', '014062-7', 'dezembro de 2026', 2012, 46900.00, 41300.00, 45000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0003-0000-0000-000000000001', '33333333-3333-3333-3333-333333333303', 'Dono há 5 anos', 'YouTube', 9.0, 'Rodei mais de 60 mil km só fazendo óleo, filtros e fluido de câmbio. Os bancos rebatíveis resolvem qualquer mudança pequena.', 38, NOW() - INTERVAL '9 days'),
('66666666-0003-0000-0000-000000000002', '33333333-3333-3333-3333-333333333303', 'Dono há 3 anos (115 mil km)', 'Reddit r/carros', 8.5, 'Compre um bem cuidado porque peça original Honda não é barata. Troquei coxim hidráulico e duas bobinas; fora isso é tanque de guerra.', 27, NOW() - INTERVAL '21 days'),
('66666666-0003-0000-0000-000000000003', '33333333-3333-3333-3333-333333333303', 'Proprietário em SP', 'Opinião de Donos', 8.6, 'No trânsito pesado o câmbio automático faz toda a diferença e o consumo ainda fica honesto.', 18, NOW() - INTERVAL '33 days')
ON CONFLICT (id) DO NOTHING;

-- 3. Hyundai HB20 Comfort 1.0 12V Kappa (2013-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333304', '22222222-2222-2222-2222-222222222204', 'hb20-1-0-kappa-2015', 'HB20 Comfort 1.0 12V Kappa (2013–2016)', 'Kappa', 2013, 2016, 'MANUAL', 'LOW', 94, '/images/cars/hb20-1-0-kappa-2015.jpg', 8.5,
    'Elogiado pelo acabamento superior aos rivais da época, motor 3 cilindros econômico com corrente de comando e boa ergonomia. Críticas frequentes: suspensão traseira macia demais (dá fim de curso carregado) e custo de funilaria.',
    '{"displacementCc":998,"powerHp":80,"torqueKgfm":10.2,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":300}'::jsonb,
    '{"pros":["Ótimo acabamento para um compacto","Motor econômico com corrente de comando","Excelente revenda"],"cons":["Suspensão traseira cede com carro cheio","Seguro e funilaria um pouco acima da média","Espaço interno traseiro justo"]}'::jsonb,
    '{"urbanKmL":10.8,"highwayKmL":14.5,"notes":"Excelente economia urbana com gasolina."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0004-0000-0000-000000000001', '33333333-3333-3333-3333-333333333304', 'Fim de curso e barulho na suspensão traseira', 'Molas traseiras moles cedem rápido com bagagem e passageiros, causando batida seca nos batentes.', 'LOW', 0.77, 620.00, 23),
('44444444-0004-0000-0000-000000000002', '33333333-3333-3333-3333-333333333304', 'Coxim do motor e trinca na chave de seta', 'Vibração característica do 3 cilindros acelera desgaste do coxim; folga no comando de seta ocorre com alto uso.', 'MEDIUM', 0.58, 540.00, 14)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0004-0000-0000-000000000001', '33333333-3333-3333-3333-333333333304', 'SUSPENSAO_FREIOS', 'Avaliar traseira e batentes em lombadas', 'Teste em lombada com atenção a batidas secas vindas dos amortecedores traseiros.', 'ESSENTIAL', 1),
('55555555-0004-0000-0000-000000000002', '33333333-3333-3333-3333-333333333304', 'MOTOR_VAZAMENTOS', 'Observar vibração em marcha lenta', 'No 3 cilindros, trepidação excessiva dentro da cabine costuma indicar coxim cansado.', 'ESSENTIAL', 2),
('55555555-0004-0000-0000-000000000003', '33333333-3333-3333-3333-333333333304', 'ELETRICA', 'Checar ar-condicionado e chave de seta', 'Confirme refrigeração rápida e retorno automático da seta.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333304', 2780.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":185.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Wega"]},{"partCategory":"VELAS","partName":"Jogo 3 velas de ignição","medianPriceBrl":125.00,"sampleSize":13,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":165.00,"sampleSize":17,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":820.00,"sampleSize":12,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1040.00,"sampleSize":10,"trustedBrands":["Valeo","LuK","Sachs"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":445.00,"sampleSize":12,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333304', '015088-6', 'dezembro de 2026', 2015, 48200.00, 42400.00, 46300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0004-0000-0000-000000000001', '33333333-3333-3333-3333-333333333304', 'Dono há 3 anos', 'YouTube', 8.7, 'Muito econômico no dia a dia e parece carro de categoria acima por dentro. Não troco tão cedo.', 29, NOW() - INTERVAL '14 days'),
('66666666-0004-0000-0000-000000000002', '33333333-3333-3333-3333-333333333304', 'Dona há 2 anos', 'Reddit r/carros', 8.3, 'Com 4 adultos no carro a traseira abaixa bem e bate no batente. Para casal e cidade é sensacional.', 17, NOW() - INTERVAL '28 days'),
('66666666-0004-0000-0000-000000000003', '33333333-3333-3333-3333-333333333304', 'Dono há 4 anos (88 mil km)', 'Opinião de Donos', 8.5, 'Corrente de comando dá uma paz danada. Só fiz manutenção preventiva e troquei pastilhas e pneus.', 14, NOW() - INTERVAL '50 days')
ON CONFLICT (id) DO NOTHING;

-- 4. Volkswagen Gol G6 1.6 8V EA111 (2013-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333305', '22222222-2222-2222-2222-222222222205', 'gol-1-6-ea111-2014', 'Gol G6 1.6 8V EA111 (2013–2016)', 'EA111', 2013, 2016, 'MANUAL', 'LOW', 92, '/images/cars/gol-1-6-ea111-2014.jpg', 7.9,
    'Destaque para o câmbio MQ200 de engates precisos, força em baixa do motor 1.6 e peças em qualquer esquina. Pontos críticos: histórico rigoroso de óleo no EA111 (evita borra/tuchos batendo) e alto índice de roubo/seguro.',
    '{"displacementCc":1598,"powerHp":104,"torqueKgfm":15.6,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":285}'::jsonb,
    '{"pros":["Excelente câmbio manual MQ200","Peças baratas e abundantes","Bom torque em baixa rotação"],"cons":["Motor EA111 sensível a óleo vencido","Seguro geralmente elevado","Espaço interno traseiro reduzido"]}'::jsonb,
    '{"urbanKmL":9.2,"highwayKmL":13.0,"notes":"Gasolina; desempenho ágil na cidade e estrada."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0005-0000-0000-000000000001', '33333333-3333-3333-3333-333333333305', 'Borra e desgaste prematuro de tuchos (EA111)', 'Uso de óleo fora da especificação VW ou atraso na troca gera baixa pressão de lubrificação e ruído metálico a frio.', 'CRITICAL', 0.72, 2400.00, 31),
('44444444-0005-0000-0000-000000000002', '33333333-3333-3333-3333-333333333305', 'Vazamento na carcaça da válvula termostática', 'Carcaça plástica trinca com o tempo, podendo causar superaquecimento se não for monitorada.', 'HIGH', 0.74, 480.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0005-0000-0000-000000000001', '33333333-3333-3333-3333-333333333305', 'MOTOR_VAZAMENTOS', 'Ouvir motor frio procurando tec-tec nos tuchos', 'Exija partida fria; ruído metálico contínuo ou tampa de óleo com crosta escura são sinais de alerta.', 'ESSENTIAL', 1),
('55555555-0005-0000-0000-000000000002', '33333333-3333-3333-3333-333333333305', 'MOTOR_VAZAMENTOS', 'Conferir arrefecimento e válvula termostática', 'Verifique marcas rosadas/esbranquiçadas abaixo da bobina e na carcaça da termostática.', 'ESSENTIAL', 2),
('55555555-0005-0000-0000-000000000003', '33333333-3333-3333-3333-333333333305', 'CARROCERIA_DOC', 'Checar histórico de uso em aplicativo/frota', 'Avalie desgaste excessivo de volante, pedais e banco do motorista compatível com a km.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333305', 2390.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":150.00,"sampleSize":22,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":130.00,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":135.00,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":680.00,"sampleSize":16,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":875.00,"sampleSize":15,"trustedBrands":["LuK","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":420.00,"sampleSize":19,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333305', '005275-2', 'dezembro de 2026', 2014, 37600.00, 33100.00, 36100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0005-0000-0000-000000000001', '33333333-3333-3333-3333-333333333305', 'Dono há 3 anos', 'YouTube', 8.1, 'O 1.6 anda muito bem e o câmbio da VW é uma delícia. Trocando óleo sintético a cada 7 mil km, zero dor de cabeça.', 25, NOW() - INTERVAL '11 days'),
('66666666-0005-0000-0000-000000000002', '33333333-3333-3333-3333-333333333305', 'Mecânico e dono', 'Reddit r/carros', 7.7, 'Se pegar de dono relaxado o EA111 cobra a conta. Procure unidade com histórico de arrefecimento e aditivo.', 21, NOW() - INTERVAL '27 days'),
('66666666-0005-0000-0000-000000000003', '33333333-3333-3333-3333-333333333305', 'Dono há 2 anos', 'Opinião de Donos', 7.9, 'Fácil de manter barato, mas o seguro pesou mais do que eu esperava na cotação.', 13, NOW() - INTERVAL '41 days')
ON CONFLICT (id) DO NOTHING;

-- 5. Fiat Uno Way 1.0 8V Fire Evo (2011-2014)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333306', '22222222-2222-2222-2222-222222222206', 'uno-1-0-fire-evo-2013', 'Uno Way 1.0 8V Fire Evo (2011–2014)', 'Fire Evo', 2011, 2014, 'MANUAL', 'LOW', 90, '/images/cars/uno-1-0-fire-evo-2013.jpg', 8.2,
    'Um dos carros mais baratos de manter do país. Motor Fire Evo é famoso pela durabilidade e simplicidade mecânica. Pontos negativos: fraco na estrada, acabamento espartano e isolamento acústico simples.',
    '{"displacementCc":999,"powerHp":75,"torqueKgfm":9.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":290}'::jsonb,
    '{"pros":["Manutenção mais barata da categoria","Excelente altura livre do solo (Way)","Ótima economia urbana"],"cons":["Desempenho modesto em rodovias","Plásticos simples sujeitos a ruídos","Insonorização básica"]}'::jsonb,
    '{"urbanKmL":10.7,"highwayKmL":13.9,"notes":"Gasolina; muito econômico no ciclo urbano."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0006-0000-0000-000000000001', '33333333-3333-3333-3333-333333333306', 'Vazamento na junta da tampa de válvulas e cárter', 'Ressecamento comum no Fire Evo após 70 mil km; reparo simples e barato.', 'LOW', 0.75, 290.00, 24),
('44444444-0006-0000-0000-000000000002', '33333333-3333-3333-3333-333333333306', 'Vazamento no radiador de ar quente / selos', 'Uso de água da torneira corrói selos do bloco e gera perda lenta de arrefecimento.', 'MEDIUM', 0.62, 460.00, 15)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0006-0000-0000-000000000001', '33333333-3333-3333-3333-333333333306', 'MOTOR_VAZAMENTOS', 'Checar tampa de válvulas e reservatório de água', 'Olhe sinais de ferrugem no reservatório e vazamento lateral na tampa de válvulas.', 'ESSENTIAL', 1),
('55555555-0006-0000-0000-000000000002', '33333333-3333-3333-3333-333333333306', 'CAMBIO', 'Testar engates de 1ª, 2ª e ré', 'Confirme engates firmes sem folga excessiva no trambulador.', 'RECOMMENDED', 2),
('55555555-0006-0000-0000-000000000003', '33333333-3333-3333-3333-333333333306', 'SUSPENSAO_FREIOS', 'Avaliar bandejas e buchas dianteiras', 'Inspecione se há puxada para um lado ou folga nas buchas da bandeja.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333306', 2190.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":135.00,"sampleSize":21,"trustedBrands":["Tecfil","Mann","Mahle"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.00,"sampleSize":17,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":120.00,"sampleSize":19,"trustedBrands":["Cobreq","TRW"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":620.00,"sampleSize":15,"trustedBrands":["Cofap","Nakata"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":820.00,"sampleSize":13,"trustedBrands":["Valeo","LuK"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":380.00,"sampleSize":18,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333306', '001307-2', 'dezembro de 2026', 2013, 29400.00, 25900.00, 28200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0006-0000-0000-000000000001', '33333333-3333-3333-3333-333333333306', 'Dono há 6 anos', 'YouTube', 8.4, 'Motor Fire não tem segredo. Manutenção cabe no bolso de qualquer estudante e encara estrada de terra leve.', 28, NOW() - INTERVAL '10 days'),
('66666666-0006-0000-0000-000000000002', '33333333-3333-3333-3333-333333333306', 'Dono há 2 anos', 'Reddit r/carros', 8.0, 'Para cidade é nota 10; na rodovia acima de 110 km/h sente falta de motor e isolamento acústico.', 16, NOW() - INTERVAL '22 days'),
('66666666-0006-0000-0000-000000000003', '33333333-3333-3333-3333-333333333306', 'Proprietário em MG', 'Opinião de Donos', 8.2, 'Altura do Uno Way salva demais nas ruas ruins de bairro. Recomendo demais até 30 mil.', 11, NOW() - INTERVAL '38 days')
ON CONFLICT (id) DO NOTHING;

-- 6. Toyota Etios X 1.3 16V Dual VVT-i (2013-2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333307', '22222222-2222-2222-2222-222222222207', 'etios-1-3-vvti-2015', 'Etios X 1.3 16V Dual VVT-i (2013–2017)', 'Dual VVT-i', 2013, 2017, 'MANUAL', 'LOW', 91, '/images/cars/etios-1-3-vvti-2015.jpg', 9.0,
    'Um dos carros com maior índice de satisfação entre donos no Brasil: fama de indestrutível, econômico, direção elétrica leve e corrente de comando. A única reclamação recorrente é o visual e o painel central.',
    '{"displacementCc":1329,"powerHp":90,"torqueKgfm":12.8,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":270}'::jsonb,
    '{"pros":["Confiabilidade Toyota fora da curva","Corrente de comando e baixa visita à oficina","Excelente consumo urbano e rodoviário"],"cons":["Visual conservador e painel central polarizador","Acabamento interno simples","Porta-malas pequeno de 270L"]}'::jsonb,
    '{"urbanKmL":11.2,"highwayKmL":14.9,"notes":"Um dos mais econômicos 1.3 do mercado."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0007-0000-0000-000000000001', '33333333-3333-3333-3333-333333333307', 'Desgaste de buchas da barra estabilizadora', 'Gera pequenos rangidos na dianteira em pisos ruins; reparo simples.', 'LOW', 0.51, 320.00, 12),
('44444444-0007-0000-0000-000000000002', '33333333-3333-3333-3333-333333333307', 'Risco de borra apenas se negligenciado óleo', 'Apesar de robusto, modelos ex-aplicativo com trocas atrasadas exigem checagem cuidadosa.', 'MEDIUM', 0.34, 950.00, 9)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0007-0000-0000-000000000001', '33333333-3333-3333-3333-333333333307', 'CARROCERIA_DOC', 'Verificar indícios de uso em aplicativo', 'Etios é muito usado em Uber; cheque desgaste de pedais, banco e histórico de revisões.', 'ESSENTIAL', 1),
('55555555-0007-0000-0000-000000000002', '33333333-3333-3333-3333-333333333307', 'SUSPENSAO_FREIOS', 'Testar barra estabilizadora e direção elétrica', 'Faça manobras lentas atentando a estalos ou folgas.', 'RECOMMENDED', 2),
('55555555-0007-0000-0000-000000000003', '33333333-3333-3333-3333-333333333307', 'MOTOR_VAZAMENTOS', 'Conferir líquido de arrefecimento original', 'Prefira unidades com líquido rosa limpo e sem óleo na tampa superior.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333307', 2740.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":190.00,"sampleSize":14,"trustedBrands":["Mann","Mahle","Denso"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":310.00,"sampleSize":11,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":175.00,"sampleSize":15,"trustedBrands":["Cobreq","TRW"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":790.00,"sampleSize":11,"trustedBrands":["KYB","Cofap"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":960.00,"sampleSize":9,"trustedBrands":["Aisin","Valeo","LuK"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios","medianPriceBrl":315.00,"sampleSize":12,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333307', '002122-9', 'dezembro de 2026', 2015, 45200.00, 39800.00, 43400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0007-0000-0000-000000000001', '33333333-3333-3333-3333-333333333307', 'Dono há 4 anos', 'YouTube', 9.2, 'Pode ser feio por dentro, mas é o carro mais confiável que já tive. Roda com cheiro de gasolina e nunca me deixou na mão.', 34, NOW() - INTERVAL '8 days'),
('66666666-0007-0000-0000-000000000002', '33333333-3333-3333-3333-333333333307', 'Dono há 2 anos (98 mil km)', 'Reddit r/carros', 8.9, 'Melhor compra racional até 50 mil. Você esquece que tem mecânico, só troca óleo e filtro.', 26, NOW() - INTERVAL '19 days'),
('66666666-0007-0000-0000-000000000003', '33333333-3333-3333-3333-333333333307', 'Ex-proprietário', 'Opinião de Donos', 8.8, 'Me acostumei com o painel central em 2 dias. Mecânica impressiona mesmo.', 15, NOW() - INTERVAL '36 days')
ON CONFLICT (id) DO NOTHING;

-- 7. Ford Ka SE 1.0 12V Ti-VCT 3C (2015-2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333308', '22222222-2222-2222-2222-222222222208', 'ka-1-0-tivct-2017', 'Ka SE 1.0 12V Ti-VCT 3C (2015–2018)', 'Ti-VCT 3C', 2015, 2018, 'MANUAL', 'MEDIUM', 89, '/images/cars/ka-1-0-tivct-2017.jpg', 7.8,
    'Ótimo acerto dinâmico, economia exemplar e bom pacote de equipamentos pelo preço. Porém, exige rigor absoluto na troca da correia dentada banhada a óleo e uso do lubrificante especificado pela Ford para evitar danos graves no motor.',
    '{"displacementCc":997,"powerHp":85,"torqueKgfm":10.7,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":257}'::jsonb,
    '{"pros":["Excelente dirigibilidade e direção elétrica leve","Ótima potência para um 1.0","Muito econômico no dia a dia"],"cons":["Correia dentada banhada a óleo exige cuidado máximo","Porta-malas pequeno de 257L","Mão de obra específica para troca da correia"]}'::jsonb,
    '{"urbanKmL":11.0,"highwayKmL":14.7,"notes":"Excelente média urbana com gasolina."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0008-0000-0000-000000000001', '33333333-3333-3333-3333-333333333308', 'Esfarelamento da correia banhada a óleo', 'Óleo incorreto degrada a correia e entope o pescador de óleo, podendo fundir o motor.', 'CRITICAL', 0.79, 3200.00, 42),
('44444444-0008-0000-0000-000000000002', '33333333-3333-3333-3333-333333333308', 'Coxim hidráulico do motor e folga no trambulador', 'Causa vibração forte em marcha lenta e dificuldade para engatar ré.', 'MEDIUM', 0.61, 690.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0008-0000-0000-000000000001', '33333333-3333-3333-3333-333333333308', 'MOTOR_VAZAMENTOS', 'Exigir notas fiscais do óleo 5W20 WSS-M2C948-B e correia', 'Sem histórico comprovado de óleo correto ou troca da correia, inclua esse custo na negociação.', 'ESSENTIAL', 1),
('55555555-0008-0000-0000-000000000002', '33333333-3333-3333-3333-333333333308', 'MOTOR_VAZAMENTOS', 'Checar luz de óleo no painel após partida fria', 'A luz deve apagar imediatamente; demora pode indicar pescador parcialmente obstruído.', 'ESSENTIAL', 2),
('55555555-0008-0000-0000-000000000003', '33333333-3333-3333-3333-333333333308', 'CAMBIO', 'Testar suavidade dos engates da ré e 1ª marcha', 'Verifique se há arranhado ou folga excessiva na alavanca.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333308', 3290.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":185.00,"sampleSize":15,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 3 velas de ignição","medianPriceBrl":150.00,"sampleSize":12,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":165.00,"sampleSize":16,"trustedBrands":["Cobreq","TRW"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":820.00,"sampleSize":11,"trustedBrands":["Cofap","Motorcraft"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1050.00,"sampleSize":10,"trustedBrands":["LuK","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia banhada a óleo + junta","medianPriceBrl":920.00,"sampleSize":10,"trustedBrands":["Ford Genuine","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333308', '003408-8', 'dezembro de 2026', 2017, 43900.00, 38600.00, 42100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0008-0000-0000-000000000001', '33333333-3333-3333-3333-333333333308', 'Dono há 3 anos', 'YouTube', 8.0, 'O carrinho é muito gostoso de dirigir e econômico, mas só compre se tiver certeza do óleo usado ou já faça a troca da correia.', 30, NOW() - INTERVAL '13 days'),
('66666666-0008-0000-0000-000000000002', '33333333-3333-3333-3333-333333333308', 'Ex-proprietário', 'Reddit r/carros', 7.4, 'Gastei caro na troca preventiva da correia banhada a óleo, mas evitou perder o motor. Fora isso, nunca incomodou.', 23, NOW() - INTERVAL '26 days'),
('66666666-0008-0000-0000-000000000003', '33333333-3333-3333-3333-333333333308', 'Dona há 2 anos', 'Opinião de Donos', 8.1, 'Super ágil na cidade e fácil de estacionar em qualquer vaga.', 11, NOW() - INTERVAL '44 days')
ON CONFLICT (id) DO NOTHING;

-- 8. Nissan March SV 1.6 16V HR16DE (2012-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333309', '22222222-2222-2222-2222-222222222209', 'march-1-6-hr16de-2014', 'March SV 1.6 16V HR16DE (2012–2016)', 'HR16DE', 2012, 2016, 'MANUAL', 'LOW', 86, '/images/cars/march-1-6-hr16de-2014.jpg', 8.8,
    'Um dos melhores custos-benefícios escondidos do mercado de usados: motor 1.6 japonês com corrente de comando em uma carroceria leve, super ágil e econômico. Críticas: porta-malas pequeno e peças de acabamento mais difíceis.',
    '{"displacementCc":1598,"powerHp":111,"torqueKgfm":15.1,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":265}'::jsonb,
    '{"pros":["Relação peso-potência excelente","Motor HR16DE com corrente de comando","Raio de giro ótimo na cidade"],"cons":["Porta-malas pequeno de 265L","Peças de acabamento menos comuns","Revenda mais lenta que Onix/Gol"]}'::jsonb,
    '{"urbanKmL":10.4,"highwayKmL":14.2,"notes":"Desempenho de sobra mantendo consumo baixo."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0009-0000-0000-000000000001', '33333333-3333-3333-3333-333333333309', 'Bieletas e buchas da suspensão dianteira', 'Desgaste precoce em ruas muito esburacadas gera batidas secas.', 'LOW', 0.64, 380.00, 15),
('44444444-0009-0000-0000-000000000002', '33333333-3333-3333-3333-333333333309', 'Ruído no atuador / rolamento da embreagem', 'Após 80 mil km pode surgir chiado leve ao pressionar o pedal.', 'MEDIUM', 0.49, 1050.00, 11)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0009-0000-0000-000000000001', '33333333-3333-3333-3333-333333333309', 'SUSPENSAO_FREIOS', 'Checar dianteira em paralelepípedo', 'Busque ruídos de bieletas e buchas da bandeja em baixa velocidade.', 'ESSENTIAL', 1),
('55555555-0009-0000-0000-000000000002', '33333333-3333-3333-3333-333333333309', 'CAMBIO', 'Testar peso e ruído do pedal de embreagem', 'Pedal pesado ou chiado indica desgaste do conjunto.', 'ESSENTIAL', 2),
('55555555-0009-0000-0000-000000000003', '33333333-3333-3333-3333-333333333309', 'CARROCERIA_DOC', 'Avaliar integridade de acabamento e faróis', 'Peças de lataria Nissan têm custo mais alto; prefira unidades alinhadas.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333309', 2790.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.00,"sampleSize":11,"trustedBrands":["Mann","Mahle","Wega"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":290.00,"sampleSize":10,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":175.00,"sampleSize":14,"trustedBrands":["Cobreq","TRW"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":790.00,"sampleSize":10,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1010.00,"sampleSize":8,"trustedBrands":["Valeo","LuK"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios","medianPriceBrl":330.00,"sampleSize":10,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333309', '023108-8', 'dezembro de 2026', 2014, 36800.00, 32400.00, 35300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0009-0000-0000-000000000001', '33333333-3333-3333-3333-333333333309', 'Dono há 3 anos', 'YouTube', 9.0, 'Anda demais com esse 1.6 leve e bebe igual 1.0. Melhor segredo do mercado de usados abaixo de 40 mil.', 29, NOW() - INTERVAL '15 days'),
('66666666-0009-0000-0000-000000000002', '33333333-3333-3333-3333-333333333309', 'Dono há 2 anos', 'Reddit r/carros', 8.7, 'Espaço na frente é excelente, só falta porta-malas se viajar com muita mala.', 19, NOW() - INTERVAL '29 days'),
('66666666-0009-0000-0000-000000000003', '33333333-3333-3333-3333-333333333309', 'Ex-proprietário', 'Opinião de Donos', 8.6, 'Mecânica super confiável; troquei só óleo, pastilhas e bieletas em 3 anos.', 12, NOW() - INTERVAL '48 days')
ON CONFLICT (id) DO NOTHING;

-- 9. Fiat Palio Attractive 1.4 8V Fire Evo (2012-2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333310', '22222222-2222-2222-2222-222222222210', 'palio-1-4-fire-evo-2014', 'Palio Attractive 1.4 8V Fire Evo (2012–2016)', 'Fire Evo', 2012, 2016, 'MANUAL', 'LOW', 88, '/images/cars/palio-1-4-fire-evo-2014.jpg', 8.2,
    'Equilíbrio excelente entre conforto de rodagem, mecânica muito barata e fôlego extra do 1.4 em relação ao 1.0. Donos apontam pequenos vazamentos de junta e folgas no trambulador como pontos simples de resolver.',
    '{"displacementCc":1368,"powerHp":88,"torqueKgfm":12.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":290}'::jsonb,
    '{"pros":["Suspensão confortável no asfalto ruim","Peças baratas e manutenção simples","Fôlego bom para cidade e viagens curtas"],"cons":["Consumo apenas mediano com etanol","Acabamento com plásticos simples","Ergonomia do pedal levemente deslocada"]}'::jsonb,
    '{"urbanKmL":9.6,"highwayKmL":13.1,"notes":"Média real com gasolina em uso misto."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0010-0000-0000-000000000001', '33333333-3333-3333-3333-333333333310', 'Vazamento na junta da tampa de válvulas e retentor', 'Típico da linha Fire Evo com alta quilometragem; fácil solução.', 'LOW', 0.72, 340.00, 18),
('44444444-0010-0000-0000-000000000002', '33333333-3333-3333-3333-333333333310', 'Folga em buchas do trambulador', 'Deixa a alavanca de câmbio boba na troca de marchas.', 'LOW', 0.56, 260.00, 14)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0010-0000-0000-000000000001', '33333333-3333-3333-3333-333333333310', 'MOTOR_VAZAMENTOS', 'Conferir vazamento na parte superior e arrefecimento', 'Procure óleo na junta da tampa e confirme uso de aditivo no radiador.', 'ESSENTIAL', 1),
('55555555-0010-0000-0000-000000000002', '33333333-3333-3333-3333-333333333310', 'CAMBIO', 'Testar precisão dos engates', 'Engate todas as marchas verificando folga excessiva.', 'RECOMMENDED', 2),
('55555555-0010-0000-0000-000000000003', '33333333-3333-3333-3333-333333333310', 'ELETRICA', 'Checar vidros elétricos e ar-condicionado', 'Acione comandos de vidro nas duas portas e teste o ar gelando.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333310', 2290.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":145.00,"sampleSize":19,"trustedBrands":["Tecfil","Mann","Mahle"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":125.00,"sampleSize":16,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":130.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":650.00,"sampleSize":14,"trustedBrands":["Cofap","Nakata"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":850.00,"sampleSize":13,"trustedBrands":["Valeo","LuK"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":390.00,"sampleSize":17,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333310', '001364-1', 'dezembro de 2026', 2014, 34900.00, 30700.00, 33500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0010-0000-0000-000000000001', '33333333-3333-3333-3333-333333333310', 'Dono há 4 anos', 'YouTube', 8.4, 'Muito mais confortável que o Uno e mantém a manutenção ridiculamente barata da Fiat.', 20, NOW() - INTERVAL '16 days'),
('66666666-0010-0000-0000-000000000002', '33333333-3333-3333-3333-333333333310', 'Dono há 3 anos', 'Reddit r/carros', 8.0, 'Motor 1.4 faz toda diferença em subida comparado com o 1.0. Ótimo primeiro carro.', 15, NOW() - INTERVAL '31 days'),
('66666666-0010-0000-0000-000000000003', '33333333-3333-3333-3333-333333333310', 'Proprietário em PR', 'Opinião de Donos', 8.2, 'Zero sustos em 35 mil km rodados, só revisão básica.', 10, NOW() - INTERVAL '49 days')
ON CONFLICT (id) DO NOTHING;

-- 10. Volkswagen Fox Prime 1.6 8V EA111 (2011-2014)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333311', '22222222-2222-2222-2222-222222222211', 'fox-1-6-ea111-2013', 'Fox Prime 1.6 8V EA111 (2011–2014)', 'EA111', 2011, 2014, 'MANUAL', 'LOW', 85, '/images/cars/fox-1-6-ea111-2013.jpg', 8.0,
    'Posição de dirigir elevada, excelente espaço para cabeça e acabamento acima do Gol. Mesmo cuidado obrigatório do EA111: exigir óleo correto na especificação VW e verificar arrefecimento.',
    '{"displacementCc":1598,"powerHp":104,"torqueKgfm":15.6,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":260}'::jsonb,
    '{"pros":["Posição de dirigir elevada e ótima visibilidade","Acabamento superior ao Gol","Câmbio manual MQ200 excelente"],"cons":["Porta-malas pequeno com banco recuado","EA111 exige histórico rigoroso de óleo","Estabilidade lateral mais sensível a vento"]}'::jsonb,
    '{"urbanKmL":9.1,"highwayKmL":12.8,"notes":"Gasolina; bom fôlego urbano e rodoviário."}'::jsonb,
    '["URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0011-0000-0000-000000000001', '33333333-3333-3333-3333-333333333311', 'Borra/tuchos no motor EA111 por óleo atrasado', 'Risco grave em unidades sem histórico comprovado de lubrificação.', 'CRITICAL', 0.70, 2400.00, 25),
('44444444-0011-0000-0000-000000000002', '33333333-3333-3333-3333-333333333311', 'Micro-switch de fechadura e trinca na válvula termostática', 'Luz interna não acende ao abrir porta ou ocorre vazamento de aditivo.', 'MEDIUM', 0.66, 460.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0011-0000-0000-000000000001', '33333333-3333-3333-3333-333333333311', 'MOTOR_VAZAMENTOS', 'Ouvir motor frio (tuchos) e conferir arrefecimento', 'Evite unidades com ruído metálico contínuo ou água enferrujada no reservatório.', 'ESSENTIAL', 1),
('55555555-0011-0000-0000-000000000002', '33333333-3333-3333-3333-333333333311', 'ELETRICA', 'Testar travas, fechaduras e iluminação interna', 'Abra e feche todas as portas verificando aviso no painel.', 'RECOMMENDED', 2),
('55555555-0011-0000-0000-000000000003', '33333333-3333-3333-3333-333333333311', 'SUSPENSAO_FREIOS', 'Checar amortecedores e batentes', 'Dirija sobre valetas procurando barulho seco na dianteira.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333311', 2480.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":155.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":135.00,"sampleSize":16,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":145.00,"sampleSize":17,"trustedBrands":["Cobreq","TRW"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":710.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":905.00,"sampleSize":13,"trustedBrands":["LuK","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":430.00,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333311', '005283-3', 'dezembro de 2026', 2013, 35800.00, 31500.00, 34400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0011-0000-0000-000000000001', '33333333-3333-3333-3333-333333333311', 'Dono há 3 anos', 'YouTube', 8.2, 'Bem mais confortável e espaçoso na cabine que o Gol. Ótimo para quem é alto.', 21, NOW() - INTERVAL '17 days'),
('66666666-0011-0000-0000-000000000002', '33333333-3333-3333-3333-333333333311', 'Dono há 2 anos', 'Reddit r/carros', 7.8, 'Só exige cuidado com óleo sintético no EA111 e ficar de olho no arrefecimento.', 14, NOW() - INTERVAL '30 days'),
('66666666-0011-0000-0000-000000000003', '33333333-3333-3333-3333-333333333311', 'Ex-proprietário', 'Opinião de Donos', 8.0, 'Câmbio excelente e ótima visibilidade urbana.', 10, NOW() - INTERVAL '47 days')
ON CONFLICT (id) DO NOTHING;

-- 11. Toyota Corolla XEi 2.0 16V Dual VVT-i Automático (2012-2014)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333312', '22222222-2222-2222-2222-222222222212', 'corolla-2-0-xei-2013', 'Corolla XEi 2.0 16V Automático (2012–2014)', '3ZR-FBE', 2012, 2014, 'AUTOMATIC', 'MEDIUM', 93, '/images/cars/corolla-2-0-xei-2013.jpg', 9.1,
    'Ícone de confiabilidade, conforto e liquidez entre sedãs médios usados. Donos destacam durabilidade impressionante do motor 2.0 e câmbio automático de 4 marchas. Pontos de atenção: consumo urbano mais alto e seguro elevado em capitais.',
    '{"displacementCc":1987,"powerHp":153,"torqueKgfm":20.7,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":470}'::jsonb,
    '{"pros":["Durabilidade e liquidez lendárias","Porta-malas de 470L e muito conforto","Excelente desempenho em estrada"],"cons":["Câmbio automático de 4 marchas eleva consumo","Seguro geralmente mais alto","Frente mais comprida e baixa em rampas"]}'::jsonb,
    '{"urbanKmL":7.9,"highwayKmL":12.1,"notes":"Gasolina; ótimo em estrada, moderado na cidade."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0012-0000-0000-000000000001', '33333333-3333-3333-3333-333333333312', 'Estalo na caixa de direção elétrica', 'Com o passar dos anos pode surgir pequena folga na bucha interna da coluna elétrica.', 'MEDIUM', 0.54, 1200.00, 16),
('44444444-0012-0000-0000-000000000002', '33333333-3333-3333-3333-333333333312', 'Ressecamento de coxins e bomba d''água após 120 mil km', 'Desgaste natural de quilometragem alta; peças de reposição duram muito.', 'LOW', 0.45, 980.00, 13)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0012-0000-0000-000000000001', '33333333-3333-3333-3333-333333333312', 'SUSPENSAO_FREIOS', 'Verificar estalos na coluna de direção elétrica', 'Gire o volante de batente a batente em piso irregular ouvindo estalos secos.', 'ESSENTIAL', 1),
('55555555-0012-0000-0000-000000000002', '33333333-3333-3333-3333-333333333312', 'CAMBIO', 'Checar histórico de fluido do câmbio automático', 'Trocas devem ser suaves e sem patinação; prefira histórico de manutenção.', 'ESSENTIAL', 2),
('55555555-0012-0000-0000-000000000003', '33333333-3333-3333-3333-333333333312', 'CARROCERIA_DOC', 'Confirmar autenticidade da quilometragem', 'Unidades muito rodadas costumam ter aparência nova; valide revisões no manual.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333312', 4120.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":250.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Denso"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":380.00,"sampleSize":13,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":245.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1190.00,"sampleSize":12,"trustedBrands":["KYB","Cofap"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio automático (ATF WS)","medianPriceBrl":1180.00,"sampleSize":10,"trustedBrands":["Toyota Genuine","Idemitsu"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":875.00,"sampleSize":11,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333312', '002111-3', 'dezembro de 2026', 2013, 64500.00, 56800.00, 61900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0012-0000-0000-000000000001', '33333333-3333-3333-3333-333333333312', 'Dono há 5 anos', 'YouTube', 9.4, 'Silencioso, confortável e não dá oficina nunca. Na estrada é muito estável e seguro para a família.', 41, NOW() - INTERVAL '7 days'),
('66666666-0012-0000-0000-000000000002', '33333333-3333-3333-3333-333333333312', 'Dono há 3 anos (132 mil km)', 'Reddit r/carros', 9.0, 'O único ponto fraco é o consumo urbano do câmbio 4 marchas, mas compensa 10x em paz de espírito e revenda.', 28, NOW() - INTERVAL '20 days'),
('66666666-0012-0000-0000-000000000003', '33333333-3333-3333-3333-333333333312', 'Proprietário em SC', 'Opinião de Donos', 8.9, 'Paz de espírito pura. Troquei óleo, pneus e fluido do câmbio em 3 anos.', 19, NOW() - INTERVAL '35 days')
ON CONFLICT (id) DO NOTHING;
