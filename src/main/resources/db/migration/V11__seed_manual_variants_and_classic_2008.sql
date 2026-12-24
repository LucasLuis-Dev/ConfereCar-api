-- 52. Ford New Fiesta SE 1.6 16V Sigma Manual (2014–2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333352', '22222222-2222-2222-2222-222222222228', 'new-fiesta-1-6-manual-2015', 'New Fiesta SE 1.6 16V Sigma Manual (2014–2017)', 'Sigma Ti-VCT', 2014, 2017, 'MANUAL', 'LOW', 93, '/images/cars/new-fiesta-1-6-manual-2015.jpg', 8.8,
    'Ao contrário da versão PowerShift, o New Fiesta 1.6 manual é um dos hatches mais gostosos e racionais da faixa dos R$ 40–46 mil! Une direção elétrica exemplar, controle de estabilidade (ESP), assistente de rampa e o confiável motor 1.6 Sigma de 128 cv. Atenção apenas ao espaço traseiro compacto e ao sistema de arrefecimento.',
    '{"displacementCc":1596,"powerHp":128,"torqueKgfm":16.0,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":281}'::jsonb,
    '{"pros":["Dirigibilidade referência e segurança (ESP + assistente de rampa)","Foge completamente dos problemas crônicos do câmbio PowerShift","Ótimo desempenho do 1.6 Sigma com consumo equilibrado"],"cons":["Espaço traseiro e porta-malas compactos (281L)","Frente baixa raspa com facilidade em valetas","Peças de acabamento e lataria Ford podem ser mais caras"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":14.0,"notes":"Média real com gasolina e câmbio manual de 5 marchas."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0052-0000-0000-000000000001', '33333333-3333-3333-3333-333333333352', 'Vazamento na válvula termostática e reservatório', 'Componentes plásticos do arrefecimento ressecam com o tempo exigindo inspeção preventiva para evitar superaquecimento.', 'MEDIUM', 0.62, 540.00, 23),
('44444444-0052-0000-0000-000000000002', '33333333-3333-3333-3333-333333333352', 'Ruídos na coluna de direção elétrica e desgaste de amortecedores', 'Suspensão firme sofre em asfalto esburacado podendo gerar estalos secos em manobras ou valetas.', 'LOW', 0.58, 860.00, 18)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0052-0000-0000-000000000001', '33333333-3333-3333-3333-333333333352', 'MOTOR_VAZAMENTOS', 'Conferir correia dentada Sigma e sistema de arrefecimento', 'Verifique aditivo limpo, reservatório sem trincas e comprovante de troca da correia dentada.', 'ESSENTIAL', 1),
('55555555-0052-0000-0000-000000000002', '33333333-3333-3333-3333-333333333352', 'SUSPENSAO_FREIOS', 'Ouvir direção elétrica e dianteira em piso irregular', 'Esterce parado procurando estalos e observe batidas secas em buracos.', 'ESSENTIAL', 2),
('55555555-0052-0000-0000-000000000003', '33333333-3333-3333-3333-333333333352', 'ELETRICA', 'Testar sistema SYNC, Bluetooth e ar digital', 'Confirme funcionamento do som/comandos no volante e eficiência do ar-condicionado.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333352', 3050.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","Motorcraft"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":185.00,"sampleSize":15,"trustedBrands":["NGK","Motorcraft"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":180.00,"sampleSize":19,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":910.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1040.00,"sampleSize":12,"trustedBrands":["LuK","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":540.00,"sampleSize":16,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333352', '003381-2', 'dezembro de 2026', 2015, 44500.00, 39200.00, 42700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0052-0000-0000-000000000001', '33333333-3333-3333-3333-333333333352', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=kWYeqItSUNw', 9.0, 'Muito mais carro que Onix e HB20 da mesma época e custa menos por causa da fama do PowerShift. O manual é excelente!', 45, NOW() - INTERVAL '8 days'),
('66666666-0052-0000-0000-000000000002', '33333333-3333-3333-3333-333333333352', 'Dono há 3 anos (91 mil km)', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=New+Fiesta+manual&restrict_sr=1', 8.7, 'Direção muito precisa, ESP de série e ótimo na estrada. Só não é espaçoso atrás para adultos altos.', 32, NOW() - INTERVAL '19 days'),
('66666666-0052-0000-0000-000000000003', '33333333-3333-3333-3333-333333333352', 'Uso urbano e estrada', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.6, 'Manutenção previsível com motor Sigma e desempenho muito gostoso.', 19, NOW() - INTERVAL '32 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0052-0000-0000-000000000001', '33333333-3333-3333-3333-333333333352', 'kWYeqItSUNw', 'Carro Chefe', 'Avaliação NEW FIESTA 1.6 MANUAL - BEM MELHOR DO QUE VC IMAGINA!', 'Elogia acerto dinâmico, pacote de segurança e motor Sigma, reforçando por que o manual é um baita achado nos usados.', 'RECOMENDADO', 1),
('77777777-0052-0000-0000-000000000002', '33333333-3333-3333-3333-333333333352', '61wf61TJRlc', 'Meu Carro LifeStyle', 'FIESTA 1.6 MANUAL - ESQUECIDO, MELHOR E MAIS BARATO que ONIX E HB20!', 'Destaca o custo-benefício causado pela injusta fama do automatizado e confirma confiabilidade mecânica da versão manual.', 'RECOMENDADO', 2),
('77777777-0052-0000-0000-000000000003', '33333333-3333-3333-3333-333333333352', 'Qz9D1037gls', 'Mister Biela', 'Ford New Fiesta 1.6 16V: OPINIÃO DO DONO', 'Relato real de proprietário destacando prazer ao dirigir, consumo equilibrado e manutenção honesta.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 53. Fiat Punto Essence 1.6 16V E.torQ Manual (2013–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333353', '22222222-2222-2222-2222-222222222239', 'punto-1-6-manual-2014', 'Punto Essence 1.6 16V E.torQ Manual (2013–2016)', 'E.torQ', 2013, 2016, 'MANUAL', 'LOW', 91, '/images/cars/punto-1-6-manual-2014.jpg', 8.6,
    'Diferente do Dualogic, o Punto Essence 1.6 manual é excelente compra até R$ 40 mil! Visual elegante que envelheceu muito bem, ótimo acabamento, boa estabilidade e o robusto motor 1.6 E.torQ com corrente de comando. Único cuidado: consumo urbano um pouco alto e coxins do motor.',
    '{"displacementCc":1598,"powerHp":117,"torqueKgfm":16.8,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":280}'::jsonb,
    '{"pros":["Motor 1.6 E.torQ muito confiável com corrente de comando","Acabamento, conforto e visual acima dos populares","Foge totalmente das dores de cabeça do câmbio Dualogic"],"cons":["Consumo urbano apenas mediano (gosta de giro alto)","Espaço traseiro e porta-malas compactos (280L)","Peças de acabamento externo e faróis mais caros"]}'::jsonb,
    '{"urbanKmL":8.9,"highwayKmL":12.8,"notes":"Média real com gasolina e câmbio manual de 5 marchas."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0053-0000-0000-000000000001', '33333333-3333-3333-3333-333333333353', 'Desgaste do coxim inferior do motor e trambulador', 'Vibração em marcha lenta e folga nos engates aparecem com alta quilometragem; reparo acessível.', 'LOW', 0.64, 480.00, 22),
('44444444-0053-0000-0000-000000000002', '33333333-3333-3333-3333-333333333353', 'Infiltração leve e ressecamento de plásticos/borrachas', 'Acabamento externo (churrasqueira/borrachas) e luz de airbag sob o banco merecem checagem.', 'LOW', 0.52, 360.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0053-0000-0000-000000000001', '33333333-3333-3333-3333-333333333353', 'MOTOR_VAZAMENTOS', 'Ouvir corrente de comando e conferir coxim inferior', 'Ligue o carro frio ouvindo ausência de barulho metálico e verifique nível do líquido de arrefecimento.', 'ESSENTIAL', 1),
('55555555-0053-0000-0000-000000000002', '33333333-3333-3333-3333-333333333353', 'CAMBIO', 'Testar engates do câmbio manual e ponto da embreagem', 'Confirme suavidade nas trocas sem arranhar 2ª ou ré.', 'ESSENTIAL', 2),
('55555555-0053-0000-0000-000000000003', '33333333-3333-3333-3333-333333333353', 'ELETRICA', 'Checar painel, ar-condicionado e luz de airbag', 'Verifique se todas as luzes apagam após a partida e teste vidros elétricos.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333353', 2850.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":185.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":175.00,"sampleSize":16,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":175.00,"sampleSize":19,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":860.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":990.00,"sampleSize":13,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":465.00,"sampleSize":15,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333353', '001318-8', 'dezembro de 2026', 2014, 39800.00, 35000.00, 38200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0053-0000-0000-000000000001', '33333333-3333-3333-3333-333333333353', 'Dono há 4 anos', 'YouTube', 'https://www.youtube.com/watch?v=Hv4iWfVDXaI', 8.8, 'Muito confortável e bonito perto de Gol e Palio do mesmo preço. O motor 1.6 E.torQ manual é tanque de guerra.', 39, NOW() - INTERVAL '9 days'),
('66666666-0053-0000-0000-000000000002', '33333333-3333-3333-3333-333333333353', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Fiat+Punto+manual&restrict_sr=1', 8.5, 'Comprei sabendo evitar o Dualogic. Corrente de comando, peças fáceis e ótima estabilidade na estrada.', 27, NOW() - INTERVAL '21 days'),
('66666666-0053-0000-0000-000000000003', '33333333-3333-3333-3333-333333333353', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.4, 'Consome um pouco mais na cidade, mas entrega um nível de conforto excelente.', 18, NOW() - INTERVAL '34 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0053-0000-0000-000000000001', '33333333-3333-3333-3333-333333333353', 'Hv4iWfVDXaI', 'Carro Chefe', 'Avaliação Fiat Punto 2014 - Um excelente PRIMEIRO CARRO USADO!', 'Destaca acabamento superior, design atemporal e robustez do motor E.torQ manual como ótima escolha abaixo de R$ 40 mil.', 'RECOMENDADO', 1),
('77777777-0053-0000-0000-000000000002', '33333333-3333-3333-3333-333333333353', '_ZV7kGckSnU', 'AutoTech BR', 'AVALIAÇÃO FIAT PUNTO 2014 1.6 VALE A PENA? MELHOR OPÇÃO ATÉ 40 MIL?', 'Confirma ótima relação custo-benefício frente a hatches mais simples, destacando pontos de checagem pré-compra.', 'RECOMENDADO', 2),
('77777777-0053-0000-0000-000000000003', '33333333-3333-3333-3333-333333333353', 'SCo7BtTRdnY', 'Marcos Camargo - autos tv', 'FIAT PUNTO 1.6 usado VALE A PENA? Manutenção, peças e problemas comuns', 'Detalha custos reais de oficina e reforça a vantagem clara do câmbio manual sobre o Dualogic.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 54. Nissan Versa SV 1.6 16V HR16DE Manual (2012–2015)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333354', '22222222-2222-2222-2222-222222222218', 'versa-1-6-manual-2014', 'Versa SV 1.6 16V HR16DE Manual (2012–2015)', 'HR16DE', 2012, 2015, 'MANUAL', 'LOW', 90, '/images/cars/versa-1-6-manual-2014.jpg', 8.9,
    'Versão manual pré-facelift do campeão de espaço traseiro! Ainda mais confiável e barata de manter que a versão CVT: motor 1.6 HR16DE com corrente de comando, consumo de carro 1.0 e manutenção mínima. Muito procurado por famílias e motoristas de aplicativo; evite exemplares surrados sem revisões.',
    '{"displacementCc":1598,"powerHp":111,"torqueKgfm":15.1,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":460}'::jsonb,
    '{"pros":["Espaço traseiro gigantesco com porta-malas de 460L","Motor 1.6 HR16DE com corrente de comando e consumo exemplar","Sem os cuidados caros de fluido do câmbio CVT"],"cons":["Visual conservador e acabamento interno simples","Grande volume de carros muito rodados em app","Custo maior de peças de lataria e acabamento Nissan"]}'::jsonb,
    '{"urbanKmL":10.4,"highwayKmL":14.5,"notes":"Excelente economia real com câmbio manual de 5 marchas."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0054-0000-0000-000000000001', '33333333-3333-3333-3333-333333333354', 'Folga em bandejas, bieletas e buchas dianteiras', 'Suspensão confortável sofre em pisos esburacados, exigindo revisão preventiva em carros de app.', 'LOW', 0.66, 650.00, 21),
('44444444-0054-0000-0000-000000000002', '33333333-3333-3333-3333-333333333354', 'Desgaste de embreagem e ruído de acabamento interno', 'Sintomas normais de alta quilometragem urbana.', 'LOW', 0.54, 920.00, 16)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0054-0000-0000-000000000001', '33333333-3333-3333-3333-333333333354', 'CARROCERIA_DOC', 'Avaliar histórico de uso em aplicativo ou táxi', 'Compare desgaste do banco, volante e pedais com a quilometragem anunciada e confira laudo cautelar.', 'ESSENTIAL', 1),
('55555555-0054-0000-0000-000000000002', '33333333-3333-3333-3333-333333333354', 'SUSPENSAO_FREIOS', 'Ouvir dianteira e direção elétrica em calçamento', 'Busque batidas secas em bandejas, pivôs e bieletas.', 'ESSENTIAL', 2),
('55555555-0054-0000-0000-000000000003', '33333333-3333-3333-3333-333333333354', 'MOTOR_VAZAMENTOS', 'Conferir vazamentos e histórico de troca de óleo', 'Motor HR16DE é muito durável quando mantido com óleo correto e arrefecimento limpo.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333354', 3000.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":260.00,"sampleSize":13,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":190.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":890.00,"sampleSize":13,"trustedBrands":["KYB","Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":970.00,"sampleSize":12,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":495.00,"sampleSize":12,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333354', '023111-8', 'dezembro de 2026', 2014, 38900.00, 34200.00, 37300.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0054-0000-0000-000000000001', '33333333-3333-3333-3333-333333333354', 'Dono há 5 anos (150 mil km)', 'YouTube', 'https://www.youtube.com/watch?v=OdkMhUCgh7w', 9.1, 'Carro imbatível em espaço e confiabilidade. Nunca me deixou na mão e faz quase 15 km/L na estrada.', 42, NOW() - INTERVAL '7 days'),
('66666666-0054-0000-0000-000000000002', '33333333-3333-3333-3333-333333333354', 'Ex-proprietário', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Nissan+Versa+manual&restrict_sr=1', 8.8, 'Se você não faz questão de câmbio automático, o manual é mais econômico e zero dor de cabeça.', 28, NOW() - INTERVAL '20 days'),
('66666666-0054-0000-0000-000000000003', '33333333-3333-3333-3333-333333333354', 'Uso familiar', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.7, 'Espaço do banco traseiro melhor que muito sedã médio. Só exige achar um de particular.', 19, NOW() - INTERVAL '31 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0054-0000-0000-000000000001', '33333333-3333-3333-3333-333333333354', 'OdkMhUCgh7w', 'Tudo de carro', 'Avaliação Nissan Versa 1.6 SL 2013 - Por que é tão querido pelos motoristas?', 'Destaca espaço traseiro colossal, mecânica inquebrável HR16DE e baixo consumo como receita perfeita para família e trabalho.', 'RECOMENDADO', 1),
('77777777-0054-0000-0000-000000000002', '33333333-3333-3333-3333-333333333354', 'OxzOd-iwh3Y', 'Edson Viana', 'Nissan Versa 1.6 - Pontos positivos e negativos', 'Resume confiabilidade japonesa, economia e conforto frente ao visual conservador.', 'RECOMENDADO', 2),
('77777777-0054-0000-0000-000000000003', '33333333-3333-3333-3333-333333333354', 'OFbQopEJDwQ', 'CAPITULO ESPECIAL', 'NISSAN VERSA 2014 1.6 MANUAL - Opinião real do dono', 'Relato prático de uso confirmando baixa manutenção e durabilidade em alta quilometragem.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 55. Chevrolet Corsa Classic Spirit 1.0 8V VHC (2006–2009)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333355', '22222222-2222-2222-2222-222222222229', 'corsa-classic-1-0-2008', 'Corsa Classic Spirit 1.0 8V VHC (2006–2009)', 'VHC', 2006, 2009, 'MANUAL', 'LOW', 92, '/images/cars/corsa-classic-1-0-2008.jpg', 8.5,
    'Um dos carros mais baratos e confiáveis abaixo dos R$ 20 mil! Mantém o visual clássico do Corsa Sedan antigo com porta-malas de 390L, mecânica Família I ultra simples e peças encontradas até em cidade pequena. Ideal para locomoção econômica e primeiro carro; atenção à ferrugem, vazamentos de óleo e histórico de táxi/frota.',
    '{"displacementCc":999,"powerHp":72,"torqueKgfm":9.0,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":390}'::jsonb,
    '{"pros":["Preço de compra abaixo de R$ 20 mil e revenda muito rápida","Porta-malas de 390L e manutenção baratíssima","Mecânica GM VHC robusta e conhecida em qualquer oficina"],"cons":["Projeto antigo sem itens modernos de segurança","Desempenho modesto carregado em subidas","Exige cuidado contra ferrugem e vazamentos pela idade"]}'::jsonb,
    '{"urbanKmL":10.5,"highwayKmL":14.0,"notes":"Um dos sedãs mais econômicos abaixo de R$ 20 mil."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0055-0000-0000-000000000001', '33333333-3333-3333-3333-333333333355', 'Vazamento na junta da tampa de válvulas e cárter', 'Ressecamento clássico da linha GM Família I antiga; reparo simples e muito barato.', 'LOW', 0.79, 260.00, 32),
('44444444-0055-0000-0000-000000000002', '33333333-3333-3333-3333-333333333355', 'Oxidação / infiltração no porta-malas e mangueiras ressecadas', 'Borrachas envelhecidas e uso severo exigem inspeção cuidadosa no assoalho e arrefecimento.', 'MEDIUM', 0.61, 520.00, 21)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0055-0000-0000-000000000001', '33333333-3333-3333-3333-333333333355', 'CARROCERIA_DOC', 'Checar ferrugem no porta-malas, caixas de ar e longarinas', 'Levante o carpete do estepe e examine assoalho e histórico de uso como táxi ou frota.', 'ESSENTIAL', 1),
('55555555-0055-0000-0000-000000000002', '33333333-3333-3333-3333-333333333355', 'MOTOR_VAZAMENTOS', 'Conferir tampa de válvulas, correia dentada e água do radiador', 'Procure vazamentos de óleo no bloco e ferrugem no reservatório de expansão.', 'ESSENTIAL', 2),
('55555555-0055-0000-0000-000000000003', '33333333-3333-3333-3333-333333333355', 'CAMBIO', 'Testar peso da embreagem e folgas no trambulador', 'Pedal duro ou dificuldade para engatar 1ª e ré indicam revisão simples de cabo/trambulador.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333355', 2020.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível)","medianPriceBrl":125.00,"sampleSize":24,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":105.00,"sampleSize":22,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":115.00,"sampleSize":24,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":580.00,"sampleSize":19,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":750.00,"sampleSize":18,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":345.00,"sampleSize":22,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333355', '004275-7', 'dezembro de 2026', 2008, 18900.00, 16600.00, 18200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, source_url, rating, quote, helpful_count, created_at) VALUES
('66666666-0055-0000-0000-000000000001', '33333333-3333-3333-3333-333333333355', 'Dono há 6 anos', 'YouTube', 'https://www.youtube.com/watch?v=wm_LiTqBNBY', 8.8, 'Econômico, porta-malas enorme e manutenção quase de graça. Não existe custo-benefício melhor abaixo de 20 mil.', 43, NOW() - INTERVAL '9 days'),
('66666666-0055-0000-0000-000000000002', '33333333-3333-3333-3333-333333333355', 'Primeiro carro', 'Reddit r/carros', 'https://www.reddit.com/r/carros/search/?q=Corsa+Classic+2008&restrict_sr=1', 8.4, 'Motor VHC nunca me deixou na mão. Troquei junta da tampa de válvulas e mangueiras e rodei anos em paz.', 29, NOW() - INTERVAL '22 days'),
('66666666-0055-0000-0000-000000000003', '33333333-3333-3333-3333-333333333355', 'Uso diário', 'Carros na Web (Opinião do Dono)', 'https://www.carrosnaweb.com.br/opiniao.asp', 8.3, 'Simples, robusto e qualquer pessoa compra rápido na revenda.', 18, NOW() - INTERVAL '35 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0055-0000-0000-000000000001', '33333333-3333-3333-3333-333333333355', 'wm_LiTqBNBY', 'Sugestões Automobilísticas', 'Chevrolet Corsa Classic 2008 é Bom? Econômico? Vantagens e Desvantagens!', 'Destaca economia, porta-malas amplo e baixo custo de peças como trunfos do sedã abaixo dos R$ 20 mil.', 'RECOMENDADO', 1),
('77777777-0055-0000-0000-000000000002', '33333333-3333-3333-3333-333333333355', 'MchNN_Esi3Y', 'Raia Garage', 'NÃO COMPRE UM CORSA CLASSIC 2008 ANTES DE VER ESSE VÍDEO!', 'Mostra pontos práticos para inspecionar em um exemplar 2008 (vazamentos, funilaria e histórico de frota).', 'RECOMENDADO', 2),
('77777777-0055-0000-0000-000000000003', '33333333-3333-3333-3333-333333333355', 'FqhR9jsBHwE', 'Linares BR', 'Classic Spirit 2008 1.0 - O que olhar antes de comprar', 'Análise honesta das limitações de projeto antigo equilibradas pelo baixíssimo custo de manutenção.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;
