-- New vehicle models (reuses Uno ...2206, Palio ...2210, Gol ...2205)
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222225', '11111111-1111-1111-1111-111111111102', 'Celta',   'celta',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222226', '11111111-1111-1111-1111-111111111102', 'Corsa',   'corsa',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222227', '11111111-1111-1111-1111-111111111111', 'Clio',    'clio',    'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222228', '11111111-1111-1111-1111-111111111108', 'Fiesta',  'fiesta',  'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222229', '11111111-1111-1111-1111-111111111102', 'Classic', 'classic', 'SEDA_COMPACTO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 29. Chevrolet Celta LT 1.0 8V VHC-E (2009–2013)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333329', '22222222-2222-2222-2222-222222222225', 'celta-1-0-vhce-2011', 'Celta LT 1.0 8V VHC-E (2009–2013)', 'VHC-E', 2009, 2013, 'MANUAL', 'LOW', 95, '/images/cars/celta-1-0-vhce-2011.jpg', 8.5,
    'Um dos maiores ícones de primeiro carro no Brasil. Leve, esperto na cidade, manutenção quase irrisória e revenda instantânea. Pontos de atenção: acabamento muito simples, falta de espaço traseiro e possível desgaste de tampa de válvulas e cabo de embreagem.',
    '{"displacementCc":999,"powerHp":78,"torqueKgfm":9.7,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":260}'::jsonb,
    '{"pros":["Manutenção barata e mecânica Família I à prova de sustos","Leve e muito ágil no trânsito urbano","Excelente liquidez para revenda"],"cons":["Espaço traseiro apertado e conforto espartano","Unidades sem direção hidráulica e ar são pesadas na revenda","Segurança básica para os padrões atuais"]}'::jsonb,
    '{"urbanKmL":10.7,"highwayKmL":14.2,"notes":"Média real com gasolina — excelente custo por km."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0029-0000-0000-000000000001', '33333333-3333-3333-3333-333333333329', 'Vazamento na junta da tampa de válvulas e cárter', 'Ressecamento comum na linha GM Família I; barato de corrigir, mas gera cheiro de óleo quente.', 'LOW', 0.78, 280.00, 34),
('44444444-0029-0000-0000-000000000002', '33333333-3333-3333-3333-333333333329', 'Cabo de embreagem pesado e trambulador com folga', 'Sintomas clássicos de quilometragem alta; troca simples devolve leveza ao pedal e engates.', 'LOW', 0.67, 320.00, 26)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0029-0000-0000-000000000001', '33333333-3333-3333-3333-333333333329', 'MOTOR_VAZAMENTOS', 'Checar tampa de válvulas, correia e arrefecimento', 'Procure vazamentos de óleo no bloco e ferrugem no reservatório de expansão.', 'ESSENTIAL', 1),
('55555555-0029-0000-0000-000000000002', '33333333-3333-3333-3333-333333333329', 'CAMBIO', 'Testar peso da embreagem e engates da 1ª e ré', 'Pedal duro ou dificuldade para engatar marcha indica cabo/kit embreagem ou trambulador cansados.', 'ESSENTIAL', 2),
('55555555-0029-0000-0000-000000000003', '33333333-3333-3333-3333-333333333329', 'CARROCERIA_DOC', 'Conferir ferrugem em caixas de roda e longarinas', 'Olhe por baixo do assoalho e na área do estepe buscando sinais de colisão ou corrosão.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333329', 2140.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":135.00,"sampleSize":25,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.00,"sampleSize":23,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.00,"sampleSize":24,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":610.00,"sampleSize":19,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":790.00,"sampleSize":17,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":365.00,"sampleSize":22,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333329', '004318-4', 'dezembro de 2026', 2011, 22400.00, 19700.00, 21500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0029-0000-0000-000000000001', '33333333-3333-3333-3333-333333333329', 'Primeiro carro', 'YouTube', 8.7, 'Me tirou do ônibus sem me quebrar. Manutenção barata demais, peça até em padaria e muito econômico.', 46, NOW() - INTERVAL '7 days'),
('66666666-0029-0000-0000-000000000002', '33333333-3333-3333-3333-333333333329', 'Dono há 4 anos (140 mil km)', 'Reddit r/carros', 8.4, 'Motor VHC-E é guerreiro. Só troquei junta da tampa de válvulas, cabo de embreagem e correia preventiva.', 31, NOW() - INTERVAL '19 days'),
('66666666-0029-0000-0000-000000000003', '33333333-3333-3333-3333-333333333329', 'Uso urbano', 'Opinião de Donos', 8.3, 'Desconfortável para viajar longe, mas como meio de locomoção diário na cidade é imbatível.', 20, NOW() - INTERVAL '32 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0029-0000-0000-000000000001', '33333333-3333-3333-3333-333333333329', 'yJ0ZUimgL5k', 'Carros do Xenão', 'Chevrolet Celta 1.0 - O protetor do bolso do trabalhador brasileiro', 'Elogia a simplicidade mecânica, baixíssimo custo de manutenção e agilidade urbana, ressaltando o acabamento simples e conforto básico.', 'RECOMENDADO', 1),
('77777777-0029-0000-0000-000000000002', '33333333-3333-3333-3333-333333333329', '4HPEJhHuOsc', 'Tudo de carro', 'Avaliação Chevrolet Celta Spirit 2010 - Um 1.0 raiz e valente', 'Destaca a robustez do conjunto VHC-E e facilidade de peças, apontando ergonomia simples e espaço interno reduzido.', 'RECOMENDADO', 2),
('77777777-0029-0000-0000-000000000003', '33333333-3333-3333-3333-333333333329', 'ZKdfA_0zNLw', 'carro de review', 'Review de Carro: Chevrolet Celta 1.0 Life 2010', 'Visão direta para quem quer um primeiro carro barato: destaca confiabilidade e alerta para checar vazamentos e histórico.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 30. Chevrolet Corsa Hatch Maxx 1.4 8V Econo.Flex (2008–2012)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333330', '22222222-2222-2222-2222-222222222226', 'corsa-1-4-econoflex-2010', 'Corsa Hatch Maxx 1.4 8V Econo.Flex (2008–2012)', 'Econo.Flex', 2008, 2012, 'MANUAL', 'LOW', 93, '/images/cars/corsa-1-4-econoflex-2010.jpg', 8.7,
    'Considerado por muitos o melhor custo-benefício até R$ 27 mil! Acabamento, conforto e estabilidade muito superiores ao Celta, mantendo a mesma mecânica Família I simples e barata. O motor 1.4 Econo.Flex anda bem na cidade e estrada com consumo honesto.',
    '{"displacementCc":1389,"powerHp":105,"torqueKgfm":13.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":260}'::jsonb,
    '{"pros":["Acabamento e conforto bem superiores ao Celta e Gol G4","Motor 1.4 Econo.Flex forte, econômico e fácil de manter","Excelente estabilidade e posição de dirigir"],"cons":["Difícil achar exemplares bem conservados e sem batida","Junta da tampa de válvulas e arrefecimento pedem atenção","Espaço traseiro apenas regular"]}'::jsonb,
    '{"urbanKmL":10.1,"highwayKmL":14.0,"notes":"Equilíbrio ideal entre desempenho e consumo até R$ 27 mil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0030-0000-0000-000000000001', '33333333-3333-3333-3333-333333333330', 'Vazamento na tampa de válvulas e tubos de água', 'Junta superior e conexões plásticas do arrefecimento ressecam com a idade exigindo preventiva simples.', 'MEDIUM', 0.74, 390.00, 29),
('44444444-0030-0000-0000-000000000002', '33333333-3333-3333-3333-333333333330', 'Bobina de ignição e trambulador com folga', 'Bobina falha sob calor extremo e buchas do trambulador criam folga nos engates.', 'LOW', 0.63, 410.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0030-0000-0000-000000000001', '33333333-3333-3333-3333-333333333330', 'MOTOR_VAZAMENTOS', 'Conferir arrefecimento e tampa de válvulas', 'Cheque aditivo no reservatório, mangueiras ressecadas e marcas de óleo no bloco.', 'ESSENTIAL', 1),
('55555555-0030-0000-0000-000000000002', '33333333-3333-3333-3333-333333333330', 'SUSPENSAO_FREIOS', 'Ouvir amortecedores e caixa de direção em piso irregular', 'Corsa bem cuidado roda silencioso e firme; batidas secas indicam buchas e pivôs vencidos.', 'ESSENTIAL', 2),
('55555555-0030-0000-0000-000000000003', '33333333-3333-3333-3333-333333333330', 'ELETRICA', 'Testar ar-condicionado, vidros e travas', 'Confirme funcionamento do sistema de ventilação e ausência de falhas no painel.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333330', 2320.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":145.00,"sampleSize":22,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":125.00,"sampleSize":20,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":135.00,"sampleSize":22,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":660.00,"sampleSize":17,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":860.00,"sampleSize":15,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":395.00,"sampleSize":20,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333330', '004338-9', 'dezembro de 2026', 2010, 26800.00, 23600.00, 25700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0030-0000-0000-000000000001', '33333333-3333-3333-3333-333333333330', 'Dono há 5 anos', 'YouTube', 8.9, 'Muito mais carro que o Celta por pouca diferença de preço. O 1.4 anda super bem na estrada e a manutenção é baratinha.', 44, NOW() - INTERVAL '8 days'),
('66666666-0030-0000-0000-000000000002', '33333333-3333-3333-3333-333333333330', 'Ex-proprietário (135 mil km)', 'Reddit r/carros', 8.6, 'Um dos melhores primeiros carros já feitos no Brasil. Estável, confortável e qualquer oficina entende.', 30, NOW() - INTERVAL '21 days'),
('66666666-0030-0000-0000-000000000003', '33333333-3333-3333-3333-333333333330', 'Primeiro carro', 'Opinião de Donos', 8.5, 'Comprei revisando arrefecimento e correia dentada e nunca me deixou na mão.', 19, NOW() - INTERVAL '34 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0030-0000-0000-000000000001', '33333333-3333-3333-3333-333333333330', '9MknWKJ7jAE', 'Carro Chefe', 'Avaliação Corsa Premium 1.4 2009 - excelente custo-benefício nos usados', 'Destaca conforto, construção sólida e desempenho excelente do motor 1.4 Econo.Flex por menos de R$ 27 mil.', 'RECOMENDADO', 1),
('77777777-0030-0000-0000-000000000002', '33333333-3333-3333-3333-333333333330', 'YjDFwV0C2fA', 'Mestre Automotivo - Daniel Aboud', 'Chevrolet Corsa 1.4 Hatch 2010 - Um dos melhores carros até 25 mil reais!', 'Recomenda como primeiro carro acima de rivais pelados pela ergonomia, robustez mecânica e baixo custo de peças.', 'RECOMENDADO', 2),
('77777777-0030-0000-0000-000000000003', '33333333-3333-3333-3333-333333333330', '87vhxh7ILs8', 'Pessin Veículos', 'Corsa Maxx 1.4 2011 ainda vale a pena? Consumo e opinião sincera', 'Confirma boa durabilidade do conjunto mecânico e orienta inspecionar vazamentos e integridade estrutural.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 31. Renault Clio Campus / Expression 1.0 16V D4D (2009–2013)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333331', '22222222-2222-2222-2222-222222222227', 'clio-1-0-16v-2011', 'Clio Campus 1.0 16V D4D (2009–2013)', 'D4D', 2009, 2013, 'MANUAL', 'LOW', 91, '/images/cars/clio-1-0-16v-2011.jpg', 8.4,
    'O segredo mais subestimado para quem quer gastar pouco! Preço de compra abaixo de Celta e Uno, com acabamento superior, excelente estabilidade, consumo baixíssimo e ótimo custo-benefício. Exige atenção a bobinas, correia dentada, coifa do semieixo e regulagem de válvulas.',
    '{"displacementCc":999,"powerHp":77,"torqueKgfm":10.2,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":255}'::jsonb,
    '{"pros":["Preço de compra abaixo dos concorrentes (ótimo custo-benefício)","Acabamento e conforto de rodagem acima de populares básicos","Muito econômico na cidade e estrada"],"cons":["Revenda mais lenta que Celta/Gol por preconceito de marca","Motor D4D pede regulagem periódica de válvulas e atenção às bobinas","Espaço traseiro compacto"]}'::jsonb,
    '{"urbanKmL":11.1,"highwayKmL":14.9,"notes":"Um dos mais econômicos abaixo de R$ 20 mil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0031-0000-0000-000000000001', '33333333-3333-3333-3333-333333333331', 'Vazamento na coifa do semieixo lado câmbio', 'Coifa rasga e vaza óleo da transmissão silenciosamente; se rodar seco pode danificar o câmbio.', 'HIGH', 0.72, 420.00, 27),
('44444444-0031-0000-0000-000000000002', '33333333-3333-3333-3333-333333333331', 'Falha em bobina e necessidade de regulagem de válvulas', 'Marcha lenta irregular e engasgos em baixa rotação são resolvidos com revisão de ignição e regulagem.', 'MEDIUM', 0.68, 490.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0031-0000-0000-000000000001', '33333333-3333-3333-3333-333333333331', 'CAMBIO', 'Inspecionar coifa do semieixo esquerdo (lado câmbio)', 'Abaixe-se e olhe sinais de óleo no lado esquerdo da caixa de câmbio e em volta da coifa.', 'ESSENTIAL', 1),
('55555555-0031-0000-0000-000000000002', '33333333-3333-3333-3333-333333333331', 'MOTOR_VAZAMENTOS', 'Conferir prazo da correia dentada e marcha lenta', 'Ouça o motor D4D frio buscando falhas de ignição e peça comprovante de troca da correia dentada.', 'ESSENTIAL', 2),
('55555555-0031-0000-0000-000000000003', '33333333-3333-3333-3333-333333333331', 'ELETRICA', 'Testar vidros elétricos, travas e ar-condicionado', 'Cheque parte elétrica interna e ausência de infiltrações no assoalho.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333331', 2270.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":140.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":130.00,"sampleSize":16,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":640.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":820.00,"sampleSize":13,"trustedBrands":["LuK","Valeo","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":415.00,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333331', '025163-1', 'dezembro de 2026', 2011, 19800.00, 17400.00, 19000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0031-0000-0000-000000000001', '33333333-3333-3333-3333-333333333331', 'Primeiro carro', 'YouTube', 8.7, 'Comprei por menos de 20 mil com ar e direção enquanto Celta pelado custava mais. Muito econômico e gostoso de dirigir.', 38, NOW() - INTERVAL '9 days'),
('66666666-0031-0000-0000-000000000002', '33333333-3333-3333-3333-333333333331', 'Dono há 3 anos', 'Reddit r/carros', 8.3, 'Desmistifica totalmente o medo de carro francês. Trocando coifa do semieixo e correia no prazo, é super barato.', 29, NOW() - INTERVAL '22 days'),
('66666666-0031-0000-0000-000000000003', '33333333-3333-3333-3333-333333333331', 'Uso diário', 'Opinião de Donos', 8.2, 'Faço quase 15 km/L na rodovia. Ótima compra racional para quem quer sair do ônibus gastando pouco.', 18, NOW() - INTERVAL '36 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0031-0000-0000-000000000001', '33333333-3333-3333-3333-333333333331', 'ZKzitE6-hs8', 'Meu Carro LifeStyle', 'RENAULT CLIO - PERFEITO pra PRIMEIRO CARRO!', 'Recomenda o Clio como compra inteligente abaixo dos R$ 20 mil pelo ótimo consumo, robustez e conforto superior a rivais mais caros.', 'RECOMENDADO', 1),
('77777777-0031-0000-0000-000000000002', '33333333-3333-3333-3333-333333333331', 'UtnuH7RqUJ4', 'Carros do Xenão', 'Renault Clio 1.0 2011 - Carro bom, bonitinho e BARATO', 'Destaca o custo-benefício excelente causado pela desvalorização injusta e aponta os cuidados básicos do motor D4D.', 'RECOMENDADO', 2),
('77777777-0031-0000-0000-000000000003', '33333333-3333-3333-3333-333333333331', 'LkN4bRBytQg', 'BR millenium', 'RENAULT CLIO 1.0 16V: AINDA É UM BOM CARRO HOJE?', 'Avalia custos de manutenção atuais, economia e pontos de inspeção antes de fechar negócio em um exemplar usado.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 32. Fiat Uno Mille Economy 1.0 8V Fire (2009–2013)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333332', '22222222-2222-2222-2222-222222222206', 'uno-mille-1-0-fire-2011', 'Uno Mille Economy 1.0 8V Fire (2009–2013)', 'Fire', 2009, 2013, 'MANUAL', 'LOW', 96, '/images/cars/uno-mille-1-0-fire-2011.jpg', 8.6,
    'Lenda viva do transporte barato no Brasil! A menor cesta de manutenção de todo o catálogo, consumo urbano excelente e suspensão indestrutível. Zero luxo e segurança mínima — perfeito como ferramenta de trabalho e locomoção diária sem surpresas.',
    '{"displacementCc":999,"powerHp":66,"torqueKgfm":9.1,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":290}'::jsonb,
    '{"pros":["A manutenção mais barata e simples do Brasil","Motor Fire lendário em durabilidade e economia","Aguenta qualquer buraco e estrada de terra"],"cons":["Acabamento e conforto extremamente básicos","Segurança mínima e sem airbags nas versões comuns","Ruído interno alto na estrada"]}'::jsonb,
    '{"urbanKmL":11.3,"highwayKmL":14.5,"notes":"Super leve e com econômetro no painel."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0032-0000-0000-000000000001', '33333333-3333-3333-3333-333333333332', 'Vazamento na tampa de válvulas e trambulador', 'Junta resseca fácil e cabos/buchas de câmbio ganham folga com os anos; reparo baratíssimo.', 'LOW', 0.77, 230.00, 36),
('44444444-0032-0000-0000-000000000002', '33333333-3333-3333-3333-333333333332', 'Oxidação em caixas de ar / base do para-brisa', 'Exige atenção estrutural na carroceria por ser muito usado em serviço pesado.', 'HIGH', 0.58, 1200.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0032-0000-0000-000000000001', '33333333-3333-3333-3333-333333333332', 'CARROCERIA_DOC', 'Inspecionar pontos de ferrugem no assoalho e para-brisa', 'Olhe por baixo dos tapetes, caixas de ar e base das portas em busca de massa ou corrosão.', 'ESSENTIAL', 1),
('55555555-0032-0000-0000-000000000002', '33333333-3333-3333-3333-333333333332', 'MOTOR_VAZAMENTOS', 'Conferir arrefecimento e estado do motor Fire', 'Verifique se há óleo na tampa de válvulas, fumaça azul no escapamento e ferrugem na água.', 'ESSENTIAL', 2),
('55555555-0032-0000-0000-000000000003', '33333333-3333-3333-3333-333333333332', 'SUSPENSAO_FREIOS', 'Avaliar feixe de molas traseiro e folga na direção', 'Confirme alinhamento, ausência de folgas graves e estado dos pneus.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333332', 1960.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":120.00,"sampleSize":26,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":105.00,"sampleSize":24,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":115.00,"sampleSize":25,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":560.00,"sampleSize":20,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":720.00,"sampleSize":18,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":340.00,"sampleSize":22,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333332', '001266-1', 'dezembro de 2026', 2011, 21900.00, 19300.00, 21000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0032-0000-0000-000000000001', '33333333-3333-3333-3333-333333333332', 'Dono há 6 anos', 'YouTube', 8.9, 'Carro inquebrável. Qualquer manutenção parece preço de bicicleta e ele nunca me deixou a pé.', 52, NOW() - INTERVAL '6 days'),
('66666666-0032-0000-0000-000000000002', '33333333-3333-3333-3333-333333333332', 'Primeiro carro', 'Reddit r/carros', 8.4, 'Não tem conforto nenhum, mas se o objetivo é ir do ponto A ao B gastando o mínimo possível, é o rei.', 34, NOW() - INTERVAL '18 days'),
('66666666-0032-0000-0000-000000000003', '33333333-3333-3333-3333-333333333332', 'Uso urbano e trabalho', 'Opinião de Donos', 8.5, 'Peças em qualquer esquina e liquidez imediata na hora de vender.', 22, NOW() - INTERVAL '30 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0032-0000-0000-000000000001', '33333333-3333-3333-3333-333333333332', 'Pk8ZfS2L6cw', 'Carros do Xenão', 'Fiat Uno Mille Economy 2010 - Eu indico como primeiro carro!', 'Indica sem medo para quem quer sair do ônibus gastando pouco, destacando economia exemplar e manutenção quase nula.', 'RECOMENDADO', 1),
('77777777-0032-0000-0000-000000000002', '33333333-3333-3333-3333-333333333332', 'MMo6EqYvlV4', 'Carro Chefe', 'Avaliação Fiat Uno Mille 2013 - o último Uno quadrado fabricado!', 'Relembra a rusticidade e a confiabilidade histórica do Mille Fire, ressaltando os cuidados estruturais ao comprar usado.', 'RECOMENDADO', 2),
('77777777-0032-0000-0000-000000000003', '33333333-3333-3333-3333-333333333332', 'BigH0mMs--s', 'Vrum Econômico', 'Fiat Uno Mille 2013 — Análise de custos e realidade', 'Traz visão realista de consumo, peças baratas e limitações de segurança e conforto do modelo.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 34. Fiat Palio Fire Economy 1.0 8V (2010–2014) — skips ...3333 (Sandero 2012)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333334', '22222222-2222-2222-2222-222222222210', 'palio-fire-1-0-2012', 'Palio Fire Economy 1.0 8V (2010–2014)', 'Fire', 2010, 2014, 'MANUAL', 'LOW', 94, '/images/cars/palio-fire-1-0-2012.jpg', 8.5,
    'Entrega o mesmo motor Fire baratíssimo do Uno Mille, mas com mais conforto, isolamento acústico e estabilidade. Um dos primeiros carros mais recomendados por mecânicos pela facilidade extrema de peças e ótima liquidez.',
    '{"displacementCc":999,"powerHp":75,"torqueKgfm":9.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":290}'::jsonb,
    '{"pros":["Motor Fire super resistente e muito barato de manter","Mais confortável e estável que o Uno Mille","Revenda rápida e peças abundantes"],"cons":["Desempenho modesto com ar ligado em subidas","Acabamento interno simples sujeito a barulhos","Muitas unidades básicas sem direção hidráulica"]}'::jsonb,
    '{"urbanKmL":10.4,"highwayKmL":13.9,"notes":"Ótima média urbana com manutenção baixíssima."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0034-0000-0000-000000000001', '33333333-3333-3333-3333-333333333334', 'Vazamento na junta da tampa de válvulas Fire', 'Clássico vazamento leve de óleo pela parte superior do motor; resolução simples e econômica.', 'LOW', 0.76, 240.00, 31),
('44444444-0034-0000-0000-000000000002', '33333333-3333-3333-3333-333333333334', 'Folga no trambulador e coxim inferior do motor', 'Gera engates imprecisos e leve tranco nas saídas de semáforo em carros muito rodados.', 'LOW', 0.65, 360.00, 23)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0034-0000-0000-000000000001', '33333333-3333-3333-3333-333333333334', 'MOTOR_VAZAMENTOS', 'Verificar tampa de válvulas, correia e arrefecimento', 'Confirme água limpa com aditivo no reservatório e prazo da correia dentada.', 'ESSENTIAL', 1),
('55555555-0034-0000-0000-000000000002', '33333333-3333-3333-3333-333333333334', 'SUSPENSAO_FREIOS', 'Ouvir amortecedores e molas traseiras', 'Teste em rua de paralelepípedo buscando folgas e batidas secas.', 'ESSENTIAL', 2),
('55555555-0034-0000-0000-000000000003', '33333333-3333-3333-3333-333333333334', 'CAMBIO', 'Testar precisão dos engates e embreagem', 'Certifique-se de que 1ª, 2ª e ré entram sem arranhar.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333334', 2120.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":130.00,"sampleSize":24,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.00,"sampleSize":22,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.00,"sampleSize":23,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":600.00,"sampleSize":18,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":780.00,"sampleSize":17,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":370.00,"sampleSize":21,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333334', '001268-8', 'dezembro de 2026', 2012, 24100.00, 21200.00, 23100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0034-0000-0000-000000000001', '33333333-3333-3333-3333-333333333334', 'Primeiro carro', 'YouTube', 8.7, 'Melhor equilíbrio entre preço de Uno e conforto de hatch normal. Peça baratíssima e nunca me deixou na mão.', 39, NOW() - INTERVAL '9 days'),
('66666666-0034-0000-0000-000000000002', '33333333-3333-3333-3333-333333333334', 'Dono há 4 anos', 'Reddit r/carros', 8.4, 'Motor Fire é uma paz de espírito. Só fazer óleo e correia no tempo certo.', 27, NOW() - INTERVAL '23 days'),
('66666666-0034-0000-0000-000000000003', '33333333-3333-3333-3333-333333333334', 'Uso diário', 'Opinião de Donos', 8.3, 'Carro honesto para o dia a dia na cidade e fácil de estacionar e revender.', 17, NOW() - INTERVAL '35 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0034-0000-0000-000000000001', '33333333-3333-3333-3333-333333333334', 'ZAsti65d_LY', 'Carros do Xenão', 'Fiat Palio 1.0 - Carro confiável e barato de manter', 'Aponta o Palio Fire como uma das compras mais seguras para quem quer um carro confiável e barato de manter no dia a dia.', 'RECOMENDADO', 1),
('77777777-0034-0000-0000-000000000002', '33333333-3333-3333-3333-333333333334', 'dAv971wizSg', 'barretos cars', 'FIAT PALIO FIRE ECONOMY: Pontos POSITIVOS e NEGATIVOS', 'Resume economia, robustez do motor Fire e pontos simples de checar antes da compra.', 'RECOMENDADO', 2),
('77777777-0034-0000-0000-000000000003', '33333333-3333-3333-3333-333333333334', 'Vfod96lsq-0', 'Guilherme Vloguer (CarroVlog)', 'AVALIAÇÃO FIAT PALIO FIRE ECONOMY CELEBRATION 2010', 'Mostra a versão Celebration completa como excelente opção de primeiro carro com bom custo-benefício.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 35. Ford Fiesta 1.6 8V Zetec Rocam (2010–2014)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333335', '22222222-2222-2222-2222-222222222228', 'fiesta-rocam-1-6-2012', 'Fiesta 1.6 8V Zetec Rocam (2010–2014)', 'Zetec Rocam', 2010, 2014, 'MANUAL', 'LOW', 92, '/images/cars/fiesta-rocam-1-6-2012.jpg', 8.6,
    'Um dos maiores achados abaixo de R$ 26 mil! Motor 1.6 com corrente de comando, excelente dirigibilidade e ótimo fôlego na cidade e estrada. Seu único ponto crítico conhecido é o sistema de arrefecimento (carcaça da válvula termostática plástica) — resolvido com preventiva simples.',
    '{"displacementCc":1598,"powerHp":107,"torqueKgfm":15.3,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":305}'::jsonb,
    '{"pros":["Motor 1.6 Zetec Rocam com corrente de comando","Excelente dirigibilidade, câmbio preciso e bom torque","Ótimo preço de compra abaixo dos concorrentes"],"cons":["Sistema de arrefecimento exige atenção preventiva rigorosa","Acabamento interno simples","Revenda um pouco mais lenta que VW/Chevrolet"]}'::jsonb,
    '{"urbanKmL":9.4,"highwayKmL":13.6,"notes":"Anda bem na estrada sem gastar como carro antigo."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0035-0000-0000-000000000001', '33333333-3333-3333-3333-333333333335', 'Trinca na carcaça plástica da válvula termostática', 'Defeito crônico clássico do Zetec Rocam: pode causar superaquecimento súbito. Recomenda-se peça em alumínio.', 'CRITICAL', 0.85, 650.00, 44),
('44444444-0035-0000-0000-000000000002', '33333333-3333-3333-3333-333333333335', 'Desgaste de bobina e mangueiras de arrefecimento', 'Mangueiras ressecadas e bobina trincada aparecem juntas com alta quilometragem.', 'MEDIUM', 0.66, 480.00, 23)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0035-0000-0000-000000000001', '33333333-3333-3333-3333-333333333335', 'MOTOR_VAZAMENTOS', 'Inspecionar carcaça da válvula termostática e aditivo', 'Procure vazamentos rosados perto do cabeçote, reservatório trincado e prefira exemplares já com carcaça de alumínio.', 'ESSENTIAL', 1),
('55555555-0035-0000-0000-000000000002', '33333333-3333-3333-3333-333333333335', 'MOTOR_VAZAMENTOS', 'Testar ventoinha e temperatura em trânsito parado', 'Deixe o carro ligado parado até a ventoinha armar e confirme ponteiro estável no meio.', 'ESSENTIAL', 2),
('55555555-0035-0000-0000-000000000003', '33333333-3333-3333-3333-333333333335', 'SUSPENSAO_FREIOS', 'Avaliar bieletas, bandejas e alinhamento', 'Ouça batidas secas em asfalto irregular e verifique desgaste dos pneus.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333335', 2420.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":150.00,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":135.00,"sampleSize":18,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":145.00,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":720.00,"sampleSize":16,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":890.00,"sampleSize":14,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":380.00,"sampleSize":17,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333335', '003332-4', 'dezembro de 2026', 2012, 25600.00, 22500.00, 24600.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0035-0000-0000-000000000001', '33333333-3333-3333-3333-333333333335', 'Dono há 4 anos', 'YouTube', 8.8, 'Troquei a carcaça termostática por uma de alumínio assim que comprei e nunca mais tive problema. Anda demais pelo preço!', 41, NOW() - INTERVAL '10 days'),
('66666666-0035-0000-0000-000000000002', '33333333-3333-3333-3333-333333333335', 'Ex-proprietário (145 mil km)', 'Reddit r/carros', 8.4, 'Motor com corrente de comando e muito bom de curva. Só nunca negligencie o aditivo do radiador.', 28, NOW() - INTERVAL '24 days'),
('66666666-0035-0000-0000-000000000003', '33333333-3333-3333-3333-333333333335', 'Primeiro carro', 'Opinião de Donos', 8.5, 'Comprei completo 1.6 pelo preço de 1.0 pelado concorrente. Valeu cada centavo.', 19, NOW() - INTERVAL '37 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0035-0000-0000-000000000001', '33333333-3333-3333-3333-333333333335', 'xlBAVE0HPhs', 'Opinião Sincera', 'Ford FIESTA 1.6 Rocam 2012: ainda VALE a PENA comprar?', 'Elogia desempenho, dirigibilidade e corrente de comando, deixando claro que a revisão imediata do arrefecimento é obrigatória.', 'COM_RESSALVAS', 1),
('77777777-0035-0000-0000-000000000002', '33333333-3333-3333-3333-333333333335', 'h2fZd2muHxY', 'Meu Carro LifeStyle', 'FIESTA ROCAM 1.6 - EXCELENTE mas NINGUÉM DÁ VALOR!', 'Aponta o Fiesta Rocam 1.6 como um dos melhores custo-benefício abaixo dos R$ 26 mil para quem entende do cuidado com água/aditivo.', 'RECOMENDADO', 2),
('77777777-0035-0000-0000-000000000003', '33333333-3333-3333-3333-333333333335', 'ukPiIbrHrtY', 'Edson Viana', 'Fiesta Rocam: pontos positivos e negativos', 'Resume prós (motor valente, peças baratas e dirigibilidade) e contras (arrefecimento frágil e acabamento simples).', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 36. Chevrolet Classic LS 1.0 8V VHC-E (2010–2014)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333336', '22222222-2222-2222-2222-222222222229', 'classic-1-0-vhce-2012', 'Classic LS 1.0 8V VHC-E (2010–2014)', 'VHC-E', 2010, 2014, 'MANUAL', 'LOW', 90, '/images/cars/classic-1-0-vhce-2012.jpg', 8.5,
    'A escolha mais racional para quem precisa de porta-malas (390L) com custo de manutenção de carro popular antigo. Mecânica Família I simples, excelente consumo e liquidez altíssima na OLX. Críticas: segurança básica e visual datado.',
    '{"displacementCc":999,"powerHp":78,"torqueKgfm":9.7,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":390}'::jsonb,
    '{"pros":["Porta-malas de 390L pelo menor custo possível","Manutenção extremamente barata e confiável","Muito econômico e fácil de revender"],"cons":["Projeto antigo e segurança muito básica","Desempenho modesto carregado na estrada","Acabamento espartano sujeito a ruídos"]}'::jsonb,
    '{"urbanKmL":10.4,"highwayKmL":14.1,"notes":"Excelente opção de sedã barato para trabalho e família."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0036-0000-0000-000000000001', '33333333-3333-3333-3333-333333333336', 'Vazamento na junta da tampa de válvulas e cárter', 'Ressecamento natural do motor GM Família I; reparo simples e barato.', 'LOW', 0.76, 290.00, 28),
('44444444-0036-0000-0000-000000000002', '33333333-3333-3333-3333-333333333336', 'Infiltração na vedação do porta-malas e lanternas', 'Borrachas ressecadas deixam entrar água no estepe; confira sinal de ferrugem.', 'LOW', 0.59, 310.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0036-0000-0000-000000000001', '33333333-3333-3333-3333-333333333336', 'CARROCERIA_DOC', 'Levantar carpete do porta-malas e verificar ferrugem', 'Cheque umidade na área do estepe, borrachas e histórico de uso em táxi/frota.', 'ESSENTIAL', 1),
('55555555-0036-0000-0000-000000000002', '33333333-3333-3333-3333-333333333336', 'MOTOR_VAZAMENTOS', 'Conferir tampa de válvulas e sistema de arrefecimento', 'Procure vazamentos de óleo no bloco e ferrugem no reservatório de água.', 'ESSENTIAL', 2),
('55555555-0036-0000-0000-000000000003', '33333333-3333-3333-3333-333333333336', 'CAMBIO', 'Avaliar peso da embreagem e engates', 'Certifique-se de que o pedal está macio e não há folga excessiva na alavanca.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333336', 2160.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":135.00,"sampleSize":23,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.00,"sampleSize":21,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.00,"sampleSize":22,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":620.00,"sampleSize":18,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":800.00,"sampleSize":16,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":365.00,"sampleSize":20,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333336', '004360-5', 'dezembro de 2026', 2012, 24900.00, 21900.00, 23900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0036-0000-0000-000000000001', '33333333-3333-3333-3333-333333333336', 'Dono há 5 anos', 'YouTube', 8.7, 'Tanque de guerra. Porta-malas resolve a vida da família e manutenção é absurdamente barata.', 35, NOW() - INTERVAL '11 days'),
('66666666-0036-0000-0000-000000000002', '33333333-3333-3333-3333-333333333336', 'Primeiro carro', 'Reddit r/carros', 8.4, 'Não chama atenção e não dá dor de cabeça. Ideal para quem precisa economizar de verdade.', 24, NOW() - INTERVAL '25 days'),
('66666666-0036-0000-0000-000000000003', '33333333-3333-3333-3333-333333333336', 'Uso urbano', 'Opinião de Donos', 8.3, 'Peça barata em todo canto e ótimo consumo com gasolina.', 16, NOW() - INTERVAL '38 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0036-0000-0000-000000000001', '33333333-3333-3333-3333-333333333336', 'QCZ-Ow3oHUg', 'Carros do Xenão', 'Chevrolet Classic 1.0 LS 2011: O MELHOR SEDÃ POPULAR USADO?', 'Define o Classic como imbatível em confiabilidade e manutenção barata entre os sedãs de entrada.', 'RECOMENDADO', 1),
('77777777-0036-0000-0000-000000000002', '33333333-3333-3333-3333-333333333336', 'Gc3jY88KfLw', 'Carro Chefe', 'Avaliação Corsa Classic 1.0 - ótima opção para família e trabalho', 'Destaca economia, porta-malas generoso e robustez mecânica apesar do projeto antigo.', 'RECOMENDADO', 2),
('77777777-0036-0000-0000-000000000003', '33333333-3333-3333-3333-333333333336', 'aVgUwQQUUeU', 'Explore Carros', 'CHEVROLET CLASSIC LS VHC-E 1.0 FLEX 2011 - VALE A PENA?', 'Confirma grande procura nos usados pela manutenção previsível e alerta para evitar exemplares ex-frota mal cuidados.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 37. Volkswagen Gol G4 1.0 8V (2006–2013)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333337', '22222222-2222-2222-2222-222222222205', 'gol-g4-1-0-2010', 'Gol G4 1.0 8V Flex (2006–2013)', 'EA111', 2006, 2013, 'MANUAL', 'LOW', 89, '/images/cars/gol-g4-1-0-2010.jpg', 7.9,
    'Um dos carros mais baratos e fáceis de achar abaixo de R$ 22 mil na OLX. Suspensão robusta, peças baratíssimas e revenda imediata. Por outro lado, o painel é muito espartano e o motor EA111 exige partida a frio silenciosa e troca rigorosa de óleo.',
    '{"displacementCc":999,"powerHp":71,"torqueKgfm":9.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":285}'::jsonb,
    '{"pros":["Preço acessível e liquidez imediata na OLX","Peças baratas em qualquer cidade brasileira","Suspensão valente para ruas ruins"],"cons":["Acabamento muito simples (painel básico)","Motor EA111 não tolera óleo atrasado ou errado","Grande volume de unidades muito rodadas"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":13.2,"notes":"Média real com gasolina em uso diário."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0037-0000-0000-000000000001', '33333333-3333-3333-3333-333333333337', 'Desgaste de tuchos/comando por borra (EA111)', 'Negligência em trocas de óleo causa batida metálica em frio e perda de pressão de lubrificação.', 'CRITICAL', 0.80, 2400.00, 35),
('44444444-0037-0000-0000-000000000002', '33333333-3333-3333-3333-333333333337', 'Trinca no túnel/assoalho em carros mal cuidados', 'Comum em exemplares antigos rebaixados ou que sofreram forte uso severo; exige inspeção por baixo.', 'HIGH', 0.62, 1100.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0037-0000-0000-000000000001', '33333333-3333-3333-3333-333333333337', 'MOTOR_VAZAMENTOS', 'Ouvir partida a frio (tuchos e borra EA111)', 'Ligue o carro frio e procure ruído metálico alto no cabeçote ou crostas escuras na tampa de óleo.', 'ESSENTIAL', 1),
('55555555-0037-0000-0000-000000000002', '33333333-3333-3333-3333-333333333337', 'CARROCERIA_DOC', 'Checar túnel e assoalho contra trincas', 'Peça para olhar em elevador se não há soldas mal feitas ou sinais de rebaixamento anterior.', 'ESSENTIAL', 2),
('55555555-0037-0000-0000-000000000003', '33333333-3333-3333-3333-333333333337', 'MOTOR_VAZAMENTOS', 'Conferir válvula termostática e aditivo', 'Verifique vazamentos no corpo plástico da termostática e cor limpa do reservatório.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333337', 2200.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":135.00,"sampleSize":25,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.00,"sampleSize":23,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.00,"sampleSize":24,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":630.00,"sampleSize":19,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":810.00,"sampleSize":17,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":385.00,"sampleSize":21,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333337', '005232-9', 'dezembro de 2026', 2010, 21200.00, 18700.00, 20400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0037-0000-0000-000000000001', '33333333-3333-3333-3333-333333333337', 'Dono há 5 anos', 'YouTube', 8.2, 'Bruto, simples e barato de manter. Só precisa fugir de unidade moída ou rebaixada.', 34, NOW() - INTERVAL '12 days'),
('66666666-0037-0000-0000-000000000002', '33333333-3333-3333-3333-333333333337', 'Primeiro carro', 'Reddit r/carros', 7.6, 'Achei um bem íntegro e cuidei do óleo. Me atendeu muito bem por 3 anos até juntar dinheiro para subir de categoria.', 22, NOW() - INTERVAL '26 days'),
('66666666-0037-0000-0000-000000000003', '33333333-3333-3333-3333-333333333337', 'Uso diário', 'Opinião de Donos', 7.8, 'Interior é bem simples, mas peça é muito barata e qualquer pessoa compra na revenda.', 16, NOW() - INTERVAL '40 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0037-0000-0000-000000000001', '33333333-3333-3333-3333-333333333337', '1bl-5sN7j_Q', 'Meu Carro LifeStyle', 'VW GOL G4 - BRUTO, BARATO e QUALQUER UM PODE MANTER!', 'Reforça a facilidade de manutenção e liquidez do Gol G4, lembrando de evitar unidades negligenciadas e checar óleo e arrefecimento.', 'COM_RESSALVAS', 1),
('77777777-0037-0000-0000-000000000002', '33333333-3333-3333-3333-333333333337', 'C4nMj7wN35Q', 'Carros do Xenão', 'Volkswagen Gol G4 1.0 2012 - Muito procurado no mercado de usados', 'Explica por que o G4 continua tão disputado abaixo dos R$ 22 mil e alerta para inspecionar túnel, suspensão e ruídos de motor.', 'COM_RESSALVAS', 2),
('77777777-0037-0000-0000-000000000003', '33333333-3333-3333-3333-333333333337', 'dA9ygOn3nHE', 'Carros do Xenão', 'Volkswagen Gol G4 1.0 - Tem carro melhor até 20 mil reais?', 'Compara o Gol G4 com outros populares antigos ressaltando o baixo custo de oficina e a atenção necessária na escolha.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;
