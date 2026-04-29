-- ============================================
-- BANCO DE DADOS: NOSSO LUGAR IGREJA
-- Versão: 1.0
-- Data: 2026-03-28
-- ============================================

-- Criar banco de dados
CREATE DATABASE IF NOT EXISTS nossolugarigreja CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE nossolugarigreja;

-- ============================================
-- TABELA: usuarios
-- Descrição: Gerencia usuários do sistema
-- ============================================
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    telefone VARCHAR(20),
    data_nascimento DATE,
    foto_perfil VARCHAR(255),
    tipo_usuario ENUM('admin', 'pastor', 'lider', 'membro', 'visitante') DEFAULT 'membro',
    status ENUM('ativo', 'inativo', 'pendente') DEFAULT 'ativo',
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultimo_acesso TIMESTAMP NULL,
    INDEX idx_email (email),
    INDEX idx_tipo (tipo_usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: eventos
-- Descrição: Gerencia eventos da igreja
-- ============================================
CREATE TABLE eventos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    data_inicio DATETIME NOT NULL,
    data_fim DATETIME NOT NULL,
    local VARCHAR(255),
    endereco TEXT,
    imagem VARCHAR(255),
    categoria ENUM('culto', 'batismo', 'celula', 'conferencia', 'retiro', 'social', 'outro') DEFAULT 'outro',
    vagas_total INT DEFAULT 0,
    vagas_disponiveis INT DEFAULT 0,
    requer_inscricao BOOLEAN DEFAULT FALSE,
    status ENUM('agendado', 'em_andamento', 'concluido', 'cancelado') DEFAULT 'agendado',
    criado_por INT,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (criado_por) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_data (data_inicio),
    INDEX idx_categoria (categoria),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: inscricoes_eventos
-- Descrição: Gerencia inscrições em eventos
-- ============================================
CREATE TABLE inscricoes_eventos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    evento_id INT NOT NULL,
    usuario_id INT NOT NULL,
    status ENUM('confirmado', 'pendente', 'cancelado') DEFAULT 'pendente',
    data_inscricao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    observacoes TEXT,
    FOREIGN KEY (evento_id) REFERENCES eventos(id) ON DELETE CASCADE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    UNIQUE KEY unique_inscricao (evento_id, usuario_id),
    INDEX idx_evento (evento_id),
    INDEX idx_usuario (usuario_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: celulas
-- Descrição: Gerencia células/grupos pequenos
-- ============================================
CREATE TABLE celulas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    lider_id INT,
    vice_lider_id INT,
    dia_semana ENUM('domingo', 'segunda', 'terca', 'quarta', 'quinta', 'sexta', 'sabado'),
    horario TIME,
    endereco TEXT,
    bairro VARCHAR(100),
    cidade VARCHAR(100),
    estado VARCHAR(2),
    cep VARCHAR(10),
    capacidade_maxima INT DEFAULT 15,
    status ENUM('ativa', 'inativa', 'pausada') DEFAULT 'ativa',
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (lider_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    FOREIGN KEY (vice_lider_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_lider (lider_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: membros_celulas
-- Descrição: Relaciona membros com células
-- ============================================
CREATE TABLE membros_celulas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    celula_id INT NOT NULL,
    usuario_id INT NOT NULL,
    data_entrada DATE NOT NULL,
    data_saida DATE,
    status ENUM('ativo', 'inativo') DEFAULT 'ativo',
    FOREIGN KEY (celula_id) REFERENCES celulas(id) ON DELETE CASCADE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    UNIQUE KEY unique_membro_celula (celula_id, usuario_id, data_entrada),
    INDEX idx_celula (celula_id),
    INDEX idx_usuario (usuario_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: palavras
-- Descrição: Gerencia pregações/palavras
-- ============================================
CREATE TABLE palavras (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    pregador_id INT,
    data_pregacao DATETIME NOT NULL,
    duracao INT COMMENT 'Duração em minutos',
    video_url VARCHAR(255),
    audio_url VARCHAR(255),
    thumbnail VARCHAR(255),
    visualizacoes INT DEFAULT 0,
    categoria ENUM('culto', 'estudo', 'conferencia', 'especial') DEFAULT 'culto',
    status ENUM('publicado', 'rascunho', 'arquivado') DEFAULT 'rascunho',
    data_publicacao TIMESTAMP NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (pregador_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_pregador (pregador_id),
    INDEX idx_data (data_pregacao),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: noticias
-- Descrição: Gerencia notícias e avisos
-- ============================================
CREATE TABLE noticias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    conteudo TEXT NOT NULL,
    resumo VARCHAR(500),
    imagem VARCHAR(255),
    autor_id INT,
    categoria ENUM('aviso', 'noticia', 'comunicado', 'testemunho') DEFAULT 'noticia',
    destaque BOOLEAN DEFAULT FALSE,
    visualizacoes INT DEFAULT 0,
    status ENUM('publicado', 'rascunho', 'arquivado') DEFAULT 'rascunho',
    data_publicacao TIMESTAMP NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (autor_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_categoria (categoria),
    INDEX idx_status (status),
    INDEX idx_destaque (destaque)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: pedidos_oracao
-- Descrição: Gerencia pedidos de oração
-- ============================================
CREATE TABLE pedidos_oracao (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefone VARCHAR(20),
    pedido TEXT NOT NULL,
    categoria ENUM('saude', 'familia', 'financeiro', 'trabalho', 'espiritual', 'outro') DEFAULT 'outro',
    anonimo BOOLEAN DEFAULT FALSE,
    status ENUM('pendente', 'em_oracao', 'respondido', 'arquivado') DEFAULT 'pendente',
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_resposta TIMESTAMP NULL,
    resposta TEXT,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_usuario (usuario_id),
    INDEX idx_status (status),
    INDEX idx_data (data_pedido)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: contribuicoes
-- Descrição: Gerencia dízimos e ofertas
-- ============================================
CREATE TABLE contribuicoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    tipo ENUM('dizimo', 'oferta', 'missoes', 'construcao', 'outro') DEFAULT 'dizimo',
    valor DECIMAL(10, 2) NOT NULL,
    forma_pagamento ENUM('dinheiro', 'pix', 'cartao', 'transferencia', 'cheque') DEFAULT 'dinheiro',
    data_contribuicao DATE NOT NULL,
    mes_referencia VARCHAR(7) COMMENT 'Formato: YYYY-MM',
    comprovante VARCHAR(255),
    observacoes TEXT,
    status ENUM('confirmado', 'pendente', 'cancelado') DEFAULT 'confirmado',
    registrado_por INT,
    data_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    FOREIGN KEY (registrado_por) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_usuario (usuario_id),
    INDEX idx_tipo (tipo),
    INDEX idx_data (data_contribuicao),
    INDEX idx_mes (mes_referencia)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: ministerios
-- Descrição: Gerencia ministérios da igreja
-- ============================================
CREATE TABLE ministerios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    lider_id INT,
    imagem VARCHAR(255),
    cor_tema VARCHAR(7) COMMENT 'Cor hexadecimal',
    status ENUM('ativo', 'inativo') DEFAULT 'ativo',
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (lider_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_lider (lider_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: membros_ministerios
-- Descrição: Relaciona membros com ministérios
-- ============================================
CREATE TABLE membros_ministerios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ministerio_id INT NOT NULL,
    usuario_id INT NOT NULL,
    funcao VARCHAR(100),
    data_entrada DATE NOT NULL,
    data_saida DATE,
    status ENUM('ativo', 'inativo') DEFAULT 'ativo',
    FOREIGN KEY (ministerio_id) REFERENCES ministerios(id) ON DELETE CASCADE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    UNIQUE KEY unique_membro_ministerio (ministerio_id, usuario_id, data_entrada),
    INDEX idx_ministerio (ministerio_id),
    INDEX idx_usuario (usuario_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: leituras
-- Descrição: Gerencia planos de leitura bíblica
-- ============================================
CREATE TABLE leituras (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    duracao_dias INT NOT NULL,
    imagem VARCHAR(255),
    nivel ENUM('iniciante', 'intermediario', 'avancado') DEFAULT 'iniciante',
    status ENUM('ativo', 'inativo') DEFAULT 'ativo',
    criado_por INT,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (criado_por) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: leituras_dias
-- Descrição: Dias específicos de cada plano de leitura
-- ============================================
CREATE TABLE leituras_dias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    leitura_id INT NOT NULL,
    dia INT NOT NULL,
    titulo VARCHAR(200),
    referencias TEXT NOT NULL COMMENT 'Ex: João 3:16-21, Salmos 23',
    reflexao TEXT,
    FOREIGN KEY (leitura_id) REFERENCES leituras(id) ON DELETE CASCADE,
    INDEX idx_leitura (leitura_id),
    INDEX idx_dia (dia)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: progresso_leituras
-- Descrição: Acompanha progresso dos usuários nas leituras
-- ============================================
CREATE TABLE progresso_leituras (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    leitura_id INT NOT NULL,
    dia_atual INT DEFAULT 1,
    data_inicio DATE NOT NULL,
    data_conclusao DATE,
    status ENUM('em_andamento', 'concluido', 'pausado', 'abandonado') DEFAULT 'em_andamento',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (leitura_id) REFERENCES leituras(id) ON DELETE CASCADE,
    UNIQUE KEY unique_progresso (usuario_id, leitura_id),
    INDEX idx_usuario (usuario_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: downloads
-- Descrição: Gerencia arquivos para download
-- ============================================
CREATE TABLE downloads (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    arquivo VARCHAR(255) NOT NULL,
    tamanho_kb INT,
    tipo_arquivo VARCHAR(50),
    categoria ENUM('estudo', 'musica', 'documento', 'imagem', 'video', 'outro') DEFAULT 'outro',
    downloads_count INT DEFAULT 0,
    publicado_por INT,
    data_publicacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (publicado_por) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_categoria (categoria)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: transmissoes
-- Descrição: Gerencia transmissões ao vivo
-- ============================================
CREATE TABLE transmissoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    url_stream VARCHAR(255) NOT NULL,
    thumbnail VARCHAR(255),
    data_inicio DATETIME NOT NULL,
    data_fim DATETIME,
    status ENUM('agendada', 'ao_vivo', 'finalizada', 'cancelada') DEFAULT 'agendada',
    visualizacoes_atuais INT DEFAULT 0,
    total_visualizacoes INT DEFAULT 0,
    criado_por INT,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (criado_por) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_status (status),
    INDEX idx_data (data_inicio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABELA: configuracoes
-- Descrição: Configurações gerais do sistema
-- ============================================
CREATE TABLE configuracoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    chave VARCHAR(100) NOT NULL UNIQUE,
    valor TEXT,
    tipo ENUM('texto', 'numero', 'booleano', 'json') DEFAULT 'texto',
    descricao VARCHAR(255),
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_chave (chave)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- INSERIR DADOS INICIAIS
-- ============================================

-- Usuário administrador padrão (senha: admin123)
INSERT INTO usuarios (nome, email, senha, tipo_usuario, status) VALUES
('Administrador', 'admin@nossolugar.org', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'ativo'),
('Pastor Marcio Avila', 'marcio@nossolugar.org', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pastor', 'ativo'),
('Pastor Marcio Barbieri', 'barbieri@nossolugar.org', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pastor', 'ativo'),
('Francis Antunes', 'francis@nossolugar.org', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'lider', 'ativo');

-- Eventos
INSERT INTO eventos (titulo, descricao, data_inicio, data_fim, local, endereco, categoria, vagas_total, vagas_disponiveis, requer_inscricao, status, criado_por) VALUES
('Batismo - Março 2026', 'Ministração às 10h e Batismo às 10h. Venha celebrar conosco este momento especial!', '2026-03-22 10:00:00', '2026-03-22 13:00:00', 'Nosso Lugar Igreja', 'Avenida Doutor Timóteo Penteado, 865 - Vila Hulda, Guarulhos - SP', 'batismo', 50, 35, TRUE, 'agendado', 1),
('Célula', 'Reunião semanal da célula para comunhão e estudo da palavra', '2026-03-25 20:30:00', '2026-03-25 22:00:00', 'Casa do Líder', 'Avenida Doutor Timóteo Penteado, 865 - Vila Hulda, Guarulhos - SP', 'celula', 20, 20, FALSE, 'agendado', 1),
('Culto de Domingo Manhã | Presencial e Online', 'Culto de celebração com a presença do Espírito Santo', '2026-03-29 10:30:00', '2026-03-29 12:00:00', 'Nosso Lugar Igreja', 'Avenida Doutor Timóteo Penteado, 865 - Vila Hulda, Guarulhos - SP', 'culto', 200, 200, FALSE, 'agendado', 1);

-- Células
INSERT INTO celulas (nome, descricao, lider_id, dia_semana, horario, endereco, bairro, cidade, estado, cep, status) VALUES
('Célula Vila Hulda', 'Célula de jovens e adultos na região da Vila Hulda', 4, 'terca', '20:30:00', 'Rua das Flores, 123', 'Vila Hulda', 'Guarulhos', 'SP', '07094-000', 'ativa'),
('Célula Centro', 'Célula para famílias no centro da cidade', 4, 'quinta', '19:30:00', 'Av. Principal, 456', 'Centro', 'Guarulhos', 'SP', '07010-000', 'ativa');

-- Ministérios
INSERT INTO ministerios (nome, descricao, lider_id, cor_tema, status) VALUES
('Louvor e Adoração', 'Ministério responsável pela música e adoração nos cultos', 2, '#FF9933', 'ativo'),
('Intercessão', 'Ministério de oração e intercessão', 3, '#0099CC', 'ativo'),
('Crianças', 'Ministério voltado para o ensino e cuidado das crianças', 4, '#FFB366', 'ativo'),
('Jovens', 'Ministério dedicado aos jovens da igreja', 4, '#00AADD', 'ativo'),
('Mídia', 'Ministério de comunicação e tecnologia', 1, '#2B2B2B', 'ativo');

-- Palavras/Pregações
INSERT INTO palavras (titulo, descricao, pregador_id, data_pregacao, duracao, video_url, categoria, status, data_publicacao) VALUES
('SERVINDO AO REI (NÃO A IGREJA)', 'Uma reflexão sobre servir a Deus com o coração certo', 2, '2026-03-24 19:00:00', 45, 'https://youtube.com/watch?v=exemplo1', 'culto', 'publicado', NOW()),
('LIBERTO DAS PRISÕES', 'Mensagem sobre libertação espiritual e emocional', 3, '2026-03-24 19:00:00', 50, 'https://youtube.com/watch?v=exemplo2', 'culto', 'publicado', NOW()),
('HOJE AQUILO VIVENDO IR', 'Palavra sobre viver o propósito de Deus hoje', 4, '2026-03-24 19:00:00', 40, 'https://youtube.com/watch?v=exemplo3', 'culto', 'publicado', NOW());

-- Notícias
INSERT INTO noticias (titulo, conteudo, resumo, categoria, destaque, status, autor_id, data_publicacao) VALUES
('Agenda da Semana', 'Confira a programação completa desta semana na Nosso Lugar Igreja. Teremos cultos, células e eventos especiais.', 'Programação semanal da igreja', 'aviso', TRUE, 'publicado', 1, NOW()),
('Encontre uma Célula', 'As células são grupos pequenos que se reúnem durante a semana para comunhão, estudo bíblico e oração. Encontre a célula mais próxima de você!', 'Conheça nossas células', 'noticia', TRUE, 'publicado', 1, NOW()),
('Ouvidoria', 'Estamos sempre abertos para ouvir você! Entre em contato através da nossa ouvidoria.', 'Canal de comunicação com a igreja', 'comunicado', FALSE, 'publicado', 1, NOW());

-- Planos de Leitura
INSERT INTO leituras (titulo, descricao, duracao_dias, nivel, status, criado_por) VALUES
('JEJUM DE 21 DIAS', 'Plano de leitura e jejum de 21 dias para buscar a presença de Deus', 21, 'intermediario', 'ativo', 1),
('Fala Pastor!', 'Leituras diárias com reflexões pastorais', 5, 'iniciante', 'ativo', 2);

-- Dias do plano de 21 dias (exemplo dos primeiros 3 dias)
INSERT INTO leituras_dias (leitura_id, dia, titulo, referencias, reflexao) VALUES
(1, 1, 'Dia 1 - Preparando o Coração', 'Mateus 6:16-18, Salmos 51', 'Hoje iniciamos nossa jornada de jejum. Prepare seu coração para buscar a Deus com sinceridade.'),
(1, 2, 'Dia 2 - Oração e Jejum', 'Joel 2:12-13, Marcos 9:29', 'O jejum combinado com oração tem poder para transformar vidas e situações.'),
(1, 3, 'Dia 3 - Humildade', '2 Crônicas 7:14, Tiago 4:10', 'Humilhe-se diante de Deus e Ele o exaltará no tempo certo.');

-- Configurações do sistema
INSERT INTO configuracoes (chave, valor, tipo, descricao) VALUES
('nome_igreja', 'Nosso Lugar Igreja', 'texto', 'Nome da igreja'),
('endereco', 'Avenida Doutor Timóteo Penteado, 865 - Vila Hulda, Guarulhos - SP 07094-000', 'texto', 'Endereço completo'),
('telefone_1', '+55 (11) 4938 6588', 'texto', 'Telefone principal'),
('telefone_2', '+55 (11) 2538-4304', 'texto', 'Telefone secundário'),
('email_contato', 'contato@nossolugar.org', 'texto', 'E-mail de contato'),
('instagram', 'https://instagram.com/nossolugarigreja', 'texto', 'Link do Instagram'),
('facebook', 'https://facebook.com/nossolugarigreja', 'texto', 'Link do Facebook'),
('youtube', 'https://youtube.com/@nossolugarigreja', 'texto', 'Link do YouTube'),
('whatsapp', 'https://wa.me/5511493865888', 'texto', 'Link do WhatsApp'),
('horario_cultos', '{"domingo_manha": "10:30", "domingo_noite": "19:00", "quarta": "20:00"}', 'json', 'Horários dos cultos');

-- ============================================
-- VIEWS ÚTEIS
-- ============================================

-- View: Resumo de eventos futuros
CREATE VIEW vw_eventos_futuros AS
SELECT 
    e.id,
    e.titulo,
    e.data_inicio,
    e.data_fim,
    e.local,
    e.categoria,
    e.vagas_disponiveis,
    COUNT(ie.id) as total_inscritos,
    u.nome as criador
FROM eventos e
LEFT JOIN inscricoes_eventos ie ON e.id = ie.evento_id AND ie.status = 'confirmado'
LEFT JOIN usuarios u ON e.criado_por = u.id
WHERE e.data_inicio > NOW() AND e.status = 'agendado'
GROUP BY e.id
ORDER BY e.data_inicio;

-- View: Membros por célula
CREATE VIEW vw_membros_por_celula AS
SELECT 
    c.id as celula_id,
    c.nome as celula_nome,
    u_lider.nome as lider,
    COUNT(mc.id) as total_membros,
    c.capacidade_maxima,
    c.status
FROM celulas c
LEFT JOIN usuarios u_lider ON c.lider_id = u_lider.id
LEFT JOIN membros_celulas mc ON c.id = mc.celula_id AND mc.status = 'ativo'
GROUP BY c.id;

-- View: Contribuições mensais
CREATE VIEW vw_contribuicoes_mensais AS
SELECT 
    mes_referencia,
    tipo,
    COUNT(*) as total_contribuicoes,
    SUM(valor) as valor_total
FROM contribuicoes
WHERE status = 'confirmado'
GROUP BY mes_referencia, tipo
ORDER BY mes_referencia DESC, tipo;

-- ============================================
-- PROCEDURES ÚTEIS
-- ============================================

DELIMITER //

-- Procedure: Inscrever usuário em evento
CREATE PROCEDURE sp_inscrever_evento(
    IN p_evento_id INT,
    IN p_usuario_id INT
)
BEGIN
    DECLARE v_vagas INT;
    DECLARE v_requer_inscricao BOOLEAN;
    
    -- Verificar se o evento requer inscrição e tem vagas
    SELECT vagas_disponiveis, requer_inscricao 
    INTO v_vagas, v_requer_inscricao
    FROM eventos 
    WHERE id = p_evento_id;
    
    IF v_requer_inscricao = FALSE THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Este evento não requer inscrição';
    ELSEIF v_vagas <= 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Não há vagas disponíveis';
    ELSE
        -- Inserir inscrição
        INSERT INTO inscricoes_eventos (evento_id, usuario_id, status)
        VALUES (p_evento_id, p_usuario_id, 'confirmado');
        
        -- Atualizar vagas disponíveis
        UPDATE eventos 
        SET vagas_disponiveis = vagas_disponiveis - 1
        WHERE id = p_evento_id;
    END IF;
END //

-- Procedure: Registrar contribuição
CREATE PROCEDURE sp_registrar_contribuicao(
    IN p_usuario_id INT,
    IN p_tipo VARCHAR(20),
    IN p_valor DECIMAL(10,2),
    IN p_forma_pagamento VARCHAR(20),
    IN p_data_contribuicao DATE,
    IN p_registrado_por INT
)
BEGIN
    DECLARE v_mes_ref VARCHAR(7);
    
    -- Calcular mês de referência
    SET v_mes_ref = DATE_FORMAT(p_data_contribuicao, '%Y-%m');
    
    -- Inserir contribuição
    INSERT INTO contribuicoes (
        usuario_id, tipo, valor, forma_pagamento, 
        data_contribuicao, mes_referencia, registrado_por, status
    ) VALUES (
        p_usuario_id, p_tipo, p_valor, p_forma_pagamento,
        p_data_contribuicao, v_mes_ref, p_registrado_por, 'confirmado'
    );
    
    SELECT LAST_INSERT_ID() as contribuicao_id;
END //

DELIMITER ;

-- ============================================
-- TRIGGERS
-- ============================================

DELIMITER //

-- Trigger: Atualizar último acesso do usuário
CREATE TRIGGER tr_atualizar_ultimo_acesso
BEFORE UPDATE ON usuarios
FOR EACH ROW
BEGIN
    IF NEW.status = 'ativo' AND OLD.status = 'ativo' THEN
        SET NEW.ultimo_acesso = NOW();
    END IF;
END //

-- Trigger: Incrementar visualizações de palavras
CREATE TRIGGER tr_incrementar_visualizacoes_palavra
AFTER INSERT ON progresso_leituras
FOR EACH ROW
BEGIN
    UPDATE palavras 
    SET visualizacoes = visualizacoes + 1
    WHERE id = NEW.leitura_id;
END //

DELIMITER ;

-- ============================================
-- ÍNDICES ADICIONAIS PARA PERFORMANCE
-- ============================================

ALTER TABLE eventos ADD FULLTEXT INDEX idx_fulltext_eventos (titulo, descricao);
ALTER TABLE noticias ADD FULLTEXT INDEX idx_fulltext_noticias (titulo, conteudo);
ALTER TABLE palavras ADD FULLTEXT INDEX idx_fulltext_palavras (titulo, descricao);

-- ============================================
-- FIM DO SCRIPT
-- ============================================
