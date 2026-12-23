-- New vehicle models (reuses Gol ...2205, Onix ...2202, HB20 ...2204; skips Sandero ...2222)
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222220', '11111111-1111-1111-1111-111111111106', 'Mobi',   'mobi',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222221', '11111111-1111-1111-1111-111111111111', 'Kwid',   'kwid',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222223', '11111111-1111-1111-1111-111111111105', 'Voyage', 'voyage', 'SEDA_COMPACTO'),
('22222222-2222-2222-2222-222222222224', '11111111-1111-1111-1111-111111111106', 'Cronos', 'cronos', 'SEDA_COMPACTO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 21. Volkswagen Gol Trendline 1.0 8V EA111 (2013–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333321', '22222222-2222-2222-2222-222222222205', 'gol-1-0-ea111-2014', 'Gol Trendline 1.0 8V EA111 (2013–2016)', 'EA111', 2013, 2016, 'MANUAL', 'LOW', 97, '/images/cars/gol-1-0-ea111-2014.jpg', 7.8,
    'Um dos carros mais anunciados na OLX. Donos elogiam liquidez imediata, câmbio MQ200 preciso e peças baratas em qualquer oficina. Por outro lado, o motor 1.0 EA111 é famoso por tuchos batendo, risco de borra se negligenciado e desempenho fraco com ar ligado.',
    '{"displacementCc":999,"powerHp":76,"torqueKgfm":10.6,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":285}'::jsonb,
    '{"pros":["Liquidez imediata e peças muito baratas","Câmbio manual MQ200 excelente","Baixo valor de entrada para primeiro carro"],"cons":["Motor EA111 exige óleo rigorosamente correto (5W40)","Desempenho muito modesto em subidas","Histórico comum de uso severo ou frota"]}'::jsonb,
    '{"urbanKmL":9.6,"highwayKmL":13.1,"notes":"Média real com gasolina; sofre um pouco mais com etanol."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0021-0000-0000-000000000001', '33333333-3333-3333-3333-333333333321', 'Borra de óleo e desgaste de tuchos/comando (EA111)', 'Trocas atrasadas ou óleo fora da especificação VW 502.00 geram perda de lubrificação na parte alta e batida metálica em frio.', 'CRITICAL', 0.84, 2800.00, 41),
('44444444-0021-0000-0000-000000000002', '33333333-3333-3333-3333-333333333321', 'Vazamento na carcaça plástica da válvula termostática', 'Peça resseca com calor e deixa escapar líquido de arrefecimento silenciosamente, levando a superaquecimento.', 'HIGH', 0.72, 520.00, 29)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0021-0000-0000-000000000001', '33333333-3333-3333-3333-333333333321', 'MOTOR_VAZAMENTOS', 'Dar partida a frio e ouvir tuchos e comando', 'Abra o capô e ligue o motor frio; ruído metálico persistente por mais de alguns segundos é alerta grave no EA111.', 'ESSENTIAL', 1),
('55555555-0021-0000-0000-000000000002', '33333333-3333-3333-3333-333333333321', 'MOTOR_VAZAMENTOS', 'Conferir tampa de óleo e reservatório de arrefecimento', 'Procure crosta escura na tampa de óleo (indício de borra) e líquido enferrujado no reservatório.', 'ESSENTIAL', 2),
('55555555-0021-0000-0000-000000000003', '33333333-3333-3333-3333-333333333321', 'CARROCERIA_DOC', 'Investigar histórico de frota e quilometragem', 'Compare desgaste de volante, pedais e bancos; confira lacres e notas de revisão.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333321', 2440.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":155.00,"sampleSize":24,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":130.00,"sampleSize":22,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":140.00,"sampleSize":25,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":690.00,"sampleSize":18,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":890.00,"sampleSize":16,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":435.00,"sampleSize":21,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333321', '005348-1', 'dezembro de 2026', 2014, 34900.00, 30700.00, 33500.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0021-0000-0000-000000000001', '33333333-3333-3333-3333-333333333321', 'Dono há 4 anos', 'YouTube', 8.0, 'Se achar um bem cuidado com óleo 5W40 trocado a cada 6 meses, é super barato de manter e vende em uma semana.', 36, NOW() - INTERVAL '9 days'),
('66666666-0021-0000-0000-000000000002', '33333333-3333-3333-3333-333333333321', 'Ex-proprietário (105 mil km)', 'Reddit r/carros', 7.4, 'O antigo dono negligenciou o arrefecimento e tive que trocar carcaça termostática e fazer limpeza do sistema. Motor é honesto mas não perdoa desleixo.', 28, NOW() - INTERVAL '19 days'),
('66666666-0021-0000-0000-000000000003', '33333333-3333-3333-3333-333333333321', 'Primeiro carro', 'Opinião de Donos', 7.9, 'Peça barata em qualquer cidade e câmbio muito gostoso de engatar. Só falta força na estrada com ar ligado.', 17, NOW() - INTERVAL '33 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0021-0000-0000-000000000001', '33333333-3333-3333-3333-333333333321', 'BXSZLRdsFNM', 'Bate-papo automotivo', 'VOLKSWAGEN GOL G6 1.0 EA111 | AVALIAÇÃO em DETALHES', 'Mostra por que o Gol 1.0 G6 continua muito procurado nos usados e detalha os cuidados obrigatórios com lubrificação e arrefecimento do EA111.', 'COM_RESSALVAS', 1),
('77777777-0021-0000-0000-000000000002', '33333333-3333-3333-3333-333333333321', 'HEopnlUqIwQ', 'Explore Carros', 'TEST DRIVE VOLKSWAGEN GOL G6 TREND 1.0 FLEX 2014 - O MOTOR MAIS POLÊMICO DA VW!', 'Explica a fama polêmica do motor EA111, ressaltando que exemplares com histórico limpo ainda são compra acessível e de fácil revenda.', 'COM_RESSALVAS', 2),
('77777777-0021-0000-0000-000000000003', '33333333-3333-3333-3333-333333333321', '3WeA0e1ICpQ', 'Igor Salviano', 'GOL G6 1.0 2014 - AVALIAÇÃO COMPLETA COM DICAS', 'Traz checklist prático para avaliar um Gol 1.0 na faixa dos R$ 35 mil, destacando câmbio preciso, acabamento simples e revisão pré-compra.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 22. Volkswagen Gol 1.0 12V MPI EA211 (2017–2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333322', '22222222-2222-2222-2222-222222222205', 'gol-1-0-ea211-2020', 'Gol 1.0 12V MPI EA211 (2017–2022)', 'EA211', 2017, 2022, 'MANUAL', 'LOW', 99, '/images/cars/gol-1-0-ea211-2020.jpg', 8.7,
    'Evolução gigante frente ao EA111! O motor 3 cilindros EA211 é muito mais econômico, moderno e eliminou o crônico de borra/tuchos. Um dos seminovos mais vendidos da OLX e frotas; exige atenção à bomba d''água plástica e a unidades muito rodadas em aplicativo.',
    '{"displacementCc":999,"powerHp":84,"torqueKgfm":10.4,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":285}'::jsonb,
    '{"pros":["Motor EA211 3 cilindros muito econômico e robusto","Eliminou os problemas crônicos de lubrificação do EA111","Câmbio manual MQ200 referência e liquidez altíssima"],"cons":["Acabamento simples e espaço traseiro apertado","Grande oferta de unidades ex-locadora/app","Bomba d''água plástica exige checagem periódica"]}'::jsonb,
    '{"urbanKmL":11.3,"highwayKmL":14.9,"notes":"Média real com gasolina — um dos 1.0 mais econômicos do país."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0022-0000-0000-000000000001', '33333333-3333-3333-3333-333333333322', 'Vazamento na carcaça da bomba d''água EA211', 'Microvazamentos no corpo plástico da bomba d''água podem aparecer após alta quilometragem ou sem aditivo G12/G13.', 'HIGH', 0.61, 1180.00, 23),
('44444444-0022-0000-0000-000000000002', '33333333-3333-3333-3333-333333333322', 'Desgaste precoce de coxins e embreagem (uso severo)', 'A maior parte dos exemplares de app exige troca de coxim inferior e revisão de embreagem antes dos 90 mil km.', 'MEDIUM', 0.57, 980.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0022-0000-0000-000000000001', '33333333-3333-3333-3333-333333333322', 'MOTOR_VAZAMENTOS', 'Checar nível de arrefecimento e região da bomba d''água', 'Procure marcas rosadas secas ao lado do bloco e peça histórico da troca da correia dentada EA211.', 'ESSENTIAL', 1),
('55555555-0022-0000-0000-000000000002', '33333333-3333-3333-3333-333333333322', 'CARROCERIA_DOC', 'Validar procedência (evitar ex-locadora maquiado)', 'Confira placa, manual carimbado, cautelar e desgaste real de volante/bancos em relação ao hodômetro.', 'ESSENTIAL', 2),
('55555555-0022-0000-0000-000000000003', '33333333-3333-3333-3333-333333333322', 'CAMBIO', 'Testar ponto da embreagem e engates da ré', 'Certifique-se de que o pedal não está duro ou alto e que o câmbio MQ200 engata seco sem arranhar.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333322', 2800.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":185.00,"sampleSize":22,"trustedBrands":["Mann","Mahle","Hengst"]},{"partCategory":"VELAS","partName":"Jogo 3 velas de ignição","medianPriceBrl":175.00,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":165.00,"sampleSize":22,"trustedBrands":["TRW","Bosch","Cobreq"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":770.00,"sampleSize":15,"trustedBrands":["Cofap","Monroe","Nakata"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":960.00,"sampleSize":14,"trustedBrands":["LuK","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":545.00,"sampleSize":17,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333322', '005471-2', 'dezembro de 2026', 2020, 48900.00, 43000.00, 46900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0022-0000-0000-000000000001', '33333333-3333-3333-3333-333333333322', 'Dono há 3 anos', 'YouTube', 8.9, 'Faço 15 km/L na estrada tranquilamente. Diferença absurda pro Gol EA111 antigo, muito mais econômico e confiável.', 45, NOW() - INTERVAL '6 days'),
('66666666-0022-0000-0000-000000000002', '33333333-3333-3333-3333-333333333322', 'Motorista (140 mil km)', 'Reddit r/carros', 8.6, 'Motor aguenta muita quilometragem sem abrir bico. O segredo é manter o aditivo do radiador e óleo dentro da especificação.', 31, NOW() - INTERVAL '18 days'),
('66666666-0022-0000-0000-000000000003', '33333333-3333-3333-3333-333333333322', 'Primeiro carro', 'Opinião de Donos', 8.6, 'Carro sem frescura, barato de manter e fácil de revender. Só precisa garimpar bem porque tem muito ex-locadora na OLX.', 21, NOW() - INTERVAL '29 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0022-0000-0000-000000000001', '33333333-3333-3333-3333-333333333322', 'SMYdR-akcio', 'Meu Carro LifeStyle', 'NOVO VW GOL 1.0 MPI - AINDA VALE a PENA COMPRAR? (Avaliação)', 'Elogia a enorme evolução do motor 3 cilindros EA211 em consumo e confiabilidade, destacando o Gol MPI como compra racional entre os seminovos.', 'RECOMENDADO', 1),
('77777777-0022-0000-0000-000000000002', '33333333-3333-3333-3333-333333333322', 'fAhuKJC6X9w', 'Explore Carros', 'TEST DRIVE VW GOL MPI 1.0 FLEX 2021 - ESSE NOVO MOTOR FICOU BOM?', 'Confirma agilidade urbana superior ao antigo 4 cilindros e economia exemplar, apontando o projeto antigo e acabamento simples como pontos fracos.', 'RECOMENDADO', 2),
('77777777-0022-0000-0000-000000000003', '33333333-3333-3333-3333-333333333322', 'mRQqDZYbhBE', 'Auto Carros', 'GOL 1.0 MPI EA211 COM MAIS DE 200.000 KM', 'Prova prática de durabilidade do EA211 acima dos 200 mil km quando mantido com óleo correto e aditivo em dia.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 23. Chevrolet Onix LT 1.0 12V Aspirado (2020–2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333323', '22222222-2222-2222-2222-222222222202', 'onix-1-0-css-prime-2021', 'Onix LT 1.0 12V Aspirado (2020–2022)', 'CSS Prime', 2020, 2022, 'MANUAL', 'MEDIUM', 98, '/images/cars/onix-1-0-css-prime-2021.jpg', 8.4,
    'Líder absoluto de anúncios seminovos na OLX. Deu salto enorme em segurança (6 airbags e nota 5 estrelas no Latin NCAP) e economia. O grande ponto de atenção antes de comprar é a correia dentada banhada a óleo, que exige comprovação do óleo 5W30 Dexos1 Gen2/3.',
    '{"displacementCc":999,"powerHp":82,"torqueKgfm":10.6,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":275}'::jsonb,
    '{"pros":["6 airbags e controle de estabilidade de série","Economia de combustível excelente na cidade e estrada","Plataforma moderna com ótimo conforto de rodagem"],"cons":["Correia dentada banhada a óleo exige rigor absoluto","Troca preventiva da correia custa caro","Muita oferta ex-locadora exigindo filtro na compra"]}'::jsonb,
    '{"urbanKmL":11.8,"highwayKmL":15.4,"notes":"Um dos hatches aspirados mais econômicos do Brasil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0023-0000-0000-000000000001', '33333333-3333-3333-3333-333333333323', 'Esfarelamento da correia banhada a óleo', 'Uso de óleo fora da norma GM Dexos1 entope o pescador de óleo e pode travar o motor se a preventiva não for respeitada.', 'CRITICAL', 0.75, 4200.00, 38),
('44444444-0023-0000-0000-000000000002', '33333333-3333-3333-3333-333333333323', 'Falha na bomba de vácuo e ruídos de freio', 'Unidades de início de produção apresentaram desgaste em componentes de vácuo e chiados prematuros nas pastilhas.', 'MEDIUM', 0.56, 890.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0023-0000-0000-000000000001', '33333333-3333-3333-3333-333333333323', 'MOTOR_VAZAMENTOS', 'Exigir notas de óleo Dexos1 correto', 'Sem comprovação de trocas no prazo com 5W30 Dexos1, separe orçamento imediato para inspecionar e trocar a correia banhada a óleo.', 'ESSENTIAL', 1),
('55555555-0023-0000-0000-000000000002', '33333333-3333-3333-3333-333333333323', 'CARROCERIA_DOC', 'Conferir laudo cautelar e uso em locadora', 'Cheque histórico de propriedade, pintura de para-choques e desgaste compatível com o painel.', 'ESSENTIAL', 2),
('55555555-0023-0000-0000-000000000003', '33333333-3333-3333-3333-333333333323', 'ELETRICA', 'Testar MyLink, câmera de ré e alertas de airbag', 'Confirme ausência de luzes no painel e teste espelhamento e ar-condicionado.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333323', 3330.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.00,"sampleSize":20,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 3 velas de ignição","medianPriceBrl":190.00,"sampleSize":16,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":175.00,"sampleSize":19,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":840.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1040.00,"sampleSize":11,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia banhada a óleo + retentores","medianPriceBrl":890.00,"sampleSize":12,"trustedBrands":["ACDelco","Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333323', '004507-1', 'dezembro de 2026', 2021, 61900.00, 54500.00, 59400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0023-0000-0000-000000000001', '33333333-3333-3333-3333-333333333323', 'Dono há 3 anos', 'YouTube', 8.7, 'Imbatível em economia e segurança na faixa de 60 mil. Só faço troca de óleo rigorosamente na concessionária para ficar tranquilo com a correia.', 39, NOW() - INTERVAL '8 days'),
('66666666-0023-0000-0000-000000000002', '33333333-3333-3333-3333-333333333323', 'Dono há 2 anos (52 mil km)', 'Reddit r/carros', 8.0, 'Carro muito bom de dirigir, macio e conectado. Mas jamais compre sem histórico de óleo comprovado.', 32, NOW() - INTERVAL '20 days'),
('66666666-0023-0000-0000-000000000003', '33333333-3333-3333-3333-333333333323', 'Uso urbano', 'Opinião de Donos', 8.5, 'Faço quase 12 km/L na cidade com ar ligado e me sinto muito mais seguro pelos 6 airbags.', 19, NOW() - INTERVAL '34 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0023-0000-0000-000000000001', '33333333-3333-3333-3333-333333333323', 'QUt4LqXUKiE', 'Carros do Xenão', 'Onix LT 1.0 2020 - Avaliação sincera da nova geração', 'Reconhece o enorme salto de segurança e consumo da geração CSS Prime, alertando diretamente sobre o cuidado com a correia banhada a óleo.', 'COM_RESSALVAS', 1),
('77777777-0023-0000-0000-000000000002', '33333333-3333-3333-3333-333333333323', 'daHgDwJ8ykI', 'Marcos Camargo - autos tv', 'ONIX LT 1.0 ASPIRADO 2020: review completo, consumo e avaliação', 'Destaca conforto, conectividade e economia exemplar como trunfos do mais vendido do Brasil, recomendando revisar histórico antes de fechar.', 'RECOMENDADO', 2),
('77777777-0023-0000-0000-000000000003', '33333333-3333-3333-3333-333333333323', 'j10OQuShgUw', 'Carros do Alexandre', 'Chevrolet ONIX 1.0 LT 2020: consumo, prós, contras e concorrentes', 'Detalha prós (segurança, consumo e revenda) e contras (correia banhada a óleo e porta-malas compacto) para quem busca seminovo.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 24. Fiat Mobi Like 1.0 8V Fire (2018–2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333324', '22222222-2222-2222-2222-222222222220', 'mobi-1-0-fire-2020', 'Mobi Like 1.0 8V Fire (2018–2022)', 'Fire Evo', 2018, 2022, 'MANUAL', 'LOW', 93, '/images/cars/mobi-1-0-fire-2020.jpg', 8.0,
    'Um dos seminovos mais baratos e fáceis de achar na OLX. Ideal para cidade e estacionamento apertado, com motor Fire Evo ultra confiável e cesta de peças mínima. Críticas óbvias para o banco traseiro apertado, porta-malas de 235L e desempenho limitado na estrada.',
    '{"displacementCc":999,"powerHp":75,"torqueKgfm":9.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":235}'::jsonb,
    '{"pros":["Uma das manutenções mais baratas do Brasil","Motor Fire Evo consagrado e super resistente","Fácil de estacionar em qualquer vaga urbana"],"cons":["Espaço traseiro muito apertado e porta-malas de 235L","Acabamento espartano e isolamento acústico fraco","Pouco conforto e segurança para viagens longas"]}'::jsonb,
    '{"urbanKmL":10.9,"highwayKmL":13.6,"notes":"Excelente para uso estritamente urbano."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0024-0000-0000-000000000001', '33333333-3333-3333-3333-333333333324', 'Ruídos internos na tampa traseira de vidro', 'Desalinhamento dos batentes e amortecedores da tampa traseira gera estalos constantes em pisos ruins.', 'LOW', 0.68, 260.00, 18),
('44444444-0024-0000-0000-000000000002', '33333333-3333-3333-3333-333333333324', 'Vazamento na tampa de válvulas Fire Evo', 'Junta resseca com o tempo deixando melar óleo na lateral do motor; correção barata e rápida.', 'LOW', 0.64, 240.00, 20)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0024-0000-0000-000000000001', '33333333-3333-3333-3333-333333333324', 'MOTOR_VAZAMENTOS', 'Checar tampa de válvulas e prazo da correia dentada', 'Observe marcas de óleo no motor Fire e confirme quando a correia dentada foi trocada.', 'ESSENTIAL', 1),
('55555555-0024-0000-0000-000000000002', '33333333-3333-3333-3333-333333333324', 'CARROCERIA_DOC', 'Inspecionar alinhamento da tampa traseira de vidro', 'Abra e feche o porta-malas conferindo amortecedores, vedação e ausência de trincas.', 'ESSENTIAL', 2),
('55555555-0024-0000-0000-000000000003', '33333333-3333-3333-3333-333333333324', 'SUSPENSAO_FREIOS', 'Confirmar procedência (muitos exemplares ex-locadora)', 'Compare desgaste de pneus e suspensão em lombadas e verifique laudo cautelar.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333324', 2270.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":145.00,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":125.00,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":135.00,"sampleSize":21,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":650.00,"sampleSize":15,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":820.00,"sampleSize":13,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":395.00,"sampleSize":17,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333324', '001461-3', 'dezembro de 2026', 2020, 44200.00, 38900.00, 42400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0024-0000-0000-000000000001', '33333333-3333-3333-3333-333333333324', 'Dono há 3 anos', 'YouTube', 8.2, 'Para andar sozinho ou em casal na cidade é ótimo: não quebra, estaciona em qualquer canto e peça é preço de banana.', 29, NOW() - INTERVAL '11 days'),
('66666666-0024-0000-0000-000000000002', '33333333-3333-3333-3333-333333333324', 'Primeiro carro', 'Reddit r/carros', 7.8, 'Muito simples e o porta-malas mal cabe compra do mês, mas me tirou do ônibus com custo mínimo de manutenção.', 21, NOW() - INTERVAL '23 days'),
('66666666-0024-0000-0000-000000000003', '33333333-3333-3333-3333-333333333324', 'Uso urbano', 'Opinião de Donos', 8.0, 'Motor Fire aguenta desaforo. Só não recomendo para quem viaja sempre em família.', 14, NOW() - INTERVAL '36 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0024-0000-0000-000000000001', '33333333-3333-3333-3333-333333333324', 'TorkcSrbSS4', 'Explore Carros', 'AVALIAÇÃO COMPLETA FIAT MOBI LIKE 1.0 FLEX 2020 - PRÓS E CONTRAS', 'Mostra que o Mobi Like cumpre bem a proposta urbana de baixo custo, com destaque para confiabilidade do motor Fire e limitação severa de espaço.', 'RECOMENDADO', 1),
('77777777-0024-0000-0000-000000000002', '33333333-3333-3333-3333-333333333324', '_SRT-0GppLo', 'No Limite Automotivo', 'AVALIAÇÃO FIAT MOBI 1.0 LIKE 2020', 'Apresenta consumo real, agilidade no trânsito e dicas práticas de compra para quem busca um seminovo econômico na faixa dos R$ 44 mil.', 'RECOMENDADO', 2),
('77777777-0024-0000-0000-000000000003', '33333333-3333-3333-3333-333333333324', '82voU4oGkLc', 'CANAL MOTORS NEWS', 'MOBI LIKE 2020 - O QUE MUDOU?', 'Detalha equipamentos, acabamento simples e robustez mecânica, recomendando para uso individual ou como segundo carro da casa.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 25. Renault Kwid Zen 1.0 12V SCe (2018–2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333325', '22222222-2222-2222-2222-222222222221', 'kwid-1-0-sce-2020', 'Kwid Zen 1.0 12V SCe (2018–2022)', 'B4D', 2018, 2022, 'MANUAL', 'LOW', 94, '/images/cars/kwid-1-0-sce-2020.jpg', 7.5,
    'Um dos campeões de volume na OLX pelo preço acessível e consumo recorde na cidade. Donos adoram pagar pouco no posto e encarar buracos graças ao vão livre alto; porém reclamam de folgas em coluna de direção, coxins, estabilidade em vento lateral e acabamento muito simples.',
    '{"displacementCc":999,"powerHp":70,"torqueKgfm":9.8,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":290}'::jsonb,
    '{"pros":["Consumo recorde de combustível na cidade","Boa altura do solo e porta-malas maior que o Mobi (290L)","Corrente de comando e cesta de peças barata"],"cons":["Acabamento muito frágil e estabilidade modesta na estrada","Relatos recorrentes de folga em coluna de direção e freios","Conforto limitado para quatro adultos"]}'::jsonb,
    '{"urbanKmL":12.1,"highwayKmL":14.7,"notes":"Um dos carros flex aspirados mais econômicos vendidos no Brasil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0025-0000-0000-000000000001', '33333333-3333-3333-3333-333333333325', 'Folga na coluna de direção e desgaste de freios', 'Estalos ao esterçar e empenamento precoce de discos dianteiros aparecem com frequência nos primeiros anos.', 'HIGH', 0.74, 920.00, 32),
('44444444-0025-0000-0000-000000000002', '33333333-3333-3333-3333-333333333325', 'Quebra do coxim inferior e barulhos de suspensão', 'Vibração do 3 cilindros aliada a pisos ruins provoca desgaste rápido dos coxins e trincas em suportes plásticos.', 'MEDIUM', 0.69, 460.00, 25)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0025-0000-0000-000000000001', '33333333-3333-3333-3333-333333333325', 'SUSPENSAO_FREIOS', 'Testar direção e frenagem em baixa/média velocidade', 'Busque estalos ao virar o volante parado e trepidação no pedal de freio (discos empenados).', 'ESSENTIAL', 1),
('55555555-0025-0000-0000-000000000002', '33333333-3333-3333-3333-333333333325', 'MOTOR_VAZAMENTOS', 'Checar vibração do coxim inferior e recalls', 'Consulte o chassi para confirmar recalls de freios/cinto/combustível e observe vibração exagerada na marcha lenta.', 'ESSENTIAL', 2),
('55555555-0025-0000-0000-000000000003', '33333333-3333-3333-3333-333333333325', 'CARROCERIA_DOC', 'Avaliar procedência e sinais de uso severo em app', 'Kwid é muito usado em locadoras e entregas; cheque laudo cautelar e desgaste interno.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333325', 2350.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":155.00,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 3 velas de ignição","medianPriceBrl":145.00,"sampleSize":16,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":145.00,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":680.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":840.00,"sampleSize":12,"trustedBrands":["LuK","Valeo","Sachs"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":385.00,"sampleSize":14,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333325', '025266-2', 'dezembro de 2026', 2020, 41800.00, 36800.00, 40100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0025-0000-0000-000000000001', '33333333-3333-3333-3333-333333333325', 'Dono há 2 anos', 'YouTube', 7.8, 'Economia absurda: abasteço uma vez no mês para rodar na cidade. Só não é carro feito para viajar correndo na estrada.', 33, NOW() - INTERVAL '12 days'),
('66666666-0025-0000-0000-000000000002', '33333333-3333-3333-3333-333333333325', 'Ex-proprietário (65 mil km)', 'Reddit r/carros', 7.1, 'Troquei discos dianteiros e coxim cedo. O carro entrega o mínimo pelo menor preço possível, então compre sabendo do foco urbano.', 26, NOW() - INTERVAL '25 days'),
('66666666-0025-0000-0000-000000000003', '33333333-3333-3333-3333-333333333325', 'Primeiro carro', 'Opinião de Donos', 7.6, 'Altura do solo ajuda demais nas ruas ruins e o porta-malas é surpreendentemente bom pro tamanho dele.', 16, NOW() - INTERVAL '39 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0025-0000-0000-000000000001', '33333333-3333-3333-3333-333333333325', 'YQhC2pL9deM', 'Meu Carro LifeStyle', 'RENAULT KWID 1.0 ZEN - É MESMO RUIM como MUITA GENTE FALA?', 'Avaliação equilibrada mostrando que, apesar das limitações de acabamento e estrada, o Kwid entrega consumo recorde e custo baixo para uso urbano.', 'COM_RESSALVAS', 1),
('77777777-0025-0000-0000-000000000002', '33333333-3333-3333-3333-333333333325', 'rkY6ZA_qIYE', 'Carros do Xenão', 'Renault Kwid Intense 2020 - O mais ECONÔMICO e PROBLEMÁTICO da categoria', 'Enfatiza a economia inigualável e aponta os problemas crônicos que exigem cuidado redobrado na compra de um usado.', 'COM_RESSALVAS', 2),
('77777777-0025-0000-0000-000000000003', '33333333-3333-3333-3333-333333333325', '3WvDdYxibFA', 'Explore Carros', 'RENAULT KWID ZEN 1.0 FLEX 2020 - VALE A PENA COMO SEMINOVO?', 'Resume prós (consumo, porta-malas e preço de compra) e contras (acabamento simples e estabilidade rodoviária) para quem avalia na OLX.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 26. Volkswagen Voyage 1.6 8V MSI (2017–2021)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333326', '22222222-2222-2222-2222-222222222223', 'voyage-1-6-msi-2019', 'Voyage 1.6 8V MSI (2017–2021)', 'EA111', 2017, 2021, 'MANUAL', 'LOW', 91, '/images/cars/voyage-1-6-msi-2019.jpg', 8.3,
    'Sedã de trabalho e família muito presente na OLX. Donos valorizam porta-malas de 480L, agilidade do 1.6 e câmbio MQ200 preciso. Atenção aos pontos conhecidos da família EA111 (arrefecimento e troca rigorosa de óleo) e grande oferta de ex-táxi ou aplicativo.',
    '{"displacementCc":1598,"powerHp":104,"torqueKgfm":15.6,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":480}'::jsonb,
    '{"pros":["Porta-malas grande de 480L para família ou trabalho","Motor 1.6 ágil e manutenção muito barata","Excelente liquidez e facilidade de peças"],"cons":["Projeto antigo com espaço traseiro justo","Família EA111 exige cuidado com óleo e arrefecimento","Alto índice de unidades ex-app/locadora"]}'::jsonb,
    '{"urbanKmL":9.4,"highwayKmL":13.4,"notes":"Média real com gasolina em uso misto."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0026-0000-0000-000000000001', '33333333-3333-3333-3333-333333333326', 'Vazamento na válvula termostática e reservatório', 'Peças plásticas do sistema de arrefecimento ressecam e geram superaquecimento se não houver troca preventiva.', 'HIGH', 0.70, 560.00, 26),
('44444444-0026-0000-0000-000000000002', '33333333-3333-3333-3333-333333333326', 'Batida de tuchos por óleo fora de especificação', 'Negligência na troca de óleo gera borra e ruído na parte superior do motor EA111 1.6.', 'HIGH', 0.64, 2100.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0026-0000-0000-000000000001', '33333333-3333-3333-3333-333333333326', 'MOTOR_VAZAMENTOS', 'Ouvir partida a frio e conferir arrefecimento', 'Avalie ausência de barulho de tuchos, cor do líquido de arrefecimento e estado da carcaça termostática.', 'ESSENTIAL', 1),
('55555555-0026-0000-0000-000000000002', '33333333-3333-3333-3333-333333333326', 'CARROCERIA_DOC', 'Checar histórico de aplicativo, táxi ou frota', 'Inspecione desgaste interno, longarinas traseiras e alinhamento do porta-malas de 480L.', 'ESSENTIAL', 2),
('55555555-0026-0000-0000-000000000003', '33333333-3333-3333-3333-333333333326', 'CAMBIO', 'Testar engates do câmbio MQ200 e embreagem', 'Observe se todas as marchas entram leves sem folgas excessivas no trambulador.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333326', 2580.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":165.00,"sampleSize":20,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":145.00,"sampleSize":18,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":150.00,"sampleSize":21,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":730.00,"sampleSize":16,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":930.00,"sampleSize":15,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":460.00,"sampleSize":19,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333326', '005482-8', 'dezembro de 2026', 2019, 51400.00, 45200.00, 49300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0026-0000-0000-000000000001', '33333333-3333-3333-3333-333333333326', 'Dono há 3 anos', 'YouTube', 8.5, 'Carro muito valente para estrada e trabalho. Porta-malas enorme e qualquer mecânico resolve por preço justo.', 28, NOW() - INTERVAL '10 days'),
('66666666-0026-0000-0000-000000000002', '33333333-3333-3333-3333-333333333326', 'Motorista (120 mil km)', 'Reddit r/carros', 8.0, 'Se achar um de particular bem cuidado vale muito. Troquei carcaça da válvula termostática preventiva e só alegrias.', 20, NOW() - INTERVAL '22 days'),
('66666666-0026-0000-0000-000000000003', '33333333-3333-3333-3333-333333333326', 'Uso familiar', 'Opinião de Donos', 8.3, 'Câmbio excelente e motor 1.6 responde muito bem mesmo carregado.', 15, NOW() - INTERVAL '37 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0026-0000-0000-000000000001', '33333333-3333-3333-3333-333333333326', '6QuALa2xKOE', 'Opinião Sincera', 'VW Voyage 1.6: Carro grande, BARATO e robusto para gastar pouco', 'Destaca ótimo custo-benefício para quem precisa de porta-malas amplo e mecânica simples, orientando cuidado na escolha da procedência.', 'RECOMENDADO', 1),
('77777777-0026-0000-0000-000000000002', '33333333-3333-3333-3333-333333333326', 'PJAUH4rSn1A', 'icarros', 'Volkswagen Voyage 1.6 2019 | Avaliação iCarros', 'Elogia acerto dinâmico, câmbio preciso e capacidade de carga, apontando acabamento simples e espaço traseiro modesto.', 'RECOMENDADO', 2),
('77777777-0026-0000-0000-000000000003', '33333333-3333-3333-3333-333333333326', '5O2J_4X0Utw', 'CAR.BLOG.BR', 'Novo VW Voyage 2019 1.6: preço, consumo e detalhes', 'Mostra números reais de consumo e desempenho do conjunto 1.6 MSI no uso urbano e rodoviário.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 27. Hyundai HB20 Vision 1.0 12V Kappa (2020–2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333327', '22222222-2222-2222-2222-222222222204', 'hb20-1-0-kappa-2021', 'HB20 Vision 1.0 12V Kappa (2020–2022)', 'Kappa', 2020, 2022, 'MANUAL', 'LOW', 96, '/images/cars/hb20-1-0-kappa-2021.jpg', 8.6,
    'Segunda geração extremamente popular nos seminovos da OLX. Mantém o confiável motor 1.0 Kappa com corrente de comando, sem os riscos de correia banhada a óleo do rival Onix. Donos elogiam economia e dirigibilidade; criticam o visual polêmico e o acerto traseiro macio.',
    '{"displacementCc":998,"powerHp":80,"torqueKgfm":10.2,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":300}'::jsonb,
    '{"pros":["Motor 1.0 Kappa com corrente de comando (sem correia banhada a óleo)","Câmbio manual macio e ótima economia urbana","Excelente liquidez de revenda na OLX"],"cons":["Visual da frente pré-facelift divide opiniões","Suspensão traseira macia quando carregado","Custo de peças de acabamento e funilaria Hyundai"]}'::jsonb,
    '{"urbanKmL":11.5,"highwayKmL":14.8,"notes":"Excelente consumo real com gasolina e direção elétrica leve."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0027-0000-0000-000000000001', '33333333-3333-3333-3333-333333333327', 'Desgaste de embreagem e ruídos de suspensão traseira', 'Em uso urbano intenso ou aplicativo, batentes traseiros e conjunto de embreagem costumam pedir troca antecipada.', 'LOW', 0.62, 850.00, 18),
('44444444-0027-0000-0000-000000000002', '33333333-3333-3333-3333-333333333327', 'Vazamento na vedação da tampa traseira / lanternas', 'Algumas unidades relataram infiltração leve de água no porta-malas após chuvas fortes se houver batida mal reparada.', 'LOW', 0.49, 420.00, 13)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0027-0000-0000-000000000001', '33333333-3333-3333-3333-333333333327', 'CARROCERIA_DOC', 'Conferir infiltração no porta-malas e histórico de locadora', 'Levante o carpete do estepe procurando sinais de umidade e cheque laudo cautelar.', 'ESSENTIAL', 1),
('55555555-0027-0000-0000-000000000002', '33333333-3333-3333-3333-333333333327', 'MOTOR_VAZAMENTOS', 'Ouvir motor Kappa frio e checar revisões de óleo', 'Confirme funcionamento suave e carimbos das revisões de 10 em 10 mil km.', 'ESSENTIAL', 2),
('55555555-0027-0000-0000-000000000003', '33333333-3333-3333-3333-333333333327', 'ELETRICA', 'Testar blueMedia, direção elétrica e vidros', 'Cheque pareamento Bluetooth/CarPlay e resposta leve da direção elétrica.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333327', 2770.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":190.00,"sampleSize":19,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 3 velas de ignição","medianPriceBrl":185.00,"sampleSize":15,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":170.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":820.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":980.00,"sampleSize":11,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":425.00,"sampleSize":14,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333327', '015165-3', 'dezembro de 2026', 2021, 59800.00, 52600.00, 57400.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0027-0000-0000-000000000001', '33333333-3333-3333-3333-333333333327', 'Dono há 3 anos', 'YouTube', 8.8, 'Escolhi ele em vez do Onix justamente pela corrente de comando. Zero sustos até agora e muito econômico.', 41, NOW() - INTERVAL '7 days'),
('66666666-0027-0000-0000-000000000002', '33333333-3333-3333-3333-333333333327', 'Dono há 2 anos (48 mil km)', 'Reddit r/carros', 8.5, 'O visual divide opiniões mas ao vivo e dirigindo é excelente. Direção super leve e engates do câmbio muito macios.', 24, NOW() - INTERVAL '19 days'),
('66666666-0027-0000-0000-000000000003', '33333333-3333-3333-3333-333333333327', 'Primeiro carro', 'Opinião de Donos', 8.5, 'Manutenção previsível e garantia estendida ajudaram muito na confiança da compra.', 16, NOW() - INTERVAL '31 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0027-0000-0000-000000000001', '33333333-3333-3333-3333-333333333327', 'kK_uEcLn4uI', 'Meu Carro LifeStyle', 'NOVO HB20 1.0 - EXCELENTE mas TEM UM DEFEITO CHATO!', 'Elogia confiabilidade do motor Kappa e ótima economia, ponderando o visual polêmico e detalhes de acabamento como pontos que dividem compradores.', 'RECOMENDADO', 1),
('77777777-0027-0000-0000-000000000002', '33333333-3333-3333-3333-333333333327', '3pq7424w1Dg', 'Carros do Xenão', 'Hyundai HB20 Vision 1.0 2021 - Quem dirige se surpreende!', 'Destaca dirigibilidade muito superior ao visual, baixo custo de manutenção e ausência da polêmica correia banhada a óleo.', 'RECOMENDADO', 2),
('77777777-0027-0000-0000-000000000003', '33333333-3333-3333-3333-333333333327', 'rHz23Dyz4AE', 'Opinião Sincera', 'Hyundai HB20 2020 - Problemas, consumo, desempenho e teste completo', 'Analisa pontos positivos de confiabilidade e revenda da nova geração HB20, reforçando a checagem de histórico de locadora.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 28. Fiat Cronos Drive 1.3 8V Firefly (2019–2022)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333328', '22222222-2222-2222-2222-222222222224', 'cronos-1-3-firefly-2020', 'Cronos Drive 1.3 8V Firefly (2019–2022)', 'Firefly', 2019, 2022, 'MANUAL', 'LOW', 90, '/images/cars/cronos-1-3-firefly-2020.jpg', 8.7,
    'Um dos sedãs seminovos mais racionais da OLX para família e aplicativo. Porta-malas gigante de 525L, motor 1.3 Firefly econômico com corrente de comando e manutenção baixíssima. Ressalvas apenas para o acabamento em plástico rígido e desempenho contido acima de 100 km/h carregado.',
    '{"displacementCc":1332,"powerHp":109,"torqueKgfm":14.2,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":525}'::jsonb,
    '{"pros":["Porta-malas gigantesco de 525 litros","Motor 1.3 Firefly com corrente de comando e muito econômico","Manutenção barata e bom conforto de suspensão"],"cons":["Acabamento com ruídos leves após alta quilometragem","Câmbio manual poderia ter engates mais curtos","Muitos exemplares com alta km de aplicativo"]}'::jsonb,
    '{"urbanKmL":10.7,"highwayKmL":14.4,"notes":"Excelente economia para um sedã de 525 litros."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0028-0000-0000-000000000001', '33333333-3333-3333-3333-333333333328', 'Desgaste de batentes e ruídos de acabamento', 'Em pisos urbanos ruins surgem estalos nas portas e fadiga prematura de batentes de amortecedor.', 'LOW', 0.64, 380.00, 17),
('44444444-0028-0000-0000-000000000002', '33333333-3333-3333-3333-333333333328', 'Tampa do reservatório e folga no trambulador', 'Problemas simples e baratos de corrigir, mas recorrentes em exemplares que rodam muito em trânsito pesado.', 'LOW', 0.54, 310.00, 14)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0028-0000-0000-000000000001', '33333333-3333-3333-3333-333333333328', 'CARROCERIA_DOC', 'Confirmar histórico de uso em aplicativo ou frota', 'Inspecione bancos traseiros, tapetes e desgaste geral compatível com a quilometragem anunciada.', 'ESSENTIAL', 1),
('55555555-0028-0000-0000-000000000002', '33333333-3333-3333-3333-333333333328', 'MOTOR_VAZAMENTOS', 'Conferir arrefecimento e funcionamento do motor Firefly', 'Cheque ausência de vazamento na tampa do reservatório e estabilidade da marcha lenta.', 'ESSENTIAL', 2),
('55555555-0028-0000-0000-000000000003', '33333333-3333-3333-3333-333333333328', 'CAMBIO', 'Avaliar precisão do trambulador e embreagem', 'Engate todas as marchas e a ré verificando ausência de folga ou trepidação.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333328', 2760.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":180.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":165.00,"sampleSize":15,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":170.00,"sampleSize":19,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":830.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":995.00,"sampleSize":12,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":420.00,"sampleSize":14,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333328', '001505-9', 'dezembro de 2026', 2020, 62400.00, 54900.00, 59900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0028-0000-0000-000000000001', '33333333-3333-3333-3333-333333333328', 'Dono há 3 anos', 'YouTube', 8.9, 'Porta-malas absurdamente grande e consumo que bate até hatch 1.0 na estrada. Manutenção barata demais.', 35, NOW() - INTERVAL '8 days'),
('66666666-0028-0000-0000-000000000002', '33333333-3333-3333-3333-333333333328', 'Motorista (110 mil km)', 'Reddit r/carros', 8.5, 'Motor 1.3 Firefly é muito valente e confiável. Nunca deu problema grave, só revisão básica e pneus.', 23, NOW() - INTERVAL '21 days'),
('66666666-0028-0000-0000-000000000003', '33333333-3333-3333-3333-333333333328', 'Uso familiar', 'Opinião de Donos', 8.7, 'Excelente custo-benefício entre os sedãs seminovos, bem mais econômico que os 1.6 antigos.', 18, NOW() - INTERVAL '32 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0028-0000-0000-000000000001', '33333333-3333-3333-3333-333333333328', 'uPM20AfGT1s', 'Carro Chefe', 'Avaliação Fiat Cronos 1.3 manual - Bom para família e trabalho?', 'Destaca o enorme porta-malas de 525L, ótima economia e mecânica simples do motor 1.3 Firefly frente aos rivais mais caros.', 'RECOMENDADO', 1),
('77777777-0028-0000-0000-000000000002', '33333333-3333-3333-3333-333333333328', 'eT7_AEsdLao', 'Meu Carro LifeStyle', 'FIAT CRONOS 1.3 - EXCELENTE SEDAN USADO INDESTRUTÍVEL e MUITO ECONÔMICO!', 'Aponta o Cronos 1.3 como um dos sedãs seminovos mais racionais do Brasil pelo baixíssimo custo de oficina e alta durabilidade.', 'RECOMENDADO', 2),
('77777777-0028-0000-0000-000000000003', '33333333-3333-3333-3333-333333333328', 'dMlu7IgpLkg', 'Falando de Carro', 'FIAT CRONOS 1.3 2020 EM DETALHES', 'Avaliação completa mostrando bom acerto de suspensão, ergonomia e consumo excelente na rodovia.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;
