CREATE TABLE IF NOT EXISTS review_videos (
    id UUID PRIMARY KEY,
    generation_id UUID NOT NULL REFERENCES vehicle_generations(id) ON DELETE CASCADE,
    youtube_video_id VARCHAR(20) NOT NULL,
    channel_name VARCHAR(120) NOT NULL,
    title VARCHAR(240) NOT NULL,
    channel_opinion TEXT NOT NULL,
    verdict VARCHAR(24) NOT NULL,
    display_order INTEGER NOT NULL DEFAULT 1
);

CREATE INDEX IF NOT EXISTS idx_review_videos_generation
    ON review_videos (generation_id, display_order);

-- Renault Sandero 1.0 16V D4D (2011-2014)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0001-0000-0000-000000000001', '33333333-3333-3333-3333-333333333333', 'Qq9DlN4oWL8', 'Carros do Xenão', 'Renault Sandero 1.0 Expression 2011 - Completo, espaçoso e custa menos de R$ 30 mil', 'Destaca o ótimo custo-benefício abaixo dos R$ 30 mil, espaço interno acima da média e manutenção descomplicada, ressaltando o acabamento simples e o fôlego modesto do 1.0.', 'RECOMENDADO', 1),
('77777777-0001-0000-0000-000000000002', '33333333-3333-3333-3333-333333333333', 'ZtycBzTzkFc', 'Opinião Sincera', 'Renault Sandero 2014 - Bom carro barato? Vale a pena? Avaliação completa', 'Aponta o Sandero como compra racional para quem precisa de espaço e suspensão robusta em ruas ruins, mas recomenda olhar arrefecimento e vazamentos de óleo no motor D4D.', 'RECOMENDADO', 2)
ON CONFLICT (id) DO NOTHING;

-- Chevrolet Onix LT 1.4 8V SPE/4 (2013-2016)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0002-0000-0000-000000000001', '33333333-3333-3333-3333-333333333302', 'A06GEGO6I7c', 'Carro Chefe', 'Avaliação Onix 1.4 manual - Divertido e barato de manter', 'Elogia o bom acerto dinâmico, o câmbio manual preciso e a simplicidade da mecânica Família I com correia dentada convencional; critica os plásticos duros e a segurança básica para os padrões atuais.', 'RECOMENDADO', 1),
('77777777-0002-0000-0000-000000000002', '33333333-3333-3333-3333-333333333302', '5_kizoBAElQ', 'Opinião Sincera', 'Carro barato e que não quebra? Chevrolet Onix 1.4 - Avaliação', 'Considera o Onix 1.4 manual um porto seguro entre os usados: manutenção acessível, peças fáceis e revenda muito rápida, recomendando atenção extra em versões automáticas sem histórico de troca de óleo.', 'RECOMENDADO', 2),
('77777777-0002-0000-0000-000000000003', '33333333-3333-3333-3333-333333333302', 'tko-X6lL74k', 'Tudo de carro', 'Avaliação Onix LT 1.4 2014 - Sucessor do Corsa vale a pena?', 'Mostra boa evolução frente ao Corsa em ergonomia e conectividade (MyLink), alertando para o espaço traseiro mediano e possíveis ruídos internos em pisos irregulares.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- Honda Fit LX 1.4 16V i-VTEC Automático (2009-2014)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0003-0000-0000-000000000001', '33333333-3333-3333-3333-333333333303', 'GYS0H_B5iyc', 'Carro Chefe', 'Avaliação Honda Fit 2009 - Um excelente carro pra família', 'Exalta a modularidade dos bancos Magic Seat, a robustez do câmbio automático de 5 marchas e o excelente aproveitamento interno; lembra que o motor 1.4 prioriza suavidade e não desempenho esportivo.', 'RECOMENDADO', 1),
('77777777-0003-0000-0000-000000000002', '33333333-3333-3333-3333-333333333303', 'bNF67azet6s', 'Meu Carro LifeStyle', 'Honda Fit G2 - Preço, consumo e manutenção (Avaliação)', 'Define o Fit G2 como compra racional de alta confiabilidade, destacando o baixo índice de defeitos graves quando bem cuidado, mas reforça que peças originais Honda têm custo maior.', 'RECOMENDADO', 2),
('77777777-0003-0000-0000-000000000003', '33333333-3333-3333-3333-333333333303', 'kArTid1ka5s', 'Rodrigo Platinum', 'Honda Fit LX 1.4 Automático - Pontos positivos e negativos', 'Traz visão prática de uso diário: ótima visibilidade e posição de dirigir, porém atenção à frente baixa em valetas, coxim hidráulico e histórico do fluido da transmissão.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- Hyundai HB20 Comfort 1.0 12V Kappa (2013-2016)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0004-0000-0000-000000000001', '33333333-3333-3333-3333-333333333304', '4uTNNDaQOI0', 'Meu Carro LifeStyle', 'Hyundai HB20 1.0 - Tão bom que nenhum dono fala mal? Avaliação', 'Elogia o acabamento acima dos rivais, engates macios do câmbio e motor 1.0 Kappa confiável com corrente de comando; critica a suspensão traseira macia demais quando carregado.', 'RECOMENDADO', 1),
('77777777-0004-0000-0000-000000000002', '33333333-3333-3333-3333-333333333304', 'KIgCTWutup0', 'CANAL MOTORS NEWS', 'HB20 2014 1.0 Comfort Plus (Review) - Ainda vale a pena?', 'Recomenda principalmente para uso urbano e primeiro carro, destacando economia de combustível e liquidez, com ressalva para retomadas limitadas na estrada.', 'RECOMENDADO', 2),
('77777777-0004-0000-0000-000000000003', '33333333-3333-3333-3333-333333333304', 'RpQ531Q28is', 'Opinião Sincera', 'Hyundai HB20 2014 - Consumo, desempenho e problemas', 'Destaca a robustez mecânica geral da linha HB20 de primeira geração e reforça atenção a vazamentos na caixa de direção hidráulica e desgaste de embreagem em unidades muito rodadas.', 'COM_RESSALVAS', 3)
ON CONFLICT (id) DO NOTHING;

-- Volkswagen Gol G6 1.6 8V EA111 (2013-2016)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0005-0000-0000-000000000001', '33333333-3333-3333-3333-333333333305', '-1OvDVFHRuQ', 'Pessin Veículos', 'Gol G6 1.6 2013: Confiável ou descartável? Opinião sincera', 'Valoriza o câmbio MQ200, agilidade do 1.6 e peças baratas, mas alerta para checar partida fria (tuchos/borra no EA111) e sinais de uso severo ou frota.', 'COM_RESSALVAS', 1),
('77777777-0005-0000-0000-000000000002', '33333333-3333-3333-3333-333333333305', '4wgr6Mpd1tI', 'Bate-papo automotivo', 'Volkswagen Gol G6 2015 - Vale a pena comprar como usado?', 'Aponta ótima liquidez e mecânica fácil de manter, lembrando do espaço interno apertado atrás e do acabamento simples propenso a ruídos internos.', 'RECOMENDADO', 2)
ON CONFLICT (id) DO NOTHING;

-- Fiat Uno Way 1.0 8V Fire Evo (2011-2014)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0006-0000-0000-000000000001', '33333333-3333-3333-3333-333333333306', '_Tho12pd_9o', 'Pessin Veículos', 'Uno Evo Way 1.0 2012: Consumo, defeitos, qualidades e opinião sincera', 'Recomenda para uso urbano pelo baixíssimo custo de manutenção, suspensão elevada valente em ruas ruins e boa economia; aponta ruído interno e desempenho limitado em rodovias.', 'RECOMENDADO', 1),
('77777777-0006-0000-0000-000000000002', '33333333-3333-3333-3333-333333333306', 'yu5EYQvJRf4', 'Carros do Xenão', 'Fiat Uno Way 1.0 2013 - Avaliação e opinião sincera', 'Mostra a praticidade para estacionar e a robustez do conjunto Fire Evo, ressaltando que o acabamento é bem espartano e exige conferir arrefecimento e histórico de frota.', 'COM_RESSALVAS', 2),
('77777777-0006-0000-0000-000000000003', '33333333-3333-3333-3333-333333333306', 'DxCG9ZjDoNg', 'Paschoal Multimarcas', 'Fiat Uno 1.0 Evo Way 2011/2012 - Review', 'Elogia visibilidade, altura do solo e facilidade de revenda; lembra que é carro puramente racional para cidade e trajetos curtos.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- Toyota Etios X 1.3 16V Dual VVT-i (2013-2017)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0007-0000-0000-000000000001', '33333333-3333-3333-3333-333333333307', 'dqhjTW9arRw', 'Opinião Sincera', 'Toyota Etios com 5 anos de uso: é indestrutível? Algum problema crônico?', 'Confirma a fama de tanque de guerra: corrente de comando, excelente consumo e quase zero visitas corretivas à oficina. Crítica principal fica para o visual simples e painel central.', 'RECOMENDADO', 1),
('77777777-0007-0000-0000-000000000002', '33333333-3333-3333-3333-333333333307', 'd1DvDsp_sKs', 'Meu Carro LifeStyle', 'Comprei um Toyota Etios! Opinião honesta de dono', 'Relata satisfação altíssima no uso diário, direção elétrica leve e economia impressionante; orienta evitar unidades ex-aplicativo sem comprovação de revisões.', 'RECOMENDADO', 2),
('77777777-0007-0000-0000-000000000003', '33333333-3333-3333-3333-333333333307', 'FqqBFC3G0KI', 'Carro Chefe', 'Avaliação Toyota Etios 1.3 2016 - Avaliação de Usados', 'Considera o Etios uma das compras mais inteligentes entre compactos usados pela mecânica robusta, apesar do porta-malas pequeno e design polarizador.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- Ford Ka SE 1.0 12V Ti-VCT 3C (2015-2018)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0008-0000-0000-000000000001', '33333333-3333-3333-3333-333333333308', 'VLIYLe8y5VI', 'Pessin Veículos', 'Ford Ka SE 1.0 2016 é bom ou bomba? Opinião sincera', 'Elogia economia e dirigibilidade excelente, mas enfatiza que o comprador deve exigir comprovação do óleo 5W20 correto e reservar orçamento para preventiva da correia banhada a óleo.', 'COM_RESSALVAS', 1),
('77777777-0008-0000-0000-000000000002', '33333333-3333-3333-3333-333333333308', 'uLy8BzPudmU', 'Carros do Xenão', 'Ford Ka 1.0 SE 2018 - Um ótimo carro popular mas exige cuidado', 'Destaca o ótimo pacote de equipamentos e bom desempenho do motor 3 cilindros, porém alerta que a má manutenção da correia derrubou a reputação e liquidez do modelo.', 'COM_RESSALVAS', 2),
('77777777-0008-0000-0000-000000000003', '33333333-3333-3333-3333-333333333308', 'dRkwH5L2p_Y', 'TEST DRIVE ONBOARD', 'Ford Ka 2017 1.0 manual - Avaliação em estrada', 'Test drive prático mostrando bom acerto de suspensão e direção elétrica na rodovia, com retomadas honestas para a categoria 1.0.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- Nissan March SV 1.6 16V HR16DE (2012-2016)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0009-0000-0000-000000000001', '33333333-3333-3333-3333-333333333309', 'iQzmggb02Qw', 'Carro Chefe', 'Avaliação Nissan March 1.6 - Ótimo desempenho e custo-benefício', 'Aponta o March 1.6 como um dos usados mais subestimados do Brasil: motor HR16DE com corrente de comando em carroceria leve, super ágil e econômico.', 'RECOMENDADO', 1),
('77777777-0009-0000-0000-000000000002', '33333333-3333-3333-3333-333333333309', 'WIna3DW2gJs', 'Opinião Sincera', 'Nissan March 1.6 - Tudo o que você precisa saber (Avaliação completa)', 'Elogia confiabilidade mecânica e agilidade urbana, ressaltando o porta-malas compacto e custo maior de peças de acabamento e lataria.', 'RECOMENDADO', 2)
ON CONFLICT (id) DO NOTHING;

-- Fiat Palio Attractive 1.4 8V Fire Evo (2012-2016)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0010-0000-0000-000000000001', '33333333-3333-3333-3333-333333333310', 'Qp-xJrqHSU8', 'Carros do Xenão', 'Fiat Palio 1.4 Attractive 2014 - A melhor versão do Palio', 'Considera a versão 1.4 Attractive o ponto doce da geração: manutenção barata, suspensão confortável e fôlego extra na cidade, embora o acabamento interno seja simples.', 'RECOMENDADO', 1),
('77777777-0010-0000-0000-000000000002', '33333333-3333-3333-3333-333333333310', 'vAmPvc-jReg', 'Meu Carro LifeStyle', 'Fiat Palio G5 - A última geração do popular (Avaliação)', 'Destaca ótima revenda, peças abundantes e robustez do motor Fire Evo, recomendando conferir vazamentos na tampa de válvulas e estado do arrefecimento.', 'RECOMENDADO', 2),
('77777777-0010-0000-0000-000000000003', '33333333-3333-3333-3333-333333333310', 'MWrXJQWMZ9A', 'Pessin Veículos', 'Fiat Palio Attractive 1.4 é bom ou bomba? Opinião sincera', 'Avaliação objetiva confirmando baixo custo para manter no dia a dia e indicando verificar folgas no trambulador e histórico de uso severo.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- Volkswagen Fox Prime 1.6 8V EA111 (2011-2014)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0011-0000-0000-000000000001', '33333333-3333-3333-3333-333333333311', 'Knkj-4ocZ9w', 'Carro Chefe', 'Avaliação Fox 1.6 2013 - O Volkswagen esquecido', 'Elogia a posição de dirigir elevada, bom espaço interno para a cabeça e acabamento superior ao Gol, com ressalva ao porta-malas pequeno e cuidados do motor EA111.', 'RECOMENDADO', 1),
('77777777-0011-0000-0000-000000000002', '33333333-3333-3333-3333-333333333311', 'TdI2jeUpQW4', 'Carros do Xenão', 'Volkswagen Fox 1.6 Prime 2012 - Muito procurado nos usados', 'Destaca a ótima procura no mercado, câmbio MQ200 exemplar e bom pacote de equipamentos na versão Prime; alerta para checar óleo e arrefecimento.', 'COM_RESSALVAS', 2),
('77777777-0011-0000-0000-000000000003', '33333333-3333-3333-3333-333333333311', 'A76liIVF6oA', 'Tudo de carro', 'Avaliação Volkswagen Fox 1.6 2013 - Melhor que o Gol?', 'Compara diretamente com o Gol mostrando vantagem em ergonomia, conforto e visibilidade urbana, com manutenção igualmente acessível.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;

-- Toyota Corolla XEi 2.0 16V Automático (2012-2014)
INSERT INTO review_videos (id, generation_id, youtube_video_id, channel_name, title, channel_opinion, verdict, display_order) VALUES
('77777777-0012-0000-0000-000000000001', '33333333-3333-3333-3333-333333333312', 'Ix4d3ctFQCw', 'Carros do Xenão', 'Opinião sincera sobre Toyota Corolla XEi 2012 - Vale a pena?', 'Reforça a fama de indestrutível, conforto rodoviário e excelente liquidez; aponta o consumo urbano do câmbio de 4 marchas e seguro alto como principais contras.', 'RECOMENDADO', 1),
('77777777-0012-0000-0000-000000000002', '33333333-3333-3333-3333-333333333312', '7a9BCSrltzo', 'Meu Carro LifeStyle', 'Toyota Corolla XEi 2013 - O carro que nunca desvaloriza! Avaliação', 'Destaca baixíssima desvalorização, ótimo espaço familiar e confiabilidade extrema do motor 2.0 com corrente de comando.', 'RECOMENDADO', 2),
('77777777-0012-0000-0000-000000000003', '33333333-3333-3333-3333-333333333312', 'i8ByyYryuws', 'Tudo de carro', 'Avaliação Corolla XEi 2012 - Vale a pena frente aos rivais?', 'Conclui que é o sedã médio mais racional e fácil de revender da categoria, recomendando checar estalos na caixa de direção elétrica e histórico do fluido do câmbio.', 'RECOMENDADO', 3)
ON CONFLICT (id) DO NOTHING;
