-- New brands (Peugeot, Jeep)
INSERT INTO brands (id, name, slug, logo_url, active) VALUES
('11111111-1111-1111-1111-111111111112', 'Peugeot', 'peugeot', NULL, TRUE),
('11111111-1111-1111-1111-111111111113', 'Jeep',    'jeep',    NULL, TRUE)
ON CONFLICT (slug) DO NOTHING;

-- New vehicle models (reuses Etios ...2207, Onix ...2202, Fiesta ...2228)
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222230', '11111111-1111-1111-1111-111111111108', 'EcoSport', 'ecosport', 'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222231', '11111111-1111-1111-1111-111111111112', '2008',     '2008',     'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222232', '11111111-1111-1111-1111-111111111113', 'Renegade', 'renegade', 'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222233', '11111111-1111-1111-1111-111111111109', 'Kicks',    'kicks',    'SUV_COMPACTO'),
('22222222-2222-2222-2222-222222222234', '11111111-1111-1111-1111-111111111103', 'City',     'city',     'SEDA_COMPACTO'),
('22222222-2222-2222-2222-222222222235', '11111111-1111-1111-1111-111111111109', 'Sentra',   'sentra',   'SEDA_MEDIO'),
('22222222-2222-2222-2222-222222222236', '11111111-1111-1111-1111-111111111102', 'Spin',     'spin',     'MINIVAN'),
('22222222-2222-2222-2222-222222222237', '11111111-1111-1111-1111-111111111106', 'Strada',   'strada',   'PICAPE_COMPACTA'),
('22222222-2222-2222-2222-222222222238', '11111111-1111-1111-1111-111111111105', 'Saveiro',  'saveiro',  'PICAPE_COMPACTA'),
('22222222-2222-2222-2222-222222222239', '11111111-1111-1111-1111-111111111106', 'Punto',    'punto',    'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222240', '11111111-1111-1111-1111-111111111105', 'Up!',      'up',       'HATCH_COMPACTO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 38. Ford EcoSport FreeStyle 1.6 16V Sigma Manual (2013–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333338', '22222222-2222-2222-2222-222222222230', 'ecosport-1-6-sigma-2015', 'EcoSport FreeStyle 1.6 16V Sigma Manual (2013–2016)', 'Sigma', 2013, 2016, 'MANUAL', 'MEDIUM', 91, '/images/cars/ecosport-1-6-sigma-2015.jpg', 8.3,
    'A versão manual 1.6 Sigma é o grande achado da linha EcoSport: foge completamente do problemático câmbio PowerShift, entrega bom pacote de segurança (ESP e assistente de rampa na FreeStyle) e altura do solo excelente. Pontos de atenção: porta-malas pequeno (362L) e estepe na tampa.',
    '{"displacementCc":1596,"powerHp":115,"torqueKgfm":15.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":362}'::jsonb,
    '{"pros":["Versão manual foge totalmente dos problemas do PowerShift","Bom pacote de equipamentos na FreeStyle (ESP e sensores)","Posição elevada de dirigir e boa altura do solo"],"cons":["Porta-malas pequeno para um SUV (362L)","Acabamento interno com ruídos de plástico","Custo de pneus e peças de acabamento Ford"]}'::jsonb,
    '{"urbanKmL":9.1,"highwayKmL":12.4,"notes":"Média real com gasolina e câmbio manual de 5 marchas."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0038-0000-0000-000000000001', '33333333-3333-3333-3333-333333333338', 'Ruídos e folga na tampa traseira com estepe', 'Peso do estepe pendurado exige regulagem periódica de dobradiças e batentes para evitar barulhos.', 'LOW', 0.72, 420.00, 24),
('44444444-0038-0000-0000-000000000002', '33333333-3333-3333-3333-333333333338', 'Vazamento na válvula termostática e atuador de embreagem', 'Peças do arrefecimento e cilindro escravo da embreagem podem apresentar fadiga acima de 90 mil km.', 'MEDIUM', 0.61, 890.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0038-0000-0000-000000000001', '33333333-3333-3333-3333-333333333338', 'CAMBIO', 'Confirmar que é câmbio manual (evitar PowerShift)', 'Verifique pedal de embreagem macio e engates precisos; na versão automática desta geração o risco de TCM/embreagem é alto.', 'ESSENTIAL', 1),
('55555555-0038-0000-0000-000000000002', '33333333-3333-3333-3333-333333333338', 'MOTOR_VAZAMENTOS', 'Conferir prazo da correia dentada Sigma e arrefecimento', 'Exija nota da correia dentada e verifique nível limpo no reservatório de expansão.', 'ESSENTIAL', 2),
('55555555-0038-0000-0000-000000000003', '33333333-3333-3333-3333-333333333338', 'CARROCERIA_DOC', 'Checar alinhamento da tampa traseira e trava do estepe', 'Abra e feche a tampa lateral verificando folgas nas dobradiças.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333338', 3300.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":215.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":195.00,"sampleSize":14,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":190.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":980.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1140.00,"sampleSize":11,"trustedBrands":["LuK","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":580.00,"sampleSize":15,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333338', '003369-3', 'dezembro de 2026', 2015, 47900.00, 42200.00, 46000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0038-0000-0000-000000000001', '33333333-3333-3333-3333-333333333338', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=AkranBHbfbs', 8.5, 'Na versão manual é um SUV super honesto, econômico e completo pelo preço de hatch 1.0.', 31, NOW() - INTERVAL '10 days'),
('66666666-0038-0000-0000-000000000002', '33333333-3333-3333-3333-333333333338', 'Ex-proprietário (98 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Ford+EcoSport&restrict_sr=1', 8.2, 'O segredo é fugir do PowerShift. O Sigma manual só pediu revisão básica e correia dentada.', 24, NOW() - INTERVAL '22 days'),
('66666666-0038-0000-0000-000000000003', '33333333-3333-3333-3333-333333333338', 'Uso familiar', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.1, 'Ótimo para ruas esburacadas e posição de dirigir, mas o porta-malas é pequeno para viagens longas.', 15, NOW() - INTERVAL '35 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0038-0000-0000-000000000001', '33333333-3333-3333-3333-333333333338', 'AkranBHbfbs', 'VINHOLI MOTORS', 'Avaliação Ford EcoSport 2015 1.6 manual - a melhor versão para comprar!', 'Confirma que a versão 1.6 Sigma manual é a compra racional da linha, unindo bom pacote FreeStyle e manutenção controlada.', 'RECOMENDADO', 1),
('77777777-0038-0000-0000-000000000002', '33333333-3333-3333-3333-333333333338', 'ArZWgBK83Ls', 'PEGA A CHAVE - CARROS', 'ECOSPORT 1.6 FREESTYLE MANUAL 2014 - REVIEW COMPLETO', 'Destaca direção elétrica leve, controle de estabilidade e robustez do motor Sigma, criticando plásticos internos e porta-malas.', 'RECOMENDADO', 2),
('77777777-0038-0000-0000-000000000003', '33333333-3333-3333-3333-333333333338', 'Qj81qVas1Hk', 'Made In Urupês', 'Avaliação Sincera: Ford EcoSport Freestyle 2014 Manual – Vale a Pena?', 'Resumo objetivo de consumo, manutenção e por que a versão manual vale muito mais a pena que a automatizada.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 39. Peugeot 2008 Allure 1.6 16V Automático 6M (2018–2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333339', '22222222-2222-2222-2222-222222222231', 'peugeot-2008-1-6-at6-2019', '2008 Allure 1.6 16V Automático 6M (2018–2020)', 'EC5', 2018, 2020, 'AUTOMATIC', 'MEDIUM', 88, '/images/cars/peugeot-2008-1-6-at6-2019.jpg', 8.5,
    'Um dos melhores custo-benefício entre SUVs automáticos usados: a partir da linha 2018 trocou o antigo câmbio AL4 pelo excelente automático Aisin japonês de 6 marchas, aliado ao motor 1.6 EC5 confiável. Donos elogiam acabamento, conforto e preço abaixo dos rivais; ressalva para revenda mais lenta.',
    '{"displacementCc":1587,"powerHp":118,"torqueKgfm":16.1,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":355}'::jsonb,
    '{"pros":["Câmbio automático Aisin de 6 marchas super confiável (adeus AL4)","Acabamento interno e conforto muito acima da média pelo preço","Motor 1.6 EC5 aspirado simples e conhecido"],"cons":["Revenda mais lenta que rivais japoneses por preconceito","Espaço traseiro e porta-malas compactos","Suspensão dianteira pede atenção em ruas muito ruins"]}'::jsonb,
    '{"urbanKmL":8.9,"highwayKmL":12.8,"notes":"Média real com gasolina e câmbio Aisin de 6 marchas."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0039-0000-0000-000000000001', '33333333-3333-3333-3333-333333333339', 'Desgaste precoce de bieletas e buchas dianteiras', 'Suspensão confortável sofre mais em asfalto esburacado, gerando folgas e batidas secas.', 'LOW', 0.67, 520.00, 19),
('44444444-0039-0000-0000-000000000002', '33333333-3333-3333-3333-333333333339', 'Vazamento na tampa de válvulas e bomba d''água', 'Motor EC5 pede troca preventiva da correia dentada aos 60 mil km e uso rigoroso de aditivo.', 'MEDIUM', 0.58, 780.00, 16)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0039-0000-0000-000000000001', '33333333-3333-3333-3333-333333333339', 'CAMBIO', 'Confirmar câmbio Aisin de 6 marchas (ano 2018+)', 'Verifique no painel o indicador de 6 marchas e trocas suaves; evite unidades 2016/2017 com o antigo AL4 de 4 marchas.', 'ESSENTIAL', 1),
('55555555-0039-0000-0000-000000000002', '33333333-3333-3333-3333-333333333339', 'MOTOR_VAZAMENTOS', 'Conferir correia dentada e líquido de arrefecimento', 'Confirme troca preventiva da correia dentada do EC5 e reservatório limpo sem borra.', 'ESSENTIAL', 2),
('55555555-0039-0000-0000-000000000003', '33333333-3333-3333-3333-333333333339', 'ELETRICA', 'Testar central multimídia, teto panorâmico e ar digital', 'Avalie resposta da tela, persiana do teto (se equipada) e comandos no volante.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333339', 3600.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":235.00,"sampleSize":14,"trustedBrands":["Mann","Mahle","Purflux"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":240.00,"sampleSize":12,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":215.00,"sampleSize":16,"trustedBrands":["TRW","Bosch","Cobreq"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1090.00,"sampleSize":11,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio Aisin AT6","medianPriceBrl":1180.00,"sampleSize":9,"trustedBrands":["Mobil","Motul","Aisin"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":640.00,"sampleSize":13,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333339', '024234-9', 'dezembro de 2026', 2019, 56800.00, 50000.00, 54500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0039-0000-0000-000000000001', '33333333-3333-3333-3333-333333333339', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=O52LmkZLj8o', 8.8, 'Pelo preço de Onix usado você leva um SUV completo com câmbio Aisin de 6 marchas e acabamento excelente.', 34, NOW() - INTERVAL '9 days'),
('66666666-0039-0000-0000-000000000002', '33333333-3333-3333-3333-333333333339', 'Dono há 2 anos (68 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Peugeot+2008&restrict_sr=1', 8.5, 'O 2018 em diante com AT6 não tem nada da fama ruim antiga. Manutenção muito tranquila.', 26, NOW() - INTERVAL '20 days'),
('66666666-0039-0000-0000-000000000003', '33333333-3333-3333-3333-333333333339', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.3, 'Volante pequeno i-Cockpit é delicioso de dirigir na cidade. Só peca no espaço do banco traseiro.', 15, NOW() - INTERVAL '31 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0039-0000-0000-000000000001', '33333333-3333-3333-3333-333333333339', 'O52LmkZLj8o', 'Carro Chefe', 'Avaliação Peugeot 2008 2020 - MAIS BARATO e MAIS COMPLETO dos SUVs pequenos', 'Elogia o enorme custo-benefício, pacote completo e a chegada do confiável câmbio Aisin de 6 marchas.', 'RECOMENDADO', 1),
('77777777-0039-0000-0000-000000000002', '33333333-3333-3333-3333-333333333339', 'BexnPZ-RD8E', 'Tudo de carro', 'Avaliação Peugeot 2008 Automático 2019 - SUV barato, bonito e confortável', 'Destaca conforto, ergonomia e mecânica simples do EC5 aspirado, apontando espaço traseiro compacto e desvalorização.', 'RECOMENDADO', 2),
('77777777-0039-0000-0000-000000000003', '33333333-3333-3333-3333-333333333339', 'YNdukFBnH0I', 'Carros com Camanzi', 'Peugeot 2008 Griffe 1.6 - TESTE com Camanzi', 'Avaliação dinâmica elogiando estabilidade, conforto de rodagem e suavidade da transmissão automática.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 40. Jeep Renegade Sport 1.8 16V Flex Automático (2016–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333340', '22222222-2222-2222-2222-222222222232', 'renegade-1-8-at-2017', 'Renegade Sport 1.8 16V Flex Automático (2016–2018)', 'E.torQ', 2016, 2018, 'AUTOMATIC', 'HIGH', 93, '/images/cars/renegade-1-8-at-2017.jpg', 7.9,
    'Acabamento emborrachado, suspensão independente nas 4 rodas e visual marcante fazem dele sucesso na OLX. Porém exige atenção máxima ao famoso trocador de calor do câmbio automático (que pode misturar água e óleo e condenar a transmissão), além de consumo urbano alto e porta-malas pequeno.',
    '{"displacementCc":1747,"powerHp":139,"torqueKgfm":19.3,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":273}'::jsonb,
    '{"pros":["Acabamento interno superior e suspensão independente nas 4 rodas","Motor 1.8 E.torQ com corrente de comando","Excelente estabilidade, conforto e liquidez"],"cons":["Trocador de calor do câmbio é defeito crônico grave se negligenciado","Consumo urbano elevado e desempenho pesado","Porta-malas pequeno de apenas 273 litros"]}'::jsonb,
    '{"urbanKmL":7.4,"highwayKmL":10.8,"notes":"Peso elevado penaliza consumo urbano, especialmente com etanol."}'::jsonb,
    '["URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0040-0000-0000-000000000001', '33333333-3333-3333-3333-333333333340', 'Rompimento do trocador de calor do câmbio automático', 'Corrosão interna mistura água do radiador no óleo da transmissão Aisin, podendo gerar prejuízo acima de R$ 15 mil se não for trocado preventivamente.', 'CRITICAL', 0.82, 3200.00, 48),
('44444444-0040-0000-0000-000000000002', '33333333-3333-3333-3333-333333333340', 'Desgaste de coxins do motor e bieletas', 'Peso elevado sobrecarrega coxim hidráulico e componentes de suspensão dianteira em piso irregular.', 'MEDIUM', 0.68, 1250.00, 27)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0040-0000-0000-000000000001', '33333333-3333-3333-3333-333333333340', 'CAMBIO', 'Exigir comprovação de troca preventiva do trocador de calor', 'Abra o reservatório de arrefecimento procurando borra/óleo tipo café com leite e teste o câmbio quente buscando trancos.', 'ESSENTIAL', 1),
('55555555-0040-0000-0000-000000000002', '33333333-3333-3333-3333-333333333340', 'MOTOR_VAZAMENTOS', 'Conferir aditivo original e coxim hidráulico', 'Nunca compre Renegade que rodou com água de torneira no radiador — é a principal causa de falha do trocador.', 'ESSENTIAL', 2),
('55555555-0040-0000-0000-000000000003', '33333333-3333-3333-3333-333333333340', 'ELETRICA', 'Testar freio de estacionamento eletrônico e central Uconnect', 'Acione e solte o freio eletrônico diversas vezes e verifique avisos no painel.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333340', 4400.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":280.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","Mopar"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":290.00,"sampleSize":15,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":275.00,"sampleSize":19,"trustedBrands":["TRW","Bosch","Cobreq"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1420.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe","Mopar"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca preventiva fluido + trocador/revisão AT6","medianPriceBrl":1350.00,"sampleSize":12,"trustedBrands":["Mopar","Motul","Aisin"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":785.00,"sampleSize":14,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333340', '017034-8', 'dezembro de 2026', 2017, 65400.00, 57600.00, 62800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0040-0000-0000-000000000001', '33333333-3333-3333-3333-333333333340', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=9EIXcqr8WaU', 8.2, 'Conforto e acabamento excelentes. Assim que comprei fiz preventiva do trocador de calor e óleo do câmbio e rodo super tranquilo.', 42, NOW() - INTERVAL '8 days'),
('66666666-0040-0000-0000-000000000002', '33333333-3333-3333-3333-333333333340', 'Ex-proprietário (92 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Jeep+Renegade&restrict_sr=1', 7.5, 'Carro muito confortável, mas bebe bastante na cidade e o porta-malas é minúsculo. Só compre com arrefecimento impecável.', 33, NOW() - INTERVAL '19 days'),
('66666666-0040-0000-0000-000000000003', '33333333-3333-3333-3333-333333333340', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.0, 'Suspensão independente faz muita diferença em rua ruim. Custo de peças é de SUV médio.', 18, NOW() - INTERVAL '32 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0040-0000-0000-000000000001', '33333333-3333-3333-3333-333333333340', '9EIXcqr8WaU', 'High Torque Store', 'Trocador de calor do Jeep Renegade: o vilão invisível da transmissão!', 'Explica tecnicamente por que o trocador falha quando o aditivo é negligenciado e como prevenir um prejuízo milionário.', 'COM_RESSALVAS', 1),
('77777777-0040-0000-0000-000000000002', '33333333-3333-3333-3333-333333333340', 'itl7C29Gtus', 'oficinamotortech', 'RENEGADE: QUANDO SUBSTITUIR O TROCADOR DE CALOR?', 'Detalha quilometragem ideal de troca preventiva, sinais de alerta no reservatório e custos reais de oficina.', 'COM_RESSALVAS', 2),
('77777777-0040-0000-0000-000000000003', '33333333-3333-3333-3333-333333333340', 'DHsPLiSjzSI', 'DZK Resenhas automotivas', 'César Urnhani explica o famoso problema do trocador de calor do Renegade', 'Resumo direto sobre como inspecionar o carro antes de comprar e por que a manutenção preventiva resolve o risco.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 41. Nissan Kicks SV 1.6 16V CVT (2017–2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333341', '22222222-2222-2222-2222-222222222233', 'kicks-1-6-cvt-2018', 'Kicks SV 1.6 16V CVT (2017–2019)', 'HR16DE', 2017, 2019, 'CVT', 'MEDIUM', 94, '/images/cars/kicks-1-6-cvt-2018.jpg', 8.8,
    'Um dos SUVs compactos mais racionais e econômicos do Brasil. Leve, espaçoso (432L de porta-malas), bancos Zero Gravity muito confortáveis e motor 1.6 HR16DE com corrente de comando. Atenção obrigatória ao histórico de troca do fluido do câmbio CVT e desempenho apenas moderado na estrada.',
    '{"displacementCc":1598,"powerHp":114,"torqueKgfm":15.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":432}'::jsonb,
    '{"pros":["Um dos SUVs automáticos mais econômicos do país","Motor HR16DE com corrente de comando e ótima confiabilidade","Porta-malas generoso de 432L e bancos muito confortáveis"],"cons":["Desempenho contido em ultrapassagens carregado","Câmbio CVT exige troca periódica rigorosa do fluido NS-3","Isolamento acústico regular em rotações mais altas"]}'::jsonb,
    '{"urbanKmL":10.4,"highwayKmL":13.8,"notes":"Excelente economia para um SUV automático."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0041-0000-0000-000000000001', '33333333-3333-3333-3333-333333333341', 'Superaquecimento / desgaste do CVT sem troca de fluido', 'Rodar sem trocar o fluido original NS-3 acelera desgaste interno e gera ruídos ou patinação na transmissão.', 'CRITICAL', 0.55, 6800.00, 22),
('44444444-0041-0000-0000-000000000002', '33333333-3333-3333-3333-333333333341', 'Barulhos de acabamento e desgaste de amortecedores dianteiros', 'Acabamento do painel e batentes dianteiros apresentam ruídos precoces em ruas muito irregulares.', 'LOW', 0.64, 720.00, 20)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0041-0000-0000-000000000001', '33333333-3333-3333-3333-333333333341', 'CAMBIO', 'Exigir comprovante de troca do fluido CVT (NS-3)', 'Teste aceleração contínua em subida buscando zumbido agudo, trancos ou atraso no acoplamento.', 'ESSENTIAL', 1),
('55555555-0041-0000-0000-000000000002', '33333333-3333-3333-3333-333333333341', 'SUSPENSAO_FREIOS', 'Verificar amortecedores dianteiros e caixa de direção', 'Procure sinais de vazamento nos amortecedores e estalos ao esterçar parado.', 'ESSENTIAL', 2),
('55555555-0041-0000-0000-000000000003', '33333333-3333-3333-3333-333333333341', 'CARROCERIA_DOC', 'Checar histórico de revisões e recalls (PCD/locadora)', 'Kicks teve grande volume em vendas diretas; confira manual carimbado e laudo cautelar.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333341', 4050.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":245.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":390.00,"sampleSize":12,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":230.00,"sampleSize":17,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1120.00,"sampleSize":12,"trustedBrands":["KYB","Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio CVT (NS-3)","medianPriceBrl":1320.00,"sampleSize":10,"trustedBrands":["Nissan Genuine","Idemitsu"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":745.00,"sampleSize":11,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333341', '023146-0', 'dezembro de 2026', 2018, 72900.00, 64200.00, 70000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0041-0000-0000-000000000001', '33333333-3333-3333-3333-333333333341', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=6HpRCk-DREw', 9.0, 'Consumo de hatch compacto em um SUV confortável e espaçoso. Zero problemas mecânicos fazendo as revisões.', 39, NOW() - INTERVAL '7 days'),
('66666666-0041-0000-0000-000000000002', '33333333-3333-3333-3333-333333333341', 'Dono há 2 anos (72 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Nissan+Kicks&restrict_sr=1', 8.6, 'Não é carro para correr na estrada, mas na cidade e para a família é difícil achar SUV tão econômico.', 28, NOW() - INTERVAL '18 days'),
('66666666-0041-0000-0000-000000000003', '33333333-3333-3333-3333-333333333341', 'Uso familiar', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Bancos Zero Gravity realmente não cansam em viagem e o porta-malas de 432L atende muito bem.', 17, NOW() - INTERVAL '30 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0041-0000-0000-000000000001', '33333333-3333-3333-3333-333333333341', '6HpRCk-DREw', 'Carros do Xenão', 'Nissan Kicks S 1.6 CVT 2018 - O SUV URBANO DEFINITIVO', 'Destaca economia impressionante, conforto e confiabilidade japonesa, ponderando o desempenho mais manso na rodovia.', 'RECOMENDADO', 1),
('77777777-0041-0000-0000-000000000002', '33333333-3333-3333-3333-333333333341', 'kYbaRXlernQ', 'Carros com Camanzi', 'Nissan Kicks 1.6 SL - Teste com Emilio Camanzi', 'Elogia ergonomia, espaço interno, estabilidade e baixo consumo do conjunto 1.6 + CVT.', 'RECOMENDADO', 2),
('77777777-0041-0000-0000-000000000003', '33333333-3333-3333-3333-333333333341', 'Y5FhDdglnkE', 'DZK Resenhas automotivas', 'Não compre um Nissan Kicks sem ver esse vídeo', 'Traz os principais pontos de checagem pré-compra, incluindo histórico do fluido CVT e suspensão.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 42. Toyota Etios 1.5 16V Automático (2017–2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333342', '22222222-2222-2222-2222-222222222207', 'etios-1-5-at-2018', 'Etios XLS 1.5 16V Automático (2017–2019)', '2NR-FBE', 2017, 2019, 'AUTOMATIC', 'LOW', 92, '/images/cars/etios-1-5-at-2018.jpg', 9.1,
    'Um dos carros automáticos mais confiáveis e baratos de manter já vendidos no Brasil! A partir de 2017 ganhou painel digital e câmbio automático de 4 marchas extremamente durável, aliado ao motor 1.5 Dual VVT-i com corrente de comando. Único contra relevante continua sendo o visual simples.',
    '{"displacementCc":1496,"powerHp":107,"torqueKgfm":14.7,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":270}'::jsonb,
    '{"pros":["Confiabilidade Toyota quase indestrutível (corrente de comando)","Câmbio automático tradicional de 4 marchas super robusto","Manutenção muito barata para um carro automático"],"cons":["Design simples e painel central polarizador","Apenas 4 marchas eleva um pouco o giro na estrada","Porta-malas compacto de 270 litros"]}'::jsonb,
    '{"urbanKmL":10.1,"highwayKmL":13.6,"notes":"Excelente consumo real mesmo com câmbio automático de 4 marchas."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0042-0000-0000-000000000001', '33333333-3333-3333-3333-333333333342', 'Folga na coluna/caixa de direção elétrica (alta km)', 'Aparece principalmente em unidades muito rodadas em aplicativo, gerando leve estalo em pisos irregulares.', 'MEDIUM', 0.45, 1100.00, 14),
('44444444-0042-0000-0000-000000000002', '33333333-3333-3333-3333-333333333342', 'Ruídos simples de acabamento e batentes traseiros', 'Acabamento simples pode gerar barulhos leves após alta quilometragem urbana.', 'LOW', 0.51, 340.00, 13)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0042-0000-0000-000000000001', '33333333-3333-3333-3333-333333333342', 'CARROCERIA_DOC', 'Checar histórico de uso em aplicativo', 'Por ser super confiável, muitos Etios rodaram 200 mil km em app; confira desgaste interno e histórico de revisões.', 'ESSENTIAL', 1),
('55555555-0042-0000-0000-000000000002', '33333333-3333-3333-3333-333333333342', 'CAMBIO', 'Testar trocas suaves do automático de 4 marchas', 'Verifique engate limpo de P-R-N-D e peça histórico de troca do fluido Toyota WS.', 'ESSENTIAL', 2),
('55555555-0042-0000-0000-000000000003', '33333333-3333-3333-3333-333333333342', 'SUSPENSAO_FREIOS', 'Ouvir caixa de direção elétrica em calçamento', 'Dirija em piso irregular buscando folgas ou estalos na coluna de direção.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333342', 2900.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":260.00,"sampleSize":13,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":185.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":840.00,"sampleSize":13,"trustedBrands":["KYB","Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio automático (ATF WS)","medianPriceBrl":910.00,"sampleSize":10,"trustedBrands":["Toyota Genuine","Idemitsu"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":510.00,"sampleSize":12,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333342', '002153-9', 'dezembro de 2026', 2018, 56500.00, 49700.00, 54200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0042-0000-0000-000000000001', '33333333-3333-3333-3333-333333333342', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=qlUhga1-PM0', 9.3, 'É o automático mais racional do Brasil. Só faço óleo e filtros, nunca deu um defeito sequer e anda super bem.', 48, NOW() - INTERVAL '6 days'),
('66666666-0042-0000-0000-000000000002', '33333333-3333-3333-3333-333333333342', 'Dono há 3 anos (86 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Toyota+Etios&restrict_sr=1', 9.0, 'O painel digital de 2017 em diante melhorou demais. Consumo honesto e paz de espírito total.', 35, NOW() - INTERVAL '17 days'),
('66666666-0042-0000-0000-000000000003', '33333333-3333-3333-3333-333333333342', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.9, 'Direção super leve, revenda instantânea e manutenção de carro popular manual.', 22, NOW() - INTERVAL '29 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0042-0000-0000-000000000001', '33333333-3333-3333-3333-333333333342', 'qlUhga1-PM0', 'Carro Chefe', 'Avaliação Toyota Etios 2018 - É FEIO MAS É UM DOS MELHORES USADOS', 'Reforça que o Etios 1.5 automático é imbatível em confiabilidade, economia e liquidez, superando o visual simples.', 'RECOMENDADO', 1),
('77777777-0042-0000-0000-000000000002', '33333333-3333-3333-3333-333333333342', 'TZ_EAO4e0cI', 'Marcos Camargo - autos tv', 'TOYOTA ETIOS 1.5 automático USADO VALE A PENA? Custo de manutenção', 'Detalha custos reais de oficina baixíssimos e robustez da mecânica japonesa.', 'RECOMENDADO', 2),
('77777777-0042-0000-0000-000000000003', '33333333-3333-3333-3333-333333333342', 'PWFa49MjbsI', 'Falando de Carro', 'Toyota Etios 1.5 XS Automático 2018 - Avaliação', 'Mostra o ganho de ergonomia com o painel digital e confirma excelente desempenho urbano.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 43. Honda City EX 1.5 16V i-VTEC CVT (2015–2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333343', '22222222-2222-2222-2222-222222222234', 'city-1-5-cvt-2016', 'City EX 1.5 16V i-VTEC CVT (2015–2017)', 'L15A', 2015, 2017, 'CVT', 'MEDIUM', 93, '/images/cars/city-1-5-cvt-2016.jpg', 8.9,
    'A ponte perfeita entre o Honda Fit e o Civic: porta-malas gigante de 536 litros, motor 1.5 i-VTEC super econômico com corrente de comando e câmbio CVT suave e confiável. Pontos de atenção: frente baixa que raspa em valetas, ruídos leves de acabamento e peças originais Honda mais caras.',
    '{"displacementCc":1497,"powerHp":116,"torqueKgfm":15.3,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":536}'::jsonb,
    '{"pros":["Porta-malas gigantesco de 536 litros","Economia de combustível excelente com câmbio CVT","Confiabilidade Honda e valorização muito alta"],"cons":["Frente baixa raspa com facilidade em valetas e rampas","Peças originais de suspensão e acabamento são caras","Ruídos internos de plástico com o passar dos anos"]}'::jsonb,
    '{"urbanKmL":11.1,"highwayKmL":14.9,"notes":"Um dos sedãs automáticos mais econômicos do Brasil."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0043-0000-0000-000000000001', '33333333-3333-3333-3333-333333333343', 'Coxim hidráulico do motor e folga de suspensão', 'Coxim superior rompido gera vibração em marcha lenta; buchas de bandeja sofrem com pisos irregulares.', 'MEDIUM', 0.69, 920.00, 24),
('44444444-0043-0000-0000-000000000002', '33333333-3333-3333-3333-333333333343', 'Ruídos internos no painel e para-choque dianteiro solto', 'Por ser baixo, ralados em lombadas soltam presilhas do para-choque; plásticos internos geram grilos.', 'LOW', 0.71, 450.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0043-0000-0000-000000000001', '33333333-3333-3333-3333-333333333343', 'CAMBIO', 'Conferir trocas do fluido CVT (Honda HCF-2)', 'Peça nota de troca do fluido HCF-2 a cada 40 mil km e avalie suavidade nas saídas.', 'ESSENTIAL', 1),
('55555555-0043-0000-0000-000000000002', '33333333-3333-3333-3333-333333333343', 'CARROCERIA_DOC', 'Olhar parte inferior do para-choque e protetor de cárter', 'Procure ralados profundos na dianteira e alinhamento do para-choque.', 'ESSENTIAL', 2),
('55555555-0043-0000-0000-000000000003', '33333333-3333-3333-3333-333333333343', 'MOTOR_VAZAMENTOS', 'Observar coxim superior e regulagem de válvulas', 'Avalie vibração em D parado e funcionamento suave em marcha lenta.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333343', 3800.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":240.00,"sampleSize":15,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":380.00,"sampleSize":12,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":220.00,"sampleSize":17,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1050.00,"sampleSize":12,"trustedBrands":["KYB","Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio CVT (HCF-2)","medianPriceBrl":1190.00,"sampleSize":10,"trustedBrands":["Honda Genuine","Idemitsu"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":720.00,"sampleSize":11,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333343', '014084-8', 'dezembro de 2026', 2016, 61900.00, 54500.00, 59400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0043-0000-0000-000000000001', '33333333-3333-3333-3333-333333333343', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=1_fdcLhs1Io', 9.1, 'Faço 15 km/L na estrada com 536L de porta-malas e zero sustos na oficina. Melhor sedã compacto que já tive.', 43, NOW() - INTERVAL '9 days'),
('66666666-0043-0000-0000-000000000002', '33333333-3333-3333-3333-333333333343', 'Dono há 2 anos (89 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Honda+City&restrict_sr=1', 8.8, 'Só tem que passar de lado em valeta porque raspa fácil. Fora isso, é um tanque econômico.', 29, NOW() - INTERVAL '21 days'),
('66666666-0043-0000-0000-000000000003', '33333333-3333-3333-3333-333333333343', 'Uso familiar', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.7, 'Espaço interno ótimo e revenda super rápida. Vale pagar um pouco mais por um bem revisado.', 18, NOW() - INTERVAL '33 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0043-0000-0000-000000000001', '33333333-3333-3333-3333-333333333343', '1_fdcLhs1Io', 'Opinião Sincera', 'Honda CITY EX 2015 - Vale a pena? Espaço, durabilidade e economia!', 'Recomenda fortemente pela confiabilidade, porta-malas enorme e consumo de 1.0 com conforto de sedã automático.', 'RECOMENDADO', 1),
('77777777-0043-0000-0000-000000000002', '33333333-3333-3333-3333-333333333343', 'jALpDfhSEoA', 'Carros do Xenão', 'Honda City LX CVT 2016: ECONÔMICO e ÓTIMA REVENDA', 'Elogia consumo e liquidez altíssima, brincando com os ruídos internos de plástico comuns na linha Honda.', 'RECOMENDADO', 2),
('77777777-0043-0000-0000-000000000003', '33333333-3333-3333-3333-333333333343', '00XYKnEOla0', 'Bate-papo automotivo', 'HONDA CITY 2015 EXL 1.5 i-VTEC CVT | QUANTO CUSTA para manter', 'Detalha custos reais de revisão, seguro e importância da troca do fluido HCF-2 do CVT.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 44. Chevrolet Onix LTZ 1.4 8V Automático (2015–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333344', '22222222-2222-2222-2222-222222222202', 'onix-1-4-at-2017', 'Onix LTZ 1.4 8V Automático (2015–2018)', 'SPE/4', 2015, 2018, 'AUTOMATIC', 'MEDIUM', 95, '/images/cars/onix-1-4-at-2017.jpg', 8.3,
    'Um dos hatches automáticos mais líquidos e fáceis de achar na OLX. Combina mecânica simples Família I com câmbio automático GF6 de 6 marchas e central MyLink 2. Ponto de atenção crítico: exigir histórico de troca do fluido do câmbio automático (a GM dizia ser vitalício, mas oficinas recomendam troca a cada 50 mil km) e consumo urbano mais alto.',
    '{"displacementCc":1389,"powerHp":106,"torqueKgfm":13.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":280}'::jsonb,
    '{"pros":["Mecânica Família I conhecida e excelente liquidez","Câmbio automático de 6 marchas confortável na cidade","Central MyLink 2 com Android Auto/CarPlay (2017+)"],"cons":["Consumo urbano elevado com câmbio automático","Transmissão GF6 exige troca preventiva de fluido a cada 50 mil km","Acabamento interno simples"]}'::jsonb,
    '{"urbanKmL":8.1,"highwayKmL":12.6,"notes":"Consumo urbano bem mais alto que o Onix 1.4 manual."}'::jsonb,
    '["URBANO","PRIMEIRO_CARRO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0044-0000-0000-000000000001', '33333333-3333-3333-3333-333333333344', 'Trancos / desgaste na transmissão GF6 sem troca de óleo', 'Fluido vencido danifica solenoides e corpo de válvulas do câmbio automático de 6 marchas.', 'HIGH', 0.66, 3800.00, 29),
('44444444-0044-0000-0000-000000000002', '33333333-3333-3333-3333-333333333344', 'Vazamento na tampa de válvulas plástica', 'Empenamento térmico clássico da linha SPE/4 gera cheiro de óleo quente.', 'MEDIUM', 0.74, 390.00, 25)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0044-0000-0000-000000000001', '33333333-3333-3333-3333-333333333344', 'CAMBIO', 'Testar câmbio GF6 quente e checar troca de fluido Dexron VI', 'Observe trancos entre 2ª e 3ª marchas ou patinação; se nunca trocou o óleo do câmbio acima de 60 mil km, negocie o valor.', 'ESSENTIAL', 1),
('55555555-0044-0000-0000-000000000002', '33333333-3333-3333-3333-333333333344', 'MOTOR_VAZAMENTOS', 'Conferir tampa de válvulas e correia dentada', 'Verifique marcas de óleo na parte frontal do bloco e prazo da correia.', 'ESSENTIAL', 2),
('55555555-0044-0000-0000-000000000003', '33333333-3333-3333-3333-333333333344', 'ELETRICA', 'Testar MyLink 2, piloto automático e sensores', 'Confirme funcionamento do espelhamento e controles no volante.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333344', 2900.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":185.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":165.00,"sampleSize":16,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":170.00,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":790.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio automático (Dexron VI)","medianPriceBrl":1090.00,"sampleSize":11,"trustedBrands":["ACDelco","Motul","Mobil"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":500.00,"sampleSize":17,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333344', '004440-7', 'dezembro de 2026', 2017, 54800.00, 48200.00, 52600.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0044-0000-0000-000000000001', '33333333-3333-3333-3333-333333333344', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=Ewppc5sA4XI', 8.5, 'Muito prático no trânsito pesado e super fácil de revender. Só consome bem mais que o manual na cidade.', 31, NOW() - INTERVAL '11 days'),
('66666666-0044-0000-0000-000000000002', '33333333-3333-3333-3333-333333333344', 'Dono há 2 anos (76 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Chevrolet+Onix+automatico&restrict_sr=1', 8.2, 'Troquei o fluido Dexron VI assim que peguei e o câmbio ficou uma seda. Excelente carro urbano.', 23, NOW() - INTERVAL '23 days'),
('66666666-0044-0000-0000-000000000003', '33333333-3333-3333-3333-333333333344', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.2, 'MyLink 2 com Apple CarPlay no 2017 faz muita diferença. Manutenção simples.', 14, NOW() - INTERVAL '36 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0044-0000-0000-000000000001', '33333333-3333-3333-3333-333333333344', 'Ewppc5sA4XI', 'Explore Carros', 'TESTE DRIVE CHEVROLET ONIX LTZ 1.4 AUTOMÁTICO 2017! Vale a pena ou gasta muito?', 'Mostra consumo real na cidade, conforto da direção elétrica 2017+ e alerta para a troca preventiva do fluido do câmbio.', 'RECOMENDADO', 1),
('77777777-0044-0000-0000-000000000002', '33333333-3333-3333-3333-333333333344', '7O_bGoUcy5c', 'Opinião Sincera', 'Onix LT 1.4 2017 automático - Avaliação', 'Aponta ótima liquidez e mecânica descomplicada, reforçando atenção ao histórico da transmissão GF6.', 'COM_RESSALVAS', 2),
('77777777-0044-0000-0000-000000000003', '33333333-3333-3333-3333-333333333344', 'YHd8N3bbfJ0', 'Carros com Camanzi', 'Chevrolet Onix 1.4 LTZ 2017 - Teste com Emilio Camanzi', 'Destaca a evolução do facelift 2017 com direção elétrica, multimídia atualizada e boa ergonomia.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 45. Nissan Sentra SV 2.0 16V CVT (2014–2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333345', '22222222-2222-2222-2222-222222222235', 'sentra-2-0-cvt-2015', 'Sentra SV 2.0 16V CVT (2014–2017)', 'MR20DE', 2014, 2017, 'CVT', 'MEDIUM', 90, '/images/cars/sentra-2-0-cvt-2015.jpg', 8.8,
    'O segredo mais inteligente entre os sedãs médios usados: entrega espaço interno e porta-malas (503L) de Corolla/Civic custando R$ 12 a 15 mil a menos, com motor 2.0 MR20DE de corrente de comando e consumo muito bom. Exige checagem rigorosa do histórico do fluido CVT.',
    '{"displacementCc":1997,"powerHp":140,"torqueKgfm":20.0,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":503}'::jsonb,
    '{"pros":["Custa bem menos que Corolla e Civic do mesmo ano","Espaço traseiro excelente e porta-malas de 503 litros","Motor 2.0 com corrente de comando e rodagem super macia"],"cons":["Câmbio CVT Xtronic exige troca rigorosa do fluido NS-3","Revenda mais lenta que Corolla/Civic","Peças de acabamento e lataria Nissan são caras"]}'::jsonb,
    '{"urbanKmL":9.0,"highwayKmL":13.6,"notes":"Muito econômico na estrada graças ao giro baixo do CVT."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0045-0000-0000-000000000001', '33333333-3333-3333-3333-333333333345', 'Superaquecimento / desgaste do CVT Xtronic', 'Sem troca periódica do fluido NS-3 e limpeza do trocador, o CVT perde pressão em viagens longas.', 'CRITICAL', 0.62, 7200.00, 28),
('44444444-0045-0000-0000-000000000002', '33333333-3333-3333-3333-333333333345', 'Coxins do motor e buchas do agregado dianteiro', 'Peso da dianteira acelera fadiga de coxins e buchas causando vibração e batidas secas.', 'MEDIUM', 0.66, 1180.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0045-0000-0000-000000000001', '33333333-3333-3333-3333-333333333345', 'CAMBIO', 'Exigir comprovante de troca do fluido CVT (NS-3)', 'Em test drive a quente, avalie aceleração contínua sem zumbido agudo ou quedas de rendimento.', 'ESSENTIAL', 1),
('55555555-0045-0000-0000-000000000002', '33333333-3333-3333-3333-333333333345', 'SUSPENSAO_FREIOS', 'Verificar buchas do agregado e coxins', 'Observe vibração em marcha lenta em D e ruídos ao passar em valetas.', 'ESSENTIAL', 2),
('55555555-0045-0000-0000-000000000003', '33333333-3333-3333-3333-333333333345', 'ELETRICA', 'Testar chave presencial, ar digital dual-zone e botão start', 'Verifique funcionamento de sensores nas maçanetas e ar-condicionado.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333345', 4350.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":260.00,"sampleSize":14,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":440.00,"sampleSize":11,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":250.00,"sampleSize":16,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1240.00,"sampleSize":11,"trustedBrands":["KYB","Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio CVT (NS-3)","medianPriceBrl":1380.00,"sampleSize":10,"trustedBrands":["Nissan Genuine","Idemitsu"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":780.00,"sampleSize":10,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333345', '023122-3', 'dezembro de 2026', 2015, 53900.00, 47400.00, 51700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0045-0000-0000-000000000001', '33333333-3333-3333-3333-333333333345', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=mCzsLwjdkVc', 9.0, 'Paguei 15 mil a menos que um Corolla do mesmo ano e o conforto na estrada é absurdo. Trocando óleo do CVT a cada 40 mil km, é perfeito.', 46, NOW() - INTERVAL '10 days'),
('66666666-0045-0000-0000-000000000002', '33333333-3333-3333-3333-333333333345', 'Ex-proprietário (125 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Nissan+Sentra&restrict_sr=1', 8.7, 'Banco traseiro gigante e seguro bem mais em conta que Civic e Corolla. Só não descuide do CVT.', 31, NOW() - INTERVAL '22 days'),
('66666666-0045-0000-0000-000000000003', '33333333-3333-3333-3333-333333333345', 'Uso rodoviário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.7, 'Viaja a 120 km/h em silêncio absoluto e faz quase 14 km/L na gasolina.', 19, NOW() - INTERVAL '34 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0045-0000-0000-000000000001', '33333333-3333-3333-3333-333333333345', 'mCzsLwjdkVc', 'Carro Chefe', 'MELHOR QUE CIVIC E COROLLA? Avaliação Nissan Sentra 2015', 'Mostra o enorme custo-benefício frente aos rivais japoneses, elogiando espaço, conforto e seguro mais barato.', 'RECOMENDADO', 1),
('77777777-0045-0000-0000-000000000002', '33333333-3333-3333-3333-333333333345', 'KWrI2mKR8jk', 'Carros do Xenão', 'Nissan Sentra SV 2.0 CVT 2014 - Melhor custo-benefício que Corolla?', 'Destaca a racionalidade da compra abaixo dos R$ 55 mil e reforça a importância de revisar o fluido do CVT.', 'RECOMENDADO', 2),
('77777777-0045-0000-0000-000000000003', '33333333-3333-3333-3333-333333333345', 'VRA8JIzSLO0', 'Carro de Garagem', 'Desempenho e comportamento do Nissan Sentra 2.0 16v CVT 2015', 'Demonstra a suavidade do conjunto 2.0 + CVT e o foco em conforto rodoviário.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 46. Chevrolet Spin LTZ 1.8 8V Automática 7 Lugares (2015–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333346', '22222222-2222-2222-2222-222222222236', 'spin-1-8-at-2017', 'Spin LTZ 1.8 8V Automática 7 Lugares (2015–2018)', 'SPE/4 1.8', 2015, 2018, 'AUTOMATIC', 'MEDIUM', 91, '/images/cars/spin-1-8-at-2017.jpg', 8.4,
    'A opção praticamente única para famílias grandes que precisam de 7 lugares ou porta-malas gigantesco (710L em 5 lugares) sem pagar preço de SUV grande. Motor 1.8 Família I simples e resistente; pede atenção ao consumo urbano elevado, histórico ex-táxi/app e fluido do câmbio automático GF6.',
    '{"displacementCc":1796,"powerHp":111,"torqueKgfm":17.7,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":710}'::jsonb,
    '{"pros":["7 lugares reais ou porta-malas colossal de 710 litros","Mecânica GM 1.8 muito simples e conhecida em qualquer oficina","Conforto de suspensão e boa liquidez entre famílias"],"cons":["Consumo urbano alto pelo peso e motor 8V antigo","Muito usada como táxi e transporte executivo (exige cautela)","Câmbio GF6 precisa de troca preventiva de fluido"]}'::jsonb,
    '{"urbanKmL":7.5,"highwayKmL":11.4,"notes":"Média real com gasolina; foco em espaço e torque em baixa."}'::jsonb,
    '["FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0046-0000-0000-000000000001', '33333333-3333-3333-3333-333333333346', 'Desgaste do câmbio automático GF6 sem troca de óleo', 'Peso alto e uso urbano intenso sobrecarregam o fluido Dexron VI, exigindo troca a cada 40-50 mil km.', 'HIGH', 0.65, 3900.00, 26),
('44444444-0046-0000-0000-000000000002', '33333333-3333-3333-3333-333333333346', 'Vazamento na tampa de válvulas e arrefecimento', 'Tampa plástica empena com calor e mangueiras/reservatório ressecam com o tempo.', 'MEDIUM', 0.72, 460.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0046-0000-0000-000000000001', '33333333-3333-3333-3333-333333333346', 'CARROCERIA_DOC', 'Investigar histórico de táxi, locadora ou transporte app', 'Cheque documento anterior (categoria aluguel), desgaste dos bancos e laudo cautelar completo.', 'ESSENTIAL', 1),
('55555555-0046-0000-0000-000000000002', '33333333-3333-3333-3333-333333333346', 'CAMBIO', 'Testar câmbio automático GF6 quente e checar fluido', 'Verifique trocas suaves sem trancos ou demora ao engatar R e D.', 'ESSENTIAL', 2),
('55555555-0046-0000-0000-000000000003', '33333333-3333-3333-3333-333333333346', 'MOTOR_VAZAMENTOS', 'Conferir tampa de válvulas, correia e arrefecimento', 'Observe marcas de óleo na parte superior do motor e prazo da correia dentada.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333346', 3100.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.00,"sampleSize":17,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":175.00,"sampleSize":15,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":190.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":890.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio automático (Dexron VI)","medianPriceBrl":1120.00,"sampleSize":11,"trustedBrands":["ACDelco","Motul","Mobil"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":530.00,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333346', '004416-4', 'dezembro de 2026', 2017, 58600.00, 51600.00, 56300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0046-0000-0000-000000000001', '33333333-3333-3333-3333-333333333346', 'Família com 3 filhos', 'YouTube', 'https://www.youtube.com/watch?v=z2DjaslCrvQ', 8.7, 'Resolve a vida de família grande sem custar R$ 150 mil. Cabe carrinho, malas e avós com manutenção super simples.', 36, NOW() - INTERVAL '12 days'),
('66666666-0046-0000-0000-000000000002', '33333333-3333-3333-3333-333333333346', 'Dono há 3 anos (94 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Chevrolet+Spin&restrict_sr=1', 8.3, 'Bebe bem na cidade mas aguenta qualquer tranco. O segredo é fugir das ex-táxi maquiadas.', 25, NOW() - INTERVAL '24 days'),
('66666666-0046-0000-0000-000000000003', '33333333-3333-3333-3333-333333333346', 'Uso familiar', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.2, 'Porta-malas imbatível e manutenção que qualquer mecânico faz barato.', 16, NOW() - INTERVAL '37 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0046-0000-0000-000000000001', '33333333-3333-3333-3333-333333333346', 'z2DjaslCrvQ', 'High Drive', 'PONTOS POSITIVOS E NEGATIVOS DA CHEVROLET SPIN 1.8 AUTOMÁTICO', 'Destaca espaço colossal e mecânica simples, ponderando consumo urbano elevado e cuidados na escolha de procedência.', 'RECOMENDADO', 1),
('77777777-0046-0000-0000-000000000002', '33333333-3333-3333-3333-333333333346', 'q3biD9b5ahU', 'Carros com Camanzi', 'Chevrolet Spin Activ7: um 7 lugares mais em conta', 'Mostra a praticidade real dos 7 lugares e conforto de rodagem para famílias grandes.', 'RECOMENDADO', 2),
('77777777-0046-0000-0000-000000000003', '33333333-3333-3333-3333-333333333346', 'lHLxF7G6Ico', 'Carros do Xenão', 'Chevrolet Spin 7 Lugares - Por que esse motor 1.8 sobreviveu tantos anos?', 'Explica por que a mecânica simples 1.8 manteve a Spin imbatível no custo-benefício para famílias e frotistas.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 47. Fiat Strada Working 1.4 8V Fire (2014–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333347', '22222222-2222-2222-2222-222222222237', 'strada-1-4-fire-2016', 'Strada Working 1.4 8V Fire (2014–2018)', 'Fire', 2014, 2018, 'MANUAL', 'LOW', 96, '/images/cars/strada-1-4-fire-2016.jpg', 8.7,
    'Líder histórica de vendas no Brasil! Combina suspensão traseira com feixe de molas super resistente para carga, motor 1.4 Fire barato e liquidez de dinheiro vivo. Atenção obrigatória ao histórico de trabalho pesado, estado do chassi/caçamba e embreagem.',
    '{"displacementCc":1368,"powerHp":86,"torqueKgfm":12.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":680}'::jsonb,
    '{"pros":["Suspensão traseira com feixe de molas aguenta carga pesada","Motor 1.4 Fire baratíssimo de manter e confiável","Liquidez absurda na hora de revender"],"cons":["Muitas unidades surradas em obra e frete pesado","Acabamento simples e conforto firme quando vazia","Desempenho modesto carregada na estrada"]}'::jsonb,
    '{"urbanKmL":9.6,"highwayKmL":12.5,"notes":"Média real com gasolina em uso misto."}'::jsonb,
    '["URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0047-0000-0000-000000000001', '33333333-3333-3333-3333-333333333347', 'Desgaste de embreagem e feixe de molas por excesso de carga', 'Uso severo em entregas e obras acelera fadiga da embreagem, buchas de feixe e amortecedores.', 'MEDIUM', 0.74, 1150.00, 30),
('44444444-0047-0000-0000-000000000002', '33333333-3333-3333-3333-333333333347', 'Vazamento na tampa de válvulas Fire e folga no trambulador', 'Clássicos da família Fire; manutenção rápida e de baixo custo.', 'LOW', 0.70, 320.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0047-0000-0000-000000000001', '33333333-3333-3333-3333-333333333347', 'CARROCERIA_DOC', 'Inspecionar caçamba por baixo do protetor e longarinas', 'Procure amassados profundos, ferrugem, soldas no chassi e sinais de excesso de peso.', 'ESSENTIAL', 1),
('55555555-0047-0000-0000-000000000002', '33333333-3333-3333-3333-333333333347', 'SUSPENSAO_FREIOS', 'Avaliar feixe de molas, buchas e pneus de carga', 'Verifique se a traseira está nivelada e se não há estalos ao arrancar ou frear.', 'ESSENTIAL', 2),
('55555555-0047-0000-0000-000000000003', '33333333-3333-3333-3333-333333333347', 'MOTOR_VAZAMENTOS', 'Checar tampa de válvulas, correia e arrefecimento', 'Confirme ausência de borra, ferrugem no reservatório e prazo da correia dentada.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333347', 2450.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":150.00,"sampleSize":22,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":130.00,"sampleSize":20,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":145.00,"sampleSize":22,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":720.00,"sampleSize":16,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":890.00,"sampleSize":16,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":415.00,"sampleSize":19,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333347', '001371-4', 'dezembro de 2026', 2016, 49500.00, 43600.00, 47500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0047-0000-0000-000000000001', '33333333-3333-3333-3333-333333333347', 'Uso comercial (160 mil km)', 'YouTube', 'https://www.youtube.com/watch?v=8gIinF6J29c', 9.0, 'Ferramenta de trabalho indestrutível. Carrega peso todo dia e a manutenção nunca pesa no bolso.', 41, NOW() - INTERVAL '8 days'),
('66666666-0047-0000-0000-000000000002', '33333333-3333-3333-3333-333333333347', 'Dono há 4 anos', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fiat+Strada&restrict_sr=1', 8.5, 'Vende no mesmo dia que anuncia. Só precisa garimpar bastante para não pegar uma moída de firma.', 29, NOW() - INTERVAL '20 days'),
('66666666-0047-0000-0000-000000000003', '33333333-3333-3333-3333-333333333347', 'Uso misto', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.6, 'Feixe de molas faz toda diferença quando carrega a caçamba. Motor Fire super econômico.', 17, NOW() - INTERVAL '33 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0047-0000-0000-000000000001', '33333333-3333-3333-3333-333333333347', '8gIinF6J29c', 'Pessin Veículos', 'Strada Working 1.4 Cabine Dupla 3P: consumo, prós, contras e opinião sincera', 'Confirma por que a Strada é imbatível em trabalho e revenda, orientando checar caçamba e histórico de carga.', 'RECOMENDADO', 1),
('77777777-0047-0000-0000-000000000002', '33333333-3333-3333-3333-333333333347', 'fD5yK__Nak8', 'Mister Biela', 'Fiat STRADA HARD WORKING 1.4 CD - Avaliação da líder!', 'Elogia robustez estrutural, praticidade da terceira porta e manutenção barata do motor Fire.', 'RECOMENDADO', 2),
('77777777-0047-0000-0000-000000000003', '33333333-3333-3333-3333-333333333347', 'p0v-crEjFaU', 'Rodrigo Platinum', 'Fiat Strada 1.4 Trabalho Duro - Opinião Real do Dono', 'Relato real de uso pesado reforçando durabilidade e baixo custo de oficina.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 48. Volkswagen Saveiro Trendline 1.6 8V (2015–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333348', '22222222-2222-2222-2222-222222222238', 'saveiro-1-6-ea111-2017', 'Saveiro Trendline 1.6 8V (2015–2018)', 'EA111', 2015, 2018, 'MANUAL', 'LOW', 92, '/images/cars/saveiro-1-6-ea111-2017.jpg', 8.5,
    'Mais gostosa de dirigir e mais confortável que a Strada graças à suspensão traseira por molas helicoidais, freio a disco nas 4 rodas e câmbio MQ200 preciso. Motor 1.6 anda bem melhor no dia a dia; exige checagem de óleo/arrefecimento do EA111 e histórico de uso severo ou rebaixamento.',
    '{"displacementCc":1598,"powerHp":104,"torqueKgfm":15.6,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":734}'::jsonb,
    '{"pros":["Dirigibilidade de carro de passeio e freio a disco nas 4 rodas","Motor 1.6 mais ágil que a Strada 1.4 e câmbio MQ200 excelente","Manutenção acessível e altíssima liquidez"],"cons":["Suspensão traseira cede mais que a Strada com carga pesada","Cuidados clássicos do motor EA111 (óleo e termostática)","Muitas unidades rebaixadas ou usadas em frota"]}'::jsonb,
    '{"urbanKmL":9.2,"highwayKmL":12.8,"notes":"Média real com gasolina e motor 1.6 8V."}'::jsonb,
    '["URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0048-0000-0000-000000000001', '33333333-3333-3333-3333-333333333348', 'Vazamento na válvula termostática e arrefecimento (EA111)', 'Carcaça plástica resseca e causa superaquecimento se não for trocada preventivamente.', 'HIGH', 0.69, 550.00, 24),
('44444444-0048-0000-0000-000000000002', '33333333-3333-3333-3333-333333333348', 'Desgaste de suspensão por rebaixamento ou excesso de peso', 'Batentes, molas traseiras e bandejas sofrem em exemplares modificados ou de frota.', 'MEDIUM', 0.64, 880.00, 20)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0048-0000-0000-000000000001', '33333333-3333-3333-3333-333333333348', 'MOTOR_VAZAMENTOS', 'Ouvir partida a frio e conferir arrefecimento EA111', 'Verifique ausência de batida de tuchos e vazamento na carcaça da válvula termostática.', 'ESSENTIAL', 1),
('55555555-0048-0000-0000-000000000002', '33333333-3333-3333-3333-333333333348', 'CARROCERIA_DOC', 'Checar sinais de rebaixamento, som pesado ou obra', 'Inspecione longarinas, caçamba e caixas de roda buscando raspados ou cortes.', 'ESSENTIAL', 2),
('55555555-0048-0000-0000-000000000003', '33333333-3333-3333-3333-333333333348', 'SUSPENSAO_FREIOS', 'Avaliar freios a disco traseiros e pinças', 'Confirme desgaste uniforme dos discos e funcionamento do freio de mão.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333348', 2630.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":165.00,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":145.00,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":155.00,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":760.00,"sampleSize":16,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":940.00,"sampleSize":15,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":465.00,"sampleSize":18,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333348', '005456-9', 'dezembro de 2026', 2017, 53200.00, 46800.00, 51100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0048-0000-0000-000000000001', '33333333-3333-3333-3333-333333333348', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=0mvU0B7eAFI', 8.7, 'Muito mais confortável que a Strada para uso misto e freia super bem com disco nas 4 rodas.', 33, NOW() - INTERVAL '9 days'),
('66666666-0048-0000-0000-000000000002', '33333333-3333-3333-3333-333333333348', 'Uso diário e estrada', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Volkswagen+Saveiro&restrict_sr=1', 8.4, 'Motor 1.6 e câmbio MQ200 deixam ela super esperta. Só evite as que foram rebaixadas.', 24, NOW() - INTERVAL '21 days'),
('66666666-0048-0000-0000-000000000003', '33333333-3333-3333-3333-333333333348', 'Ex-proprietário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Peça barata e liquidez ótima. Para carga extrema a Strada leva vantagem, mas para dirigir a Saveiro ganha.', 16, NOW() - INTERVAL '34 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0048-0000-0000-000000000001', '33333333-3333-3333-3333-333333333348', '0mvU0B7eAFI', 'Carro Chefe', 'Avaliação Saveiro 2017 - Como fica perto da Fiat Strada?', 'Compara diretamente com a Strada destacando vantagem em dirigibilidade, freios e câmbio, contra menor capacidade para carga pesada.', 'RECOMENDADO', 1),
('77777777-0048-0000-0000-000000000002', '33333333-3333-3333-3333-333333333348', 'edD9izOgYxQ', 'Carros com Camanzi', 'Volkswagen Saveiro 1.6 2017 - Teste com Emilio Camanzi', 'Elogia conforto de suspensão, acerto de direção e posição de guiar frente a picapes voltadas só para trabalho.', 'RECOMENDADO', 2),
('77777777-0048-0000-0000-000000000003', '33333333-3333-3333-3333-333333333348', 'EqeNA9OrIJg', 'Rodrigo Platinum', 'VW Saveiro 1.6: Pontos Positivos e Negativos - Opinião Real do Dono', 'Relato prático de uso confirmando manutenção simples e boa revenda.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 49. Ford New Fiesta SE 1.6 16V PowerShift (2014–2017) — ALERTA CRÍTICO DE ARMADILHA
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333349', '22222222-2222-2222-2222-222222222228', 'new-fiesta-1-6-powershift-2015', 'New Fiesta SE 1.6 16V PowerShift (2014–2017)', 'Sigma Ti-VCT', 2014, 2017, 'AUTOMATED', 'HIGH', 87, '/images/cars/new-fiesta-1-6-powershift-2015.jpg', 6.4,
    '⚠️ ATENÇÃO MÁXIMA ANTES DE COMPRAR: o preço muito abaixo da média na OLX tem motivo claro. Embora o New Fiesta seja excelente de dirigir e super equipado, o câmbio automatizado de dupla embreagem a seco PowerShift tem defeito crônico gravíssimo no módulo TCM, atuadores e kit de embreagem (reparos de R$ 6 mil a R$ 12 mil). Prefira a versão MANUAL.',
    '{"displacementCc":1596,"powerHp":128,"torqueKgfm":16.0,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":281}'::jsonb,
    '{"pros":["Dirigibilidade exemplar, ESP e assistente de rampa de série","Preço de compra muito baixo frente a hatches automáticos","Motor 1.6 Sigma Ti-VCT moderno e econômico"],"cons":["Câmbio PowerShift tem defeito crônico gravíssimo (TCM e embreagem)","Reparos de transmissão facilmente ultrapassam R$ 8 mil","Revenda extremamente difícil e desvalorização acentuada"]}'::jsonb,
    '{"urbanKmL":9.6,"highwayKmL":13.8,"notes":"O motor é ótimo — o risco crítico está concentrado na transmissão PowerShift."}'::jsonb,
    '["URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0049-0000-0000-000000000001', '33333333-3333-3333-3333-333333333349', 'Falha crônica do módulo TCM e dupla embreagem PowerShift', 'Trepidação forte nas saídas, perda de ré ou pane total da transmissão; garantia estendida da Ford já venceu na maioria das unidades.', 'CRITICAL', 0.92, 8500.00, 65),
('44444444-0049-0000-0000-000000000002', '33333333-3333-3333-3333-333333333349', 'Vazamento nos retentores do câmbio contaminando embreagens', 'Óleo de transmissão vaza sobre os discos a seco acelerando patinação e superaquecimento.', 'CRITICAL', 0.84, 5200.00, 41)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0049-0000-0000-000000000001', '33333333-3333-3333-3333-333333333349', 'CAMBIO', 'Testar saídas em rampa quente e escanear módulo TCM', 'Qualquer trepidação em 1ª/2ª, atraso na ré ou alerta "Transmissão superaquecida" é motivo imediato para desistir — considere a versão manual.', 'ESSENTIAL', 1),
('55555555-0049-0000-0000-000000000002', '33333333-3333-3333-3333-333333333349', 'CAMBIO', 'Exigir notas fiscais recentes de kit embreagem + garfos + TCM', 'Sem comprovação recente em oficina especializada, reserve de R$ 7 mil a R$ 10 mil no orçamento.', 'ESSENTIAL', 2),
('55555555-0049-0000-0000-000000000003', '33333333-3333-3333-3333-333333333349', 'MOTOR_VAZAMENTOS', 'Conferir correia dentada Sigma e arrefecimento', 'Verifique prazo de troca da correia e nível limpo do líquido de arrefecimento.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333349', 4600.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":215.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":205.00,"sampleSize":14,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":195.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":960.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Revisão parcial dupla embreagem / atuadores PowerShift","medianPriceBrl":2450.00,"sampleSize":11,"trustedBrands":["LuK","Ford Original"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":575.00,"sampleSize":15,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333349', '003382-0', 'dezembro de 2026', 2015, 37900.00, 31500.00, 35500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0049-0000-0000-000000000001', '33333333-3333-3333-3333-333333333349', 'Ex-proprietário', 'YouTube', 'https://www.youtube.com/watch?v=L25GVVlBseI', 5.8, 'O carro em si é maravilhoso de dirigir, mas o PowerShift me deu um prejuízo de R$ 9 mil e quase ninguém aceitou na troca.', 58, NOW() - INTERVAL '7 days'),
('66666666-0049-0000-0000-000000000002', '33333333-3333-3333-3333-333333333349', 'Ex-dono (82 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=New+Fiesta+PowerShift&restrict_sr=1', 6.2, 'Se gostou do New Fiesta, compre o MANUAL sem pensar duas vezes. O PowerShift é loteria cara.', 47, NOW() - INTERVAL '19 days'),
('66666666-0049-0000-0000-000000000003', '33333333-3333-3333-3333-333333333349', 'Dono há 2 anos', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.1, 'Tive que trocar o módulo TCM e os garfos. Depois ficou bom, mas não recomendo para quem quer paz.', 23, NOW() - INTERVAL '31 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0049-0000-0000-000000000001', '33333333-3333-3333-3333-333333333349', 'L25GVVlBseI', 'Carros do Xenão', 'Ford New Fiesta 1.6 SE Powershift 2014 - Jogar na Mega-Sena é mais seguro', 'Elogia chassi e equipamentos do New Fiesta, mas contraindica fortemente a versão PowerShift pelo altíssimo risco financeiro do câmbio.', 'CAUTELA', 1),
('77777777-0049-0000-0000-000000000002', '33333333-3333-3333-3333-333333333349', 'Q8VxZrcQ1vk', 'CÉSAR URNHANI', 'Transmissão PowerShift: entenda tudo antes de comprar!', 'Explica tecnicamente as falhas de vedação, superaquecimento e módulo TCM da caixa de dupla embreagem a seco.', 'CAUTELA', 2),
('77777777-0049-0000-0000-000000000003', '33333333-3333-3333-3333-333333333349', 'mMpBexZ7Wls', 'Meu Carro LifeStyle', 'O carro bom que o câmbio PowerShift prejudicou no Brasil', 'Reforça que o New Fiesta manual é ótimo negócio, mas o automatizado exige muita cautela.', 'CAUTELA', 3)
ON CONFLICT (id) DO NOTHING;

-- 50. Fiat Punto Essence 1.6 16V Dualogic (2013–2016) — ALERTA DE CÂMBIO AUTOMATIZADO
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333350', '22222222-2222-2222-2222-222222222239', 'punto-1-6-dualogic-2014', 'Punto Essence 1.6 16V Dualogic (2013–2016)', 'E.torQ', 2013, 2016, 'AUTOMATED', 'HIGH', 85, '/images/cars/punto-1-6-dualogic-2014.jpg', 6.8,
    '⚠️ CUIDADO COM O CÂMBIO AUTOMATIZADO: o Fiat Punto tem visual bonito, ótimo acabamento e motor 1.6 E.torQ confiável com corrente de comando, mas o câmbio robotizado Dualogic dá trancos nas trocas, tem manutenção cara no robô/acumulador de pressão e derruba a liquidez. Se quiser um Punto, vá de MANUAL.',
    '{"displacementCc":1598,"powerHp":117,"torqueKgfm":16.8,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":280}'::jsonb,
    '{"pros":["Motor 1.6 E.torQ durável com corrente de comando","Acabamento e visual acima dos populares da mesma época","Preço de entrada bem abaixo de automáticos convencionais"],"cons":["Câmbio automatizado Dualogic tem trancos e manutenção cara no robô","Muitas oficinas não sabem calibrar corretamente o sistema","Revenda difícil — versão manual é muito mais recomendada"]}'::jsonb,
    '{"urbanKmL":8.6,"highwayKmL":12.3,"notes":"Motor E.torQ gosta de giro mais alto na cidade."}'::jsonb,
    '["URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0050-0000-0000-000000000001', '33333333-3333-3333-3333-333333333350', 'Vazamento no robô hidráulico e acumulador do Dualogic', 'Perda de pressão faz o carro cair para Neutro no meio do trânsito e exige reparo especializado de R$ 3.500 a R$ 6.000.', 'CRITICAL', 0.86, 4800.00, 49),
('44444444-0050-0000-0000-000000000002', '33333333-3333-3333-3333-333333333350', 'Desgaste prematuro da embreagem e necessidade de calibração', 'Em trânsito pesado o robô queima embreagem mais rápido e exige leitura com scanner específico.', 'HIGH', 0.78, 2200.00, 34)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0050-0000-0000-000000000001', '33333333-3333-3333-3333-333333333350', 'CAMBIO', 'Ouvir bomba do robô ao abrir a porta e checar vazamentos', 'A bomba deve pressurizar por 4-6 segundos e desligar; se ficar ligando toda hora ou pingando óleo CS Speed, o robô precisa de reparo caro.', 'ESSENTIAL', 1),
('55555555-0050-0000-0000-000000000002', '33333333-3333-3333-3333-333333333350', 'CAMBIO', 'Avaliar trancos e testar em trânsito parado / rampa', 'Lembre-se que Dualogic não é automático convencional; considere fortemente a versão manual do Punto.', 'ESSENTIAL', 2),
('55555555-0050-0000-0000-000000000003', '33333333-3333-3333-3333-333333333350', 'MOTOR_VAZAMENTOS', 'Conferir arrefecimento e coxim inferior do motor E.torQ', 'Verifique aditivo limpo e ausência de vibração excessiva em marcha lenta.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333350', 4200.00, 'HIGH', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":205.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":195.00,"sampleSize":14,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":185.00,"sampleSize":17,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":920.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem + óleo/revisão robô Dualogic","medianPriceBrl":2150.00,"sampleSize":11,"trustedBrands":["LuK","Magneti Marelli","Tutela"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":545.00,"sampleSize":14,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333350', '001319-6', 'dezembro de 2026', 2014, 34500.00, 28900.00, 32500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0050-0000-0000-000000000001', '33333333-3333-3333-3333-333333333350', 'Ex-proprietário', 'YouTube', 'https://www.youtube.com/watch?v=TJkVT9HGIIg', 6.4, 'O Punto é lindo e super confortável, mas o robô do Dualogic me deixou parado na marginal e custou R$ 4.500 para revisar.', 44, NOW() - INTERVAL '10 days'),
('66666666-0050-0000-0000-000000000002', '33333333-3333-3333-3333-333333333350', 'Dono há 2 anos', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fiat+Punto+Dualogic&restrict_sr=1', 6.9, 'Só vale se achar muito barato e separar dinheiro para revisar o robô numa oficina que entenda de Dualogic.', 31, NOW() - INTERVAL '22 days'),
('66666666-0050-0000-0000-000000000003', '33333333-3333-3333-3333-333333333350', 'Ex-dono', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 7.0, 'Troquei por um Punto manual e foi da água para o vinho. Motor 1.6 E.torQ é ótimo.', 20, NOW() - INTERVAL '35 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0050-0000-0000-000000000001', '33333333-3333-3333-3333-333333333350', 'TJkVT9HGIIg', 'Carros do Xenão', 'Câmbio Dualogic da FIAT é bom? Problemas crônicos e cuidados!', 'Detalha os pontos fracos do câmbio robotizado, custos de manutenção do robô e por que o comprador leigo deve preferir o manual.', 'CAUTELA', 1),
('77777777-0050-0000-0000-000000000002', '33333333-3333-3333-3333-333333333350', '6dLagA3RfrM', 'Marcos Camargo - autos tv', 'FIAT PUNTO DUALOGIC É BOA COMPRA DE USADO? Problemas no 1.6 E.torQ', 'Separa claramente o excelente motor 1.6 E.torQ dos cuidados caros exigidos pela transmissão automatizada.', 'CAUTELA', 2),
('77777777-0050-0000-0000-000000000003', '33333333-3333-3333-3333-333333333350', 'NQcJ7iT8dy0', 'Dicas automotivas HIGH TORQUE', 'Câmbio Dualogic - Manutenção e segredos de oficina', 'Visão técnica de oficina especializada sobre acumulador de pressão, óleo CS Speed e diagnóstico pré-compra.', 'CAUTELA', 3)
ON CONFLICT (id) DO NOTHING;

-- 51. Volkswagen Up! Move 1.0 TSI Turbo (2016–2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333351', '22222222-2222-2222-2222-222222222240', 'up-1-0-tsi-2018', 'Up! Move 1.0 12V TSI Turbo (2016–2019)', 'EA211 TSI', 2016, 2019, 'MANUAL', 'MEDIUM', 95, '/images/cars/up-1-0-tsi-2018.jpg', 9.0,
    'Fenômeno cult nos usados: une segurança 5 estrelas no Latin NCAP, consumo recorde de até 17 km/L na estrada e desempenho surpreendente do motor 1.0 turbo com injeção direta. Atenção obrigatória a exemplares mexidos/reprogramados ("Stage"), qualidade do combustível (bicos injetores) e preço elevado na OLX.',
    '{"displacementCc":999,"powerHp":105,"torqueKgfm":16.8,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":285}'::jsonb,
    '{"pros":["Combinação única de consumo recorde e desempenho turbo","Nota máxima de segurança estrutural para um subcompacto","Câmbio MQ200 preciso e altíssima valorização"],"cons":["Preço inflacionado no mercado de usados","Injeção direta exige combustível bom e manutenção mais cara que aspirado","Espaço traseiro apertado (4 lugares em 2019+) e muitos carros mexidos"]}'::jsonb,
    '{"urbanKmL":12.8,"highwayKmL":16.9,"notes":"Referência absoluta de consumo aliado a ótimo torque turbo."}'::jsonb,
    '["URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0051-0000-0000-000000000001', '33333333-3333-3333-3333-333333333351', 'Entupimento de bicos de injeção direta e bomba de alta', 'Sensível a combustível adulterado; bicos injetores e velas de irídio custam bem mais caro que em motores 1.0 aspirados.', 'HIGH', 0.65, 2400.00, 29),
('44444444-0051-0000-0000-000000000002', '33333333-3333-3333-3333-333333333351', 'Vazamento na bomba d''água e histórico de remap/Stage', 'Carcaça plástica da bomba d''água pode vazar; unidades reprogramadas sofrem desgaste precoce de turbina e embreagem.', 'HIGH', 0.60, 1450.00, 25)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0051-0000-0000-000000000001', '33333333-3333-3333-3333-333333333351', 'MOTOR_VAZAMENTOS', 'Investigar se o carro é original (fugir de remap/Stage)', 'Procure sinais de escape mexido, filtro esportivo, parafusos da turbina mexidos ou desgaste anormal da embreagem.', 'ESSENTIAL', 1),
('55555555-0051-0000-0000-000000000002', '33333333-3333-3333-3333-333333333351', 'MOTOR_VAZAMENTOS', 'Ouvir partida a frio e checar bicos / bomba d''água', 'Avalie falhas em marcha lenta, histórico de troca de velas e resíduos de vazamento na bomba d''água.', 'ESSENTIAL', 2),
('55555555-0051-0000-0000-000000000003', '33333333-3333-3333-3333-333333333351', 'CARROCERIA_DOC', 'Confirmar histórico de revisões e laudo cautelar', 'Up! TSI original bem cuidado tem alta procura; exija manual e notas de óleo VW 508.88 / 502.00.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333351', 3400.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":220.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","Hengst"]},{"partCategory":"VELAS","partName":"Jogo 3 velas Iridium TSI","medianPriceBrl":340.00,"sampleSize":15,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":190.00,"sampleSize":19,"trustedBrands":["TRW","Bosch","Cobreq"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":890.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo TSI","medianPriceBrl":1080.00,"sampleSize":12,"trustedBrands":["LuK","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada EA211 TSI + tensor","medianPriceBrl":680.00,"sampleSize":15,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333351', '005431-3', 'dezembro de 2026', 2018, 54900.00, 48300.00, 52700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0051-0000-0000-000000000001', '33333333-3333-3333-3333-333333333351', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=NmU0D4FVpRM', 9.2, 'Faço 17 km/L na estrada e anda junto com carro 2.0 nas retomadas. Difícil achar substituto à altura.', 54, NOW() - INTERVAL '6 days'),
('66666666-0051-0000-0000-000000000002', '33333333-3333-3333-3333-333333333351', 'Dono há 2 anos (71 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Volkswagen+Up+TSI&restrict_sr=1', 8.9, 'Carro incrível, mas manutenção de injeção direta não é preço de Gol 1.0. Abasteço só em posto confiável.', 38, NOW() - INTERVAL '17 days'),
('66666666-0051-0000-0000-000000000003', '33333333-3333-3333-3333-333333333351', 'Uso diário e estrada', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.8, 'Pequeno por fora, super seguro e muito divertido de dirigir. Só o preço usado que é salgado.', 24, NOW() - INTERVAL '29 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0051-0000-0000-000000000001', '33333333-3333-3333-3333-333333333351', 'NmU0D4FVpRM', 'Opinião Sincera', 'VW up! TSI: É o melhor carro turbo barato? Problemas, consumo e preço', 'Confirma o excelente equilíbrio entre economia absurda, desempenho e segurança, alertando para evitar exemplares modificados.', 'RECOMENDADO', 1),
('77777777-0051-0000-0000-000000000002', '33333333-3333-3333-3333-333333333351', 'tBNaUX32X8c', 'Meu Carro LifeStyle', 'VW UP TSI - Cobiçado, econômico e anda bem! Mas o preço...', 'Elogia o conjunto mecânico e valorização recorde, ponderando o preço elevado frente a hatches maiores.', 'RECOMENDADO', 2),
('77777777-0051-0000-0000-000000000003', '33333333-3333-3333-3333-333333333351', 'YjudXeZ1Gp4', 'Rafa No Toque', 'Up TSI depois de 1 ano: custos, problemas e experiência real!', 'Detalha custos reais de manutenção preventiva, seguro e consumo no dia a dia.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;
