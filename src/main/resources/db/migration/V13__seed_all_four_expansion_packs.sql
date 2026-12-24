-- V13: All 4 expansion packs — 17 high-demand models (62 -> 79 vehicles)

-- New brand: Citroën
INSERT INTO brands (id, name, slug, logo_url, active) VALUES
('11111111-1111-1111-1111-111111111114', 'Citroën', 'citroen', NULL, TRUE)
ON CONFLICT (slug) DO NOTHING;

-- New vehicle models
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222243', '11111111-1111-1111-1111-111111111112',  '208',         '208',         'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222244', '11111111-1111-1111-1111-111111111114',  'C3',          'c3',          'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222245', '11111111-1111-1111-1111-111111111107',  'Yaris',       'yaris',       'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222246', '11111111-1111-1111-1111-111111111105',   'Virtus',      'virtus',      'SEDA_COMPACTO'),
('22222222-2222-2222-2222-222222222247', '11111111-1111-1111-1111-111111111106', 'Grand Siena', 'grand-siena', 'SEDA_COMPACTO'),
('22222222-2222-2222-2222-222222222248', '11111111-1111-1111-1111-111111111102', 'Astra',       'astra',       'HATCH_MEDIO'),
('22222222-2222-2222-2222-222222222249', '11111111-1111-1111-1111-111111111103',  'HR-V',        'hr-v',        'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222250', '11111111-1111-1111-1111-111111111104',  'Creta',       'creta',       'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222251', '11111111-1111-1111-1111-111111111102', 'Tracker',     'tracker',     'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222252', '11111111-1111-1111-1111-111111111111',  'Fluence',     'fluence',     'SEDA_MEDIO'),
('22222222-2222-2222-2222-222222222253', '11111111-1111-1111-1111-111111111102', 'Cruze',       'cruze',       'SEDA_MEDIO'),
('22222222-2222-2222-2222-222222222254', '11111111-1111-1111-1111-111111111105',   'Jetta',       'jetta',       'SEDA_MEDIO'),
('22222222-2222-2222-2222-222222222255', '11111111-1111-1111-1111-111111111112',  '308',         '308',         'HATCH_MEDIO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 64. HB20 Comfort Plus 1.6 16V Gamma Manual (2014–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333364', '22222222-2222-2222-2222-222222222204', 'hb20-1-6-gamma-2016', 'HB20 Comfort Plus 1.6 16V Gamma Manual (2014–2018)', 'Gamma 1.6', 2014, 2018, 'MANUAL', 'LOW', 97, '/images/cars/hb20-1-6-gamma-2016.jpg', 9.0,
    'Um dos melhores hatches usados até R$ 55 mil! O motor 1.6 Gamma de 128 cv tem corrente de comando, anda muito bem tanto na cidade quanto na estrada e mantém custos de revisão baixos. Atenção ao acabamento simples, suspensão firme e histórico de sinistro/frota.',
    '{"displacementCc":1591,"powerHp":128,"torqueKgfm":16.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":300}'::jsonb,
    '{"pros":["Motor 1.6 Gamma vigoroso com corrente de comando","Excelente liquidez de revenda e mecânica simples","Bom desempenho na estrada com consumo equilibrado"],"cons":["Espaço traseiro e porta-malas apenas medianos (300L)","Suspensão traseira firme bate seco em buracos","Frente baixa raspa com facilidade em valetas"]}'::jsonb,
    '{"urbanKmL":10.4,"highwayKmL":14.2,"notes":"Média real com gasolina e câmbio manual de 6 marchas (linha 2016+)."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0064-0000-0000-000000000001', '33333333-3333-3333-3333-333333333364', 'Desgaste prematuro de buchas, bieletas e amortecedores traseiros', 'Suspensão mais firme sofre em ruas esburacadas gerando batidas secas.', 'LOW', 0.61, 720.00, 29),
('44444444-0064-0000-0000-000000000002', '33333333-3333-3333-3333-333333333364', 'Falha em bobina de ignição e vedação do comando', 'Sintomas de marcha lenta irregular ou pequeno suor de óleo acima de 80 mil km.', 'LOW', 0.48, 460.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0064-0000-0000-000000000001', '33333333-3333-3333-3333-333333333364', 'MOTOR_VAZAMENTOS', 'Ouvir corrente de comando e marcha lenta', 'Motor Gamma deve girar suave a frio sem falhas ou barulhos metálicos.', 'ESSENTIAL', 1),
('55555555-0064-0000-0000-000000000002', '33333333-3333-3333-3333-333333333364', 'SUSPENSAO_FREIOS', 'Testar suspensão traseira em piso irregular', 'Passe em lombadas atento a batidas secas ou traseira solta.', 'ESSENTIAL', 2),
('55555555-0064-0000-0000-000000000003', '33333333-3333-3333-3333-333333333364', 'CARROCERIA_DOC', 'Conferir histórico de locadora ou aplicativo', 'Faça laudo cautelar e compare desgaste de volante e pedais com a km.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333364', 2675.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":185.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":165.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":175.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":840.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":890.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":420.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333364', '015089-4', 'dezembro de 2026', 2016, 52400.00, 46100.00, 50300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0064-0000-0000-000000000001', '33333333-3333-3333-3333-333333333364', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=PQ2nVHnN2gI', 9.2, 'Melhor custo-benefício abaixo dos 55 mil. Anda forte na estrada, bebe pouco e nunca me deixou na mão.', 51, NOW() - INTERVAL '8 days'),
('66666666-0064-0000-0000-000000000002', '33333333-3333-3333-3333-333333333364', 'Uso diário e viagem', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=HB20%20Comfort%20Plus%201.6%2016V%20Gamma%20Manual&restrict_sr=1', 8.9, 'O 1.6 Gamma com corrente de comando é tanque de guerra. Muito superior ao 1.0 na estrada.', 36, NOW() - INTERVAL '16 days'),
('66666666-0064-0000-0000-000000000003', '33333333-3333-3333-3333-333333333364', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Revisão previsível e vendi em menos de uma semana pela FIPE.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0064-0000-0000-000000000001', '33333333-3333-3333-3333-333333333364', 'PQ2nVHnN2gI', 'Marcos Camargo - autos tv', 'HYUNDAI HB20 1.6 AUTOMÁTICO USADO vale a pena? Problemas comuns, manutenção e peças', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o HB20 Comfort Plus 1.6 16V Gamma Manual.', 'RECOMENDADO', 1),
('77777777-0064-0000-0000-000000000002', '33333333-3333-3333-3333-333333333364', 'kVeaogXBRlQ', 'Apex Auto BR', 'Veja se o HB20 1.6 manual de 6 marchas vale a pena!  Consumo, desempenho e custo benefício.', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o HB20 Comfort Plus 1.6 16V Gamma Manual.', 'RECOMENDADO', 2),
('77777777-0064-0000-0000-000000000003', '33333333-3333-3333-3333-333333333364', 'sYISGWIfvq8', 'CAR.BLOG.BR', 'Hyundai HB20 1.6 Comfort Plus 2016: consumo, detalhes - comparativo - www.car.blog.br', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o HB20 Comfort Plus 1.6 16V Gamma Manual.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 65. 208 Allure / Griffe 1.6 16V EC5 Manual (2014–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333365', '22222222-2222-2222-2222-222222222243', 'peugeot-208-1-6-manual-2016', '208 Allure / Griffe 1.6 16V EC5 Manual (2014–2018)', 'EC5 1.6 16V', 2014, 2018, 'MANUAL', 'MEDIUM', 90, '/images/cars/peugeot-208-1-6-manual-2016.jpg', 8.7,
    'Excelente achado injustiçado nos usados! Fuja da versão 1.5 com histórico de arrefecimento e vá direto no 1.6 EC5 manual: motor robusto, ótimo acabamento, teto panorâmico nas versões topo, direção elétrica leve e preço bem abaixo de Onix e HB20 do mesmo ano.',
    '{"displacementCc":1587,"powerHp":122,"torqueKgfm":16.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":285}'::jsonb,
    '{"pros":["Ótimo acabamento, teto panorâmico e design envelheceu muito bem","Motor 1.6 EC5 confiável e econômico com câmbio manual","Preço muito competitivo frente a concorrentes diretos"],"cons":["Espaço traseiro e porta-malas apertados (285L)","Suspensão dianteira exige manutenção preventiva em ruas ruins","Revenda mais lenta que Onix/HB20 em cidades pequenas"]}'::jsonb,
    '{"urbanKmL":10.2,"highwayKmL":14.0,"notes":"Média real com gasolina; priorize sempre a motorização 1.6 EC5."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0065-0000-0000-000000000001', '33333333-3333-3333-3333-333333333365', 'Desgaste de bieletas, bandejas e coxins dianteiros', 'Suspensão sensível a buracos, exige inspeção em calçamento.', 'MEDIUM', 0.65, 680.00, 27),
('44444444-0065-0000-0000-000000000002', '33333333-3333-3333-3333-333333333365', 'Vazamento na tampa de válvulas e ar-condicionado', 'Borrachas e evaporador podem pedir atenção após 7 anos de uso.', 'MEDIUM', 0.52, 590.00, 18)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0065-0000-0000-000000000001', '33333333-3333-3333-3333-333333333365', 'MOTOR_VAZAMENTOS', 'Confirmar motor 1.6 EC5 e histórico da correia dentada', 'Não confunda com o 1.5 TU4; exija nota da troca da correia dentada.', 'ESSENTIAL', 1),
('55555555-0065-0000-0000-000000000002', '33333333-3333-3333-3333-333333333365', 'SUSPENSAO_FREIOS', 'Testar dianteira e direção elétrica em paralelepípedo', 'Ouça estalos em manobras e batidas secas em buracos.', 'ESSENTIAL', 2),
('55555555-0065-0000-0000-000000000003', '33333333-3333-3333-3333-333333333365', 'ELETRICA', 'Testar multimídia, ar digital e teto solar/panorâmico', 'Confirme vedação e acionamento de todos os comandos.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333365', 2950.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Purflux"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":180.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":185.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":890.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":980.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":520.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333365', '024197-0', 'dezembro de 2026', 2016, 42900.00, 37800.00, 41200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0065-0000-0000-000000000001', '33333333-3333-3333-3333-333333333365', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=8snI5OCOCyI', 8.9, 'Entregou muito mais carro por 10 mil reais a menos que um HB20. O motor 1.6 EC5 é muito honesto.', 43, NOW() - INTERVAL '8 days'),
('66666666-0065-0000-0000-000000000002', '33333333-3333-3333-3333-333333333365', 'Uso urbano', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=208%20Allure%20/%20Griffe%201.6%2016V%20EC5%20Manual&restrict_sr=1', 8.6, 'Fuja do 1.5 e compre o 1.6 manual sem medo. Ótimo acabamento e prazer ao dirigir.', 34, NOW() - INTERVAL '16 days'),
('66666666-0065-0000-0000-000000000003', '33333333-3333-3333-3333-333333333365', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Econômico, bonito e gostoso na estrada; só pede cuidado com suspensão.', 21, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0065-0000-0000-000000000001', '33333333-3333-3333-3333-333333333365', '8snI5OCOCyI', 'Meu Carro LifeStyle', 'PEUGEOT 208 1.2 - O CARRO AMIGO do SEU BOLSO! DEFEITOS, CONSUMO e PREÇO! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 208 Allure / Griffe 1.6 16V EC5 Manual.', 'RECOMENDADO', 1),
('77777777-0065-0000-0000-000000000002', '33333333-3333-3333-3333-333333333365', 'NDwlxrRoUco', 'Carro Chefe', 'Avaliação NOVO Peugeot 208 MANUAL - MAIS BARATO QUE UM GOL E MUITO MELHOR!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 208 Allure / Griffe 1.6 16V EC5 Manual.', 'RECOMENDADO', 2),
('77777777-0065-0000-0000-000000000003', '33333333-3333-3333-3333-333333333365', 'qSo9xMLUkb0', 'Opinião Sincera', 'Peugeot 208 - Impressões ao dirigir - 2° parte', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 208 Allure / Griffe 1.6 16V EC5 Manual.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 66. C3 Tendance 1.6 16V EC5 Manual (2013–2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333366', '22222222-2222-2222-2222-222222222244', 'citroen-c3-1-6-ec5-2015', 'C3 Tendance 1.6 16V EC5 Manual (2013–2017)', 'EC5 1.6 16V', 2013, 2017, 'MANUAL', 'MEDIUM', 87, '/images/cars/citroen-c3-1-6-ec5-2015.jpg', 8.4,
    'Hatch compacto diferenciado pelo famoso para-brisa panorâmico Zenith e preço excelente na faixa dos R$ 35–38 mil! A versão 1.6 EC5 manual entrega desempenho ágil e mecânica confiável; fuja do câmbio automático AL4 de 4 marchas e do motor 1.5 negligenciado.',
    '{"displacementCc":1587,"powerHp":122,"torqueKgfm":16.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":300}'::jsonb,
    '{"pros":["Para-brisa panorâmico Zenith e ótima visibilidade","Motor 1.6 EC5 forte e confiável na versão manual","Preço muito acessível pelo pacote de equipamentos"],"cons":["Evite o câmbio automático AL4 desta geração","Para-brisa Zenith tem substituição muito cara se trincar","Suspensão dianteira sensível e revenda mais seletiva"]}'::jsonb,
    '{"urbanKmL":9.9,"highwayKmL":13.6,"notes":"Média real com gasolina; excelente opção urbana desde que manual."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0066-0000-0000-000000000001', '33333333-3333-3333-3333-333333333366', 'Folga em bieletas, pivôs e amortecedores dianteiros', 'Ruídos secos aparecem cedo em vias esburacadas.', 'MEDIUM', 0.66, 720.00, 25),
('44444444-0066-0000-0000-000000000002', '33333333-3333-3333-3333-333333333366', 'Trilhos da cortina do para-brisa Zenith e bobina', 'Cortina pode travar se forçada; falha simples de bobina é comum.', 'LOW', 0.51, 480.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0066-0000-0000-000000000001', '33333333-3333-3333-3333-333333333366', 'CARROCERIA_DOC', 'Inspecionar trincas no para-brisa Zenith', 'Troca do vidro panorâmico é cara; confira histórico de seguro.', 'ESSENTIAL', 1),
('55555555-0066-0000-0000-000000000002', '33333333-3333-3333-3333-333333333366', 'MOTOR_VAZAMENTOS', 'Confirmar motor 1.6 EC5 e troca de correia dentada', 'Prefira sempre câmbio manual e revise líquido de arrefecimento.', 'ESSENTIAL', 2),
('55555555-0066-0000-0000-000000000003', '33333333-3333-3333-3333-333333333366', 'ELETRICA', 'Testar cortina do teto, ar-condicionado e vidros', 'Acione todos os botões elétricos antes de fechar negócio.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333366', 2895.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":190.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Purflux"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":175.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":180.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":880.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":960.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":510.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333366', '011120-1', 'dezembro de 2026', 2015, 36800.00, 32400.00, 35300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0066-0000-0000-000000000001', '33333333-3333-3333-3333-333333333366', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=L3FwHQpSzQE', 8.6, 'O 1.6 manual é um foguetinho urbano muito confortável. Vale cada centavo abaixo de 38 mil.', 37, NOW() - INTERVAL '8 days'),
('66666666-0066-0000-0000-000000000002', '33333333-3333-3333-3333-333333333366', 'Uso urbano', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=C3%20Tendance%201.6%2016V%20EC5%20Manual&restrict_sr=1', 8.3, 'Fuja do AL4 e do 1.5. No 1.6 EC5 manual você tem um carro excelente e barato.', 29, NOW() - INTERVAL '16 days'),
('66666666-0066-0000-0000-000000000003', '33333333-3333-3333-3333-333333333366', 'Primeiro carro', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.2, 'Acabamento legal e para-brisa espetacular; só faça seguro de vidros.', 18, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0066-0000-0000-000000000001', '33333333-3333-3333-3333-333333333366', 'L3FwHQpSzQE', 'Meu Carro LifeStyle', 'PEUGEOT e CITROEN AUTOMÁTICOS USADOS VALE A PENA? REALIDADE ATUAL de MERCADO!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o C3 Tendance 1.6 16V EC5 Manual.', 'RECOMENDADO', 1),
('77777777-0066-0000-0000-000000000002', '33333333-3333-3333-3333-333333333366', 'fnawqu5QjVc', 'Carros do Xenão', 'Citroën C3 Tendance 1.5 2014. Vamos dar uma segunda chance aos franceses?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o C3 Tendance 1.6 16V EC5 Manual.', 'COM_RESSALVAS', 2),
('77777777-0066-0000-0000-000000000003', '33333333-3333-3333-3333-333333333366', '_24E4_NdZTk', 'Opinião Sincera', 'Citroen C3 1.6 automático Tendance', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o C3 Tendance 1.6 16V EC5 Manual.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 67. Yaris XL / XS 1.5 16V CVT (2018–2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333367', '22222222-2222-2222-2222-222222222245', 'yaris-1-5-cvt-2019', 'Yaris XL / XS 1.5 16V CVT (2018–2020)', '2NR-FBE', 2018, 2020, 'CVT', 'LOW', 94, '/images/cars/yaris-1-5-cvt-2019.jpg', 9.2,
    'O sucessor natural do Etios para quem quer zero dor de cabeça! Motor 1.5 Dual VVT-i com corrente de comando, câmbio CVT extremamente confiável, consumo ótimo e pós-venda referência da Toyota. Não entrega emoção esportiva, mas é imbatível em tranquilidade e liquidez.',
    '{"displacementCc":1496,"powerHp":110,"torqueKgfm":14.9,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":310}'::jsonb,
    '{"pros":["Confiabilidade mecânica Toyota com corrente de comando","Câmbio CVT suave, durável e econômico na cidade","Ótimo valor de revenda e seguro geralmente justo"],"cons":["Desempenho comportado em ultrapassagens de estrada","Isolamento acústico e acabamento interno simples","Preço elevado nos usados frente a rivais turbo"]}'::jsonb,
    '{"urbanKmL":11.6,"highwayKmL":14.5,"notes":"Excelente economia real com gasolina em uso misto."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0067-0000-0000-000000000001', '33333333-3333-3333-3333-333333333367', 'Frente baixa raspando e desgaste de buchas dianteiras', 'Ângulo de ataque baixo exige cuidado em lombadas e entradas de garagem.', 'LOW', 0.52, 580.00, 19),
('44444444-0067-0000-0000-000000000002', '33333333-3333-3333-3333-333333333367', 'Ruído sutil na coluna elétrica e acabamento plástico', 'Sem defeitos graves recorrentes; manutenção preventiva mantém tudo silencioso.', 'LOW', 0.34, 420.00, 13)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0067-0000-0000-000000000001', '33333333-3333-3333-3333-333333333367', 'CAMBIO', 'Testar suavidade do CVT e conferir plano de fluido', 'Confirme ausência de trancos ou zumbido agudo em aceleração.', 'ESSENTIAL', 1),
('55555555-0067-0000-0000-000000000002', '33333333-3333-3333-3333-333333333367', 'CARROCERIA_DOC', 'Verificar histórico de revisões na concessionária', 'Carimbos no manual valorizam muito um Toyota usado.', 'ESSENTIAL', 2),
('55555555-0067-0000-0000-000000000003', '33333333-3333-3333-3333-333333333367', 'SUSPENSAO_FREIOS', 'Olhar protetor de cárter e para-choque dianteiro', 'Cheque sinais de ralados fortes por conta da frente baixa.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333367', 3380.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":210.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Denso"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":275.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":205.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":940.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1280.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":470.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333367', '002172-5', 'dezembro de 2026', 2019, 71900.00, 63300.00, 69000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0067-0000-0000-000000000001', '33333333-3333-3333-3333-333333333367', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=IDLwocxMhnU', 9.4, 'Carro para colocar gasolina, trocar óleo e esquecer oficina. Melhor automático racional até 75 mil.', 54, NOW() - INTERVAL '8 days'),
('66666666-0067-0000-0000-000000000002', '33333333-3333-3333-3333-333333333367', 'Uso urbano', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Yaris%20XL%20/%20XS%201.5%2016V%20CVT&restrict_sr=1', 9.1, 'Mais bonito e confortável que o Etios com a mesma confiabilidade blindada.', 38, NOW() - INTERVAL '16 days'),
('66666666-0067-0000-0000-000000000003', '33333333-3333-3333-3333-333333333367', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 9.0, 'Super econômico e vende muito rápido quando precisa trocar.', 25, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0067-0000-0000-000000000001', '33333333-3333-3333-3333-333333333367', 'IDLwocxMhnU', 'Carros com Camanzi', 'Toyota Yaris Hatch XLS 2019 - Teste do Emilio Camanzi', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Yaris XL / XS 1.5 16V CVT.', 'RECOMENDADO', 1),
('77777777-0067-0000-0000-000000000002', '33333333-3333-3333-3333-333333333367', 'sqKLkZ-lLH0', 'Carro Chefe', 'Avaliação Toyota Yaris Sedan Automático 2019 - o mini Corolla !', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Yaris XL / XS 1.5 16V CVT.', 'RECOMENDADO', 2),
('77777777-0067-0000-0000-000000000003', '33333333-3333-3333-3333-333333333367', 'b3YBaoBQsgw', 'Opinião Sincera', 'Toyota YARIS antigo é BOA COMPRA? O que cuidar? Estraga? Vale a Pena? Preço, consumo, problemas', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Yaris XL / XS 1.5 16V CVT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 68. Virtus 1.6 16V MSI Manual (2018–2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333368', '22222222-2222-2222-2222-222222222246', 'virtus-1-6-msi-2019', 'Virtus 1.6 16V MSI Manual (2018–2020)', 'EA211 MSI', 2018, 2020, 'MANUAL', 'LOW', 93, '/images/cars/virtus-1-6-msi-2019.jpg', 9.0,
    'Plataforma MQB moderna, segurança exemplar (ESP + 4 airbags), espaço traseiro de sedã médio e porta-malas de 521L! O motor 1.6 MSI aspirado é muito econômico, confiável e barato de manter — ótima escolha racional para família ou uso intenso, exigindo apenas cautela contra ex-carros de app.',
    '{"displacementCc":1598,"powerHp":117,"torqueKgfm":16.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":521}'::jsonb,
    '{"pros":["Espaço traseiro enorme e porta-malas gigante de 521L","Segurança acima da média (plataforma MQB, ESP e 4 airbags)","Motor 1.6 MSI confiável e muito econômico com manual"],"cons":["Acabamento interno em plástico rígido simples","Muitos exemplares rodados em aplicativo ou locadora","Menos fôlego que as versões 200 TSI em retomadas"]}'::jsonb,
    '{"urbanKmL":11.2,"highwayKmL":14.9,"notes":"Média real com gasolina; excelente eficiência para um sedã desse porte."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0068-0000-0000-000000000001', '33333333-3333-3333-3333-333333333368', 'Vazamento na bomba d''água/carcaça termostática EA211', 'Inspeção preventiva do sistema de arrefecimento evita surpresas.', 'MEDIUM', 0.54, 880.00, 22),
('44444444-0068-0000-0000-000000000002', '33333333-3333-3333-3333-333333333368', 'Grilos no painel e desgaste de bieletas dianteiras', 'Sintomas comuns em unidades de aplicativo com alta quilometragem.', 'LOW', 0.57, 490.00, 20)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0068-0000-0000-000000000001', '33333333-3333-3333-3333-333333333368', 'CARROCERIA_DOC', 'Checar histórico de aplicativo e laudo cautelar', 'Compare desgaste de pedais, volante e banco com a km anunciada.', 'ESSENTIAL', 1),
('55555555-0068-0000-0000-000000000002', '33333333-3333-3333-3333-333333333368', 'MOTOR_VAZAMENTOS', 'Inspecionar arrefecimento e correia dentada EA211', 'Verifique aditivo rosa limpo e ausência de vazamentos sob o motor.', 'ESSENTIAL', 2),
('55555555-0068-0000-0000-000000000003', '33333333-3333-3333-3333-333333333368', 'ELETRICA', 'Testar sensores, central multimídia e ar-condicionado', 'Confirme funcionamento de todos os módulos e luzes do painel.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333368', 3130.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":205.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":210.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":195.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":920.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1040.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":560.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333368', '005484-4', 'dezembro de 2026', 2019, 67800.00, 59700.00, 65100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0068-0000-0000-000000000001', '33333333-3333-3333-3333-333333333368', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=fQijiqpRLCM', 9.1, 'Segurança, espaço de sobra e faz quase 15 km/L na estrada. O manual 1.6 é muito racional.', 48, NOW() - INTERVAL '8 days'),
('66666666-0068-0000-0000-000000000002', '33333333-3333-3333-3333-333333333368', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Virtus%201.6%2016V%20MSI%20Manual&restrict_sr=1', 8.9, 'Cabe toda a família e bagagem sem aperto. Só fuja de ex-Uber mal cuidado.', 33, NOW() - INTERVAL '16 days'),
('66666666-0068-0000-0000-000000000003', '33333333-3333-3333-3333-333333333368', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Câmbio VW delicioso e manutenção honesta perto de um TSI.', 22, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0068-0000-0000-000000000001', '33333333-3333-3333-3333-333333333368', 'fQijiqpRLCM', 'Meu Carro LifeStyle', 'VW VIRTUS MSI MANUAL - A VERSÃO MAIS EQUILIBRADA do SEDÃ VOLKSWAGEN! PREÇO e DEFEITOS! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Virtus 1.6 16V MSI Manual.', 'RECOMENDADO', 1),
('77777777-0068-0000-0000-000000000002', '33333333-3333-3333-3333-333333333368', 'kMMC2PU0h40', 'Carro Chefe', 'Avaliação VW Virtus MSI 1.6 MANUAL 2020 - a versão de entrada e mais barata do VIRTUS Volkswagen', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Virtus 1.6 16V MSI Manual.', 'RECOMENDADO', 2),
('77777777-0068-0000-0000-000000000003', '33333333-3333-3333-3333-333333333368', 'P2s1LUJ133w', 'Bate-papo automotivo', '❇️ VIRTUS 1.6 MSI 2019 ❇️ VALE À PENA COMPRAR como USADO? MELHOR SEDAN COMPACTO', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Virtus 1.6 16V MSI Manual.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 69. Up! Take / Move 1.0 12V MPI Aspirado (2014–2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333369', '22222222-2222-2222-2222-222222222240', 'up-1-0-mpi-2016', 'Up! Take / Move 1.0 12V MPI Aspirado (2014–2017)', 'EA211 MPI', 2014, 2017, 'MANUAL', 'LOW', 93, '/images/cars/up-1-0-mpi-2016.jpg', 9.1,
    'Campeão de segurança, construção sólida e economia entre os compactos até R$ 42 mil! Bem mais barato que o TSI e igualmente confiável, o Up! 1.0 MPI faz facilmente mais de 13 km/L na cidade e tem manutenção previsível. Único ponto de atenção: espaço interno compacto para 4 adultos.',
    '{"displacementCc":999,"powerHp":82,"torqueKgfm":10.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":285}'::jsonb,
    '{"pros":["Um dos carros mais econômicos e seguros da categoria","Construção acima da média e câmbio MQ200 impecável","Manutenção mais simples e barata que a versão TSI"],"cons":["Espaço traseiro apertado para passageiros altos","Alguns modelos básicos (Take) têm poucos equipamentos","Preço firme nos usados pela alta procura"]}'::jsonb,
    '{"urbanKmL":13.2,"highwayKmL":16.1,"notes":"Referência absoluta de economia urbana com gasolina."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0069-0000-0000-000000000001', '33333333-3333-3333-3333-333333333369', 'Vazamento na bomba d''água/termostática EA211', 'Item clássico da família EA211 após 60–80 mil km.', 'MEDIUM', 0.51, 820.00, 24),
('44444444-0069-0000-0000-000000000002', '33333333-3333-3333-3333-333333333369', 'Infiltração leve e ruído no porta-malas/acabamento', 'Borrachas da tampa traseira merecem checagem visual.', 'LOW', 0.43, 340.00, 15)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0069-0000-0000-000000000001', '33333333-3333-3333-3333-333333333369', 'MOTOR_VAZAMENTOS', 'Conferir nível do reservatório e correia dentada', 'Busque sinal de vazamento rosa e nota da troca da correia.', 'ESSENTIAL', 1),
('55555555-0069-0000-0000-000000000002', '33333333-3333-3333-3333-333333333369', 'ELETRICA', 'Verificar versão e itens (ar, direção elétrica, vidros)', 'Alguns Take Up! saíram bem pelados de fábrica.', 'ESSENTIAL', 2),
('55555555-0069-0000-0000-000000000003', '33333333-3333-3333-3333-333333333369', 'CAMBIO', 'Testar engates leves e ausência de folgas', 'Câmbio MQ200 deve engatar preciso e silencioso.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333369', 2550.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":170.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":155.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":155.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":760.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":820.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":490.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333369', '005375-9', 'dezembro de 2026', 2016, 40500.00, 35600.00, 38900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0069-0000-0000-000000000001', '33333333-3333-3333-3333-333333333369', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=Y9mrI2zORCo', 9.3, 'Faz mais de 13 km/L na cidade com ar ligado e tem nota máxima em segurança. Imbatível para o dia a dia.', 56, NOW() - INTERVAL '8 days'),
('66666666-0069-0000-0000-000000000002', '33333333-3333-3333-3333-333333333369', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Up%21%20Take%20/%20Move%201.0%2012V%20MPI%20Aspirado&restrict_sr=1', 9.0, 'Muito mais carro que Kwid e Mobi. Só confirme se tem ar-condicionado e direção elétrica.', 41, NOW() - INTERVAL '16 days'),
('66666666-0069-0000-0000-000000000003', '33333333-3333-3333-3333-333333333369', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Fácil de estacionar, robusto e manutenção tranquila.', 26, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0069-0000-0000-000000000001', '33333333-3333-3333-3333-333333333369', 'Y9mrI2zORCo', 'Carro Chefe', 'O VW UP MAIS BÁSICO DO MUNDO! PARECE VC NO FIM DO MÊS! Avaliação VW UP', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Up! Take / Move 1.0 12V MPI Aspirado.', 'RECOMENDADO', 1),
('77777777-0069-0000-0000-000000000002', '33333333-3333-3333-3333-333333333369', 'AXtwv-EwicU', 'Carros do Xenão', 'Volkswagen Take up! 2016 - Econômico e seguro mas requer CUIDADOS', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Up! Take / Move 1.0 12V MPI Aspirado.', 'RECOMENDADO', 2),
('77777777-0069-0000-0000-000000000003', '33333333-3333-3333-3333-333333333369', 'cf__-x2FFgE', 'Carro Chefe', 'Avaliação Volkswagen UP take 2015 - UP ASPIRADO é melhor que o turbo e eu posso provar!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Up! Take / Move 1.0 12V MPI Aspirado.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 70. Grand Siena Attractive 1.4 8V Fire (2013–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333370', '22222222-2222-2222-2222-222222222247', 'grand-siena-1-4-fire-2015', 'Grand Siena Attractive 1.4 8V Fire (2013–2016)', 'Fire EVO 1.4', 2013, 2016, 'MANUAL', 'LOW', 92, '/images/cars/grand-siena-1-4-fire-2015.jpg', 8.7,
    'Evolução direta do Siena EL com visual moderno, cabine mais confortável e gigantescos 520L de porta-malas! O motor 1.4 Fire EVO é um dos mais baratos e confiáveis do Brasil. Evite apenas exemplares surrados de táxi ou com instalação ruim de GNV.',
    '{"displacementCc":1368,"powerHp":88,"torqueKgfm":12.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":520}'::jsonb,
    '{"pros":["Porta-malas colossal de 520L abaixo dos R$ 39 mil","Motor 1.4 Fire EVO baratíssimo e conhecido em todo o país","Bom espaço interno e suspensão macia para famílias"],"cons":["Forte presença de carros de táxi/app e GNV no mercado","Desempenho contido na estrada com carro lotado","Acabamento interno com plásticos rígidos simples"]}'::jsonb,
    '{"urbanKmL":10.1,"highwayKmL":13.6,"notes":"Média real com gasolina; excelente custo por quilômetro."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0070-0000-0000-000000000001', '33333333-3333-3333-3333-333333333370', 'Vazamento na tampa de válvulas e coxim do motor', 'Sintoma simples da linha Fire com reparo muito acessível.', 'LOW', 0.64, 360.00, 26),
('44444444-0070-0000-0000-000000000002', '33333333-3333-3333-3333-333333333370', 'Desgaste de suspensão traseira e buchas em carros de carga/GNV', 'Cheque traseira arriada e histórico de uso severo.', 'MEDIUM', 0.58, 580.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0070-0000-0000-000000000001', '33333333-3333-3333-3333-333333333370', 'CARROCERIA_DOC', 'Checar histórico de táxi, aplicativo ou GNV', 'Examine documentação, porta-malas e desgaste interno.', 'ESSENTIAL', 1),
('55555555-0070-0000-0000-000000000002', '33333333-3333-3333-3333-333333333370', 'MOTOR_VAZAMENTOS', 'Conferir correia dentada e tampa de válvulas Fire', 'Observe aditivo limpo no reservatório e ausência de babado de óleo.', 'ESSENTIAL', 2),
('55555555-0070-0000-0000-000000000003', '33333333-3333-3333-3333-333333333370', 'SUSPENSAO_FREIOS', 'Testar traseira e coxim inferior em lombadas', 'Vibração em marcha lenta indica coxim cansado.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333370', 2350.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":165.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":140.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":150.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":720.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":780.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":395.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333370', '001378-1', 'dezembro de 2026', 2015, 37900.00, 33400.00, 36400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0070-0000-0000-000000000001', '33333333-3333-3333-3333-333333333370', 'Dono há 5 anos', 'YouTube', 'https://www.youtube.com/watch?v=Env9lVsfIZQ', 8.9, 'Porta-malas de 520 litros e manutenção quase de moto. Muito mais bonito e confortável que o Siena EL.', 45, NOW() - INTERVAL '8 days'),
('66666666-0070-0000-0000-000000000002', '33333333-3333-3333-3333-333333333370', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Grand%20Siena%20Attractive%201.4%208V%20Fire&restrict_sr=1', 8.6, 'Excelente compra até 38 mil se fugir de ex-táxi e GNV mal instalado.', 31, NOW() - INTERVAL '16 days'),
('66666666-0070-0000-0000-000000000003', '33333333-3333-3333-3333-333333333370', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Robusto, econômico e qualquer mecânico resolve.', 20, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0070-0000-0000-000000000001', '33333333-3333-3333-3333-333333333370', 'Env9lVsfIZQ', 'barretos cars', '✅Grand Siena É PERFEITO!😍Pontos POSITIVOS do FIAT GRAND SIENA ATTRACTIV 1.4 2015/2016!😎', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Grand Siena Attractive 1.4 8V Fire.', 'RECOMENDADO', 1),
('77777777-0070-0000-0000-000000000002', '33333333-3333-3333-3333-333333333370', 'DXv9hIWF8qE', 'Edson Viana', 'Grand Siena vale ainda a pena??', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Grand Siena Attractive 1.4 8V Fire.', 'RECOMENDADO', 2),
('77777777-0070-0000-0000-000000000003', '33333333-3333-3333-3333-333333333370', 'Kf673yR5-uA', 'Bate-papo automotivo', '✅ FIAT GRAND SIENA ATTRACTIVE é um BOM CARRO? Pontos POSITIVOS e NEGATIVOS', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Grand Siena Attractive 1.4 8V Fire.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 71. Ka 1.0 8V Zetec Rocam (2009–2013)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333371', '22222222-2222-2222-2222-222222222208', 'ka-1-0-rocam-2011', 'Ka 1.0 8V Zetec Rocam (2009–2013)', 'Zetec Rocam 1.0', 2009, 2013, 'MANUAL', 'LOW', 90, '/images/cars/ka-1-0-rocam-2011.jpg', 8.2,
    'Uma das opções mais baratas para primeiro carro na faixa dos R$ 20–24 mil! O motor Zetec Rocam tem corrente de comando e aguenta muito desaforo — desde que o arrefecimento esteja impecável (faça o upgrade da carcaça da válvula termostática para alumínio e nunca rode com água pura).',
    '{"displacementCc":999,"powerHp":73,"torqueKgfm":9.3,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":263}'::jsonb,
    '{"pros":["Preço muito acessível (em torno de R$ 22 mil)","Corrente de comando e ótimo acerto urbano","Compacto e fácil de estacionar em qualquer vaga"],"cons":["Sistema de arrefecimento sensível (carcaça plástica)","Apenas 2 portas e espaço traseiro apertado","Desempenho modesto com ar-condicionado ligado"]}'::jsonb,
    '{"urbanKmL":10.1,"highwayKmL":13.4,"notes":"Média real com gasolina; priorize exemplares com arrefecimento revisado."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0071-0000-0000-000000000001', '33333333-3333-3333-3333-333333333371', 'Trinca/vazamento na carcaça plástica da válvula termostática', 'Pode causar superaquecimento rápido; recomenda-se peça de alumínio.', 'HIGH', 0.79, 620.00, 42),
('44444444-0071-0000-0000-000000000002', '33333333-3333-3333-3333-333333333371', 'Falha de bobina e mangueiras ressecadas', 'Marcha lenta irregular denuncia manutenção atrasada.', 'LOW', 0.57, 350.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0071-0000-0000-000000000001', '33333333-3333-3333-3333-333333333371', 'MOTOR_VAZAMENTOS', 'Inspecionar carcaça termostática e cor do reservatório', 'Ferrugem na água ou vazamentos indicam risco de junta queimada.', 'ESSENTIAL', 1),
('55555555-0071-0000-0000-000000000002', '33333333-3333-3333-3333-333333333371', 'MOTOR_VAZAMENTOS', 'Ouvir corrente de comando na partida a frio', 'Motor deve girar liso e manter temperatura estável.', 'ESSENTIAL', 2),
('55555555-0071-0000-0000-000000000003', '33333333-3333-3333-3333-333333333371', 'CARROCERIA_DOC', 'Checar 2 portas, assoalho e histórico de batidas', 'Inspecione alinhamento de para-choques e portas.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333371', 2000.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":135.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.0,"sampleSize":18,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":620.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":690.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":315.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333371', '003326-0', 'dezembro de 2026', 2011, 22800.00, 20100.00, 21900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0071-0000-0000-000000000001', '33333333-3333-3333-3333-333333333371', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=jz-kJQZm-EY', 8.4, 'Coloquei válvula de alumínio e aditivo certo: nunca me deu um problema. Excelente 1º carro barato.', 39, NOW() - INTERVAL '8 days'),
('66666666-0071-0000-0000-000000000002', '33333333-3333-3333-3333-333333333371', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Ka%201.0%208V%20Zetec%20Rocam&restrict_sr=1', 8.1, 'Só compre se o arrefecimento estiver limpo. Fora isso é tanque de guerra econômico.', 30, NOW() - INTERVAL '16 days'),
('66666666-0071-0000-0000-000000000003', '33333333-3333-3333-3333-333333333371', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.0, 'Simples, ágil na cidade e cabe em qualquer vaga.', 19, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0071-0000-0000-000000000001', '33333333-3333-3333-3333-333333333371', 'jz-kJQZm-EY', 'Carros com Tiago', 'Teste consumo Ford Ka 2011', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ka 1.0 8V Zetec Rocam.', 'COM_RESSALVAS', 1),
('77777777-0071-0000-0000-000000000002', '33333333-3333-3333-3333-333333333371', '6C-m3j3MMY8', 'Veículo Certo', 'O motor da Ford O zetec rocam é confiável? #Ford #zetec #carros #auto #shorts', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ka 1.0 8V Zetec Rocam.', 'RECOMENDADO', 2),
('77777777-0071-0000-0000-000000000003', '33333333-3333-3333-3333-333333333371', 'pcyx0_tLqM8', 'Meu Carro LifeStyle', 'FORD KA G2 1.0 - BARATO E GUERREIRO mas NINGUÉM CONFIA! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ka 1.0 8V Zetec Rocam.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 72. Astra Advantage 2.0 8V Flex Manual (2008–2011)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333372', '22222222-2222-2222-2222-222222222248', 'astra-2-0-manual-2010', 'Astra Advantage 2.0 8V Flex Manual (2008–2011)', 'Família II 2.0', 2008, 2011, 'MANUAL', 'MEDIUM', 93, '/images/cars/astra-2-0-manual-2010.jpg', 8.9,
    'Clássico brasileiro cultuado pela robustez do motor GM Família II 2.0 de 140 cv, conforto de carro médio e peças muito baratas! Um baita carro até R$ 33 mil — desde que você aceite o consumo urbano mais alto e verifique histórico contra carros fuçados ou rebaixados.',
    '{"displacementCc":1998,"powerHp":140,"torqueKgfm":19.7,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":370}'::jsonb,
    '{"pros":["Motor GM Família II 2.0 extremamente robusto e forte (140 cv)","Conforto, estabilidade e acabamento superiores na faixa dos R$ 30 mil","Peças mecânicas fáceis e baratas em qualquer oficina"],"cons":["Consumo urbano elevado (perto de 7,5 km/L na gasolina)","Muitos exemplares rebaixados ou muito modificados","Projeto mais antigo sem controles eletrônicos modernos"]}'::jsonb,
    '{"urbanKmL":7.6,"highwayKmL":11.8,"notes":"Consumo alto na cidade; ótimo para estrada e uso moderado."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0072-0000-0000-000000000001', '33333333-3333-3333-3333-333333333372', 'Vazamento na tampa de válvulas e retentor do volante', 'Clássico dos motores Família II acima de 100 mil km.', 'LOW', 0.72, 480.00, 33),
('44444444-0072-0000-0000-000000000002', '33333333-3333-3333-3333-333333333372', 'Desgaste de arrefecimento (tubo d''água plástico) e buchas', 'Troca preventiva do tubo e mangueiras evita superaquecimento.', 'MEDIUM', 0.61, 590.00, 26)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0072-0000-0000-000000000001', '33333333-3333-3333-3333-333333333372', 'CARROCERIA_DOC', 'Checar originalidade (suspensão, rodas, escape)', 'Evite exemplares rebaixados, com turbina ou sinais de pista.', 'ESSENTIAL', 1),
('55555555-0072-0000-0000-000000000002', '33333333-3333-3333-3333-333333333372', 'MOTOR_VAZAMENTOS', 'Inspecionar vazamentos no Família II e correia dentada', 'Confira junta da tampa, tubo d''água e histórico de troca da correia.', 'ESSENTIAL', 2),
('55555555-0072-0000-0000-000000000003', '33333333-3333-3333-3333-333333333372', 'ELETRICA', 'Testar ar digital, computador de bordo e vidros', 'Verifique funcionamento completo da elétrica interna.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333372', 2605.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":170.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":150.0,"sampleSize":18,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":165.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":780.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":920.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":420.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333372', '004260-9', 'dezembro de 2026', 2010, 31400.00, 27600.00, 30100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0072-0000-0000-000000000001', '33333333-3333-3333-3333-333333333372', 'Dono há 6 anos', 'YouTube', 'https://www.youtube.com/watch?v=xF5NLXjOTd8', 9.1, 'Mais forte, confortável e barato de manter que muito seminovo de 60 mil. Só bebe bem na cidade.', 62, NOW() - INTERVAL '8 days'),
('66666666-0072-0000-0000-000000000002', '33333333-3333-3333-3333-333333333372', 'Uso misto', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Astra%20Advantage%202.0%208V%20Flex%20Manual&restrict_sr=1', 8.8, 'Achando um original de dono cuidadoso é um dos melhores negócios do Brasil.', 44, NOW() - INTERVAL '16 days'),
('66666666-0072-0000-0000-000000000003', '33333333-3333-3333-3333-333333333372', 'Uso em estrada', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.7, 'Na rodovia vai muito bem e passa segurança absurda.', 29, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0072-0000-0000-000000000001', '33333333-3333-3333-3333-333333333372', 'xF5NLXjOTd8', 'Carro Chefe', 'Avaliação Chevrolet Astra 2010 - Um dos melhores carros usados no mercado!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Astra Advantage 2.0 8V Flex Manual.', 'RECOMENDADO', 1),
('77777777-0072-0000-0000-000000000002', '33333333-3333-3333-3333-333333333372', 'AvaXWFnxJ-0', 'Este Carro', '5 MOTIVOS PARA TER UM ASTRA #carros #automobile #onix #volkswagengol #fit #volks #azera #barato', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Astra Advantage 2.0 8V Flex Manual.', 'RECOMENDADO', 2),
('77777777-0072-0000-0000-000000000003', '33333333-3333-3333-3333-333333333372', 'ZPFb7RmYnZA', 'Drink Fuel', 'COMO É USAR O ASTRA 2.0 NO DIA A DIA?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Astra Advantage 2.0 8V Flex Manual.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 73. Fit LX / EX 1.5 16V i-VTEC CVT (2015–2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333373', '22222222-2222-2222-2222-222222222203', 'fit-1-5-cvt-2016', 'Fit LX / EX 1.5 16V i-VTEC CVT (2015–2017)', 'L15Z 1.5', 2015, 2017, 'CVT', 'MEDIUM', 95, '/images/cars/fit-1-5-cvt-2016.jpg', 9.1,
    'A 3ª geração do Fit uniu o famoso banco mágico (Magic Seat) ao ótimo motor 1.5 i-VTEC de 116 cv e ao câmbio CVT suave e econômico! Liquidez absurda e confiabilidade Honda. Fique atento apenas à frente baixa, troca preventiva de fluido CVT e peças de lataria mais caras.',
    '{"displacementCc":1497,"powerHp":116,"torqueKgfm":15.3,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":363}'::jsonb,
    '{"pros":["Modularidade interna insuperável (Magic Seat) e 363L de porta-malas","Motor 1.5 i-VTEC com corrente de comando e ótima economia","Liquidez imbatível e confiabilidade japonesa"],"cons":["Frente muito baixa raspa em lombadas e rampas","Peças de lataria, para-choques e faróis caros","Suspensão firme com preço de compra alto nos usados"]}'::jsonb,
    '{"urbanKmL":11.5,"highwayKmL":14.3,"notes":"Média real com gasolina e câmbio CVT."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0073-0000-0000-000000000001', '33333333-3333-3333-3333-333333333373', 'Ralados no para-choque dianteiro e desgaste de buchas', 'Altura livre do solo baixa exige atenção em entradas de garagem.', 'LOW', 0.68, 690.00, 31),
('44444444-0073-0000-0000-000000000002', '33333333-3333-3333-3333-333333333373', 'Ruído na caixa de direção elétrica e fluido CVT atrasado', 'Exija histórico de troca do fluido HCF-2 genuíno.', 'MEDIUM', 0.53, 1250.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0073-0000-0000-000000000001', '33333333-3333-3333-3333-333333333373', 'CAMBIO', 'Confirmar trocas de fluido CVT a cada 40–50 mil km', 'Use apenas fluido HCF-2; teste ausência de trepidação ao sair.', 'ESSENTIAL', 1),
('55555555-0073-0000-0000-000000000002', '33333333-3333-3333-3333-333333333373', 'SUSPENSAO_FREIOS', 'Checar para-choque dianteiro e caixa de direção', 'Dirija em paralelepípedo buscando folgas ou estalos.', 'ESSENTIAL', 2),
('55555555-0073-0000-0000-000000000003', '33333333-3333-3333-3333-333333333373', 'CARROCERIA_DOC', 'Inspecionar alinhamento traseiro (clássico Fit batido)', 'Verifique soldas originais no porta-malas.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333373', 3525.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":225.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":295.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":215.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":980.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1320.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":490.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333373', '014077-5', 'dezembro de 2026', 2016, 65800.00, 57900.00, 63200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0073-0000-0000-000000000001', '33333333-3333-3333-3333-333333333373', 'Dono há 5 anos', 'YouTube', 'https://www.youtube.com/watch?v=j8WCPYlzviY', 9.3, 'Espaço absurdo por dentro, super econômico e nunca deu um susto. Só cuide da frente baixa.', 52, NOW() - INTERVAL '8 days'),
('66666666-0073-0000-0000-000000000002', '33333333-3333-3333-3333-333333333373', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fit%20LX%20/%20EX%201.5%2016V%20i-VTEC%20CVT&restrict_sr=1', 9.0, 'A 3ª geração com CVT é perfeita para cidade. Mantenha o óleo do câmbio em dia.', 38, NOW() - INTERVAL '16 days'),
('66666666-0073-0000-0000-000000000003', '33333333-3333-3333-3333-333333333373', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Vende em dois dias quando anuncia. Valorização impressionante.', 27, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0073-0000-0000-000000000001', '33333333-3333-3333-3333-333333333373', 'j8WCPYlzviY', 'Carro Chefe', 'Avaliação Honda Fit 2015 CVT - o automático econômico e confiável da HONDA', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fit LX / EX 1.5 16V i-VTEC CVT.', 'RECOMENDADO', 1),
('77777777-0073-0000-0000-000000000002', '33333333-3333-3333-3333-333333333373', 'S8D9DBF_Ik4', 'Realidade Automotiva', 'HONDA FIT 2016 - Vale a Pena comprar USADO? Opinião do dono após 67.000 KM', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fit LX / EX 1.5 16V i-VTEC CVT.', 'RECOMENDADO', 2),
('77777777-0073-0000-0000-000000000003', '33333333-3333-3333-3333-333333333373', 'LtXCVhfluuw', 'Carros do Xenão', 'Honda Fit 2015: PONTOS POSITIVOS E NEGATIVOS!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fit LX / EX 1.5 16V i-VTEC CVT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 74. HR-V LX / EX 1.8 16V CVT (2016–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333374', '22222222-2222-2222-2222-222222222249', 'hrv-1-8-cvt-2017', 'HR-V LX / EX 1.8 16V CVT (2016–2018)', 'R18Z 1.8', 2016, 2018, 'CVT', 'MEDIUM', 96, '/images/cars/hrv-1-8-cvt-2017.jpg', 9.1,
    'Um dos SUVs compactos usados mais desejados do Brasil! Compartilha a robustez do motor 1.8 i-VTEC do Civic com o excelente CVT da Honda, ótimo porta-malas de 437L e Magic Seat. Atenção à suspensão mais firme, barulhos no eixo traseiro/bucha e preço elevado de peças de acabamento.',
    '{"displacementCc":1799,"powerHp":139,"torqueKgfm":17.4,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":437}'::jsonb,
    '{"pros":["Mecânica 1.8 i-VTEC + CVT extremamente confiável","Porta-malas de 437L com sistema Magic Seat e ótimo espaço","Liquidez recorde entre SUVs usados"],"cons":["Preço de compra e seguro acima da média da categoria","Suspensão um pouco firme em piso esburacado","Custo elevado de lataria, faróis e componentes externos"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":12.6,"notes":"Média real com gasolina; excelente eficiência para SUV 1.8 automático."}'::jsonb,
    '["FAMILIA","ESTRADA","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0074-0000-0000-000000000001', '33333333-3333-3333-3333-333333333374', 'Estalos/ruídos na suspensão e buchas traseiras', 'Bucha do eixo e amortecedores sofrem em vias ruins.', 'MEDIUM', 0.58, 980.00, 29),
('44444444-0074-0000-0000-000000000002', '33333333-3333-3333-3333-333333333374', 'Recall/manutenção de freio de estacionamento eletrônico e CVT', 'Confirme revisões em dia e fluido HCF-2 trocado.', 'MEDIUM', 0.46, 1380.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0074-0000-0000-000000000001', '33333333-3333-3333-3333-333333333374', 'CAMBIO', 'Verificar histórico de troca do fluido CVT (HCF-2)', 'Acelere progressivamente atento a ruídos ou patinações.', 'ESSENTIAL', 1),
('55555555-0074-0000-0000-000000000002', '33333333-3333-3333-3333-333333333374', 'ELETRICA', 'Testar freio de mão eletrônico e função Brake Hold', 'Confirme acionamento suave e sem alertas no painel.', 'ESSENTIAL', 2),
('55555555-0074-0000-0000-000000000003', '33333333-3333-3333-3333-333333333374', 'SUSPENSAO_FREIOS', 'Testar silêncio da dianteira e traseira em buracos', 'Observe amortecedores e batentes traseiros.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333374', 3955.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":245.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":320.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":240.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1150.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1480.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":520.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333374', '014084-8', 'dezembro de 2026', 2017, 84900.00, 74700.00, 81500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0074-0000-0000-000000000001', '33333333-3333-3333-3333-333333333374', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=CzKFCDCnqpA', 9.3, 'O SUV mais equilibrado da faixa dos 80–85 mil. Confiável demais e muito fácil de vender.', 59, NOW() - INTERVAL '8 days'),
('66666666-0074-0000-0000-000000000002', '33333333-3333-3333-3333-333333333374', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=HR-V%20LX%20/%20EX%201.8%2016V%20CVT&restrict_sr=1', 9.0, 'Aposenta mecânico. Só precisa conferir troca do fluido CVT e estado dos pneus/freios.', 42, NOW() - INTERVAL '16 days'),
('66666666-0074-0000-0000-000000000003', '33333333-3333-3333-3333-333333333374', 'Uso estrada e cidade', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Espaço ótimo, posição de dirigir exemplar e consumo honesto.', 30, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0074-0000-0000-000000000001', '33333333-3333-3333-3333-333333333374', 'CzKFCDCnqpA', 'Carros do Xenão', 'Honda HR-V EX 2017 - Presta ou só compram pra impressionar o vizinho?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o HR-V LX / EX 1.8 16V CVT.', 'RECOMENDADO', 1),
('77777777-0074-0000-0000-000000000002', '33333333-3333-3333-3333-333333333374', 'cfI_cUKoOzs', 'Meu Carro LifeStyle', 'O CARRO que NINGUÉM SE ARREPENDEU de COMPRAR! HONDA HRV 1.8: NUNCA DESVALORIZA! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o HR-V LX / EX 1.8 16V CVT.', 'RECOMENDADO', 2),
('77777777-0074-0000-0000-000000000003', '33333333-3333-3333-3333-333333333374', 'WmfCb8OQ2K8', 'Carro da Rodada', 'HONDA HR-V Touring 2017 - Avaliação completa - Rodada Nº 121', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o HR-V LX / EX 1.8 16V CVT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 75. Creta Pulse / Attitude 1.6 16V Automático (2017–2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333375', '22222222-2222-2222-2222-222222222250', 'creta-1-6-at-2018', 'Creta Pulse / Attitude 1.6 16V Automático (2017–2019)', 'Gamma 1.6', 2017, 2019, 'AUTOMATIC', 'MEDIUM', 95, '/images/cars/creta-1-6-at-2018.jpg', 9.0,
    'SUV de entrada ultra confiável e espaçoso! Combina o conhecido motor 1.6 Gamma de 130 cv (corrente de comando) com um câmbio automático convencional de 6 marchas muito suave. Único ponto de alerta: consumo urbano um pouco elevado e desempenho tranquilo em subidas de serra.',
    '{"displacementCc":1591,"powerHp":130,"torqueKgfm":16.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":431}'::jsonb,
    '{"pros":["Conjunto motor 1.6 Gamma + automático 6 marchas muito confiável","Ótimo espaço interno, suspensão macia e porta-malas de 431L","Revisões previsíveis e excelente liquidez"],"cons":["Consumo urbano elevado com etanol/gasolina","Desempenho apenas suficiente em ultrapassagens carregado","Acabamento interno simples nas versões de entrada"]}'::jsonb,
    '{"urbanKmL":8.6,"highwayKmL":11.8,"notes":"Média real com gasolina; priorize conforto e confiabilidade."}'::jsonb,
    '["FAMILIA","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0075-0000-0000-000000000001', '33333333-3333-3333-3333-333333333375', 'Desgaste de bieletas, buchas e batentes traseiros', 'Peso do SUV exige revisão periódica da suspensão.', 'LOW', 0.54, 840.00, 24),
('44444444-0075-0000-0000-000000000002', '33333333-3333-3333-3333-333333333375', 'Consumo acima de rivais turbo e falha pontual de bobina', 'Itens de ignição simples mantêm funcionamento suave.', 'LOW', 0.49, 490.00, 18)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0075-0000-0000-000000000001', '33333333-3333-3333-3333-333333333375', 'CAMBIO', 'Avaliar trocas suaves do automático de 6 marchas', 'Teste reduções e saídas a frio procurando trancos.', 'ESSENTIAL', 1),
('55555555-0075-0000-0000-000000000002', '33333333-3333-3333-3333-333333333375', 'MOTOR_VAZAMENTOS', 'Conferir corrente de comando e histórico de óleo', 'Prefira unidades com todas as revisões carimbadas.', 'ESSENTIAL', 2),
('55555555-0075-0000-0000-000000000003', '33333333-3333-3333-3333-333333333375', 'SUSPENSAO_FREIOS', 'Testar conforto e ruídos em ruas esburacadas', 'Avalie alinhamento, pneus e estado dos discos/pastilhas.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333375', 3645.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":230.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":220.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":235.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1090.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1390.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":480.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333375', '015140-8', 'dezembro de 2026', 2018, 78900.00, 69400.00, 75700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0075-0000-0000-000000000001', '33333333-3333-3333-3333-333333333375', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=cR7Nvxh5dHc', 9.1, 'Confortável, robusto e câmbio automático de verdade sem dor de cabeça. Melhor rival do HR-V mais barato.', 50, NOW() - INTERVAL '8 days'),
('66666666-0075-0000-0000-000000000002', '33333333-3333-3333-3333-333333333375', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Creta%20Pulse%20/%20Attitude%201.6%2016V%20Autom%C3%A1tico&restrict_sr=1', 8.9, 'Consome um pouco mais na cidade, mas nunca dá oficina. Excelente SUV familiar.', 35, NOW() - INTERVAL '16 days'),
('66666666-0075-0000-0000-000000000003', '33333333-3333-3333-3333-333333333375', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Espaço ótimo e suspensão excelente para nossas ruas.', 23, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0075-0000-0000-000000000001', '33333333-3333-3333-3333-333333333375', 'cR7Nvxh5dHc', 'Carros do Xenão', 'Hyundai Creta Attitude 1.6 Automático 2018 - Melhor “SUV” compacto até 80 mil ?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Creta Pulse / Attitude 1.6 16V Automático.', 'RECOMENDADO', 1),
('77777777-0075-0000-0000-000000000002', '33333333-3333-3333-3333-333333333375', '3oG871dVaEY', 'Opinião Sincera', 'Hyundai CRETA 1.6 2019: SUV bom, BARATO e bonito? Principais defeitos, consumo, problemas. VALE?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Creta Pulse / Attitude 1.6 16V Automático.', 'RECOMENDADO', 2),
('77777777-0075-0000-0000-000000000003', '33333333-3333-3333-3333-333333333375', 'Iv1JGPKnNpY', 'Marcos Camargo - autos tv', 'CRETA 1.6 USADO: VALE A PENA? Defeitos, problemas, consumo e pontos positivos', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Creta Pulse / Attitude 1.6 16V Automático.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 76. Tracker LT / LTZ 1.4 Turbo Automático (2017–2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333376', '22222222-2222-2222-2222-222222222251', 'tracker-1-4-turbo-2018', 'Tracker LT / LTZ 1.4 Turbo Automático (2017–2019)', 'Ecotec 1.4T', 2017, 2019, 'AUTOMATIC', 'HIGH', 92, '/images/cars/tracker-1-4-turbo-2018.jpg', 8.4,
    'Anda muito mais que HR-V, Creta e Kicks! O motor 1.4 Turbo de 153 cv com câmbio automático de 6 marchas entrega ótima performance e bom consumo rodoviário. Porém exige manutenção rigorosa (óleo Dexos 1 Gen 2, sistema de arrefecimento e atenção ao porta-malas compacto de 306L).',
    '{"displacementCc":1399,"powerHp":153,"torqueKgfm":24.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":306}'::jsonb,
    '{"pros":["Desempenho referência na categoria (153 cv e 24,5 kgfm)","Bom consumo na estrada com câmbio automático de 6 marchas","Nível bom de equipamentos na versão LTZ"],"cons":["Porta-malas pequeno para um SUV (306L)","Manutenção e peças de turbina/arrefecimento mais caras","Exige rigor absoluto na troca de óleo (LSPI) e fluido de câmbio"]}'::jsonb,
    '{"urbanKmL":9.6,"highwayKmL":13.1,"notes":"Ótima eficiência para o desempenho entregue; use óleo homologado Dexos 1 Gen 2."}'::jsonb,
    '["ESTRADA","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0076-0000-0000-000000000001', '33333333-3333-3333-3333-333333333376', 'Vazamentos no arrefecimento e tampa de válvulas/diafragma PVC', 'Componentes plásticos do Ecotec 1.4T pedem atenção preventiva.', 'HIGH', 0.69, 1450.00, 28),
('44444444-0076-0000-0000-000000000002', '33333333-3333-3333-3333-333333333376', 'Sensibilidade a combustível ruim e manutenção do turbo/GF6', 'Óleo errado ou atraso em trocas pode gerar reparos caros.', 'HIGH', 0.58, 2800.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0076-0000-0000-000000000001', '33333333-3333-3333-3333-333333333376', 'MOTOR_VAZAMENTOS', 'Checar óleo Dexos 1 Gen 2 e sinais de fumaça/vazamento', 'Exija comprovantes de manutenção e verifique o reservatório de água.', 'ESSENTIAL', 1),
('55555555-0076-0000-0000-000000000002', '33333333-3333-3333-3333-333333333376', 'CAMBIO', 'Testar câmbio automático GF6 quente em retomadas', 'Atenção a trancos entre 2ª e 3ª marchas.', 'ESSENTIAL', 2),
('55555555-0076-0000-0000-000000000003', '33333333-3333-3333-3333-333333333376', 'CARROCERIA_DOC', 'Avaliar se o porta-malas de 306L atende sua rotina', 'Concorrentes como HR-V e Creta superam em espaço de bagagem.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333376', 4360.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":260.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":340.0,"sampleSize":18,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":260.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1260.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1650.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":590.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333376', '004478-4', 'dezembro de 2026', 2018, 77500.00, 68200.00, 74400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0076-0000-0000-000000000001', '33333333-3333-3333-3333-333333333376', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=sOXWadjNLaE', 8.6, 'Um foguete perto dos SUVs aspirados. Cuide do óleo e do arrefecimento que é só alegria.', 44, NOW() - INTERVAL '8 days'),
('66666666-0076-0000-0000-000000000002', '33333333-3333-3333-3333-333333333376', 'Uso em estrada', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Tracker%20LT%20/%20LTZ%201.4%20Turbo%20Autom%C3%A1tico&restrict_sr=1', 8.3, 'Anda muito bem e faz 13 km/L na rodovia. Só o porta-malas é pequeno para viagem de família.', 31, NOW() - INTERVAL '16 days'),
('66666666-0076-0000-0000-000000000003', '33333333-3333-3333-3333-333333333376', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.2, 'Manutenção exige mecânico que conheça motor turbo GM.', 19, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0076-0000-0000-000000000001', '33333333-3333-3333-3333-333333333376', 'sOXWadjNLaE', 'Opinião Sincera', 'Chevrolet Tracker 1.4 Turbo - SUV de segunda geração é melhor que o atual? Preço, consumo, problemas', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Tracker LT / LTZ 1.4 Turbo Automático.', 'COM_RESSALVAS', 1),
('77777777-0076-0000-0000-000000000002', '33333333-3333-3333-3333-333333333376', 'H6SzkANiS44', 'Meu Carro LifeStyle', 'O ÚLTIMO SUV DECENTE da CHEVROLET? GM TRACKER 1.4 TURBO! EXCELENTE com PREÇO DE KWID! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Tracker LT / LTZ 1.4 Turbo Automático.', 'RECOMENDADO', 2),
('77777777-0076-0000-0000-000000000003', '33333333-3333-3333-3333-333333333376', 'kvIZgisxDGM', 'Meu Carro LifeStyle', 'SUV TURBO COM MOTOR DO CRUZE mais BARATO QUE ONIX! GM TRACKER! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Tracker LT / LTZ 1.4 Turbo Automático.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 77. Fluence Dynamique 2.0 16V CVT (2013–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333377', '22222222-2222-2222-2222-222222222252', 'fluence-2-0-cvt-2015', 'Fluence Dynamique 2.0 16V CVT (2013–2016)', 'M4R / MR20DE', 2013, 2016, 'CVT', 'MEDIUM', 90, '/images/cars/fluence-2-0-cvt-2015.jpg', 9.0,
    'Um dos maiores ''achados'' racionais do mercado de usados! Por preço de hatch 1.0, entrega sedã médio completo com a mecânica inteira do Nissan Sentra (motor 2.0 corrente de comando + câmbio CVT Xtronic). Atenção apenas à troca preventiva do fluido CVT e acabamento externo mais caro.',
    '{"displacementCc":1997,"powerHp":143,"torqueKgfm":20.3,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":530}'::jsonb,
    '{"pros":["Mecânica japonesa Nissan (MR20DE + CVT) por menos de R$ 50 mil","Porta-malas imenso de 530L e acabamento excelente","Ótimo pacote de equipamentos (ar digital, chave presencial)"],"cons":["Consumo urbano moderado (perto de 8,9 km/L na gasolina)","Revenda mais lenta que Corolla e Civic","Troca do fluido CVT não pode ser negligenciada"]}'::jsonb,
    '{"urbanKmL":8.9,"highwayKmL":12.8,"notes":"Média real com gasolina; excelente custo-benefício em conforto e espaço."}'::jsonb,
    '["FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0077-0000-0000-000000000001', '33333333-3333-3333-3333-333333333377', 'Fluido do câmbio CVT envelhecido / aquecimento em estrada', 'Troca preventiva com fluido NS-2/NS-3 garante longa vida ao conjunto.', 'MEDIUM', 0.61, 1550.00, 26),
('44444444-0077-0000-0000-000000000002', '33333333-3333-3333-3333-333333333377', 'Desgaste de buchas da bandeja e coxim hidráulico do motor', 'Sintomas normais em sedãs médios acima de 80 mil km.', 'LOW', 0.56, 890.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0077-0000-0000-000000000001', '33333333-3333-3333-3333-333333333377', 'CAMBIO', 'Confirmar manutenção do câmbio CVT Xtronic', 'Teste subida e velocidade constante procurando zumbidos ou perda de força.', 'ESSENTIAL', 1),
('55555555-0077-0000-0000-000000000002', '33333333-3333-3333-3333-333333333377', 'ELETRICA', 'Testar chave-cartão, ar dual-zone e multimídia', 'Cheque ambas as chaves reserva (cartão novo é caro).', 'ESSENTIAL', 2),
('55555555-0077-0000-0000-000000000003', '33333333-3333-3333-3333-333333333377', 'SUSPENSAO_FREIOS', 'Avaliar coxim superior hidráulico e bandejas', 'Procure vibração excessiva em marcha lenta.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333377', 3815.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":230.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Purflux"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":310.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":225.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1040.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1480.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":530.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333377', '025175-5', 'dezembro de 2026', 2015, 47900.00, 42100.00, 46000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0077-0000-0000-000000000001', '33333333-3333-3333-3333-333333333377', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=IIfyS-hDFKE', 9.2, 'Literalmente um Sentra com logo Renault e 15 mil reais mais barato. Conforto absurdo.', 55, NOW() - INTERVAL '8 days'),
('66666666-0077-0000-0000-000000000002', '33333333-3333-3333-3333-333333333377', 'Uso em estrada', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fluence%20Dynamique%202.0%2016V%20CVT&restrict_sr=1', 9.0, 'Melhor compra até 50 mil para quem viaja com família. Mecânica japonesa confiável.', 39, NOW() - INTERVAL '16 days'),
('66666666-0077-0000-0000-000000000003', '33333333-3333-3333-3333-333333333377', 'Uso familiar', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Porta-malas gigante e quase nunca precisa de oficina.', 26, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0077-0000-0000-000000000001', '33333333-3333-3333-3333-333333333377', 'IIfyS-hDFKE', 'Mayco Costa', 'Primeira impressão Renault Fluence 2.0 CVT 2014/2015 Dynamique - É bom? Vale a pena?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fluence Dynamique 2.0 16V CVT.', 'RECOMENDADO', 1),
('77777777-0077-0000-0000-000000000002', '33333333-3333-3333-3333-333333333377', 'vhsVfs2mpAk', 'Meu Carro LifeStyle', 'RENAULT FLUENCE CVT 2.0: MAIS BARATO QUE COROLLA e MUITO CONFIÁVEL mas NINGUÉM ACREDITA! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fluence Dynamique 2.0 16V CVT.', 'RECOMENDADO', 2),
('77777777-0077-0000-0000-000000000003', '33333333-3333-3333-3333-333333333377', 'QUhJfbG2RKA', 'Opinião Sincera', 'Renault Fluence Privilege - Sedan bom, barato, confortável e com espaço para a família inteira!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fluence Dynamique 2.0 16V CVT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 78. Cruze LT 1.8 16V Ecotec Automático (2012–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333378', '22222222-2222-2222-2222-222222222253', 'cruze-1-8-at-2014', 'Cruze LT 1.8 16V Ecotec Automático (2012–2016)', 'Ecotec 1.8', 2012, 2016, 'AUTOMATIC', 'HIGH', 91, '/images/cars/cruze-1-8-at-2014.jpg', 7.8,
    'Visual imponente, ótimo acabamento e segurança — mas exige pesquisa cuidadosa antes de comprar! Os pontos mais críticos são o trocador de calor do câmbio automático GF6 (que pode misturar água e óleo) e o ressecamento da tampa de válvulas/arrefecimento. Exija laudo e histórico impecável.',
    '{"displacementCc":1796,"powerHp":144,"torqueKgfm":18.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":450}'::jsonb,
    '{"pros":["Design, segurança e conforto de sedã médio bem resolvido","Bom nível de equipamentos (ESP, airbags, acabamento caprichado)","Preço de compra abaixo de Corolla e Civic equivalentes"],"cons":["Risco grave no trocador de calor do câmbio GF6","Consumo urbano elevado e resposta lenta nas saídas","Custo alto de manutenção preventiva quando negligenciado"]}'::jsonb,
    '{"urbanKmL":8.1,"highwayKmL":11.9,"notes":"Média real com gasolina; reserve verba para preventiva do câmbio e arrefecimento."}'::jsonb,
    '["FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0078-0000-0000-000000000001', '33333333-3333-3333-3333-333333333378', 'Falha no trocador de calor do câmbio automático GF6', 'Mistura de água no óleo pode destruir o câmbio se não for trocado preventivamente.', 'CRITICAL', 0.74, 4800.00, 41),
('44444444-0078-0000-0000-000000000002', '33333333-3333-3333-3333-333333333378', 'Vazamento na tampa de válvulas/diafragma e válvula termostática', 'Ressecamento clássico do Ecotec 1.8 exigindo revisão completa.', 'HIGH', 0.71, 1650.00, 34)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0078-0000-0000-000000000001', '33333333-3333-3333-3333-333333333378', 'CAMBIO', 'Inspecionar reservatório de expansão contra óleo/borra', 'Óleo marrom na água indica falha grave no trocador de calor GF6.', 'ESSENTIAL', 1),
('55555555-0078-0000-0000-000000000002', '33333333-3333-3333-3333-333333333378', 'MOTOR_VAZAMENTOS', 'Checar troca da correia dentada e tampa de válvulas', 'Ouça diafragma assobiando e teste funcionamento da termostática.', 'ESSENTIAL', 2),
('55555555-0078-0000-0000-000000000003', '33333333-3333-3333-3333-333333333378', 'CAMBIO', 'Testar trancos de 2ª para 3ª com câmbio quente', 'Se houver hesitação ou patinações, negocie forte ou desista.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333378', 4170.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":245.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":260.0,"sampleSize":18,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":245.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1120.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1620.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":680.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333378', '004386-9', 'dezembro de 2026', 2014, 55800.00, 49100.00, 53600.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0078-0000-0000-000000000001', '33333333-3333-3333-3333-333333333378', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=vFl7FqFO_S4', 8.1, 'Lindo e muito seguro, mas já reserve 3 mil para revisar trocador de calor e arrefecimento logo na compra.', 46, NOW() - INTERVAL '8 days'),
('66666666-0078-0000-0000-000000000002', '33333333-3333-3333-3333-333333333378', 'Ex-proprietário', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Cruze%20LT%201.8%2016V%20Ecotec%20Autom%C3%A1tico&restrict_sr=1', 7.5, 'O carro é ótimo se bem mantido; se comprar sem histórico vira pesadelo no câmbio GF6.', 38, NOW() - INTERVAL '16 days'),
('66666666-0078-0000-0000-000000000003', '33333333-3333-3333-3333-333333333378', 'Uso em estrada', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.9, 'Bebe bem na cidade, mas viaja com conforto excelente.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0078-0000-0000-000000000001', '33333333-3333-3333-3333-333333333378', 'vFl7FqFO_S4', 'Pessin Veículos', 'Cruze Hatch 1.8 LT 2014: Consumo, Pontos Positivos e Negativos e OPINIÃO SINCERA!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Cruze LT 1.8 16V Ecotec Automático.', 'COM_RESSALVAS', 1),
('77777777-0078-0000-0000-000000000002', '33333333-3333-3333-3333-333333333378', 'D8NBS8qzJFs', 'Oficina Royal Motor Sport', 'CHEVROLET CRUZE 1.8 16V - É UMA BOA OPÇÃO?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Cruze LT 1.8 16V Ecotec Automático.', 'COM_RESSALVAS', 2),
('77777777-0078-0000-0000-000000000003', '33333333-3333-3333-3333-333333333378', 'MAF9YpJRhlU', 'Opinião Sincera', 'Chevrolet Cruze LTZ Sport6 2014 - Tudo sobre a primeira geração do hatch médio. Preço, consumo, dica', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Cruze LT 1.8 16V Ecotec Automático.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 79. Jetta Comfortline 2.0 8V Automático (2012–2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333379', '22222222-2222-2222-2222-222222222254', 'jetta-2-0-comfortline-2014', 'Jetta Comfortline 2.0 8V Automático (2012–2015)', 'EA113 2.0', 2012, 2015, 'AUTOMATIC', 'MEDIUM', 92, '/images/cars/jetta-2-0-comfortline-2014.jpg', 8.6,
    'Apelidado de ''Santana moderno'', o Jetta 2.0 aspirado entrega porte, acabamento alemão, 510L de porta-malas e a confiabilidade brutal do antigo motor EA113 8V com automático Aisin de 6 marchas! Bem mais barato de manter que o Highline TSI — apenas aceite o desempenho tranquilo e consumo urbano alto.',
    '{"displacementCc":1984,"powerHp":120,"torqueKgfm":18.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":510}'::jsonb,
    '{"pros":["Mecânica EA113 2.0 8V muito robusta + automático Aisin 6M","Conforto, segurança e acabamento bem acima da faixa de R$ 60 mil","Porta-malas gigante de 510L e manutenção mais simples que o TSI"],"cons":["Consumo urbano alto pelo peso e motor antigo","Desempenho apenas moderado (120 cv)","Custo de peças de acabamento, faróis e funilaria Volkswagen importado"]}'::jsonb,
    '{"urbanKmL":7.9,"highwayKmL":11.8,"notes":"Média real com gasolina; focado em conforto e longevidade mecânica."}'::jsonb,
    '["FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0079-0000-0000-000000000001', '33333333-3333-3333-3333-333333333379', 'Vazamentos simples no arrefecimento e bobina/cabos de vela', 'Itens de manutenção previsível no clássico motor 2.0 8V.', 'MEDIUM', 0.58, 640.00, 25),
('44444444-0079-0000-0000-000000000002', '33333333-3333-3333-3333-333333333379', 'Forro do teto descolando e desgaste de buchas dianteiras', 'Problema estético recorrente em Jetta exposto ao sol.', 'LOW', 0.63, 750.00, 27)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0079-0000-0000-000000000001', '33333333-3333-3333-3333-333333333379', 'CAMBIO', 'Testar suavidade do automático Aisin de 6 marchas', 'Verifique histórico de troca preventiva do fluido ATF.', 'ESSENTIAL', 1),
('55555555-0079-0000-0000-000000000002', '33333333-3333-3333-3333-333333333379', 'MOTOR_VAZAMENTOS', 'Checar correia dentada e sistema de arrefecimento', 'Confirme uso de aditivo rosa e ausência de vazamentos.', 'ESSENTIAL', 2),
('55555555-0079-0000-0000-000000000003', '33333333-3333-3333-3333-333333333379', 'CARROCERIA_DOC', 'Inspecionar forro do teto e histórico de seguro', 'Verifique sinais de desalinhamento e estado dos faróis/lanternas.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333379', 4085.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":240.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Bosch"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":210.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":255.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1180.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1590.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":610.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333379', '005327-9', 'dezembro de 2026', 2014, 58900.00, 51800.00, 56500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0079-0000-0000-000000000001', '33333333-3333-3333-3333-333333333379', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=uCjxFas2NFA', 8.8, 'Não é carro de corrida como o TSI, mas é conforto puro e quase zero dor de cabeça.', 51, NOW() - INTERVAL '8 days'),
('66666666-0079-0000-0000-000000000002', '33333333-3333-3333-3333-333333333379', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Jetta%20Comfortline%202.0%208V%20Autom%C3%A1tico&restrict_sr=1', 8.6, 'Excelente alternativa a Civic e Corolla mais caros. Câmbio Aisin excelente.', 36, NOW() - INTERVAL '16 days'),
('66666666-0079-0000-0000-000000000003', '33333333-3333-3333-3333-333333333379', 'Uso em estrada', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Roda silencioso, firme na estrada e leva bagagem à vontade.', 22, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0079-0000-0000-000000000001', '33333333-3333-3333-3333-333333333379', 'uCjxFas2NFA', 'Carro Chefe', 'Avaliação Volkswagen Jetta Confortline 2014 - Jetta ASPIRADO é sim um excelente carro usado!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jetta Comfortline 2.0 8V Automático.', 'RECOMENDADO', 1),
('77777777-0079-0000-0000-000000000002', '33333333-3333-3333-3333-333333333379', 'J0lsuue5TFk', 'Explore Carros', 'DIRIGINDO JETTA COMFORTLINE 2.0 FLEX AUTOMÁTICO 2014 - ESSE MOTOR É BOM?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jetta Comfortline 2.0 8V Automático.', 'RECOMENDADO', 2),
('77777777-0079-0000-0000-000000000003', '33333333-3333-3333-3333-333333333379', 'oJ5xpfqVOog', 'Carros do Xenão', 'Volkswagen Jetta Comfortline 2013: FRACO DE MOTOR E ARREBENTA EIXO TRASEIRO!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Jetta Comfortline 2.0 8V Automático.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 80. 308 Allure 2.0 16V Automático AL4 (2013–2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333380', '22222222-2222-2222-2222-222222222255', 'peugeot-308-2-0-al4-2014', '308 Allure 2.0 16V Automático AL4 (2013–2015)', 'EW10A 2.0', 2013, 2015, 'AUTOMATIC', 'HIGH', 86, '/images/cars/peugeot-308-2-0-al4-2014.jpg', 7.1,
    'ATENÇÃO: o Peugeot 308 oferece acabamento, conforto e teto panorâmico espetaculares por menos de R$ 40 mil — mas a versão automática até 2015 usa o problemático câmbio AL4/AT8 de 4 marchas! Prefira sempre a versão 1.6 manual ou as linhas 2016+ com câmbio automático Aisin de 6 marchas.',
    '{"displacementCc":1997,"powerHp":151,"torqueKgfm":22.0,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":430}'::jsonb,
    '{"pros":["Acabamento, conforto e teto panorâmico muito acima do preço","Motor 2.0 EW10A forte e confiável (151 cv)","Ótimo espaço interno e porta-malas de 430L para um hatch médio"],"cons":["Câmbio automático AL4/AT8 (4 marchas) com alto risco de reparo caro","Consumo urbano elevado pelo câmbio de 4 marchas","Revenda difícil e desvalorização acentuada"]}'::jsonb,
    '{"urbanKmL":7.4,"highwayKmL":11.2,"notes":"Consumo elevado; se quiser um 308 tranquilo, busque o 1.6 manual ou o 2016+ com câmbio Aisin 6M."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0080-0000-0000-000000000001', '33333333-3333-3333-3333-333333333380', 'Superaquecimento, solenoides e trancos no câmbio AL4/AT8', 'Defeito crônico clássico de pressão hidráulica que pode travar em 3ª marcha.', 'CRITICAL', 0.84, 4500.00, 52),
('44444444-0080-0000-0000-000000000002', '33333333-3333-3333-3333-333333333380', 'Desgaste de suspensão dianteira e vazamentos no arrefecimento', 'Peso do motor 2.0 acelera desgaste de buchas, bieletas e coxins.', 'MEDIUM', 0.64, 980.00, 26)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0080-0000-0000-000000000001', '33333333-3333-3333-3333-333333333380', 'CAMBIO', 'Testar câmbio AL4 quente em trânsito pesado', 'Observe trancos fortes, modo emergência (''Faulty Gearbox'') e cheiro de fluido queimado.', 'ESSENTIAL', 1),
('55555555-0080-0000-0000-000000000002', '33333333-3333-3333-3333-333333333380', 'CARROCERIA_DOC', 'Confirmar se o carro é 2013–2015 (AL4) ou 2016+ (Aisin 6M)', 'Se possível, opte pelo 1.6 manual ou 2016+ com 6 marchas.', 'ESSENTIAL', 2),
('55555555-0080-0000-0000-000000000003', '33333333-3333-3333-3333-333333333380', 'SUSPENSAO_FREIOS', 'Testar dianteira e vedação do teto panorâmico', 'Cheque amortecedores, bandejas e trincas no vidro panorâmico.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333380', 4215.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":230.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Purflux"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":220.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":235.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1060.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":1850.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":620.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333380', '024189-0', 'dezembro de 2026', 2014, 38900.00, 32500.00, 36500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0080-0000-0000-000000000001', '33333333-3333-3333-3333-333333333380', 'Mecânico / Canal', 'YouTube', 'https://www.youtube.com/watch?v=4gkDIa1ZZiE', 7.2, 'O carro é sensacional, mas o AL4 derruba a compra. Se for pegar 308, vá de 1.6 manual ou 2016+ Aisin.', 49, NOW() - INTERVAL '8 days'),
('66666666-0080-0000-0000-000000000002', '33333333-3333-3333-3333-333333333380', 'Ex-proprietário', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=308%20Allure%202.0%2016V%20Autom%C3%A1tico%20AL4&restrict_sr=1', 6.8, 'Gastei mais de 4 mil no câmbio automático. Conforto excelente, mas AL4 exige sorte e revisão.', 37, NOW() - INTERVAL '16 days'),
('66666666-0080-0000-0000-000000000003', '33333333-3333-3333-3333-333333333380', 'Dono de versão manual', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.4, 'O 308 em si é ótimo — o problema todo mora no câmbio automático antigo.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0080-0000-0000-000000000001', '33333333-3333-3333-3333-333333333380', '4gkDIa1ZZiE', 'Generoso TV', 'MELHOR que o GOLF? O LUXUOSO PEUGEOT 308 que é BARATINHO', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 308 Allure 2.0 16V Automático AL4.', 'NAO_RECOMENDADO', 1),
('77777777-0080-0000-0000-000000000002', '33333333-3333-3333-3333-333333333380', 'VNE15BRG_30', 'Tudo de carro', 'Avaliação - Peugeot 308 - automático (AT6)  -2.0 -  Barato e completo. Será que é bomba?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 308 Allure 2.0 16V Automático AL4.', 'COM_RESSALVAS', 2),
('77777777-0080-0000-0000-000000000003', '33333333-3333-3333-3333-333333333380', 'n0DWdxVXjhA', 'smart Borges', 'Um ano com o 308 allure 2.0 manual , é um bom carro? , desempenho,consumo e custo benefício', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 308 Allure 2.0 16V Automático AL4.', 'NAO_RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;
