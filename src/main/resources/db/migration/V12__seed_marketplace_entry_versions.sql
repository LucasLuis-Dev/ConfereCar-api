-- V12: Marketplace high-volume entry/budget versions (54 -> 62 vehicles)

-- New models (Fiat Siena, Renault Logan)
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222241', '11111111-1111-1111-1111-111111111106', 'Siena', 'siena', 'SEDA_COMPACTO'),
('22222222-2222-2222-2222-222222222242', '11111111-1111-1111-1111-111111111111', 'Logan', 'logan', 'SEDA_COMPACTO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 56. Fiat Punto Attractive 1.4 8V Fire (2013–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333356', '22222222-2222-2222-2222-222222222239', 'punto-1-4-fire-2014', 'Punto Attractive 1.4 8V Fire (2013–2016)', 'Fire EVO 1.4', 2013, 2016, 'MANUAL', 'LOW', 94, '/images/cars/punto-1-4-fire-2014.jpg', 8.7,
    'A porta de entrada mais racional da linha Punto! Combina o design italiano e acabamento superior aos populares com o mecânico favorito do Brasil: motor 1.4 8V Fire EVO de manutenção baratíssima e peças em qualquer esquina. Ideal para quem busca conforto urbano e primeiro carro; não espere desempenho esportivo na estrada.',
    '{"displacementCc":1368,"powerHp":88,"torqueKgfm":12.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":280}'::jsonb,
    '{"pros":["Motor 1.4 Fire EVO simples, robusto e baratíssimo de manter","Acabamento interno, conforto e visual muito acima dos populares","Boa revenda e ótima oferta nos marketplaces abaixo de R$ 37 mil"],"cons":["Desempenho modesto em subidas com carro cheio e ar ligado","Consumo urbano mediano pelo peso da carroceria","Faróis, lanternas e acabamento externo mais caros que Palio/Uno"]}'::jsonb,
    '{"urbanKmL":9.6,"highwayKmL":13.0,"notes":"Média real com gasolina e câmbio manual de 5 marchas."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0056-0000-0000-000000000001', '33333333-3333-3333-3333-333333333356', 'Vazamento na tampa de válvulas e coxim inferior do motor', 'Sintomas clássicos da linha Fire com uso urbano; reparo simples e de baixo custo.', 'LOW', 0.67, 360.00, 26),
('44444444-0056-0000-0000-000000000002', '33333333-3333-3333-3333-333333333356', 'Ressecamento da churrasqueira e desgaste de bieletas/buchas', 'Plásticos externos podem esbranquiçar e suspensão dianteira gera estalos em ruas ruins.', 'LOW', 0.56, 420.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0056-0000-0000-000000000001', '33333333-3333-3333-3333-333333333356', 'MOTOR_VAZAMENTOS', 'Conferir correia dentada, tampa de válvulas e arrefecimento', 'Verifique aditivo limpo no reservatório e ausência de babado de óleo no bloco Fire.', 'ESSENTIAL', 1),
('55555555-0056-0000-0000-000000000002', '33333333-3333-3333-3333-333333333356', 'SUSPENSAO_FREIOS', 'Ouvir dianteira em piso irregular e checar coxim do motor', 'Sinta vibração excessiva em marcha lenta e estalos ao passar em valetas.', 'ESSENTIAL', 2),
('55555555-0056-0000-0000-000000000003', '33333333-3333-3333-3333-333333333356', 'ELETRICA', 'Testar luz de airbag, ar-condicionado e vidros elétricos', 'Confirme se o painel apaga todas as luzes de alerta após dar a partida.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333356', 2350.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":165.00,"sampleSize":22,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":145.00,"sampleSize":20,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":150.00,"sampleSize":21,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":720.00,"sampleSize":17,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":770.00,"sampleSize":16,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":400.00,"sampleSize":21,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333356', '001381-1', 'dezembro de 2026', 2014, 36500.00, 32100.00, 35000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0056-0000-0000-000000000001', '33333333-3333-3333-3333-333333333356', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=GjwzzyzHxHw', 8.9, 'Carro lindo, confortável e com motor Fire 1.4 barato de manter. Só não dá para ter pressa na estrada com o ar ligado.', 44, NOW() - INTERVAL '6 days'),
('66666666-0056-0000-0000-000000000002', '33333333-3333-3333-3333-333333333356', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Punto+1.4+Fire&restrict_sr=1', 8.6, 'Muito mais acabamento que Gol e Uno na mesma faixa de preço. Manutenção tranquila e peças fáceis.', 31, NOW() - INTERVAL '18 days'),
('66666666-0056-0000-0000-000000000003', '33333333-3333-3333-3333-333333333356', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Excelente dirigibilidade e mecânica que qualquer oficina domina.', 22, NOW() - INTERVAL '29 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0056-0000-0000-000000000001', '33333333-3333-3333-3333-333333333356', 'GjwzzyzHxHw', 'Auto Review BR', 'Avaliação Fiat Punto Attractive 1.4 8V Fire usado vale a pena?', 'Elogia acabamento, conforto e manutenção simples do motor Fire EVO, ponderando o desempenho mais contido na estrada.', 'RECOMENDADO', 1),
('77777777-0056-0000-0000-000000000002', '33333333-3333-3333-3333-333333333356', 'Hv4iWfVDXaI', 'Carro Chefe', 'Avaliação Fiat Punto 2014 - Um excelente PRIMEIRO CARRO USADO!', 'Destaca o Punto manual como compra inteligente abaixo dos R$ 40 mil frente a populares mais simples.', 'RECOMENDADO', 2),
('77777777-0056-0000-0000-000000000003', '33333333-3333-3333-3333-333333333356', 'z9d-7fbKWRE', 'Opinião Sincera', 'Fiat Punto 1.4 Fire usado: manutenção, consumo e pontos de atenção', 'Detalha custos baixos da cesta básica e orienta checagem de coxim, arrefecimento e histórico do câmbio manual.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 57. Chevrolet Onix Joy / LT 1.0 8V SPE/4 (2015–2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333357', '22222222-2222-2222-2222-222222222202', 'onix-1-0-spe4-2017', 'Onix Joy / LT 1.0 8V SPE/4 (2015–2019)', 'SPE/4 1.0', 2015, 2019, 'MANUAL', 'LOW', 99, '/images/cars/onix-1-0-spe4-2017.jpg', 8.6,
    'O carro usado mais anunciado e líquido do Brasil! A versão 1.0 SPE/4 manual (Joy/LT) entrega mecânica GM Família I indestrutível, excelente revenda, câmbio de 6 marchas a partir da linha 2017 e ótimo consumo na cidade. Fique atento ao grande número de exemplares vindos de locadora ou aplicativo.',
    '{"displacementCc":999,"powerHp":80,"torqueKgfm":9.8,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":280}'::jsonb,
    '{"pros":["Maior liquidez de revenda do mercado brasileiro","Mecânica Família I 1.0 barata e peças em todo lugar","Econômico na cidade e ótimo para primeiro carro ou app"],"cons":["Muitos carros de locadora e aplicativo com alta km","Acabamento simples especialmente na versão Joy","Espaço traseiro e porta-malas apenas medianos (280L)"]}'::jsonb,
    '{"urbanKmL":12.1,"highwayKmL":14.9,"notes":"Excelente economia urbana com gasolina; câmbio de 6 marchas na linha 2017+."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0057-0000-0000-000000000001', '33333333-3333-3333-3333-333333333357', 'Vazamento na tampa de válvulas plástica e mangueira do respiro', 'Ressecamento comum nos motores SPE/4 acima de 60 mil km; troca rápida e acessível.', 'LOW', 0.65, 340.00, 31),
('44444444-0057-0000-0000-000000000002', '33333333-3333-3333-3333-333333333357', 'Desgaste precoce de bieletas e barulho de acabamento no painel', 'Uso intenso em asfalto ruim e frotas pode gerar folga na dianteira.', 'LOW', 0.54, 380.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0057-0000-0000-000000000001', '33333333-3333-3333-3333-333333333357', 'CARROCERIA_DOC', 'Checar procedência de locadora, leilão ou uso em aplicativo', 'Faça laudo cautelar e confira desgaste de volante, bancos e pedais frente à quilometragem.', 'ESSENTIAL', 1),
('55555555-0057-0000-0000-000000000002', '33333333-3333-3333-3333-333333333357', 'MOTOR_VAZAMENTOS', 'Inspecionar tampa de válvulas, correia dentada e reservatório', 'Verifique se não há vazamento de óleo e se a correia dentada foi trocada no prazo.', 'ESSENTIAL', 2),
('55555555-0057-0000-0000-000000000003', '33333333-3333-3333-3333-333333333357', 'CAMBIO', 'Testar engates da ré e embreagem em uso urbano', 'Verifique folgas no trambulador e suavidade dos engates.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333357', 2380.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":160.00,"sampleSize":25,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":140.00,"sampleSize":23,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":155.00,"sampleSize":24,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":760.00,"sampleSize":18,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":785.00,"sampleSize":18,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":380.00,"sampleSize":22,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333357', '004474-1', 'dezembro de 2026', 2017, 43900.00, 38600.00, 42100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0057-0000-0000-000000000001', '33333333-3333-3333-3333-333333333357', 'Dono há 5 anos', 'YouTube', 'https://www.youtube.com/watch?v=bDRtFqTlDyI', 8.8, 'Econômico, barato de manter e vende em menos de uma semana quando anuncia. Certeza de tranquilidade.', 58, NOW() - INTERVAL '5 days'),
('66666666-0057-0000-0000-000000000002', '33333333-3333-3333-3333-333333333357', 'Uso urbano e app', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Onix+1.0+SPE4&restrict_sr=1', 8.5, 'Câmbio de 6 marchas ajudou muito no consumo. Só precisa fugir de carro surrado de locadora.', 39, NOW() - INTERVAL '14 days'),
('66666666-0057-0000-0000-000000000003', '33333333-3333-3333-3333-333333333357', 'Primeiro carro', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.5, 'Ótima compra racional para quem quer zero surpresa na oficina.', 27, NOW() - INTERVAL '26 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0057-0000-0000-000000000001', '33333333-3333-3333-3333-333333333357', 'bDRtFqTlDyI', 'Carro Chefe', 'Chevrolet Onix Joy / LT 1.0 manual vale a pena como usado?', 'Confirma liquidez imbatível, consumo exemplar e mecânica robusta para uso diário, alertando contra unidades de frota.', 'RECOMENDADO', 1),
('77777777-0057-0000-0000-000000000002', '33333333-3333-3333-3333-333333333357', 'REDP1s3Fe9Q', 'Meu Carro LifeStyle', 'ONIX 1.0 USADO - Ainda é a melhor escolha racional até 45 mil?', 'Analisa custos de revisão e revenda rápida frente a HB20 e Ka, recomendando a versão LT manual.', 'RECOMENDADO', 2),
('77777777-0057-0000-0000-000000000003', '33333333-3333-3333-3333-333333333357', 'X5RksrlLZ1s', 'Opinião Sincera', 'Onix 1.0 2017–2019: problemas comuns, consumo real e o que olhar', 'Detalha vazamentos simples na tampa de válvulas e recomenda inspeção cautelar rigorosa.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 58. Volkswagen Fox Trend 1.0 8V EA111 (2012–2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333358', '22222222-2222-2222-2222-222222222211', 'fox-1-0-ea111-2013', 'Fox Trend 1.0 8V EA111 (2012–2015)', 'EA111 VHT 1.0', 2012, 2015, 'MANUAL', 'LOW', 91, '/images/cars/fox-1-0-ea111-2013.jpg', 8.2,
    'Versão de entrada muito presente nos marketplaces até R$ 35 mil! Oferece posição de dirigir alta, teto amplo e o ótimo câmbio manual MQ200 da VW. O ponto crítico está no motor EA111 1.0: exige histórico comprovado de óleo na especificação correta (5W40 sintético) para evitar borra e desgaste no comando.',
    '{"displacementCc":999,"powerHp":76,"torqueKgfm":10.6,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":260}'::jsonb,
    '{"pros":["Posição de dirigir elevada e ótimo espaço interno para a cabeça","Câmbio manual MQ200 com engates referência","Peças de reposição baratas e revenda forte"],"cons":["Motor EA111 1.0 sensível a atraso na troca de óleo","Desempenho apenas urbano (fraco em estrada carregado)","Porta-malas pequeno (260L)"]}'::jsonb,
    '{"urbanKmL":10.2,"highwayKmL":13.4,"notes":"Média real com gasolina; priorize exemplares com óleo 5W40 em dia."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0058-0000-0000-000000000001', '33333333-3333-3333-3333-333333333358', 'Borra de óleo e ruído de tuchos/comando no EA111 1.0', 'Óleo errado ou intervalos longos causam queda de pressão e batida metálica no cabeçote.', 'HIGH', 0.72, 1850.00, 34),
('44444444-0058-0000-0000-000000000002', '33333333-3333-3333-3333-333333333358', 'Vazamento na carcaça plástica da válvula termostática', 'Peça resseca com o tempo exigindo substituição preventiva para evitar superaquecimento.', 'MEDIUM', 0.61, 460.00, 24)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0058-0000-0000-000000000001', '33333333-3333-3333-3333-333333333358', 'MOTOR_VAZAMENTOS', 'Ouvir partida a frio e checar borra na tampa do óleo', 'Ligue com motor frio atento a batida de tucho e olhe dentro do bocal de óleo em busca de crostas.', 'ESSENTIAL', 1),
('55555555-0058-0000-0000-000000000002', '33333333-3333-3333-3333-333333333358', 'MOTOR_VAZAMENTOS', 'Conferir arrefecimento, válvula termostática e correia dentada', 'Verifique presença de aditivo rosa limpo e ausência de marcas de vazamento.', 'ESSENTIAL', 2),
('55555555-0058-0000-0000-000000000003', '33333333-3333-3333-3333-333333333358', 'ELETRICA', 'Testar vidros elétricos, travas e fechadura do porta-malas', 'Confira acionamento nas quatro portas e luzes de painel.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333358', 2290.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":155.00,"sampleSize":23,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":135.00,"sampleSize":21,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":145.00,"sampleSize":22,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":700.00,"sampleSize":18,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":760.00,"sampleSize":17,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":395.00,"sampleSize":22,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333358', '005315-5', 'dezembro de 2026', 2013, 34200.00, 30100.00, 32800.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0058-0000-0000-000000000001', '33333333-3333-3333-3333-333333333358', 'Dono há 3 anos', 'YouTube', 'https://www.youtube.com/watch?v=vkn6W8KGxgw', 8.3, 'Muito confortável para dirigir na cidade e câmbio maravilhoso. Cuide bem do óleo do EA111 que não incomoda.', 35, NOW() - INTERVAL '8 days'),
('66666666-0058-0000-0000-000000000002', '33333333-3333-3333-3333-333333333358', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fox+1.0+EA111&restrict_sr=1', 8.1, 'Peças baratas e boa revenda, só exige paciência para achar um bem cuidado sem barulho de motor.', 28, NOW() - INTERVAL '20 days'),
('66666666-0058-0000-0000-000000000003', '33333333-3333-3333-3333-333333333358', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.2, 'Ótima visibilidade e espaço interno honesto para o dia a dia.', 19, NOW() - INTERVAL '31 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0058-0000-0000-000000000001', '33333333-3333-3333-3333-333333333358', 'vkn6W8KGxgw', 'Carro Chefe', 'VW Fox 1.0 EA111 usado vale a pena? O que olhar antes de comprar!', 'Elogia ergonomia e câmbio VW, mas alerta enfaticamente sobre inspeção de óleo e tuchos no motor EA111 1.0.', 'COM_RESSALVAS', 1),
('77777777-0058-0000-0000-000000000002', '33333333-3333-3333-3333-333333333358', 'deVWp_2bWw4', 'Meu Carro LifeStyle', 'FOX 1.0 2013 - BOM PRIMEIRO CARRO OU BOMBA?', 'Separa mito de realidade no EA111 1.0, mostrando que carros com manutenção comprovada são boa compra urbana.', 'COM_RESSALVAS', 2),
('77777777-0058-0000-0000-000000000003', '33333333-3333-3333-3333-333333333358', 'fmovyckKW30', 'Canal Auto Mais', 'Volkswagen Fox Trend 1.0: consumo, peças e defeitos crônicos', 'Detalha manutenção de arrefecimento e suspensão e resume o perfil urbano ideal do modelo.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 59. Fiat Siena EL 1.0 8V Fire (2012–2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333359', '22222222-2222-2222-2222-222222222241', 'siena-el-1-0-fire-2013', 'Siena EL 1.0 8V Fire (2012–2015)', 'Fire 1.0', 2012, 2015, 'MANUAL', 'LOW', 93, '/images/cars/siena-el-1-0-fire-2013.jpg', 8.6,
    'Um dos sedãs mais baratos, robustos e fáceis de manter do Brasil! Entrega porta-malas de 500 litros, mecânica Fiat Fire quase indestrutível e manutenção de carro popular. Perfeito para famílias com orçamento curto ou locomoção diária; exige calma em ultrapassagens e atenção a ex-táxis/frota.',
    '{"displacementCc":999,"powerHp":75,"torqueKgfm":9.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":500}'::jsonb,
    '{"pros":["Porta-malas gigante de 500L por cerca de R$ 30 mil","Motor Fiat Fire 1.0 com manutenção baratíssima","Ótima liquidez e peças em qualquer cidade do Brasil"],"cons":["Desempenho fraco carregado em subidas e rodovias","Muitos exemplares usados como táxi ou frota","Acabamento interno simples e projeto antigo"]}'::jsonb,
    '{"urbanKmL":10.8,"highwayKmL":14.1,"notes":"Econômico na cidade com gasolina; ideal para uso urbano e família."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0059-0000-0000-000000000001', '33333333-3333-3333-3333-333333333359', 'Vazamento na junta da tampa de válvulas e mangueiras de arrefecimento', 'Ressecamento comum na linha Fire; reparo muito simples e barato.', 'LOW', 0.71, 290.00, 29),
('44444444-0059-0000-0000-000000000002', '33333333-3333-3333-3333-333333333359', 'Folga no trambulador e desgaste de buchas traseiras', 'Sintoma comum em carros de alta quilometragem ou que carregam muito peso.', 'LOW', 0.58, 390.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0059-0000-0000-000000000001', '33333333-3333-3333-3333-333333333359', 'CARROCERIA_DOC', 'Verificar histórico de táxi, GNV ou frota', 'Confira desgaste do interior, pintura interna das portas e documentação quanto a categoria aluguel/GNV.', 'ESSENTIAL', 1),
('55555555-0059-0000-0000-000000000002', '33333333-3333-3333-3333-333333333359', 'MOTOR_VAZAMENTOS', 'Checar tampa de válvulas, correia dentada e reservatório', 'Confirme água limpa com aditivo e ausência de vazamento de óleo.', 'ESSENTIAL', 2),
('55555555-0059-0000-0000-000000000003', '33333333-3333-3333-3333-333333333359', 'CAMBIO', 'Testar engates da alavanca e folgas do trambulador', 'Garanta que 1ª, 2ª e ré entram sem arranhar ou folga excessiva.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333359', 2080.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":135.00,"sampleSize":24,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":115.00,"sampleSize":23,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":125.00,"sampleSize":23,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":640.00,"sampleSize":19,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":720.00,"sampleSize":18,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":345.00,"sampleSize":23,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333359', '001307-2', 'dezembro de 2026', 2013, 31500.00, 27700.00, 30200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0059-0000-0000-000000000001', '33333333-3333-3333-3333-333333333359', 'Dono há 5 anos', 'YouTube', 'https://www.youtube.com/watch?v=1HkTsUlPMY4', 8.8, 'Aguenta o tranco diário, tem porta-malas enorme e a manutenção é muito barata. Melhor sedã de entrada até 32 mil.', 41, NOW() - INTERVAL '7 days'),
('66666666-0059-0000-0000-000000000002', '33333333-3333-3333-3333-333333333359', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fiat+Siena+EL+1.0&restrict_sr=1', 8.5, 'Motor Fire não dá susto e o carro leva toda a bagagem da família com facilidade.', 27, NOW() - INTERVAL '19 days'),
('66666666-0059-0000-0000-000000000003', '33333333-3333-3333-3333-333333333359', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Econômico e simples; só é manco carregado em subidas de estrada.', 21, NOW() - INTERVAL '33 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0059-0000-0000-000000000001', '33333333-3333-3333-3333-333333333359', '1HkTsUlPMY4', 'Carro Chefe', 'Fiat Siena EL 1.0 Fire usado ainda vale a pena?', 'Enfatiza custo-benefício imbatível em porta-malas e manutenção básica para quem tem orçamento enxuto.', 'RECOMENDADO', 1),
('77777777-0059-0000-0000-000000000002', '33333333-3333-3333-3333-333333333359', '5avniXJs2pM', 'Meu Carro LifeStyle', 'SIENA EL 1.0 - O sedã barato que não te dá dor de cabeça!', 'Confirma durabilidade do motor Fire e recomenda atenção redobrada para evitar ex-táxis ou carros com GNV mal instalado.', 'RECOMENDADO', 2),
('77777777-0059-0000-0000-000000000003', '33333333-3333-3333-3333-333333333359', '6yzeF02yyEM', 'Opinião Sincera', 'Fiat Siena EL 2012–2015: consumo real, peças e pontos fracos', 'Analisa pontos de desgaste simples e confirma ótima liquidez no mercado de usados.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 60. Chevrolet Prisma Joy / LT 1.0 8V SPE/4 (2015–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333360', '22222222-2222-2222-2222-222222222214', 'prisma-1-0-spe4-2016', 'Prisma Joy / LT 1.0 8V SPE/4 (2015–2018)', 'SPE/4 1.0', 2015, 2018, 'MANUAL', 'LOW', 95, '/images/cars/prisma-1-0-spe4-2016.jpg', 8.7,
    'A receita do Onix com porta-malas de 500 litros! Uma das escolhas mais procuradas na OLX para família e trabalho por unir mecânica GM Família I confiável, baixo consumo e excelente liquidez de revenda. Exige cautela com exemplares muito rodados em aplicativos.',
    '{"displacementCc":999,"powerHp":80,"torqueKgfm":9.8,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":500}'::jsonb,
    '{"pros":["Porta-malas de 500L aliado ao ótimo consumo urbano","Mecânica SPE/4 simples, confiável e com peças acessíveis","Liquidez altíssima na revenda"],"cons":["Forte presença de ex-carros de app e locadora","Desempenho modesto carregado em estrada","Acabamento interno simples na versão Joy"]}'::jsonb,
    '{"urbanKmL":11.8,"highwayKmL":14.7,"notes":"Média real com gasolina; excelente custo por quilômetro rodado."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0060-0000-0000-000000000001', '33333333-3333-3333-3333-333333333360', 'Vazamento na tampa de válvulas e mangueira do arrefecimento', 'Desgaste natural de vedação plástica em alta quilometragem; fácil solução.', 'LOW', 0.64, 340.00, 27),
('44444444-0060-0000-0000-000000000002', '33333333-3333-3333-3333-333333333360', 'Desgaste de suspensão traseira e batentes com carga', 'Uso familiar e aplicativo exige checagem de molas e amortecedores traseiros.', 'LOW', 0.57, 560.00, 19)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0060-0000-0000-000000000001', '33333333-3333-3333-3333-333333333360', 'CARROCERIA_DOC', 'Investigar histórico de aplicativo, táxi ou locadora', 'Solicite laudo cautelar e compare estado do banco/volante com o hodômetro.', 'ESSENTIAL', 1),
('55555555-0060-0000-0000-000000000002', '33333333-3333-3333-3333-333333333360', 'MOTOR_VAZAMENTOS', 'Conferir tampa de válvulas e histórico da correia dentada', 'Confirme ausência de vazamentos e data da última troca de correia/tensor.', 'ESSENTIAL', 2),
('55555555-0060-0000-0000-000000000003', '33333333-3333-3333-3333-333333333360', 'SUSPENSAO_FREIOS', 'Testar traseira e bieletas em lombadas e buracos', 'Ouça batidas secas ou sinal de traseira arriada.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333360', 2420.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":160.00,"sampleSize":24,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":140.00,"sampleSize":22,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":155.00,"sampleSize":23,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":780.00,"sampleSize":18,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":805.00,"sampleSize":17,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":380.00,"sampleSize":22,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333360', '004434-2', 'dezembro de 2026', 2016, 45800.00, 40300.00, 43900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0060-0000-0000-000000000001', '33333333-3333-3333-3333-333333333360', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=ZO8rxNosGqY', 8.9, 'Porta-malas enorme, bebe pouco e nunca me deixou na mão. É o Onix perfeito para família.', 47, NOW() - INTERVAL '6 days'),
('66666666-0060-0000-0000-000000000002', '33333333-3333-3333-3333-333333333360', 'Uso urbano e viagem', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Prisma+1.0+SPE4&restrict_sr=1', 8.6, 'Manutenção previsível e ótimo valor de revenda. Só evite carros muito rodados em app.', 33, NOW() - INTERVAL '17 days'),
('66666666-0060-0000-0000-000000000003', '33333333-3333-3333-3333-333333333360', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.6, 'Muito econômico e confortável para a categoria de entrada.', 21, NOW() - INTERVAL '28 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0060-0000-0000-000000000001', '33333333-3333-3333-3333-333333333360', 'ZO8rxNosGqY', 'Carro Chefe', 'Chevrolet Prisma 1.0 SPE/4 usado vale a pena? Espaço e economia!', 'Destaca o porta-malas de 500L, mecânica confiável e excelente revenda como pontos fortes do sedã.', 'RECOMENDADO', 1),
('77777777-0060-0000-0000-000000000002', '33333333-3333-3333-3333-333333333360', 'm0cCCG8U89o', 'Meu Carro LifeStyle', 'PRISMA JOY / LT 1.0 - O sedã mais racional até 46 mil!', 'Elogia custo de peças e baixo consumo real, reforçando a checagem de histórico de frotas.', 'RECOMENDADO', 2),
('77777777-0060-0000-0000-000000000003', '33333333-3333-3333-3333-333333333360', 'dY-Yw7JKT0o', 'Opinião Sincera', 'Chevrolet Prisma 1.0 2015–2018: manutenção, defeitos e dica de compra', 'Resume os principais cuidados na compra usada e confirma confiabilidade mecânica no uso diário.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 61. Volkswagen Voyage Trendline 1.0 8V (2014–2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333361', '22222222-2222-2222-2222-222222222223', 'voyage-1-0-trendline-2015', 'Voyage Trendline 1.0 8V (2014–2017)', 'EA111 TEC 1.0', 2014, 2017, 'MANUAL', 'LOW', 92, '/images/cars/voyage-1-0-trendline-2015.jpg', 8.4,
    'Um dos sedãs compactos mais populares da OLX! Une o porta-malas de 480L, suspensão robusta para ruas ruins e o preciso câmbio manual VW MQ200. Exige atenção ao histórico de óleo do motor EA111 TEC 1.0 e checagem contra carros de aplicativo.',
    '{"displacementCc":999,"powerHp":76,"torqueKgfm":10.6,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":480}'::jsonb,
    '{"pros":["Porta-malas de 480L e boa robustez para vias esburacadas","Câmbio manual com ótimos engates e revenda rápida","Peças fáceis e manutenção conhecida em todo o Brasil"],"cons":["Motor 1.0 EA111 sensível a óleo errado ou atrasado","Desempenho modesto com família e bagagem na estrada","Espaço traseiro apenas mediano para adultos"]}'::jsonb,
    '{"urbanKmL":10.3,"highwayKmL":13.6,"notes":"Média real com gasolina em uso urbano/rodoviário leve."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0061-0000-0000-000000000001', '33333333-3333-3333-3333-333333333361', 'Borra de óleo e ruído de tuchos no EA111 TEC', 'Exige rigor nas trocas com óleo sintético 5W40 homologado pela VW.', 'HIGH', 0.69, 1800.00, 30),
('44444444-0061-0000-0000-000000000002', '33333333-3333-3333-3333-333333333361', 'Vazamento na carcaça da válvula termostática e bobina', 'Itens plásticos e bobina de ignição pedem checagem preventiva.', 'MEDIUM', 0.59, 490.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0061-0000-0000-000000000001', '33333333-3333-3333-3333-333333333361', 'MOTOR_VAZAMENTOS', 'Ouvir partida a frio e inspecionar histórico de óleo', 'Verifique ausência de batida metálica no cabeçote e confira etiquetas de óleo 5W40.', 'ESSENTIAL', 1),
('55555555-0061-0000-0000-000000000002', '33333333-3333-3333-3333-333333333361', 'CARROCERIA_DOC', 'Avaliar procedência de aplicativo, táxi ou frota', 'Confira desgaste interno e laudo cautelar completo.', 'ESSENTIAL', 2),
('55555555-0061-0000-0000-000000000003', '33333333-3333-3333-3333-333333333361', 'MOTOR_VAZAMENTOS', 'Checar arrefecimento e correia dentada', 'Observe sinais de vazamento rosa/branco na carcaça termostática.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333361', 2320.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":155.00,"sampleSize":23,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":135.00,"sampleSize":21,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":150.00,"sampleSize":22,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":710.00,"sampleSize":18,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":775.00,"sampleSize":17,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":395.00,"sampleSize":21,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333361', '005383-0', 'dezembro de 2026', 2015, 38900.00, 34200.00, 37300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0061-0000-0000-000000000001', '33333333-3333-3333-3333-333333333361', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=mAUL4V2bjfE', 8.6, 'Robusto, porta-malas excelente e muito fácil de revender. O segredo é manter óleo bom no EA111.', 38, NOW() - INTERVAL '9 days'),
('66666666-0061-0000-0000-000000000002', '33333333-3333-3333-3333-333333333361', 'Uso familiar', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Voyage+1.0+Trendline&restrict_sr=1', 8.3, 'Câmbio excelente e peças baratas; só não é foguete carregado na estrada.', 25, NOW() - INTERVAL '21 days'),
('66666666-0061-0000-0000-000000000003', '33333333-3333-3333-3333-333333333361', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.3, 'Ótimo companheiro diário para cidade com manutenção honesta.', 18, NOW() - INTERVAL '34 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0061-0000-0000-000000000001', '33333333-3333-3333-3333-333333333361', 'mAUL4V2bjfE', 'Carro Chefe', 'VW Voyage Trendline 1.0 usado vale a pena? Pontos positivos e alertas!', 'Elogia robustez, câmbio e porta-malas, recomendando checagem rigorosa do motor EA111 e histórico de uso.', 'COM_RESSALVAS', 1),
('77777777-0061-0000-0000-000000000002', '33333333-3333-3333-3333-333333333361', 'Oiupy-aU05Q', 'Meu Carro LifeStyle', 'VOYAGE 1.0 2015 - Bom para família e trabalho?', 'Compara o 1.0 com o 1.6 e mostra quando a versão de entrada faz sentido pelo preço mais baixo.', 'RECOMENDADO', 2),
('77777777-0061-0000-0000-000000000003', '33333333-3333-3333-3333-333333333361', 'eKEEZsjU6Mc', 'Opinião Sincera', 'Voyage 1.0 EA111 TEC: consumo real e manutenção', 'Detalha custos da cesta básica e alerta para não negligenciar arrefecimento e especificação de óleo.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 62. Ford Fiesta Rocam 1.0 8V Flex (2010–2014)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333362', '22222222-2222-2222-2222-222222222228', 'fiesta-rocam-1-0-2012', 'Fiesta Rocam 1.0 8V Flex (2010–2014)', 'Zetec Rocam 1.0', 2010, 2014, 'MANUAL', 'LOW', 92, '/images/cars/fiesta-rocam-1-0-2012.jpg', 8.3,
    'Um dos hatches com corrente de comando mais acessíveis abaixo de R$ 27 mil! O motor Zetec Rocam 1.0 é robusto e dispensa troca periódica de correia dentada, além de oferecer bom espaço interno. Atenção máxima ao sistema de arrefecimento (carcaça da válvula termostática) — jamais compre sem checar sinais de superaquecimento.',
    '{"displacementCc":999,"powerHp":73,"torqueKgfm":9.3,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":305}'::jsonb,
    '{"pros":["Corrente de comando no motor Zetec Rocam","Bom espaço interno e porta-malas de 305L acima dos rivais","Preço muito acessível e boa oferta nos marketplaces"],"cons":["Sistema de arrefecimento sensível (carcaça plástica)","Desempenho fraco em subidas com ar-condicionado ligado","Consumo urbano acima de outros 1.0 mais leves"]}'::jsonb,
    '{"urbanKmL":9.5,"highwayKmL":13.1,"notes":"Média real com gasolina; excelente opção urbana desde que o arrefecimento esteja revisado."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0062-0000-0000-000000000001', '33333333-3333-3333-3333-333333333362', 'Trinca/vazamento na carcaça plástica da válvula termostática', 'Principal defeito crônico do Rocam; pode causar superaquecimento e queima de junta se ignorado.', 'HIGH', 0.78, 650.00, 38),
('44444444-0062-0000-0000-000000000002', '33333333-3333-3333-3333-333333333362', 'Falha na bobina de ignição e trinca na mangueira do canister', 'Sintomas fáceis de identificar em marcha lenta irregular.', 'LOW', 0.56, 380.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0062-0000-0000-000000000001', '33333333-3333-3333-3333-333333333362', 'MOTOR_VAZAMENTOS', 'Inspecionar carcaça da válvula termostática e aditivo', 'Verifique se já recebeu upgrade de alumínio, ausência de ferrugem e temperatura estável no painel.', 'ESSENTIAL', 1),
('55555555-0062-0000-0000-000000000002', '33333333-3333-3333-3333-333333333362', 'MOTOR_VAZAMENTOS', 'Ouvir corrente de comando e marcha lenta em partida a frio', 'Motor deve girar liso sem engasgos, fumaça ou barulho excessivo de corrente.', 'ESSENTIAL', 2),
('55555555-0062-0000-0000-000000000003', '33333333-3333-3333-3333-333333333362', 'SUSPENSAO_FREIOS', 'Checar bieletas, coxins e barulhos na dianteira', 'Dirija em paralelepípedo atento a batidas secas.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333362', 2150.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":145.00,"sampleSize":23,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":120.00,"sampleSize":22,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":135.00,"sampleSize":22,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":680.00,"sampleSize":18,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":740.00,"sampleSize":17,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":330.00,"sampleSize":20,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333362', '003335-9', 'dezembro de 2026', 2012, 26800.00, 23500.00, 25700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0062-0000-0000-000000000001', '33333333-3333-3333-3333-333333333362', 'Dono há 5 anos', 'YouTube', 'https://www.youtube.com/watch?v=eLqTqMEmmeE', 8.5, 'Troquei a carcaça da termostática por alumínio e nunca mais tive problema. Carro espaçoso e forte para o dia a dia.', 41, NOW() - INTERVAL '8 days'),
('66666666-0062-0000-0000-000000000002', '33333333-3333-3333-3333-333333333362', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fiesta+Rocam+1.0&restrict_sr=1', 8.2, 'Ótimo primeiro carro até 27 mil, mas é meio manco na subida com ar ligado e bebe um pouquinho mais.', 29, NOW() - INTERVAL '20 days'),
('66666666-0062-0000-0000-000000000003', '33333333-3333-3333-3333-333333333362', 'Uso urbano', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.1, 'Corrente de comando e espaço interno muito bom; exige cuidar do radiador.', 20, NOW() - INTERVAL '32 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0062-0000-0000-000000000001', '33333333-3333-3333-3333-333333333362', 'eLqTqMEmmeE', 'Carro Chefe', 'Ford Fiesta Rocam 1.0 vale a pena? A verdade sobre o arrefecimento!', 'Reconhece bom espaço e robustez da corrente de comando, reforçando a inspeção obrigatória do arrefecimento.', 'COM_RESSALVAS', 1),
('77777777-0062-0000-0000-000000000002', '33333333-3333-3333-3333-333333333362', 'feyS6Qj1qmE', 'Meu Carro LifeStyle', 'FIESTA ROCAM 1.0 - Bom primeiro carro barato até 27 mil!', 'Destaca manutenção acessível e alerta sobre consumo e fôlego limitado frente à versão 1.6.', 'RECOMENDADO', 2),
('77777777-0062-0000-0000-000000000003', '33333333-3333-3333-3333-333333333362', 'xlBAVE0HPhs', 'Opinião Sincera', 'Fiesta Rocam 2010–2014: defeitos crônicos e quanto custa manter', 'Explica o upgrade da carcaça de alumínio e mostra por que exemplares bem cuidados são ótima compra.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 63. Renault Logan Expression 1.0 16V D4D (2012–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333363', '22222222-2222-2222-2222-222222222242', 'logan-1-0-16v-2014', 'Logan Expression 1.0 16V D4D (2012–2016)', 'D4D 1.0 16V', 2012, 2016, 'MANUAL', 'LOW', 91, '/images/cars/logan-1-0-16v-2014.jpg', 8.4,
    'Campeão absoluto de espaço interno e porta-malas (510L) na faixa dos R$ 30–35 mil! O motor D4D 1.0 16V é econômico e simples de manter quando bem cuidado, e a suspensão aguenta buracos como poucos. Atenção à regulagem periódica de folga de válvulas, bobinas e histórico de uso como aplicativo.',
    '{"displacementCc":999,"powerHp":80,"torqueKgfm":10.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":510}'::jsonb,
    '{"pros":["Maior espaço traseiro e porta-malas (510L) da categoria","Suspensão robusta para vias esburacadas e baixo custo de peças","Ótimo consumo real com motor 1.0 16V D4D"],"cons":["Acabamento interno simples e visual conservador","Exige regulagem manual de válvulas e cuidado com correia dentada","Forte oferta de unidades ex-app/táxi muito rodadas"]}'::jsonb,
    '{"urbanKmL":11.2,"highwayKmL":14.5,"notes":"Média real com gasolina; um dos sedãs 1.0 mais espaçosos e econômicos do mercado."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0063-0000-0000-000000000001', '33333333-3333-3333-3333-333333333363', 'Vazamento na tampa de válvulas e necessidade de regulagem', 'Motor D4D não usa tuchos hidráulicos; exige regulagem de válvulas e atenção à junta.', 'MEDIUM', 0.64, 480.00, 26),
('44444444-0063-0000-0000-000000000002', '33333333-3333-3333-3333-333333333363', 'Desgaste da bobina de ignição e coxim do câmbio', 'Causa pequenas falhas em baixa rotação e vibração da alavanca; peça barata.', 'LOW', 0.58, 360.00, 20)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0063-0000-0000-000000000001', '33333333-3333-3333-3333-333333333363', 'MOTOR_VAZAMENTOS', 'Conferir correia dentada D4D e marcha lenta', 'Verifique comprovante de troca da correia/tensor e ouça se o motor gira sem falhas ou tec-tec excessivo.', 'ESSENTIAL', 1),
('55555555-0063-0000-0000-000000000002', '33333333-3333-3333-3333-333333333363', 'CARROCERIA_DOC', 'Investigar histórico de táxi, GNV ou aplicativo', 'Compare estado de bancos, pedais e forração com a quilometragem e faça laudo cautelar.', 'ESSENTIAL', 2),
('55555555-0063-0000-0000-000000000003', '33333333-3333-3333-3333-333333333363', 'SUSPENSAO_FREIOS', 'Checar folga em bandejas, pivôs e coxim do câmbio', 'Observe vibração da alavanca em acelerações e ruídos em lombadas.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333363', 2240.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":150.00,"sampleSize":21,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":130.00,"sampleSize":20,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":140.00,"sampleSize":21,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":690.00,"sampleSize":17,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":750.00,"sampleSize":16,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":380.00,"sampleSize":20,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333363', '025201-8', 'dezembro de 2026', 2014, 33400.00, 29400.00, 32000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0063-0000-0000-000000000001', '33333333-3333-3333-3333-333333333363', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=4CNhYaBz4Es', 8.6, 'Cabe a família inteira com folga e o porta-malas de 510 litros é absurdo. Manutenção bem tranquila.', 37, NOW() - INTERVAL '7 days'),
('66666666-0063-0000-0000-000000000002', '33333333-3333-3333-3333-333333333363', 'Uso diário', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Renault+Logan+1.0+16V&restrict_sr=1', 8.3, 'É feio mas é muito honesto! Suspensão aguenta buraqueira e bebe pouco.', 26, NOW() - INTERVAL '18 days'),
('66666666-0063-0000-0000-000000000003', '33333333-3333-3333-3333-333333333363', 'Uso familiar', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.3, 'Excelente espaço por um preço menor que Prisma e Voyage.', 19, NOW() - INTERVAL '30 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0063-0000-0000-000000000001', '33333333-3333-3333-3333-333333333363', '4CNhYaBz4Es', 'Carro Chefe', 'Renault Logan 1.0 16V usado vale a pena? Espaço de sedã médio!', 'Elogia robustez da suspensão e espaço interno imbatível pelo preço, recomendando cuidado com manutenção da correia dentada.', 'RECOMENDADO', 1),
('77777777-0063-0000-0000-000000000002', '33333333-3333-3333-3333-333333333363', '9z2k5nLe3G4', 'Meu Carro LifeStyle', 'LOGAN 1.0 - O sedã barato mais espaçoso do Brasil!', 'Mostra o custo-benefício real frente a rivais mais caros e destaca inspeção contra ex-carros de aplicativo.', 'RECOMENDADO', 2),
('77777777-0063-0000-0000-000000000003', '33333333-3333-3333-3333-333333333363', 'mmmCX6qQKdY', 'Opinião Sincera', 'Renault Logan Expression 1.0 2012–2016: consumo, válvulas e pontos críticos', 'Explica o cuidado com regulagem periódica de válvulas do motor D4D e confirma ótima economia.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;
