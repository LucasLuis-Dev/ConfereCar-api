-- New vehicle models (reuses existing brands and existing Sandero model for sandero-1-0-12v-sce-2018)
INSERT INTO vehicle_models (id, brand_id, name, slug, segment) VALUES
('22222222-2222-2222-2222-222222222213', '11111111-1111-1111-1111-111111111103', 'Civic',  'civic',  'SEDA_MEDIO'),
('22222222-2222-2222-2222-222222222214', '11111111-1111-1111-1111-111111111102', 'Prisma', 'prisma', 'SEDA_COMPACTO'),
('22222222-2222-2222-2222-222222222215', '11111111-1111-1111-1111-111111111105', 'Polo',   'polo',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222216', '11111111-1111-1111-1111-111111111106', 'Argo',   'argo',   'HATCH_COMPACTO'),
('22222222-2222-2222-2222-222222222217', '11111111-1111-1111-1111-111111111104', 'HB20S',  'hb20s',  'SEDA_COMPACTO'),
('22222222-2222-2222-2222-222222222218', '11111111-1111-1111-1111-111111111109', 'Versa',  'versa',  'SEDA_COMPACTO'),
('22222222-2222-2222-2222-222222222219', '11111111-1111-1111-1111-111111111111', 'Duster', 'duster', 'SUV_COMPACTO')
ON CONFLICT (brand_id, slug) DO NOTHING;

-- 13. Honda Civic LXR 2.0 16V i-VTEC Automático (2014–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333313', '22222222-2222-2222-2222-222222222213', 'civic-2-0-lxr-2015', 'Civic LXR 2.0 16V i-VTEC Automático (2014–2016)', 'R20Z', 2014, 2016, 'AUTOMATIC', 'MEDIUM', 95, '/images/cars/civic-2-0-lxr-2015.jpg', 8.9,
    'Um dos sedãs médios mais desejados do mercado de usados. Donos elogiam dirigibilidade afiada, confiabilidade mecânica do conjunto R20Z + câmbio automático de 5 marchas e ótima revenda. Ressalvas para seguro elevado, porta-malas menor que rivais e peças de acabamento mais caras.',
    '{"displacementCc":1997,"powerHp":155,"torqueKgfm":19.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":449}'::jsonb,
    '{"pros":["Dirigibilidade esportiva e posição de guiar baixa","Conjunto mecânico Honda extremamente durável","Corrente de comando e câmbio automático confiável"],"cons":["Seguro costuma ser alto nas capitais","Frente baixa raspa facilmente em lombadas","Custo de peças originais de suspensão e acabamento"]}'::jsonb,
    '{"urbanKmL":8.2,"highwayKmL":12.8,"notes":"Média real com gasolina e câmbio automático de 5 marchas."}'::jsonb,
    '["ESTRADA","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0013-0000-0000-000000000001', '33333333-3333-3333-3333-333333333313', 'Coxim hidráulico do motor fadigado', 'Provoca vibração acentuada no volante e cabine ao parar no semáforo em D ou R; peça paralela dura pouco.', 'MEDIUM', 0.77, 980.00, 31),
('44444444-0013-0000-0000-000000000002', '33333333-3333-3333-3333-333333333313', 'Desgaste em buchas de bandeja e caixa de direção elétrica', 'Em unidades muito rodadas em pisos ruins aparecem folgas e estalos secos ao esterçar ou passar em valetas.', 'HIGH', 0.64, 2200.00, 22)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0013-0000-0000-000000000001', '33333333-3333-3333-3333-333333333313', 'CAMBIO', 'Conferir trocas do câmbio automático e fluido ATF', 'Teste reduções e engate P-R-N-D a quente; peça comprovante de troca do fluido original Honda ATF DW-1.', 'ESSENTIAL', 1),
('55555555-0013-0000-0000-000000000002', '33333333-3333-3333-3333-333333333313', 'SUSPENSAO_FREIOS', 'Ouvir caixa de direção e suspensão traseira multilink', 'Esterce parado sobre piso áspero buscando estalos e verifique desgaste irregular dos pneus traseiros.', 'ESSENTIAL', 2),
('55555555-0013-0000-0000-000000000003', '33333333-3333-3333-3333-333333333313', 'MOTOR_VAZAMENTOS', 'Observar coxim superior direito e histórico de arrefecimento', 'Avalie vibração no volante em marcha lenta e procure trincas no suporte hidráulico lado passageiro.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333313', 4420.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":280.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":420.00,"sampleSize":12,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":260.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1340.00,"sampleSize":11,"trustedBrands":["KYB","Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio automático (ATF DW-1)","medianPriceBrl":1120.00,"sampleSize":9,"trustedBrands":["Honda Genuine","Idemitsu"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":1000.00,"sampleSize":10,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333313', '014074-0', 'dezembro de 2026', 2015, 70900.00, 62400.00, 68100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0013-0000-0000-000000000001', '33333333-3333-3333-3333-333333333313', 'Dono há 4 anos', 'YouTube', 9.2, 'É o tipo de carro que entrega prazer ao dirigir e não dá dor de cabeça se fizer revisão preventiva. Só o seguro e os pneus que pesam mais.', 42, NOW() - INTERVAL '10 days'),
('66666666-0013-0000-0000-000000000002', '33333333-3333-3333-3333-333333333313', 'Ex-proprietário (130 mil km)', 'Reddit r/carros', 8.7, 'Troquei coxim hidráulico original e fluido do câmbio aos 100 mil km. Rodava em estrada com estabilidade excelente e consumo perto de 13 km/L.', 29, NOW() - INTERVAL '22 days'),
('66666666-0013-0000-0000-000000000003', '33333333-3333-3333-3333-333333333313', 'Dono há 2 anos', 'Opinião de Donos', 8.8, 'Painel em dois níveis continua atual e muito ergonômico. O único cuidado é evitar unidades rebaixadas ou sem histórico.', 17, NOW() - INTERVAL '35 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0013-0000-0000-000000000001', '33333333-3333-3333-3333-333333333313', 'i5o4UxvAVXc', 'Opinião Sincera', 'Honda Civic LXR 2015: Melhor CARRO usado BARATO? Seguro, preço, consumo, problemas', 'Destaca a robustez mecânica do motor 2.0 e a excelente dirigibilidade frente ao Corolla, reforçando atenção ao seguro elevado e ao histórico de coxim e fluido de câmbio.', 'RECOMENDADO', 1),
('77777777-0013-0000-0000-000000000002', '33333333-3333-3333-3333-333333333313', 'YtFcD1QyyZM', 'Tudo de carro', 'Avaliação Honda Civic G9 LXR 2015 - 2.0 AUTOMÁTICO - Vale a pena?', 'Aponta o G9 2.0 como uma das compras mais racionais entre sedãs médios usados pela confiabilidade e boa revenda, com ressalva para o consumo urbano mais alto.', 'RECOMENDADO', 2),
('77777777-0013-0000-0000-000000000003', '33333333-3333-3333-3333-333333333313', '8hS4eJ31_Yc', 'Carros com Tiago', 'AVALIAÇÃO HONDA CIVIC LXR 2.0 2015 vale a pena?', 'Elogia acabamento, ergonomia e respostas do motor i-VTEC; recomenda inspecionar buchas de suspensão traseira e evitar carros com manutenção negligenciada.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 14. Chevrolet Prisma LTZ 1.4 8V SPE/4 (2013–2016)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333314', '22222222-2222-2222-2222-222222222214', 'prisma-1-4-spe4-2015', 'Prisma LTZ 1.4 8V SPE/4 (2013–2016)', 'SPE/4', 2013, 2016, 'MANUAL', 'LOW', 93, '/images/cars/prisma-1-4-spe4-2015.jpg', 8.5,
    'Sedã compacto preferido por famílias e quem quer manutenção simples com porta-malas enorme (500L). Donos elogiam robustez do motor Família I, bom desempenho do 1.4 e liquidez altíssima; criticam acabamento simples e vazamento na tampa de válvulas.',
    '{"displacementCc":1389,"powerHp":106,"torqueKgfm":13.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":500}'::jsonb,
    '{"pros":["Porta-malas gigante de 500 litros","Mecânica barata e conhecida em todo o país","Ótimo valor de revenda e facilidade de seguro"],"cons":["Acabamento interno simples em plástico duro","Tampa de válvulas plástica tende a vazar óleo","Espaço traseiro apenas mediano para adultos altos"]}'::jsonb,
    '{"urbanKmL":9.5,"highwayKmL":13.6,"notes":"Média real com gasolina em uso misto."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0014-0000-0000-000000000001', '33333333-3333-3333-3333-333333333314', 'Vazamento na junta da tampa de válvulas', 'Tampa plástica deforma com calor e deixa escorrer óleo na frente do bloco, exigindo troca da junta ou do conjunto.', 'MEDIUM', 0.76, 390.00, 27),
('44444444-0014-0000-0000-000000000002', '33333333-3333-3333-3333-333333333314', 'Falha na bobina de ignição e reservatório de água', 'Bobina resseca causando falhas e luz de injeção; reservatório de expansão pode trincar com o tempo.', 'MEDIUM', 0.65, 520.00, 20)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0014-0000-0000-000000000001', '33333333-3333-3333-3333-333333333314', 'MOTOR_VAZAMENTOS', 'Conferir tampa de válvulas, correia e arrefecimento', 'Procure marcas de óleo no bloco e cheque se o reservatório está trincado ou com água de torneira.', 'ESSENTIAL', 1),
('55555555-0014-0000-0000-000000000002', '33333333-3333-3333-3333-333333333314', 'CARROCERIA_DOC', 'Checar histórico de uso em aplicativo ou táxi', 'Verifique desgaste de volante, pedais, bancos e alinhamento do porta-malas de 500L.', 'ESSENTIAL', 2),
('55555555-0014-0000-0000-000000000003', '33333333-3333-3333-3333-333333333314', 'ELETRICA', 'Testar MyLink e marcador de combustível', 'Confirme funcionamento do touch screen e se o ponteiro de combustível oscila indevidamente.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333314', 2740.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":175.00,"sampleSize":19,"trustedBrands":["Mann","Mahle","ACDelco"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":150.00,"sampleSize":16,"trustedBrands":["NGK","ACDelco"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":160.00,"sampleSize":20,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":775.00,"sampleSize":14,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1005.00,"sampleSize":12,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":475.00,"sampleSize":17,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333314', '004426-1', 'dezembro de 2026', 2015, 49600.00, 43600.00, 47600.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0014-0000-0000-000000000001', '33333333-3333-3333-3333-333333333314', 'Dono há 4 anos', 'YouTube', 8.7, 'Cabe mala de viagem inteira da família sem esforço e a manutenção nunca me assustou. Carro muito honesto.', 34, NOW() - INTERVAL '11 days'),
('66666666-0014-0000-0000-000000000002', '33333333-3333-3333-3333-333333333314', 'Dono há 2 anos (88 mil km)', 'Reddit r/carros', 8.3, 'Fiz correia dentada e junta da tampa de válvulas logo na compra e nunca mais incomodou. Excelente consumo na rodovia.', 21, NOW() - INTERVAL '26 days'),
('66666666-0014-0000-0000-000000000003', '33333333-3333-3333-3333-333333333314', 'Ex-proprietário', 'Opinião de Donos', 8.4, 'Fácil de vender e fácil de consertar em qualquer cidade do interior. Só poderia ter isolamento acústico melhor.', 14, NOW() - INTERVAL '39 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0014-0000-0000-000000000001', '33333333-3333-3333-3333-333333333314', 'vm4cax83rLA', 'Opinião Sincera', 'Chevrolet Prisma LT 2015 - Melhor carro barato e completo para família?', 'Recomenda fortemente para famílias que buscam porta-malas amplo e baixo custo de oficina, lembrando de evitar exemplares ex-app sem revisões.', 'RECOMENDADO', 1),
('77777777-0014-0000-0000-000000000002', '33333333-3333-3333-3333-333333333314', 'jHCaHcPygGI', 'Carros do Xenão', 'Chevrolet Prisma 1.4 LTZ 2015, um Voyage do século 21', 'Elogia o bom acerto mecânico, ergonomia e conectividade do LTZ; aponta o acabamento rígido e a tampa de válvulas plástica como detalhes comuns.', 'RECOMENDADO', 2),
('77777777-0014-0000-0000-000000000003', '33333333-3333-3333-3333-333333333314', 'dY-Yw7JKT0o', 'Meu Carro LifeStyle', 'GM PRISMA - OPINIÃO SINCERA de DONO em 4 ANOS!', 'Relato prático de longo prazo confirmando liquidez altíssima, manutenção previsível e ótimo desempenho do motor 1.4 na estrada.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 15. Volkswagen Polo 1.6 16V MSI Manual (2018–2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333315', '22222222-2222-2222-2222-222222222215', 'polo-1-6-msi-2019', 'Polo 1.6 16V MSI Manual (2018–2020)', 'EA211', 2018, 2020, 'MANUAL', 'LOW', 92, '/images/cars/polo-1-6-msi-2019.jpg', 8.8,
    'Destaque em segurança (plataforma MQB, 4 airbags e controle de estabilidade) e dirigibilidade muito superior aos compactos antigos. Donos elogiam o motor aspirado EA211 confiável e econômico; apontam acabamento simples em plástico e ruídos de painel.',
    '{"displacementCc":1598,"powerHp":117,"torqueKgfm":16.5,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":300}'::jsonb,
    '{"pros":["Plataforma MQB moderna com excelente segurança","Câmbio manual MQ200 de engates referenciais","Motor 1.6 EA211 aspirado robusto e econômico"],"cons":["Acabamento interno inteiro em plástico duro","Ruídos parasitas nas portas e painel","Revisões de correia e bomba d''água pedem atenção"]}'::jsonb,
    '{"urbanKmL":9.8,"highwayKmL":14.2,"notes":"Média real com gasolina em uso misto."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0015-0000-0000-000000000001', '33333333-3333-3333-3333-333333333315', 'Ruídos internos e batentes da suspensão traseira', 'Acabamento de portas gera grilos em asfalto ruim e batentes traseiros ressecam rapidamente causando rangidos.', 'LOW', 0.72, 420.00, 24),
('44444444-0015-0000-0000-000000000002', '33333333-3333-3333-3333-333333333315', 'Vazamento na carcaça da bomba d''água EA211', 'Conjunto plástico da bomba d''água pode apresentar microvazamento com baixa quilometragem se o aditivo for negligenciado.', 'HIGH', 0.58, 1250.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0015-0000-0000-000000000001', '33333333-3333-3333-3333-333333333315', 'MOTOR_VAZAMENTOS', 'Conferir nível do reservatório e correia dentada EA211', 'Verifique se há resíduos rosados de vazamento perto da bomba d''água e confirme prazo de troca da correia.', 'ESSENTIAL', 1),
('55555555-0015-0000-0000-000000000002', '33333333-3333-3333-3333-333333333315', 'SUSPENSAO_FREIOS', 'Passar em lombada ouvindo rangidos traseiros', 'Teste em baixa velocidade procurando rangidos secos de buchas e batentes traseiros.', 'RECOMMENDED', 2),
('55555555-0015-0000-0000-000000000003', '33333333-3333-3333-3333-333333333315', 'ELETRICA', 'Testar central multimídia, sensores e ar-condicionado', 'Cheque estabilidade da conexão Android Auto/CarPlay e eficiência do ar-condicionado.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333315', 3220.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":210.00,"sampleSize":17,"trustedBrands":["Mann","Mahle","Hengst"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":220.00,"sampleSize":14,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":195.00,"sampleSize":16,"trustedBrands":["TRW","Bosch","Cobreq"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":910.00,"sampleSize":12,"trustedBrands":["Cofap","Monroe","Nakata"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1085.00,"sampleSize":11,"trustedBrands":["LuK","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":600.00,"sampleSize":14,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333315', '005478-0', 'dezembro de 2026', 2019, 64800.00, 57000.00, 62200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0015-0000-0000-000000000001', '33333333-3333-3333-3333-333333333315', 'Dono há 3 anos', 'YouTube', 9.0, 'Excelente estabilidade na estrada e segurança bem acima da média. O 1.6 MSI anda muito bem sem o custo extra de manutenção do turbo.', 37, NOW() - INTERVAL '7 days'),
('66666666-0015-0000-0000-000000000002', '33333333-3333-3333-3333-333333333315', 'Dono há 2 anos (64 mil km)', 'Reddit r/carros', 8.6, 'Mecânica bem simples e consumo ótimo. Os plásticos do painel fazem uns estalinhos, mas no conjunto é difícil achar melhor até 65 mil.', 25, NOW() - INTERVAL '19 days'),
('66666666-0015-0000-0000-000000000003', '33333333-3333-3333-3333-333333333315', 'Proprietário em MG', 'Opinião de Donos', 8.8, 'Câmbio manual delicioso de engatar e direção elétrica muito precisa. Só fique de olho no aditivo do radiador.', 16, NOW() - INTERVAL '30 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0015-0000-0000-000000000001', '33333333-3333-3333-3333-333333333315', 'nQeQX9YvsFA', 'Opinião Sincera', 'VW Polo 1.6 MSI - Melhor que a versão Turbo? Avaliação completa', 'Compara o custo-benefício frente ao TSI destacando a menor complexidade mecânica, ótima economia e segurança da plataforma MQB, apesar do acabamento simples.', 'RECOMENDADO', 1),
('77777777-0015-0000-0000-000000000002', '33333333-3333-3333-3333-333333333315', 'r13LyXUsD60', 'Carros com Tiago', 'Vale a pena um Polo MSI na faixa dos 65 mil?', 'Aponta o Polo MSI como opção muito racional na faixa dos R$ 65 mil para quem prioriza confiabilidade, estabilidade e revenda sólida.', 'RECOMENDADO', 2),
('77777777-0015-0000-0000-000000000003', '33333333-3333-3333-3333-333333333315', 'ql0ZkySnY-c', 'Carros do Xenão', 'Volkswagen Polo 1.6 - Anda bem e é econômico?', 'Elogia o acerto de chassi e desempenho honesto do motor EA211, criticando os plásticos rígidos e a falta de itens básicos em versões de entrada.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 16. Fiat Argo Drive 1.0 6V Firefly (2018–2020)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333316', '22222222-2222-2222-2222-222222222216', 'argo-1-0-firefly-2019', 'Argo Drive 1.0 6V Firefly (2018–2020)', 'Firefly', 2018, 2020, 'MANUAL', 'LOW', 90, '/images/cars/argo-1-0-firefly-2019.jpg', 8.5,
    'Hatch moderno de visual atual, corrente de comando e excelente consumo urbano. Donos elogiam o bom acabamento para a categoria e a direção elétrica leve; criticam o desempenho modesto em estrada e o isolamento acústico simples.',
    '{"displacementCc":999,"powerHp":77,"torqueKgfm":10.9,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":300}'::jsonb,
    '{"pros":["Motor 1.0 Firefly com corrente de comando e ótimo torque em baixa","Visual moderno e boa ergonomia interna","Cesta de peças muito acessível em todo o Brasil"],"cons":["Fôlego limitado para ultrapassagens em rodovia","Acabamento com ruídos leves após alta quilometragem","Câmbio manual tem engates menos precisos que VW"]}'::jsonb,
    '{"urbanKmL":11.2,"highwayKmL":14.5,"notes":"Média real com gasolina em uso urbano e misto."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0016-0000-0000-000000000001', '33333333-3333-3333-3333-333333333316', 'Ruídos no painel e batentes de porta', 'Vibração natural do 3 cilindros acelera surgimento de ruídos no painel e guarnições em pisos irregulares.', 'LOW', 0.69, 320.00, 19),
('44444444-0016-0000-0000-000000000002', '33333333-3333-3333-3333-333333333316', 'Desgaste precoce de velas e tampa do reservatório', 'Sensibilidade a combustível ruim e tampa de arrefecimento que perde vedação exigem manutenção preventiva simples.', 'LOW', 0.55, 290.00, 15)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0016-0000-0000-000000000001', '33333333-3333-3333-3333-333333333316', 'MOTOR_VAZAMENTOS', 'Ouvir funcionamento em frio e checar nível do arrefecimento', 'Confirme ausência de fumaça ou barulho excessivo de corrente e verifique líquido limpo no reservatório.', 'ESSENTIAL', 1),
('55555555-0016-0000-0000-000000000002', '33333333-3333-3333-3333-333333333316', 'CARROCERIA_DOC', 'Avaliar sinais de uso como carro de locadora ou app', 'Cheque desgaste do volante, manopla de câmbio e histórico de quilometragem nas revisões.', 'ESSENTIAL', 2),
('55555555-0016-0000-0000-000000000003', '33333333-3333-3333-3333-333333333316', 'ELETRICA', 'Testar central UConnect e direção elétrica', 'Verifique alinhamento do volante, ausência de luz de direção no painel e funcionamento do espelhamento.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333316', 2580.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":165.00,"sampleSize":18,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 3 velas de ignição","medianPriceBrl":135.00,"sampleSize":15,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":150.00,"sampleSize":19,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":760.00,"sampleSize":13,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":960.00,"sampleSize":11,"trustedBrands":["LuK","Sachs","Valeo"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":410.00,"sampleSize":14,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333316', '001494-0', 'dezembro de 2026', 2019, 54900.00, 48300.00, 52700.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0016-0000-0000-000000000001', '33333333-3333-3333-3333-333333333316', 'Dono há 3 anos', 'YouTube', 8.7, 'Muito econômico na cidade e ágil nas saídas de semáforo para um 1.0. Ótimo acabamento comparado ao que eu tinha antes.', 28, NOW() - INTERVAL '14 days'),
('66666666-0016-0000-0000-000000000002', '33333333-3333-3333-3333-333333333316', 'Dono há 2 anos (58 mil km)', 'Reddit r/carros', 8.4, 'Motor Firefly não dá susto nenhum e é barato de manter. Na estrada exige paciência em subidas, mas na cidade é imbatível.', 20, NOW() - INTERVAL '27 days'),
('66666666-0016-0000-0000-000000000003', '33333333-3333-3333-3333-333333333316', 'Primeiro carro', 'Opinião de Donos', 8.4, 'Direção super leve para estacionar, multimídia boa e peças em qualquer esquina.', 13, NOW() - INTERVAL '41 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0016-0000-0000-000000000001', '33333333-3333-3333-3333-333333333316', 'dRycpBhJ5dw', 'Carros do Xenão', 'Fiat Argo 1.0 Drive 2019: ECONÔMICO, ESPAÇOSO e ANDA BEM!', 'Destaca o ótimo custo-benefício urbano, consumo baixo e design moderno, apontando o desempenho rodoviário modesto típico de 1.0 aspirado.', 'RECOMENDADO', 1),
('77777777-0016-0000-0000-000000000002', '33333333-3333-3333-3333-333333333316', 'bgDHfgo_Fjw', 'Carro Chefe', 'Avaliação Fiat Argo 1.0 Drive 2019', 'Elogia ergonomia, acabamento visual agradável e robustez da linha Firefly, com ressalva ao engate de câmbio e espaço traseiro regular.', 'RECOMENDADO', 2),
('77777777-0016-0000-0000-000000000003', '33333333-3333-3333-3333-333333333316', 'mPpZVDukeRE', 'Carros com Camanzi', 'Fiat Argo Drive 1.0 | TESTE com Camanzi', 'Avaliação prática confirmando suavidade de direção elétrica, bom torque em baixas rotações na cidade e manutenção simples.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 17. Renault Sandero Expression 1.0 12V SCe (2017–2019) — Segunda geração isolada do D4D 2012 (RF01)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333317', '22222222-2222-2222-2222-222222222222', 'sandero-1-0-12v-sce-2018', 'Sandero Expression 1.0 12V SCe (2017–2019)', 'B4D', 2017, 2019, 'MANUAL', 'LOW', 88, '/images/cars/sandero-1-0-12v-sce-2018.jpg', 8.3,
    'Evolução clara sobre o Sandero 1.0 D4D anterior: ganhou motor 3 cilindros SCe com corrente de comando, mais economia e direção eletro-hidráulica. Donos valorizam espaço gigante e robustez; alertam para possíveis vazamentos e histórico de uso severo/app.',
    '{"displacementCc":999,"powerHp":82,"torqueKgfm":10.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":320}'::jsonb,
    '{"pros":["Motor 1.0 SCe muito mais econômico e com corrente de comando","Espaço interno e porta-malas de 320L acima da média","Suspensão aguenta ruas esburacadas com facilidade"],"cons":["Acabamento interno simples e espartano","Unidades muito rodadas em aplicativo exigem cuidado","Vibração típica de 3 cilindros em marcha lenta"]}'::jsonb,
    '{"urbanKmL":10.8,"highwayKmL":14.3,"notes":"Bem mais econômico que a geração D4D (2011–2014)."}'::jsonb,
    '["PRIMEIRO_CARRO","URBANO","FAMILIA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0017-0000-0000-000000000001', '33333333-3333-3333-3333-333333333317', 'Suor de óleo na tampa de válvulas e retentor', 'Unidades com alta quilometragem ou óleo incorreto apresentam vazamento leve na parte superior do motor SCe.', 'MEDIUM', 0.63, 460.00, 18),
('44444444-0017-0000-0000-000000000002', '33333333-3333-3333-3333-333333333317', 'Desgaste de coifas e coxins do motor', 'Vibração do 3 cilindros e uso urbano pesado aceleram fadiga do coxim inferior e da coifa do semieixo.', 'MEDIUM', 0.60, 410.00, 16)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0017-0000-0000-000000000001', '33333333-3333-3333-3333-333333333317', 'MOTOR_VAZAMENTOS', 'Verificar vazamento de óleo e recalls do motor B4D', 'Confira tampa de válvulas, nível de óleo e consulte chassi para verificar campanhas de recall concluídas.', 'ESSENTIAL', 1),
('55555555-0017-0000-0000-000000000002', '33333333-3333-3333-3333-333333333317', 'SUSPENSAO_FREIOS', 'Checar coifa do semieixo e coxins', 'Vire o volante todo e observe graxa/óleo vazando próximo ao câmbio e vibração excessiva em marcha lenta.', 'ESSENTIAL', 2),
('55555555-0017-0000-0000-000000000003', '33333333-3333-3333-3333-333333333317', 'CARROCERIA_DOC', 'Inspecionar sinais de uso em aplicativo', 'Compare desgaste do banco do motorista, volante e pedais com a quilometragem anunciada.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333317', 2610.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":170.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 3 velas de ignição","medianPriceBrl":150.00,"sampleSize":13,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":155.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":760.00,"sampleSize":12,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":955.00,"sampleSize":11,"trustedBrands":["LuK","Valeo","Sachs"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":420.00,"sampleSize":13,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333317', '025243-3', 'dezembro de 2026', 2018, 45900.00, 40400.00, 44100.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0017-0000-0000-000000000001', '33333333-3333-3333-3333-333333333317', 'Dono há 3 anos', 'YouTube', 8.5, 'Muito mais econômico que o Sandero antigo. Cabe a família toda com folga e a manutenção é muito barata.', 26, NOW() - INTERVAL '13 days'),
('66666666-0017-0000-0000-000000000002', '33333333-3333-3333-3333-333333333317', 'Dono há 2 anos (74 mil km)', 'Reddit r/carros', 8.1, 'Fuja dos carros de Uber moídos. Pegando um de particular com óleo em dia, é excelente carro de trabalho e cidade.', 19, NOW() - INTERVAL '24 days'),
('66666666-0017-0000-0000-000000000003', '33333333-3333-3333-3333-333333333317', 'Ex-proprietário', 'Opinião de Donos', 8.2, 'Acabamento simples, mas espaço interno e altura do solo salvam demais no dia a dia.', 14, NOW() - INTERVAL '38 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0017-0000-0000-000000000001', '33333333-3333-3333-3333-333333333317', '9nY-hl25e_M', 'Marcos Camargo - autos tv', 'SANDERO 1.0 USADO: boa compra? Recall, motor, consumo e problemas comuns', 'Analisa os pontos fortes do motor SCe e alerta objetivamente sobre recalls, histórico de aplicativo e vazamentos de óleo em exemplares negligenciados.', 'COM_RESSALVAS', 1),
('77777777-0017-0000-0000-000000000002', '33333333-3333-3333-3333-333333333317', 'iYGcGzdX6S8', 'Meu Carro LifeStyle', 'RENAULT SANDERO - O "FRANCÊS" CONFIÁVEL que ENGANOU VOCÊ!', 'Desmistifica a fama ruim de carros franceses mostrando que o Sandero é simples, robusto e muito barato de manter no Brasil.', 'RECOMENDADO', 2),
('77777777-0017-0000-0000-000000000003', '33333333-3333-3333-3333-333333333317', 'U3fZE6r8u_U', 'ROA Carros', 'Renault Sandero 2018 versão Authentique 1.0 é um bom carro', 'Mostra o amplo espaço interno, economia no dia a dia e simplicidade mecânica como principais argumentos de compra racional.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 18. Hyundai HB20S Premium 1.6 16V Automático (2016–2018)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333318', '22222222-2222-2222-2222-222222222217', 'hb20s-1-6-gamma-2017', 'HB20S Premium 1.6 16V Automático (2016–2018)', 'Gamma', 2016, 2018, 'AUTOMATIC', 'MEDIUM', 91, '/images/cars/hb20s-1-6-gamma-2017.jpg', 8.6,
    'Excelente sedã automático com câmbio de 6 marchas confiável e motor 1.6 Gamma de corrente de comando. Donos elogiam acabamento acima da média, conforto e revenda rápida; criticam consumo urbano moderado e suspensão traseira macia demais quando carregado.',
    '{"displacementCc":1591,"powerHp":128,"torqueKgfm":16.5,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":450}'::jsonb,
    '{"pros":["Motor 1.6 Gamma forte e com corrente de comando","Câmbio automático de 6 marchas suave e durável","Acabamento interno acima dos rivais diretos"],"cons":["Consumo urbano apenas mediano com automático","Suspensão traseira cede fácil com 4 passageiros e malas","Custo de funilaria e peças de acabamento Hyundai"]}'::jsonb,
    '{"urbanKmL":8.6,"highwayKmL":13.1,"notes":"Média real com gasolina e câmbio automático de 6 marchas."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0018-0000-0000-000000000001', '33333333-3333-3333-3333-333333333318', 'Suspensão traseira batendo fim de curso', 'Molas e amortecedores traseiros macios fazem o carro raspar e bater seco quando viaja carregado.', 'MEDIUM', 0.74, 780.00, 26),
('44444444-0018-0000-0000-000000000002', '33333333-3333-3333-3333-333333333318', 'Vazamento na caixa de direção hidráulica', 'Retentores e mangueiras podem apresentar suor de fluido hidráulico após alta quilometragem urbana.', 'MEDIUM', 0.59, 1350.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0018-0000-0000-000000000001', '33333333-3333-3333-3333-333333333318', 'CAMBIO', 'Testar câmbio automático de 6 marchas em subidas', 'Observe suavidade entre 2ª e 3ª marchas e peça histórico de troca do fluido de transmissão.', 'ESSENTIAL', 1),
('55555555-0018-0000-0000-000000000002', '33333333-3333-3333-3333-333333333318', 'SUSPENSAO_FREIOS', 'Verificar amortecedores traseiros e caixa de direção', 'Procure marcas de óleo nos amortecedores traseiros e sob a caixa de direção hidráulica.', 'ESSENTIAL', 2),
('55555555-0018-0000-0000-000000000003', '33333333-3333-3333-3333-333333333318', 'ELETRICA', 'Checar blueMedia, sensores e rebatimento de retrovisores', 'Teste todas as funções elétricas da versão Premium e ausência de alertas no painel.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333318', 3580.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":225.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":240.00,"sampleSize":14,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":210.00,"sampleSize":17,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1020.00,"sampleSize":12,"trustedBrands":["Cofap","Monroe","KYB"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio automático (ATF SP-IV)","medianPriceBrl":1065.00,"sampleSize":9,"trustedBrands":["Hyundai Genuine","Motul"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":820.00,"sampleSize":11,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333318', '015116-5', 'dezembro de 2026', 2017, 63400.00, 55800.00, 60900.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0018-0000-0000-000000000001', '33333333-3333-3333-3333-333333333318', 'Dono há 3 anos', 'YouTube', 8.8, 'O câmbio automático de 6 marchas faz o carro andar super bem e suave. Na cidade bebe um pouco mais, mas compensa em conforto.', 32, NOW() - INTERVAL '15 days'),
('66666666-0018-0000-0000-000000000002', '33333333-3333-3333-3333-333333333318', 'Dono há 2 anos (81 mil km)', 'Reddit r/carros', 8.5, 'Bom porta-malas e ótimo acabamento. Só precisa tomar cuidado em lombada quando o carro está cheio porque a traseira abaixa bem.', 23, NOW() - INTERVAL '28 days'),
('66666666-0018-0000-0000-000000000003', '33333333-3333-3333-3333-333333333318', 'Ex-proprietário', 'Opinião de Donos', 8.5, 'Nunca me deixou na mão em viagens. Vendi rápido acima da média dos concorrentes.', 14, NOW() - INTERVAL '44 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0018-0000-0000-000000000001', '33333333-3333-3333-3333-333333333318', 'wINUg3LFnpA', 'Carros do Xenão', 'Hyundai HB20S 1.6 Automático 2016 - Bonito, confortável e confiável', 'Elogia suavidade do câmbio de 6 marchas, desempenho e visual, com alerta ao consumo urbano mais elevado e custo de seguro/peças.', 'COM_RESSALVAS', 1),
('77777777-0018-0000-0000-000000000002', '33333333-3333-3333-3333-333333333318', 'DntKY2bOOpw', 'Rodrigo M Car', 'PONTOS POSITIVOS E NEGATIVOS DO HYUNDAI HB20S PREMIUM 1.6 AT 2017', 'Visão real de proprietário destacando robustez mecânica e pacote completo da versão Premium frente à suspensão traseira macia.', 'RECOMENDADO', 2),
('77777777-0018-0000-0000-000000000003', '33333333-3333-3333-3333-333333333318', '3M68xS1PTgU', 'Automobi 2.0', 'MELHOR SEDÃ AUTOMÁTICO DE R$ 60.000! Prisma LTZ vs HB20S Premium', 'Compara diretamente os dois rivais apontando vantagem do HB20S em acabamento e câmbio de 6 marchas para quem busca conforto.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- 19. Nissan Versa SL 1.6 16V CVT (2016–2019)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333319', '22222222-2222-2222-2222-222222222218', 'versa-1-6-hr16de-2017', 'Versa SL 1.6 16V CVT (2016–2019)', 'HR16DE', 2016, 2019, 'CVT', 'MEDIUM', 89, '/images/cars/versa-1-6-hr16de-2017.jpg', 8.7,
    'Imbatível em espaço interno traseiro na categoria de compactos, aliado ao motor HR16DE super confiável com corrente de comando e câmbio CVT econômico. Donos elogiam conforto familiar; alertam para troca rigorosa do fluido NS-3 do CVT e isolamento acústico.',
    '{"displacementCc":1598,"powerHp":111,"torqueKgfm":15.1,"fuelType":"FLEX","timingType":"TIMING_CHAIN","trunkCapacityLiters":460}'::jsonb,
    '{"pros":["Espaço traseiro digno de sedã médio","Motor HR16DE durável e econômico com corrente","Câmbio CVT muito confortável no trânsito urbano"],"cons":["Acabamento simples e visual conservador","Fluido do CVT exige troca periódica correta","Isolamento acústico deixa passar ruído de motor"]}'::jsonb,
    '{"urbanKmL":10.2,"highwayKmL":14.1,"notes":"Média real com gasolina e câmbio automático CVT."}'::jsonb,
    '["URBANO","FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0019-0000-0000-000000000001', '33333333-3333-3333-3333-333333333319', 'Desgaste do câmbio CVT por falta de troca de fluido', 'Sem substituição periódica do fluido NS-3 o CVT superaquece e perde pressão, podendo gerar reparo elevado.', 'CRITICAL', 0.56, 6500.00, 21),
('44444444-0019-0000-0000-000000000002', '33333333-3333-3333-3333-333333333319', 'Bandejas e bieletas sensíveis em piso ruim', 'Uso urbano severo (incluindo aplicativo) antecipa folgas em pivôs, buchas de bandeja e coxins.', 'LOW', 0.67, 680.00, 18)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0019-0000-0000-000000000001', '33333333-3333-3333-3333-333333333319', 'CAMBIO', 'Exigir comprovante de troca do fluido CVT (NS-3)', 'Em test drive, observe patinação, trancos ou zumbidos agudos vindo da transmissão e confirme histórico de revisão.', 'ESSENTIAL', 1),
('55555555-0019-0000-0000-000000000002', '33333333-3333-3333-3333-333333333319', 'SUSPENSAO_FREIOS', 'Testar suspensão dianteira em asfalto irregular', 'Procure batidas secas em bandejas, bieletas e folgas na direção elétrica.', 'RECOMMENDED', 2),
('55555555-0019-0000-0000-000000000003', '33333333-3333-3333-3333-333333333319', 'CARROCERIA_DOC', 'Avaliar procedência (evitar ex-app sem manutenção)', 'Cheque desgaste interno, estado dos bancos e registros de manutenção preventiva.', 'ESSENTIAL', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333319', 3890.00, 'MEDIUM', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":230.00,"sampleSize":14,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas Iridium","medianPriceBrl":380.00,"sampleSize":11,"trustedBrands":["NGK","Denso"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":220.00,"sampleSize":15,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":1040.00,"sampleSize":11,"trustedBrands":["KYB","Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Troca fluido câmbio CVT (NS-3)","medianPriceBrl":1290.00,"sampleSize":9,"trustedBrands":["Nissan Genuine","Idemitsu"]},{"partCategory":"CORREIAS","partName":"Correia de acessórios + tensor","medianPriceBrl":730.00,"sampleSize":10,"trustedBrands":["Gates","Dayco"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333319', '023143-6', 'dezembro de 2026', 2017, 56200.00, 49500.00, 54000.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0019-0000-0000-000000000001', '33333333-3333-3333-3333-333333333319', 'Dono há 3 anos', 'YouTube', 8.9, 'Ninguém acredita no espaço do banco traseiro até sentar lá. Muito econômico e zero dor de cabeça trocando o óleo do CVT na hora certa.', 30, NOW() - INTERVAL '16 days'),
('66666666-0019-0000-0000-000000000002', '33333333-3333-3333-3333-333333333319', 'Dono há 2 anos (95 mil km)', 'Reddit r/carros', 8.5, 'Comprei sabendo do histórico do câmbio. Motor HR16DE é indestrutível e a manutenção básica é bem honesta.', 22, NOW() - INTERVAL '29 days'),
('66666666-0019-0000-0000-000000000003', '33333333-3333-3333-3333-333333333319', 'Uso familiar', 'Opinião de Donos', 8.7, 'Cabe cadeirinha infantil com folga e ainda sobra espaço. Ótima escolha racional.', 15, NOW() - INTERVAL '42 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0019-0000-0000-000000000001', '33333333-3333-3333-3333-333333333319', 'GMPQ3Nr8cPA', 'Bate-papo automotivo', 'NISSAN VERSA SL 1.6 CVT 2017 | AVALIAÇÃO em detalhes', 'Destaca o espaço interno imbatível, suavidade do CVT e bom pacote de equipamentos do SL, reforçando atenção ao histórico do fluido.', 'RECOMENDADO', 1),
('77777777-0019-0000-0000-000000000002', '33333333-3333-3333-3333-333333333319', 'JXUb2Zj6JB0', 'Cal e Carros', 'OPINIÃO DE DONO APÓS 1 ANO COM O NISSAN VERSA 1.6 SL', 'Relata custos reais de uso, economia na rodovia e detalhes práticos para observar antes de comprar um exemplar usado.', 'RECOMENDADO', 2),
('77777777-0019-0000-0000-000000000003', '33333333-3333-3333-3333-333333333319', 'OxzOd-iwh3Y', 'Edson Viana', 'Nissan Versa 1.6 Ponto positivo e negativo', 'Resume prós (confiabilidade japonesa, espaço traseiro e consumo) e contras (visual simples, acabamento e cuidados do câmbio CVT).', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- 20. Renault Duster Dynamique 1.6 16V Manual (2015–2017)
INSERT INTO vehicle_generations (id, model_id, slug, display_name, engine_code, year_start, year_end, transmission, maintenance_tier, popularity_score, thumbnail_url, owner_rating, review_consensus, specs_json, pros_cons_json, consumption_json, usage_profiles_json, published, updated_at)
VALUES (
    '33333333-3333-3333-3333-333333333320', '22222222-2222-2222-2222-222222222219', 'duster-1-6-16v-2016', 'Duster Dynamique 1.6 16V Manual (2015–2017)', 'K4M', 2015, 2017, 'MANUAL', 'LOW', 90, '/images/cars/duster-1-6-16v-2016.jpg', 8.4,
    'SUV compacto raiz para quem busca robustez extrema, altura do solo generosa e porta-malas amplo (475L) sem custo de SUV caro. Donos elogiam o motor K4M consagrado e suspensão indestrutível; apontam consumo urbano mais alto e acabamento bem simples.',
    '{"displacementCc":1598,"powerHp":115,"torqueKgfm":15.9,"fuelType":"FLEX","timingType":"TIMING_BELT","trunkCapacityLiters":475}'::jsonb,
    '{"pros":["Suspensão extremamente robusta para estradas de terra e buracos","Porta-malas amplo de 475L e ótimo espaço interno","Mecânica K4M simples, barata e confiável"],"cons":["Consumo urbano elevado pelo peso e aerodinâmica","Acabamento espartano com ruídos internos","Desempenho apenas modesto em ultrapassagens carregado"]}'::jsonb,
    '{"urbanKmL":8.1,"highwayKmL":11.3,"notes":"Média real com gasolina; câmbio manual mais curto privilegia força."}'::jsonb,
    '["FAMILIA","ESTRADA"]'::jsonb, TRUE, NOW()
) ON CONFLICT (slug) DO NOTHING;

INSERT INTO chronic_defects (id, generation_id, title, description, severity, recurrence_score, estimated_repair_cost_brl, source_count) VALUES
('44444444-0020-0000-0000-000000000001', '33333333-3333-3333-3333-333333333320', 'Falha nas bobinas individuais de ignição (K4M)', 'Bobinas tipo caneta ressecam com umidade e calor, causando falhas de cilindro e marcha lenta irregular.', 'MEDIUM', 0.71, 560.00, 23),
('44444444-0020-0000-0000-000000000002', '33333333-3333-3333-3333-333333333320', 'Marcador de combustível impreciso e coifas', 'Sensor de nível trava com facilidade e a coifa do semieixo lado câmbio pode rasgar causando vazamento de óleo.', 'MEDIUM', 0.62, 480.00, 17)
ON CONFLICT (id) DO NOTHING;

INSERT INTO checklist_items (id, generation_id, category, title, inspection_instruction, priority, display_order) VALUES
('55555555-0020-0000-0000-000000000001', '33333333-3333-3333-3333-333333333320', 'MOTOR_VAZAMENTOS', 'Conferir prazo da correia dentada e bobinas K4M', 'Exija nota da troca da correia dentada e bomba d''água; observe marcha lenta buscando falhas de ignição.', 'ESSENTIAL', 1),
('55555555-0020-0000-0000-000000000002', '33333333-3333-3333-3333-333333333320', 'SUSPENSAO_FREIOS', 'Olhar assoalho e coifa do semieixo lado câmbio', 'Verifique marcas de uso severo em trilhas/terra e confirme ausência de vazamento na coifa do semieixo.', 'ESSENTIAL', 2),
('55555555-0020-0000-0000-000000000003', '33333333-3333-3333-3333-333333333320', 'ELETRICA', 'Checar MediaNav, ar-condicionado e marcador de combustível', 'Teste o funcionamento do GPS/Bluetooth e observe se o marcador responde corretamente.', 'RECOMMENDED', 3)
ON CONFLICT (id) DO NOTHING;

INSERT INTO maintenance_basket_snapshots (generation_id, total_median_brl, maintenance_tier, items_json, collected_at) VALUES
('33333333-3333-3333-3333-333333333320', 3310.00, 'LOW', '[{"partCategory":"FILTROS","partName":"Kit filtros (óleo, ar, combustível, cabine)","medianPriceBrl":195.00,"sampleSize":16,"trustedBrands":["Mann","Mahle","Tecfil"]},{"partCategory":"VELAS","partName":"Jogo 4 velas de ignição","medianPriceBrl":180.00,"sampleSize":14,"trustedBrands":["NGK","Bosch"]},{"partCategory":"PASTILHAS_FREIO","partName":"Jogo pastilhas dianteiras","medianPriceBrl":185.00,"sampleSize":18,"trustedBrands":["Cobreq","TRW","Bosch"]},{"partCategory":"AMORTECEDORES","partName":"Par amortecedores dianteiros","medianPriceBrl":960.00,"sampleSize":12,"trustedBrands":["Cofap","Monroe"]},{"partCategory":"KIT_EMBREAGEM","partName":"Kit embreagem completo","medianPriceBrl":1140.00,"sampleSize":11,"trustedBrands":["LuK","Valeo","Sachs"]},{"partCategory":"CORREIAS","partName":"Kit correia dentada + tensor","medianPriceBrl":650.00,"sampleSize":15,"trustedBrands":["Gates","Contitech"]}]'::jsonb, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO fipe_snapshots (generation_id, fipe_code, reference_month, reference_year, fipe_price_brl, recommended_cash_min_brl, recommended_cash_max_brl, updated_at) VALUES
('33333333-3333-3333-3333-333333333320', '025184-4', 'dezembro de 2026', 2016, 58500.00, 51500.00, 56200.00, NOW())
ON CONFLICT (generation_id) DO NOTHING;

INSERT INTO owner_reviews (id, generation_id, author_label, source_platform, rating, quote, helpful_count, created_at) VALUES
('66666666-0020-0000-0000-000000000001', '33333333-3333-3333-3333-333333333320', 'Dono há 4 anos', 'YouTube', 8.6, 'Encara estrada de terra e buraco urbano como nenhum outro SUV dessa faixa de preço. Peças baratas e espaço sobrando.', 33, NOW() - INTERVAL '12 days'),
('66666666-0020-0000-0000-000000000002', '33333333-3333-3333-3333-333333333320', 'Dono há 3 anos (108 mil km)', 'Reddit r/carros', 8.2, 'Consumo urbano é salgado e o painel é bem simples, mas a robustez compensa demais. Só troquei bobinas e correia preventiva.', 21, NOW() - INTERVAL '25 days'),
('66666666-0020-0000-0000-000000000003', '33333333-3333-3333-3333-333333333320', 'Uso familiar e sítio', 'Opinião de Donos', 8.4, 'Porta-malas cabe tudo para viagem em família e não raspa em lombada nenhuma.', 16, NOW() - INTERVAL '40 days')
ON CONFLICT (id) DO NOTHING;

INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0020-0000-0000-000000000001', '33333333-3333-3333-3333-333333333320', 'WtqbVX_B8DM', 'Meu Carro LifeStyle', 'RENAULT DUSTER 1.6 MANUAL - INDESTRUTÍVEL, BOM e BARATO!', 'Chama a Duster manual de escolha raiz e confiável para quem precisa de robustez, espaço e manutenção acessível sem medo de rua ruim.', 'RECOMENDADO', 1),
('77777777-0020-0000-0000-000000000002', '33333333-3333-3333-3333-333333333320', '8gpakpifeUE', 'Edson Viana', 'Duster 1.6 2016 mecânica: pontos positivos e negativos', 'Destaca conforto de rodagem em pisos ruins e amplo porta-malas, ponderando o consumo elevado na cidade e acabamento simples.', 'RECOMENDADO', 2),
('77777777-0020-0000-0000-000000000003', '33333333-3333-3333-3333-333333333320', '0t2zDkzZPqE', 'PH TV', 'AVALIAÇÃO RENAULT DUSTER 1.6 2016', 'Avaliação prática reforçando a confiabilidade do motor K4M com câmbio manual e recomendando atenção à troca de correia e bobinas.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;
