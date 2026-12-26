-- V15: Budget cars up to R$ 15k and R$ 20k - 13 new vehicles (110 -> 123 vehicles)

-- New vehicle model: Peugeot 206
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222280', '11111111-1111-1111-1111-111111111112', '206', '206', 'HATCH_COMPACTO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 112. Uno Mille Fire 1.0 8V (2002-2006)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333112', '22222222-2222-2222-2222-222222222206', 'uno-mille-fire-2004', 'Uno Mille Fire 1.0 8V (2002-2006)', 'Fire 1.0 8V', 2002, 2006, 'MANUAL', 'LOW', 95, '/images/cars/uno-mille-fire-2004.jpg', 8.6,
    'Campeão absoluto de economia e manutenção barata abaixo de R$ 15 mil! Peças em qualquer padaria, excelente consumo urbano e motor Fire 8V super valente. Na compra, o foco total é estrutura: assoalho, caixas de ar, ferrugem e aditivo de arrefecimento.',
    '{"displacementCc":999,"powerHp":55,"torqueKgfm":8.5,"fuelType":"GASOLINE","timingType":"TIMING_BELT","trunkCapacityLiters":290}'::jsonb,
    '{"pros":["Manutenção baratíssima e peças fáceis em qualquer cidade","Excelente consumo urbano e ótimo giro em ruas esburacadas","Alta liquidez para quem busca apenas locomoção confiável"],"cons":["Conforto, segurança e acabamento extremamente básicos","Muito sensível a ferrugem no assoalho e caixas de ar","Desempenho fraco na estrada com carro cheio"]}'::jsonb,
    '{"urbanKmL":12.6,"highwayKmL":15.8,"notes":"Média real com gasolina em exemplares regulados."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0112-0000-0000-000000000001', '33333333-3333-3333-3333-333333333112', 'Ferrugem no assoalho, caixas de ar e base das portas', 'Carros de 20+ anos exigem inspeção por baixo antes de fechar negócio.', 'HIGH', 0.68, 2200.00, 39),
('44444444-0112-0000-0000-000000000002', '33333333-3333-3333-3333-333333333112', 'Vazamento na junta da tampa de válvulas e arrefecimento', 'Reparo simples e barato, mas negligência leva a superaquecimento.', 'LOW', 0.72, 320.00, 42)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0112-0000-0000-000000000001', '33333333-3333-3333-3333-333333333112', 'CARROCERIA_DOC', 'Inspecionar assoalho, caixas de ar e longarinas por baixo', 'Procure podres, massa plástica excessiva ou sinais de batida antiga.', 'ESSENTIAL', 1),
('55555555-0112-0000-0000-000000000002', '33333333-3333-3333-3333-333333333112', 'MOTOR_VAZAMENTOS', 'Verificar cor da água no radiador e troca da correia dentada', 'Ferrugem pesada no sistema exige limpeza e revisão de selos.', 'ESSENTIAL', 2),
('55555555-0112-0000-0000-000000000003', '33333333-3333-3333-3333-333333333112', 'SUSPENSAO_FREIOS', 'Testar amortecedores, feixe traseiro e folga de direção', 'Inspecione pneus e alinhamento em rua reta.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333112', 1710.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":115.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":95.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":110.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":520.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":580.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":290.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333112', '001161-4', 'dezembro de 2026', 2004, 13500.00, 12100.00, 13000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0112-0000-0000-000000000001', '33333333-3333-3333-3333-333333333112', 'Dono há 5 anos', 'YouTube', 'https://www.youtube.com/watch?v=Hl4zqOwUDVw', 8.8, 'Não quebra nunca se você cuidar da água e da correia. Melhor carro barato para ir trabalhar.', 49, NOW() - INTERVAL '8 days'),
('66666666-0112-0000-0000-000000000002', '33333333-3333-3333-3333-333333333112', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Uno%20Mille%20Fire%201.0%208V&restrict_sr=1', 8.5, 'Por menos de 15 mil é o mais racional. Só fuja de unidade enferrujada ou moída de firma.', 38, NOW() - INTERVAL '16 days'),
('66666666-0112-0000-0000-000000000003', '33333333-3333-3333-3333-333333333112', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Econômico demais e peça baratinha; zero luxo, mas resolve a vida.', 29, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0112-0000-0000-000000000001', '33333333-3333-3333-3333-333333333112', 'Hl4zqOwUDVw', 'Carros do Xenão', 'Fiat Uno 1.0 Mille 2002 - Econômico e manutenção barata', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Uno Mille Fire 1.0 8V.', 'RECOMENDADO', 1),
('77777777-0112-0000-0000-000000000002', '33333333-3333-3333-3333-333333333112', 'Gm5e5ABx2yY', 'Classificarros', 'Fiat Uno Mille Fire 1.0 8v - 2004', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Uno Mille Fire 1.0 8V.', 'RECOMENDADO', 2),
('77777777-0112-0000-0000-000000000003', '33333333-3333-3333-3333-333333333112', 'CMXDXyh8Qag', 'João Araujo Cars', 'UNO MILLE 2004 - Vale a pena ter um Uno de primeira geração em 2025? 🤔 -AVALIAÇÃO COMPLETA E T.DRIVE', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Uno Mille Fire 1.0 8V.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 113. Corsa Wind / Super 1.0 MPFI 8V (1998-2002)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333113', '22222222-2222-2222-2222-222222222226', 'corsa-wind-1-0-2000', 'Corsa Wind / Super 1.0 MPFI 8V (1998-2002)', 'Família I 1.0 MPFI', 1998, 2002, 'MANUAL', 'LOW', 92, '/images/cars/corsa-wind-1-0-2000.jpg', 8.4,
    'Um dos melhores carros abaixo de R$ 13 mil para quem quer simplicidade total! O motor GM Família I 1.0 MPFI é muito confiável, silencioso e tem peças fartas. Atenção a sinais de idade: mangueiras ressecadas, vazamentos leves e estado da lataria.',
    '{"displacementCc":999,"powerHp":60,"torqueKgfm":8.3,"fuelType":"GASOLINE","timingType":"TIMING_BELT","trunkCapacityLiters":260}'::jsonb,
    '{"pros":["Motor Família I MPFI muito robusto e fácil de reparar","Visual atemporal e bom conforto para a faixa de preço","Peças de desgaste extremamente acessíveis"],"cons":["Maioria das unidades já passou de 200 mil km","Sem itens modernos de segurança e muitos exemplares sem ar/direção","Injeção antiga e mangueiras exigem revisão preventiva"]}'::jsonb,
    '{"urbanKmL":11.4,"highwayKmL":14.9,"notes":"Média real com gasolina; excelente opção urbana econômica."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0113-0000-0000-000000000001', '33333333-3333-3333-3333-333333333113', 'Vazamento de óleo na tampa de válvulas e cárter', 'Defeito típico da família GM, de solução rápida e barata.', 'LOW', 0.74, 290.00, 38),
('44444444-0113-0000-0000-000000000002', '33333333-3333-3333-3333-333333333113', 'Ressecamento de mangueiras e sensor de marcha lenta', 'Idade cobra troca preventiva de borracha e limpeza de TBI.', 'LOW', 0.62, 340.00, 29)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0113-0000-0000-000000000001', '33333333-3333-3333-3333-333333333113', 'MOTOR_VAZAMENTOS', 'Avaliar marcha lenta a frio, fumaça e aditivo no radiador', 'Fumaça azulada no escape indica desgaste de retentores ou anéis.', 'ESSENTIAL', 1),
('55555555-0113-0000-0000-000000000002', '33333333-3333-3333-3333-333333333113', 'CARROCERIA_DOC', 'Conferir numeração de chassi, longarinas e ferrugem', 'Evite carros muito repintados ou com massa nos para-lamas.', 'ESSENTIAL', 2),
('55555555-0113-0000-0000-000000000003', '33333333-3333-3333-3333-333333333113', 'ELETRICA', 'Testar arrefecimento (ventoinha), faróis e painel', 'Confirme acionamento automático da ventoinha.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333113', 1635.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":110.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":90.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":105.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":490.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":560.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":280.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333113', '004002-9', 'dezembro de 2026', 2000, 12500.00, 11200.00, 12000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0113-0000-0000-000000000001', '33333333-3333-3333-3333-333333333113', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=jWQB0BeX_jg', 8.6, 'Carro honesto demais. Conserto barato e ainda tem um design bem simpático.', 41, NOW() - INTERVAL '8 days'),
('66666666-0113-0000-0000-000000000002', '33333333-3333-3333-3333-333333333113', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Corsa%20Wind%20/%20Super%201.0%20MPFI%208V&restrict_sr=1', 8.3, 'Ótimo abaixo de 13 mil se achar um bem alinhado e com documento em dia.', 31, NOW() - INTERVAL '16 days'),
('66666666-0113-0000-0000-000000000003', '33333333-3333-3333-3333-333333333113', 'Proprietário Super', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.3, 'Manutenção preço de moto e muito valente no dia a dia.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0113-0000-0000-000000000001', '33333333-3333-3333-3333-333333333113', 'jWQB0BeX_jg', 'Carro Chefe', 'Avaliação Chevrolet Corsa Super 98 - o porquê foi tão especial', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Corsa Wind / Super 1.0 MPFI 8V.', 'RECOMENDADO', 1),
('77777777-0113-0000-0000-000000000002', '33333333-3333-3333-3333-333333333113', 'qKNW7IEFH90', 'Tudo de carro', 'Avaliação Chevrolet Corsa 1997 - A versão 4 portas do Corsa Wind ainda vale a pena hoje em dia?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Corsa Wind / Super 1.0 MPFI 8V.', 'RECOMENDADO', 2),
('77777777-0113-0000-0000-000000000003', '33333333-3333-3333-3333-333333333113', '2jZTIFn81z0', 'Generoso TV', 'SÓ 10 MIL?😱 BARATO, ECONÔMICO e INQUEBRÁVEL! Esse é o CHEVROLET CORSA', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Corsa Wind / Super 1.0 MPFI 8V.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 114. Palio Fire 1.0 8V (2001-2005)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333114', '22222222-2222-2222-2222-222222222210', 'palio-fire-1-0-2003', 'Palio Fire 1.0 8V (2001-2005)', 'Fire 1.0 8V', 2001, 2005, 'MANUAL', 'LOW', 93, '/images/cars/palio-fire-1-0-2003.jpg', 8.6,
    'Mais confortável e moderno que o Uno Mille na mesma faixa de preço! Priorize sempre o motor **Fire 8V** (evitando o Fiasa mais antigo ou o 1.0 16V nessa idade) para ter manutenção baratíssima e revenda rápida.',
    '{"displacementCc":999,"powerHp":55,"torqueKgfm":8.5,"fuelType":"GASOLINE","timingType":"TIMING_BELT","trunkCapacityLiters":280}'::jsonb,
    '{"pros":["Mais conforto interno e estabilidade que o Uno Mille","Motor Fire 8V econômico e baratíssimo de manter","Alta oferta de peças e ótima liquidez nos usados"],"cons":["Evite unidades com motor 16V negligenciado nesta faixa","Desgaste de suspensão e acabamento interno com a idade","Desempenho modesto em rodovias e subidas"]}'::jsonb,
    '{"urbanKmL":12.1,"highwayKmL":15.2,"notes":"Média real com gasolina; excelente opção até R$ 15 mil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0114-0000-0000-000000000001', '33333333-3333-3333-3333-333333333114', 'Vazamento na tampa de válvulas e mangueiras de água', 'Junta simples de trocar; revise o arrefecimento preventivamente.', 'LOW', 0.69, 310.00, 34),
('44444444-0114-0000-0000-000000000002', '33333333-3333-3333-3333-333333333114', 'Folga em buchas de bandeja, pivôs e trambulador', 'Barulhos secos e engates imprecisos são comuns após 150 mil km.', 'LOW', 0.61, 480.00, 27)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0114-0000-0000-000000000001', '33333333-3333-3333-3333-333333333114', 'MOTOR_VAZAMENTOS', 'Confirmar motor Fire 8V e checar estado da correia dentada', 'Não confunda com versões 16V; verifique água limpa no reservatório.', 'ESSENTIAL', 1),
('55555555-0114-0000-0000-000000000002', '33333333-3333-3333-3333-333333333114', 'CAMBIO', 'Testar engates de todas as marchas e folga na alavanca', 'Trambulador cansado é barato de corrigir, mas ajuda a negociar.', 'ESSENTIAL', 2),
('55555555-0114-0000-0000-000000000003', '33333333-3333-3333-3333-333333333114', 'CARROCERIA_DOC', 'Inspecionar estrutura, teto e sinais de uso severo', 'Confirme histórico documental e procedência.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333114', 1740.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":115.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":95.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":115.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":530.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":590.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":295.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333114', '001178-9', 'dezembro de 2026', 2003, 13800.00, 12400.00, 13200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0114-0000-0000-000000000001', '33333333-3333-3333-3333-333333333114', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=SSG3EgLHecc', 8.8, 'Muito mais carro que o Mille pelo mesmo valor. O Fire 8V aguenta desaforo e bebe pouco.', 43, NOW() - INTERVAL '8 days'),
('66666666-0114-0000-0000-000000000002', '33333333-3333-3333-3333-333333333114', 'Orçamento 15k', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Palio%20Fire%201.0%208V&restrict_sr=1', 8.5, 'Compra segura se achar inteiro de lata e com água aditivada.', 33, NOW() - INTERVAL '16 days'),
('66666666-0114-0000-0000-000000000003', '33333333-3333-3333-3333-333333333114', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Vendi rápido e quase não gastei em oficina.', 25, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0114-0000-0000-000000000001', '33333333-3333-3333-3333-333333333114', 'SSG3EgLHecc', 'Tudo de carro', 'Avaliação Fiat Palio Fire 2003 - O maior concorrente do Gol e do Celta é  bom mas tem falhas.', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Palio Fire 1.0 8V.', 'RECOMENDADO', 1),
('77777777-0114-0000-0000-000000000002', '33333333-3333-3333-3333-333333333114', 'CHhXqAaNP50', 'Meu Carro LifeStyle', 'PALIO FIRE - BARATO e DIFÍCIL de QUEBRAR! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Palio Fire 1.0 8V.', 'RECOMENDADO', 2),
('77777777-0114-0000-0000-000000000003', '33333333-3333-3333-3333-333333333114', 'tArGci016C8', 'Carros do Xenão', 'Fiat Palio 1.0 Fire 2003: carro robusto, confortável e custa menos de R$10 mil!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Palio Fire 1.0 8V.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 115. Gol G3 1.6 AP 8V (2000-2004)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333115', '22222222-2222-2222-2222-222222222205', 'gol-g3-1-6-ap-2002', 'Gol G3 1.6 AP 8V (2000-2004)', 'AP 1.6 8V', 2000, 2004, 'MANUAL', 'LOW', 94, '/images/cars/gol-g3-1-6-ap-2002.jpg', 8.7,
    'Clássico indestrutível quando equipado com motor **AP 1.6 8V**! Alerta crucial: **fuja das versões 1.0 16V** desta geração (crônicos caros de cabeçote e lubrificação). Na compra, inspecione cuidadosamente o túnel (trinca estrutural) e longarinas.',
    '{"displacementCc":1596,"powerHp":92,"torqueKgfm":13.8,"fuelType":"GASOLINE","timingType":"TIMING_BELT","trunkCapacityLiters":285}'::jsonb,
    '{"pros":["Motor AP 1.6 lendário, forte e fácil de reparar","Desempenho muito superior aos 1.0 dessa faixa de preço","Peças abundantes e grande comunidade entusiasta"],"cons":["Alerta clássico: trinca no túnel em unidades rebaixadas ou moídas","Evite absolutamente a versão 1.0 16V EA111 desta época","Alvo frequente de roubo e alto índice de carros mal modificados"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":13.4,"notes":"Média real com gasolina; excelente opção abaixo de R$ 15 mil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0115-0000-0000-000000000001', '33333333-3333-3333-3333-333333333115', 'Trinca no túnel e longarinas por uso severo', 'Defeito estrutural mais famoso dos Gol Bola/G3 rebaixados.', 'HIGH', 0.59, 2500.00, 44),
('44444444-0115-0000-0000-000000000002', '33333333-3333-3333-3333-333333333115', 'Vazamentos de óleo e falhas na injeção multiponto antiga', 'Mangueiras, distribuidor/bobina e junta pedem revisão pela idade.', 'LOW', 0.66, 480.00, 31)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0115-0000-0000-000000000001', '33333333-3333-3333-3333-333333333115', 'CARROCERIA_DOC', 'Inspecionar túnel, longarinas e assoalho no elevador', 'Trincas perto da caixa de direção ou túnel são alerta vermelho.', 'ESSENTIAL', 1),
('55555555-0115-0000-0000-000000000002', '33333333-3333-3333-3333-333333333115', 'MOTOR_VAZAMENTOS', 'Confirmar motor AP 1.6 (não confundir com 1.0 16V)', 'Cheque vazamentos, marcha lenta e estado da correia dentada.', 'ESSENTIAL', 2),
('55555555-0115-0000-0000-000000000003', '33333333-3333-3333-3333-333333333115', 'SUSPENSAO_FREIOS', 'Verificar se não foi rebaixado de forma amadora', 'Procure soldas, cortes de mola ou folgas na suspensão.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333115', 1840.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":120.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":105.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":560.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":620.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":310.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333115', '005121-7', 'dezembro de 2026', 2002, 14500.00, 13000.00, 13900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0115-0000-0000-000000000001', '33333333-3333-3333-3333-333333333115', 'Dono de AP 1.6', 'YouTube', 'https://www.youtube.com/watch?v=tXTbpDoL0M0', 9.0, 'Anda bem, é confiável e qualquer mecânico resolve. Achar um original sem trinca é ouro.', 51, NOW() - INTERVAL '8 days'),
('66666666-0115-0000-0000-000000000002', '33333333-3333-3333-3333-333333333115', 'Alerta de compra', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Gol%20G3%201.6%20AP%208V&restrict_sr=1', 8.6, 'Fique longe do 1.0 16V e compre o AP 1.6 original. Nunca dá susto.', 39, NOW() - INTERVAL '16 days'),
('66666666-0115-0000-0000-000000000003', '33333333-3333-3333-3333-333333333115', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Mecânica tanque de guerra; só exige paciência para garimpar um íntegro.', 28, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0115-0000-0000-000000000001', '33333333-3333-3333-3333-333333333115', 'tXTbpDoL0M0', 'Carro Chefe', 'Avaliação Volkswagen GOL G3 1.6 - O MELHOR GOL JÁ FEITO', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Gol G3 1.6 AP 8V.', 'RECOMENDADO', 1),
('77777777-0115-0000-0000-000000000002', '33333333-3333-3333-3333-333333333115', '_1eoYmbcGg8', 'Carros com Tiago', 'Teste de consumo Gol G3 1.6', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Gol G3 1.6 AP 8V.', 'RECOMENDADO', 2),
('77777777-0115-0000-0000-000000000003', '33333333-3333-3333-3333-333333333115', 'iSJ8sM5tsV8', 'Carros com Tiago', 'Quanto eu gastei em uma manutenção pesada no Gol 1.6 AP', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Gol G3 1.6 AP 8V.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 116. Ka GL 1.0 Zetec Rocam (2002-2007)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333116', '22222222-2222-2222-2222-222222222208', 'ka-1-0-rocam-2005', 'Ka GL 1.0 Zetec Rocam (2002-2007)', 'Zetec Rocam 1.0', 2002, 2007, 'MANUAL', 'LOW', 89, '/images/cars/ka-1-0-rocam-2005.jpg', 8.4,
    'Econômico, ágil na cidade e com **corrente de comando** abaixo de R$ 13 mil! O único cuidado inegociável do Zetec Rocam é o **sistema de arrefecimento**: a carcaça plástica da válvula termostática trinca e causa superaquecimento rápido.',
    '{"displacementCc":999,"powerHp":65,"torqueKgfm":8.9,"fuelType":"GASOLINE","timingType":"TIMING_CHAIN","trunkCapacityLiters":186}'::jsonb,
    '{"pros":["Motor Zetec Rocam com corrente de comando (sem correia dentada)","Muito ágil, fácil de estacionar e econômico na cidade","Preço muito acessível para primeiro carro"],"cons":["Alerta rígido de arrefecimento: carcaça da válvula termostática trinca","Porta-malas e banco traseiro muito pequenos","Conforto e isolamento acústico simples"]}'::jsonb,
    '{"urbanKmL":12.0,"highwayKmL":15.1,"notes":"Média real com gasolina; troque carcaça plástica por alumínio preventivamente."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0116-0000-0000-000000000001', '33333333-3333-3333-3333-333333333116', 'Trinca na carcaça plástica da válvula termostática', 'Causa vazamento de água e risco real de queimar junta do cabeçote.', 'HIGH', 0.77, 490.00, 46),
('44444444-0116-0000-0000-000000000002', '33333333-3333-3333-3333-333333333116', 'Desgaste de bobina de ignição e reservatório de água', 'Peças baratas, mas vale revisar logo após a compra.', 'LOW', 0.58, 320.00, 26)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0116-0000-0000-000000000001', '33333333-3333-3333-3333-333333333116', 'MOTOR_VAZAMENTOS', 'Inspecionar carcaça da termostática, mangueiras e ventoinha', 'Pergunte se já instalou carcaça de alumínio e confira cor da água.', 'ESSENTIAL', 1),
('55555555-0116-0000-0000-000000000002', '33333333-3333-3333-3333-333333333116', 'SUSPENSAO_FREIOS', 'Testar amortecedores e folgas de bandeja em calçamento', 'Ruídos secos dianteiros ajudam a negociar o valor.', 'ESSENTIAL', 2),
('55555555-0116-0000-0000-000000000003', '33333333-3333-3333-3333-333333333116', 'CARROCERIA_DOC', 'Checar estado do teto, caixas de ar e infiltração no porta-malas', 'Verifique sinais de ferrugem e alinhamento.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333116', 1680.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":115.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":100.0,"sampleSize":18,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":115.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":540.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":590.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":220.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333116', '003238-7', 'dezembro de 2026', 2005, 12900.00, 11600.00, 12400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0116-0000-0000-000000000001', '33333333-3333-3333-3333-333333333116', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=89u-CojLIts', 8.6, 'Troquei a carcaça por alumínio por 150 reais e nunca mais me deu dor de cabeça. Ótimo carrinho urbano.', 38, NOW() - INTERVAL '8 days'),
('66666666-0116-0000-0000-000000000002', '33333333-3333-3333-3333-333333333116', 'Uso individual', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Ka%20GL%201.0%20Zetec%20Rocam&restrict_sr=1', 8.3, 'Se você anda sozinho e precisa gastar pouco, é um dos melhores custo-benefício abaixo de 13 mil.', 29, NOW() - INTERVAL '16 days'),
('66666666-0116-0000-0000-000000000003', '33333333-3333-3333-3333-333333333116', 'Proprietário GL', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.3, 'Barato, econômico e gostoso de dirigir na cidade.', 21, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0116-0000-0000-000000000001', '33333333-3333-3333-3333-333333333116', '89u-CojLIts', 'Meu Carro LifeStyle', 'FORD KA G1 - BOM E BARATO mas NINGUÉM QUER SABER! Ou NÃO? (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ka GL 1.0 Zetec Rocam.', 'RECOMENDADO', 1),
('77777777-0116-0000-0000-000000000002', '33333333-3333-3333-3333-333333333116', 'pcyx0_tLqM8', 'Meu Carro LifeStyle', 'FORD KA G2 1.0 - BARATO E GUERREIRO mas NINGUÉM CONFIA! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ka GL 1.0 Zetec Rocam.', 'COM_RESSALVAS', 2),
('77777777-0116-0000-0000-000000000003', '33333333-3333-3333-3333-333333333116', 'eFOO4AnZ5No', 'Tudo de carro', 'esse é um dos pontos negativos do Ford Ka de primeira geração', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Ka GL 1.0 Zetec Rocam.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 117. Celta Life / Spirit 1.0 VHC (2002-2006)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333117', '22222222-2222-2222-2222-222222222225', 'celta-life-1-0-2004', 'Celta Life / Spirit 1.0 VHC (2002-2006)', 'VHC 1.0 8V', 2002, 2006, 'MANUAL', 'LOW', 94, '/images/cars/celta-life-1-0-2004.jpg', 8.6,
    'Referência máxima de liquidez e simplicidade abaixo de R$ 15 mil! O motor VHC 1.0 é esperto pelo baixo peso do carro e tem manutenção baratíssima. Pede atenção apenas a acabamento simples, ruídos internos e trincas de estrutura em unidades surradas.',
    '{"displacementCc":999,"powerHp":70,"torqueKgfm":8.8,"fuelType":"GASOLINE","timingType":"TIMING_BELT","trunkCapacityLiters":260}'::jsonb,
    '{"pros":["Altíssima liquidez de revenda e manutenção baratíssima","Motor VHC ágil e econômico graças ao baixo peso","Mecânica GM simples conhecida em todo o Brasil"],"cons":["Acabamento espartano e isolamento acústico fraco","Espaço interno traseiro apertado","Muitos exemplares sem ar-condicionado ou direção hidráulica"]}'::jsonb,
    '{"urbanKmL":12.2,"highwayKmL":15.6,"notes":"Média real com gasolina; excelente opção para primeiro carro."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0117-0000-0000-000000000001', '33333333-3333-3333-3333-333333333117', 'Vazamento na junta da tampa de válvulas e trambulador', 'Barato de resolver em qualquer oficina independente.', 'LOW', 0.69, 310.00, 36),
('44444444-0117-0000-0000-000000000002', '33333333-3333-3333-3333-333333333117', 'Trincos plásticos, ruídos internos e cabo de embreagem', 'Desgaste normal de carro popular acima de 18 anos.', 'LOW', 0.64, 240.00, 29)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0117-0000-0000-000000000001', '33333333-3333-3333-3333-333333333117', 'MOTOR_VAZAMENTOS', 'Checar troca da correia dentada e fumaça no escape', 'Motor VHC deve girar leve e sem ruídos metálicos.', 'ESSENTIAL', 1),
('55555555-0117-0000-0000-000000000002', '33333333-3333-3333-3333-333333333117', 'CARROCERIA_DOC', 'Inspecionar longarinas, assoalho e histórico de uso', 'Fuga de unidades com massa plástica ou ferrugem severa.', 'ESSENTIAL', 2),
('55555555-0117-0000-0000-000000000003', '33333333-3333-3333-3333-333333333117', 'CAMBIO', 'Testar embreagem e engates de 1a, 2a e ré', 'Alavanca frouxa indica reparo simples no liame.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333117', 1680.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":110.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":95.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":110.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":510.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":570.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":285.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333117', '004261-7', 'dezembro de 2026', 2004, 14500.00, 13000.00, 13900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0117-0000-0000-000000000001', '33333333-3333-3333-3333-333333333117', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=1Sb15QdR6xY', 8.8, 'É o famoso põe gasolina e anda. Vendi em dois dias quando troquei de carro.', 47, NOW() - INTERVAL '8 days'),
('66666666-0117-0000-0000-000000000002', '33333333-3333-3333-3333-333333333117', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Celta%20Life%20/%20Spirit%201.0%20VHC&restrict_sr=1', 8.6, 'Nessa faixa de 14 mil é difícil bater a combinação de economia, peça barata e liquidez.', 36, NOW() - INTERVAL '16 days'),
('66666666-0117-0000-0000-000000000003', '33333333-3333-3333-3333-333333333117', 'Proprietário Spirit', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Simples por dentro mas extremamente honesto e econômico.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0117-0000-0000-000000000001', '33333333-3333-3333-3333-333333333117', '1Sb15QdR6xY', 'Carro Chefe', 'Avaliação Chevrolet Celta 2001 - o guerreiro da GM', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Celta Life / Spirit 1.0 VHC.', 'RECOMENDADO', 1),
('77777777-0117-0000-0000-000000000002', '33333333-3333-3333-3333-333333333117', 'Ha_HfCtQ50A', 'Sugestões Automobilísticas', 'Celta 2004 VHC É Bom ? Econômico? #carrosusados #celta #seminovos', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Celta Life / Spirit 1.0 VHC.', 'RECOMENDADO', 2),
('77777777-0117-0000-0000-000000000003', '33333333-3333-3333-3333-333333333117', '2tvubQOqR-Q', 'Dennys Evangelista', 'Celta 2004 vale apena? Qual o consumo', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Celta Life / Spirit 1.0 VHC.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 118. Siena Fire 1.0 / 1.4 8V (2006-2009)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333118', '22222222-2222-2222-2222-222222222241', 'siena-fire-1-0-2008', 'Siena Fire 1.0 / 1.4 8V (2006-2009)', 'Fire 1.0 / 1.4', 2006, 2009, 'MANUAL', 'LOW', 90, '/images/cars/siena-fire-1-0-2008.jpg', 8.6,
    'Excelente sedã familiar econômico abaixo de R$ 18 mil! Entrega porta-malas gigante (500L) com a mesma manutenção baratíssima do Palio Fire. Se puder, dê preferência ao motor 1.4 para mais fôlego com o carro carregado.',
    '{"displacementCc":1368,"powerHp":81,"torqueKgfm":12.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":500}'::jsonb,
    '{"pros":["Porta-malas enorme de 500L com ótimo custo-benefício","Manutenção barata da consagrada família Fiat Fire","Econômico na cidade e boa disponibilidade de peças"],"cons":["Versão 1.0 sofre em subidas com porta-malas cheio","Acabamento simples com plásticos rígidos","Atenção a histórico de táxi ou uso em aplicativo/frota"]}'::jsonb,
    '{"urbanKmL":10.6,"highwayKmL":14.1,"notes":"Média real com gasolina (1.4); excelente opção familiar barata."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0118-0000-0000-000000000001', '33333333-3333-3333-3333-333333333118', 'Vazamento na tampa de válvulas e coxins do motor', 'Comum após 100 mil km e barato de resolver.', 'LOW', 0.64, 380.00, 31),
('44444444-0118-0000-0000-000000000002', '33333333-3333-3333-3333-333333333118', 'Desgaste de suspensão traseira em unidades carregadas', 'Confira altura traseira e batentes dos amortecedores.', 'LOW', 0.56, 620.00, 23)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0118-0000-0000-000000000001', '33333333-3333-3333-3333-333333333118', 'CARROCERIA_DOC', 'Verificar histórico de táxi, frota ou km adulterada', 'Sedãs econômicos têm maior chance de uso profissional intenso.', 'ESSENTIAL', 1),
('55555555-0118-0000-0000-000000000002', '33333333-3333-3333-3333-333333333118', 'MOTOR_VAZAMENTOS', 'Checar cor da água e etiqueta da correia dentada', 'Troca preventiva de correia evita dor de cabeça.', 'ESSENTIAL', 2),
('55555555-0118-0000-0000-000000000003', '33333333-3333-3333-3333-333333333118', 'SUSPENSAO_FREIOS', 'Inspecionar amortecedores traseiros e porta-malas', 'Procure marcas de infiltração no estepe.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333118', 1925.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":130.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":110.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":590.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":650.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":320.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333118', '001225-4', 'dezembro de 2026', 2008, 17900.00, 16100.00, 17200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0118-0000-0000-000000000001', '33333333-3333-3333-3333-333333333118', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=5BkSLHStzEo', 8.8, 'Muito espaço para a família gastando pouco na compra e quase nada no mecânico.', 42, NOW() - INTERVAL '8 days'),
('66666666-0118-0000-0000-000000000002', '33333333-3333-3333-3333-333333333118', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Siena%20Fire%201.0%20/%201.4%208V&restrict_sr=1', 8.5, 'O 1.4 Fire é bem melhor que o 1.0 na estrada. Ótimo sedã abaixo dos 18 mil.', 31, NOW() - INTERVAL '16 days'),
('66666666-0118-0000-0000-000000000003', '33333333-3333-3333-3333-333333333118', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Porta-malas gigante e manutenção muito previsível.', 22, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0118-0000-0000-000000000001', '33333333-3333-3333-3333-333333333118', '5BkSLHStzEo', 'Opinião Sincera', 'Fiat Siena - O Palio sedan é bom? Vale a pena? Manutenção, problemas, consumo, seguro, ficha técnica', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Siena Fire 1.0 / 1.4 8V.', 'RECOMENDADO', 1),
('77777777-0118-0000-0000-000000000002', '33333333-3333-3333-3333-333333333118', 'R43hk25xjo4', 'Tudo de carro', 'Fiat Siena Fire - 7 Motivos para comprar o sedan compacto da Fiat - 7 pontos positivos', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Siena Fire 1.0 / 1.4 8V.', 'RECOMENDADO', 2),
('77777777-0118-0000-0000-000000000003', '33333333-3333-3333-3333-333333333118', '0O0IYo5gz7k', 'Siqueira Carros', 'Fiat Siena fire 1.0 Flex 2008 (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Siena Fire 1.0 / 1.4 8V.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 119. Fiesta Hatch 1.6 Zetec Rocam (2006-2009)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333119', '22222222-2222-2222-2222-222222222228', 'fiesta-rocam-1-6-2008', 'Fiesta Hatch 1.6 Zetec Rocam (2006-2009)', 'Zetec Rocam 1.6', 2006, 2009, 'MANUAL', 'LOW', 92, '/images/cars/fiesta-rocam-1-6-2008.jpg', 8.7,
    'Um dos hatches mais completos e robustos abaixo de R$ 19 mil! O motor 1.6 Zetec Rocam usa corrente de comando e anda bem melhor que os 1.0 da época. Basta cuidar rigorosamente do arrefecimento (carcaça da válvula termostática).',
    '{"displacementCc":1598,"powerHp":111,"torqueKgfm":15.8,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":305}'::jsonb,
    '{"pros":["Motor 1.6 forte com corrente de comando","Bom espaço interno e dirigibilidade firme","Excelente relação preço/desempenho abaixo de R$ 20 mil"],"cons":["Arrefecimento exige atenção redobrada (carcaça plástica)","Consumo urbano um pouco acima dos hatches 1.0","Acabamento simples e barulhos plásticos"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":13.6,"notes":"Média real com gasolina; fuja da versão 1.0 pesada para estrada."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0119-0000-0000-000000000001', '33333333-3333-3333-3333-333333333119', 'Trinca na carcaça plástica da válvula termostática', 'Substituir por carcaça de alumínio elimina o maior crônico do carro.', 'HIGH', 0.74, 520.00, 44),
('44444444-0119-0000-0000-000000000002', '33333333-3333-3333-3333-333333333119', 'Falha em bobina e cabos de vela', 'Sintomas de falha em retomada são baratos de resolver.', 'LOW', 0.56, 360.00, 26)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0119-0000-0000-000000000001', '33333333-3333-3333-3333-333333333119', 'MOTOR_VAZAMENTOS', 'Inspecionar vazamento na termostática e cor do líquido', 'Nunca aceite reservatório sujo de ferrugem sem desconto.', 'ESSENTIAL', 1),
('55555555-0119-0000-0000-000000000002', '33333333-3333-3333-3333-333333333119', 'SUSPENSAO_FREIOS', 'Testar amortecedores e folga de direção em piso ruim', 'Cheque também funcionamento do ar-condicionado.', 'ESSENTIAL', 2),
('55555555-0119-0000-0000-000000000003', '33333333-3333-3333-3333-333333333119', 'CARROCERIA_DOC', 'Conferir alinhamento e histórico de manutenção', 'Priorize unidades com notas de arrefecimento.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333119', 1920.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":135.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.0,"sampleSize":18,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":130.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":620.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":680.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":240.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333119', '003283-2', 'dezembro de 2026', 2008, 18400.00, 16600.00, 17700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0119-0000-0000-000000000001', '33333333-3333-3333-3333-333333333119', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=coVBb8BnvS0', 8.9, 'O 1.6 Rocam é outra vida perto do 1.0. Cuidando da água com aditivo, não quebra.', 46, NOW() - INTERVAL '8 days'),
('66666666-0119-0000-0000-000000000002', '33333333-3333-3333-3333-333333333119', 'Recomendação de primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fiesta%20Hatch%201.6%20Zetec%20Rocam&restrict_sr=1', 8.7, 'Abaixo de 20 mil é um dos melhores hatches para pegar estrada de verdade.', 35, NOW() - INTERVAL '16 days'),
('66666666-0119-0000-0000-000000000003', '33333333-3333-3333-3333-333333333119', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Robusto, gostoso de dirigir e manutenção tranquila.', 24, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0119-0000-0000-000000000001', '33333333-3333-3333-3333-333333333119', 'coVBb8BnvS0', 'Tudo de carro', 'Avaliação Ford Fiesta 2008 1.6 Rocam - Ele é bom? Um ótimo primeiro carro barato, mas...', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fiesta Hatch 1.6 Zetec Rocam.', 'RECOMENDADO', 1),
('77777777-0119-0000-0000-000000000002', '33333333-3333-3333-3333-333333333119', 'h2fZd2muHxY', 'Meu Carro LifeStyle', 'FIESTA ROCAM 1.6 - EXCELENTE mas NINGUÉM DÁ VALOR! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fiesta Hatch 1.6 Zetec Rocam.', 'RECOMENDADO', 2),
('77777777-0119-0000-0000-000000000003', '33333333-3333-3333-3333-333333333119', 'qviOCOh-3ic', 'Opinião Sincera', 'FORD FIESTA 1.6 Rocam - Tudo sobre: consumo, problemas, defeitos, equipamentos, preço, vale a pena?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fiesta Hatch 1.6 Zetec Rocam.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 120. Corsa Hatch Joy / Maxx 1.4 / 1.8 (2005-2007)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333120', '22222222-2222-2222-2222-222222222226', 'corsa-hatch-1-4-2006', 'Corsa Hatch Joy / Maxx 1.4 / 1.8 (2005-2007)', 'Família I 1.4 / 1.8', 2005, 2007, 'MANUAL', 'LOW', 92, '/images/cars/corsa-hatch-1-4-2006.jpg', 8.8,
    'Muito mais acabamento, conforto e segurança que Celta e Gol G4 na mesma faixa! A plataforma ''frente Montana'' entrega rodar sólido e mecânica GM Família I barata e confiável, especialmente na equilibrada versão 1.4.',
    '{"displacementCc":1389,"powerHp":105,"torqueKgfm":13.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":260}'::jsonb,
    '{"pros":["Acabamento e ergonomia bem acima dos populares da época","Motor Família I confiável e manutenção barata","Bom comportamento dinâmico na cidade e estrada"],"cons":["Versão 1.8 bebe consideravelmente na cidade","Porta-malas pequeno (260L)","Vazamento crônico na junta da tampa de válvulas"]}'::jsonb,
    '{"urbanKmL":10.6,"highwayKmL":14.0,"notes":"Média real com gasolina (1.4); excelente equilíbrio abaixo de R$ 20 mil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0120-0000-0000-000000000001', '33333333-3333-3333-3333-333333333120', 'Vazamento de óleo na tampa de válvulas', 'Clássico da linha Família I, fácil e barato de corrigir.', 'LOW', 0.68, 300.00, 34),
('44444444-0120-0000-0000-000000000002', '33333333-3333-3333-3333-333333333120', 'Folga em buchas dianteiras e coxim do câmbio', 'Passar em lombadas denuncia barulhos secos.', 'LOW', 0.54, 480.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0120-0000-0000-000000000001', '33333333-3333-3333-3333-333333333120', 'MOTOR_VAZAMENTOS', 'Confirmar troca da correia dentada e revisar óleo/água', 'Observe se há suor excessivo na parte superior do motor.', 'ESSENTIAL', 1),
('55555555-0120-0000-0000-000000000002', '33333333-3333-3333-3333-333333333120', 'ELETRICA', 'Testar vidros elétricos, travas, ar e painel', 'Confirme funcionamento de todos os comandos.', 'ESSENTIAL', 2),
('55555555-0120-0000-0000-000000000003', '33333333-3333-3333-3333-333333333120', 'SUSPENSAO_FREIOS', 'Avaliar freios, pneus e alinhamento em test-drive', 'Rodar firme indica carro bem cuidado.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333120', 1980.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":135.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":130.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":610.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":670.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":320.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333120', '004248-0', 'dezembro de 2026', 2006, 18900.00, 17000.00, 18100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0120-0000-0000-000000000001', '33333333-3333-3333-3333-333333333120', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=xrMNe2xmzoc', 9.0, 'Bate de 10 a 0 em Celta e Gol do mesmo preço em acabamento e conforto. Peça barata.', 48, NOW() - INTERVAL '8 days'),
('66666666-0120-0000-0000-000000000002', '33333333-3333-3333-3333-333333333120', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Corsa%20Hatch%20Joy%20/%20Maxx%201.4%20/%201.8&restrict_sr=1', 8.8, 'O Corsa frente Montana envelheceu super bem e é uma ótima compra até 19 mil.', 36, NOW() - INTERVAL '16 days'),
('66666666-0120-0000-0000-000000000003', '33333333-3333-3333-3333-333333333120', 'Proprietário Maxx', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.6, 'Carro sólido, silencioso e barato de manter.', 25, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0120-0000-0000-000000000001', '33333333-3333-3333-3333-333333333120', 'xrMNe2xmzoc', 'Carro Chefe', 'Avaliação CORSA SS 1.8 - um FOGUETE muito divertido e BARATO de manter!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Corsa Hatch Joy / Maxx 1.4 / 1.8.', 'RECOMENDADO', 1),
('77777777-0120-0000-0000-000000000002', '33333333-3333-3333-3333-333333333120', '9MknWKJ7jAE', 'Carro Chefe', 'Avaliação Corsa Premium 1.4 2009 - um excelente custo benefício no mercado de usados!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Corsa Hatch Joy / Maxx 1.4 / 1.8.', 'RECOMENDADO', 2),
('77777777-0120-0000-0000-000000000003', '33333333-3333-3333-3333-333333333120', 'zY1V6zZ86Nc', 'Tudo de carro', 'Avaliação Corsa Maxx 2006 - Melhor que o Palio e o Celta, maaaas tem defeitos!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Corsa Hatch Joy / Maxx 1.4 / 1.8.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 121. Logan Expression 1.6 8V K7M (2008-2011)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333121', '22222222-2222-2222-2222-222222222242', 'logan-1-6-k7m-2009', 'Logan Expression 1.6 8V K7M (2008-2011)', 'K7M 1.6 8V', 2008, 2011, 'MANUAL', 'LOW', 89, '/images/cars/logan-1-6-k7m-2009.jpg', 8.6,
    'Rei do espaço interno e custo-benefício abaixo de R$ 20 mil! Motor K7M 1.6 8V é um verdadeiro trator urbano: bom torque em baixa, mecânica muito simples e porta-malas gigante de 510L. Ótimo para família ou trabalho leve.',
    '{"displacementCc":1598,"powerHp":95,"torqueKgfm":14.1,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":510}'::jsonb,
    '{"pros":["Espaço interno traseiro e porta-malas de 510L imbatíveis","Motor K7M 1.6 8V simples, robusto e econômico","Suspensão macia e resistente para ruas ruins"],"cons":["Visual simples e acabamento interno bem espartano","Atenção a carros muito rodados em táxi ou frota","Desempenho contido em alta velocidade na estrada"]}'::jsonb,
    '{"urbanKmL":10.2,"highwayKmL":13.8,"notes":"Média real com gasolina; prefira histórico de correia dentada trocada."}'::jsonb,
    '["FAMILIA","URBANO","PRIMEIRO_CARRO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0121-0000-0000-000000000001', '33333333-3333-3333-3333-333333333121', 'Vazamento de óleo em coifa do câmbio e tampa de válvulas', 'Checar por baixo; coifa furada vaza óleo da caixa.', 'MEDIUM', 0.58, 520.00, 29),
('44444444-0121-0000-0000-000000000002', '33333333-3333-3333-3333-333333333121', 'Regulagem de válvulas e bobina de ignição', 'Motor 8V tem regulagem simples periódica.', 'LOW', 0.52, 390.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0121-0000-0000-000000000001', '33333333-3333-3333-3333-333333333121', 'CARROCERIA_DOC', 'Checar desgaste de pedais e volante contra quilometragem', 'Excelente para identificar unidades ex-táxi ou frota.', 'ESSENTIAL', 1),
('55555555-0121-0000-0000-000000000002', '33333333-3333-3333-3333-333333333121', 'MOTOR_VAZAMENTOS', 'Confirmar histórico da correia dentada e bomba d''água', 'Peça comprovante recente da troca do kit.', 'ESSENTIAL', 2),
('55555555-0121-0000-0000-000000000003', '33333333-3333-3333-3333-333333333121', 'SUSPENSAO_FREIOS', 'Inspecionar coifa do semieixo lado câmbio e buchas', 'Observe vazamentos de óleo sob o motor/câmbio.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333121', 2015.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":130.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":110.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":620.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":690.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":340.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333121', '025140-2', 'dezembro de 2026', 2009, 18500.00, 16700.00, 17800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0121-0000-0000-000000000001', '33333333-3333-3333-3333-333333333121', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=URG5in6_Upg', 8.8, 'Não tem beleza, mas tem espaço de sedã médio e mecânica barata que não te deixa na mão.', 40, NOW() - INTERVAL '8 days'),
('66666666-0121-0000-0000-000000000002', '33333333-3333-3333-3333-333333333121', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Logan%20Expression%201.6%208V%20K7M&restrict_sr=1', 8.5, 'Por 18 mil não existe carro mais espaçoso e honesto que o Logan 1.6 8V.', 29, NOW() - INTERVAL '16 days'),
('66666666-0121-0000-0000-000000000003', '33333333-3333-3333-3333-333333333121', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Suspensão aguenta tudo e o motor 8V puxa muito bem na cidade.', 20, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0121-0000-0000-000000000001', '33333333-3333-3333-3333-333333333121', 'URG5in6_Upg', 'Tudo de carro', 'Avaliação Renault Logan 1.6 Expression - Espaçoso como um Corolla e simples como um Palio', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Logan Expression 1.6 8V K7M.', 'RECOMENDADO', 1),
('77777777-0121-0000-0000-000000000002', '33333333-3333-3333-3333-333333333121', 'jsQTCyuY7c8', 'Tudo de carro', 'Renault Logan - História e 5 pontos positivos - Um excelente carro usado!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Logan Expression 1.6 8V K7M.', 'RECOMENDADO', 2),
('77777777-0121-0000-0000-000000000003', '33333333-3333-3333-3333-333333333121', 'cxSSuC8kX4E', 'Generoso TV', 'O SEDAN DEPRECIADO BOM e BARATO que NINGUÉM DA VALOR!  Renault Logan', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Logan Expression 1.6 8V K7M.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 122. Fox Plus / Route 1.6 EA111 (2005-2008)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333122', '22222222-2222-2222-2222-222222222211', 'fox-1-6-ea111-2007', 'Fox Plus / Route 1.6 EA111 (2005-2008)', 'EA111 1.6 8V', 2005, 2008, 'MANUAL', 'LOW', 92, '/images/cars/fox-1-6-ea111-2007.jpg', 8.5,
    'Ótima posição de dirigir elevada, bom espaço vertical e excelente torque do motor 1.6 EA111 abaixo de R$ 20 mil! Atenção obrigatória ao histórico de óleo correto (tuchos e borra) e ao arrefecimento típico da linha EA111.',
    '{"displacementCc":1598,"powerHp":103,"torqueKgfm":14.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":260}'::jsonb,
    '{"pros":["Posição de dirigir alta e excelente visibilidade urbana","Motor 1.6 EA111 ágil e gostoso na cidade e estrada","Fácil de achar peças e boa aceitação na revenda"],"cons":["Alerta clássico do EA111: sensível a óleo errado (borra/tuchos)","Porta-malas pequeno (260L)","Acabamento da primeira fase é bem simples"]}'::jsonb,
    '{"urbanKmL":9.9,"highwayKmL":13.5,"notes":"Média real com gasolina; prefira sempre o 1.6 ao 1.0 nesta idade."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0122-0000-0000-000000000001', '33333333-3333-3333-3333-333333333122', 'Borra de óleo, batida de tuchos e desgaste do comando', 'Exija partida a frio para ouvir o motor sem ruídos metálicos.', 'HIGH', 0.68, 2100.00, 39),
('44444444-0122-0000-0000-000000000002', '33333333-3333-3333-3333-333333333122', 'Vazamento na carcaça plástica da válvula termostática', 'Troca preventiva de arrefecimento evita superaquecimento.', 'MEDIUM', 0.59, 490.00, 27)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0122-0000-0000-000000000001', '33333333-3333-3333-3333-333333333122', 'MOTOR_VAZAMENTOS', 'Ouvir partida a frio e checar borra na tampa de óleo', 'Se houver crosta escura na tampa, desconfie do cuidado anterior.', 'ESSENTIAL', 1),
('55555555-0122-0000-0000-000000000002', '33333333-3333-3333-3333-333333333122', 'ELETRICA', 'Testar vidros elétricos, travas e alerta do painel', 'Confira fechamento das portas e comandos internos.', 'ESSENTIAL', 2),
('55555555-0122-0000-0000-000000000003', '33333333-3333-3333-3333-333333333122', 'SUSPENSAO_FREIOS', 'Avaliar buchas dianteiras, coxins e troca da correia', 'Troca preventiva da correia dentada é recomendável.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333122', 2020.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":135.0,"sampleSize":20,"trustedBrands":["Tecfil","Mahle","Mann"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":130.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":620.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":690.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":330.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333122', '005206-0', 'dezembro de 2026', 2007, 18900.00, 17000.00, 18100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0122-0000-0000-000000000001', '33333333-3333-3333-3333-333333333122', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=Knkj-4ocZ9w', 8.7, 'Muito mais esperto que o 1.0 e super prático de estacionar. Sempre uso óleo 5W-40 sintético.', 44, NOW() - INTERVAL '8 days'),
('66666666-0122-0000-0000-000000000002', '33333333-3333-3333-3333-333333333122', 'Dica de compra', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fox%20Plus%20/%20Route%201.6%20EA111&restrict_sr=1', 8.4, 'Se passar no teste da partida a frio sem bater tucho, é uma ótima opção abaixo de 19 mil.', 32, NOW() - INTERVAL '16 days'),
('66666666-0122-0000-0000-000000000003', '33333333-3333-3333-3333-333333333122', 'Proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Confortável para quem é alto e ótimo de guiar na cidade.', 23, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0122-0000-0000-000000000001', '33333333-3333-3333-3333-333333333122', 'Knkj-4ocZ9w', 'Carro Chefe', 'Avaliação FOX 1.6 2013 - o Volkswagen esquecido', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fox Plus / Route 1.6 EA111.', 'RECOMENDADO', 1),
('77777777-0122-0000-0000-000000000002', '33333333-3333-3333-3333-333333333122', 'Nq6XoG1Z_-k', 'Generoso TV', '7 MOTIVOS PARA COMPRAR O VOLKSWAGEN FOX', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fox Plus / Route 1.6 EA111.', 'COM_RESSALVAS', 2),
('77777777-0122-0000-0000-000000000003', '33333333-3333-3333-3333-333333333122', 'eHMSGLLOYOE', 'Explore Carros', 'TEST DRIVE VOLKSWAGEN FOX PLUS 1.6 FLEX 4 PORTAS 2007! DESEMPENHO, CONSUMO E MUITO MAIS!', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fox Plus / Route 1.6 EA111.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 123. 206 Presence / Feline 1.6 16V TU5 Manual (2006-2008)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333123', '22222222-2222-2222-2222-222222222280', 'peugeot-206-1-6-2007', '206 Presence / Feline 1.6 16V TU5 Manual (2006-2008)', 'TU5JP4 1.6 16V', 2006, 2008, 'MANUAL', 'MEDIUM', 88, '/images/cars/peugeot-206-1-6-2007.jpg', 8.0,
    'Excelente exercício de Raio-X abaixo de R$ 17 mil! **Fuja completamente do 1.4 8V** (junta do cabeçote) e do **câmbio automático AL4**. O segredo é escolher o **1.6 16V TU5 manual**, que anda muito forte, tem ótimo acabamento e preço baixo. Confira sempre o eixo traseiro.',
    '{"displacementCc":1587,"powerHp":113,"torqueKgfm":15.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":245}'::jsonb,
    '{"pros":["Ótimo desempenho do motor 1.6 16V TU5 com câmbio manual","Acabamento e design muito acima dos populares do mesmo preço","Preço muito acessível pelo pacote de equipamentos"],"cons":["Alerta obrigatório: desgaste do eixo traseiro (rodas abertas em / \\)","Evite absolutamente o motor 1.4 8V e o câmbio automático AL4","Suspensão dianteira sensível a buracos e revenda mais lenta"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":13.8,"notes":"Média real com gasolina; válido apenas na configuração 1.6 16V manual."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0123-0000-0000-000000000001', '33333333-3333-3333-3333-333333333123', 'Desgaste dos rolamentos do eixo traseiro', 'Rodas traseiras inclinadas para dentro (/ \) e rangido indicam reforma cara.', 'HIGH', 0.74, 1650.00, 48),
('44444444-0123-0000-0000-000000000002', '33333333-3333-3333-3333-333333333123', 'Folga em bieletas, bandejas e coxins dianteiros', 'Suspensão sofre mais em ruas ruins exigindo peças de qualidade.', 'MEDIUM', 0.68, 690.00, 35)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0123-0000-0000-000000000001', '33333333-3333-3333-3333-333333333123', 'SUSPENSAO_FREIOS', 'Olhar rodas traseiras de frente e de trás (cambagem)', 'Se as rodas estiverem inclinadas ou raspando no para-lama, eixo precisa de reforma.', 'ESSENTIAL', 1),
('55555555-0123-0000-0000-000000000002', '33333333-3333-3333-3333-333333333123', 'MOTOR_VAZAMENTOS', 'Confirmar motor 1.6 16V TU5 e câmbio manual', 'Peça nota de troca da correia dentada e fuja do 1.4 8V e AL4.', 'ESSENTIAL', 2),
('55555555-0123-0000-0000-000000000003', '33333333-3333-3333-3333-333333333123', 'ELETRICA', 'Testar chave de seta (COM2000), vidros e ar digital', 'Reparo da chave de seta pode custar caro se estiver falhando.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333123', 2225.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":145.0,"sampleSize":20,"trustedBrands":["Mahle","Mann","Purflux"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":130.0,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":140.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":680.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":740.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":390.0,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333123', '024124-5', 'dezembro de 2026', 2007, 16500.00, 14800.00, 15800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0123-0000-0000-000000000001', '33333333-3333-3333-3333-333333333123', 'Dono entusiasta', 'YouTube', 'https://www.youtube.com/watch?v=xCnZbH9E_lw', 8.5, 'No 1.6 manual é um foguetinho completo pelo preço de um Uno pelado. O segredo é escolher certo.', 44, NOW() - INTERVAL '8 days'),
('66666666-0123-0000-0000-000000000002', '33333333-3333-3333-3333-333333333123', 'Alerta de oficina', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=206%20Presence%20/%20Feline%201.6%2016V%20TU5%20Manual&restrict_sr=1', 7.6, 'Fuja do 1.4 e do automático. No 1.6 manual só confira o eixo traseiro e seja feliz.', 37, NOW() - INTERVAL '16 days'),
('66666666-0123-0000-0000-000000000003', '33333333-3333-3333-3333-333333333123', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.9, 'Confortável e esperto demais, mas exige dono caprichoso.', 22, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0123-0000-0000-000000000001', '33333333-3333-3333-3333-333333333123', 'xCnZbH9E_lw', 'Carro Chefe', 'Avaliação Peugeot 206 1.6 2006 - É BOM OU É BOMBA?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 206 Presence / Feline 1.6 16V TU5 Manual.', 'COM_RESSALVAS', 1),
('77777777-0123-0000-0000-000000000002', '33333333-3333-3333-3333-333333333123', 'pdAk88aALVE', 'Generoso TV', 'A OPINIÃO SINCERA APÓS 1 ANO com o PEUGEOT 206! Vale a pena ou é HORRÍVEL? #12', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 206 Presence / Feline 1.6 16V TU5 Manual.', 'COM_RESSALVAS', 2),
('77777777-0123-0000-0000-000000000003', '33333333-3333-3333-3333-333333333123', 'fTdzABNwfcY', 'Generoso TV', 'ADEUS PRECONCEITO! ANDAMOS no PEUGEOT 206 MAIS DESEJADO😱', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o 206 Presence / Feline 1.6 16V TU5 Manual.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 124. Fit LX 1.4 i-DSI Manual (2004-2006)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333124', '22222222-2222-2222-2222-222222222203', 'fit-lx-1-4-manual-2005', 'Fit LX 1.4 i-DSI Manual (2004-2006)', 'L13A 1.4 i-DSI', 2004, 2006, 'MANUAL', 'MEDIUM', 94, '/images/cars/fit-lx-1-4-manual-2005.jpg', 9.1,
    'Referência absoluta de versatilidade e confiabilidade abaixo de R$ 20 mil! Bancos mágicos com assoalho plano, motor 1.4 i-DSI com corrente de comando e consumo fantástico. Na versão **manual** você evita riscos de CVT antigo sem histórico; atenção às 8 velas/bobinas.',
    '{"displacementCc":1339,"powerHp":80,"torqueKgfm":11.8,"fuelType":"GASOLINE","timingType":"TIMING_CHAIN","trunkCapacityLiters":353}'::jsonb,
    '{"pros":["Versatilidade absurda dos bancos traseiros (sistema Magic Seat)","Consumo urbano excelente e confiabilidade mecânica Honda","Corrente de comando e ótimo valor de revenda"],"cons":["Usa 8 velas e 8 bobinas (troca mais cara que 4 cilindros comum)","Amassados na tampa traseira e peças externas são caros","Atenção ao estado da embreagem e direção elétrica em alta km"]}'::jsonb,
    '{"urbanKmL":12.4,"highwayKmL":15.8,"notes":"Média real excelente com gasolina; versão manual é a mais segura abaixo de R$ 20 mil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0124-0000-0000-000000000001', '33333333-3333-3333-3333-333333333124', 'Desgaste de bobinas (8 unidades) e falha em baixa', 'Trocar o jogo completo com velas certas custa mais que em populares.', 'MEDIUM', 0.62, 1180.00, 38),
('44444444-0124-0000-0000-000000000002', '33333333-3333-3333-3333-333333333124', 'Infiltração de água no porta-malas / estepe', 'Borrachas ressecadas na vedação traseira exigem inspeção.', 'LOW', 0.49, 390.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0124-0000-0000-000000000001', '33333333-3333-3333-3333-333333333124', 'MOTOR_VAZAMENTOS', 'Testar retomadas sem engasgos (bobinas/velas i-DSI)', 'Engasgos entre 1.500 e 2.500 rpm indicam bobina cansada.', 'ESSENTIAL', 1),
('55555555-0124-0000-0000-000000000002', '33333333-3333-3333-3333-333333333124', 'CARROCERIA_DOC', 'Levantar tampão do porta-malas e checar infiltração', 'Olhe o compartimento do estepe em busca de ferrugem ou umidade.', 'ESSENTIAL', 2),
('55555555-0124-0000-0000-000000000003', '33333333-3333-3333-3333-333333333124', 'SUSPENSAO_FREIOS', 'Testar direção elétrica e embreagem em saída de subida', 'Ruídos ao esterçar parado indicam revisão de caixa.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333124', 2510.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":165.0,"sampleSize":20,"trustedBrands":["Mann","Mahle","Honda"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":290.0,"sampleSize":18,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":165.0,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":760.0,"sampleSize":15,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem / revisão câmbio","medianPriceBrl":820.0,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":310.0,"sampleSize":16,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333124', '014039-2', 'dezembro de 2026', 2005, 19500.00, 17600.00, 18700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0124-0000-0000-000000000001', '33333333-3333-3333-3333-333333333124', 'Dono há 6 anos', 'YouTube', 'https://www.youtube.com/watch?v=Nm0DYtkeGK8', 9.3, 'Não existe carro até 20 mil com esse espaço, consumo e confiabilidade. É tanque de guerra.', 55, NOW() - INTERVAL '8 days'),
('66666666-0124-0000-0000-000000000002', '33333333-3333-3333-3333-333333333124', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fit%20LX%201.4%20i-DSI%20Manual&restrict_sr=1', 9.1, 'Manual é compra muito mais tranquila nessa idade. Só separe dinheiro para velas/bobinas.', 41, NOW() - INTERVAL '16 days'),
('66666666-0124-0000-0000-000000000003', '33333333-3333-3333-3333-333333333124', 'Proprietário LX', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Econômico demais e cabe até mudança com os bancos rebatidos.', 29, NOW() - INTERVAL '24 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0124-0000-0000-000000000001', '33333333-3333-3333-3333-333333333124', 'Nm0DYtkeGK8', 'Carro Chefe', 'Avaliação Honda FIT 1.4 - o melhor carro usado até 20 mil', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fit LX 1.4 i-DSI Manual.', 'RECOMENDADO', 1),
('77777777-0124-0000-0000-000000000002', '33333333-3333-3333-3333-333333333124', 'cT--qiUrMfY', 'Generoso TV', 'POR 25 MIL, O HONDA FIT MESMO COM ESSES PROBLEMAS CRONICOS VALE A PENA?', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fit LX 1.4 i-DSI Manual.', 'RECOMENDADO', 2),
('77777777-0124-0000-0000-000000000003', '33333333-3333-3333-3333-333333333124', 'tnNJnylvdsI', 'Meu Carro LifeStyle', 'HONDA FIT G1  - CONFORTÁVEL, ECONÔMICO e NUNCA QUEBRA! (Avaliação)', 'Avaliação prática destacando pontos fortes, custos reais de manutenção e o que conferir antes de comprar o Fit LX 1.4 i-DSI Manual.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

