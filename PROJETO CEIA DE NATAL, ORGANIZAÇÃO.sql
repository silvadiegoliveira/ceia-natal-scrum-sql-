CREATE DATABASE IF NOT EXISTS ceia_natal_scrum
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE ceia_natal_scrum;

CREATE TABLE IF NOT EXISTS sprints (
    sprint_id INT AUTO_INCREMENT PRIMARY KEY,
    nome_sprint VARCHAR(80) NOT NULL,
    janela_horario VARCHAR(80) NOT NULL,
    foco_principal VARCHAR(150) NOT NULL,
    status_sprint VARCHAR(30) NOT NULL DEFAULT 'Planejada'
);

CREATE TABLE IF NOT EXISTS backlog_ceia (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    sprint_id INT NOT NULL,
    categoria VARCHAR(30) NOT NULL,
    item_nome VARCHAR(120) NOT NULL,
    equipamento VARCHAR(40) NOT NULL,
    tempo_medio_preparo_min INT NOT NULL,
    dificuldade VARCHAR(20) NOT NULL,
    complexidade VARCHAR(10) NOT NULL,
    story_points INT NOT NULL,
    status_item VARCHAR(20) NOT NULL DEFAULT 'Backlog',
    responsavel VARCHAR(80) NOT NULL DEFAULT 'A definir',
    ordem_execucao INT NOT NULL DEFAULT 1,
    CONSTRAINT fk_backlog_sprint
        FOREIGN KEY (sprint_id) REFERENCES sprints(sprint_id)
);

INSERT IGNORE INTO sprints (sprint_id, nome_sprint, janela_horario, foco_principal, status_sprint) VALUES
(1, 'Sprint 1 - Pre-preparo & Frios', 'Manha', 'Doces gelados, massas e itens frios (sem compras)', 'Planejada'),
(2, 'Sprint 2 - Fornos & Fogao em Paralelo', 'Tarde', 'Assados nos 2 fornos a gas, itens no forninho e fogao', 'Planejada'),
(3, 'Sprint 3 - Finalizacao & Mesa', 'Noite (Pre-Ceia)', 'Montagem final, aquecimento rapido e empratamento', 'Planejada');

INSERT INTO backlog_ceia (
    sprint_id, categoria, item_nome, equipamento,
    tempo_medio_preparo_min, dificuldade, complexidade, story_points, status_item, ordem_execucao
) VALUES
(3, 'Entradas', 'Brusqueta', 'Forno Eletrico', 25, 'Baixa', 'P', 2, 'Backlog', 3),
(2, 'Entradas', 'Salgadinhos 200 unidades', 'Forno Eletrico', 40, 'Baixa', 'M', 3, 'Backlog', 2),
(2, 'Entradas', 'Empadinha de queijo', 'Forno Eletrico', 60, 'Media', 'M', 5, 'Backlog', 1),
(3, 'Entradas', 'Espetinho caprese', 'Bancada / Frio', 20, 'Baixa', 'P', 1, 'Backlog', 2),
(2, 'Pratos Principais', 'Ave de natal', 'Forno Gas 1', 150, 'Alta', 'G', 13, 'Backlog', 1),
(2, 'Pratos Principais', 'Costela de natal', 'Forno Gas 2', 180, 'Alta', 'G', 13, 'Backlog', 1),
(2, 'Pratos Principais', 'Rocambole de natal', 'Forno Gas 1', 65, 'Media', 'M', 5, 'Backlog', 2),
(3, 'Pratos Principais', 'Arroz branco', 'Fogao', 25, 'Baixa', 'P', 2, 'Backlog', 3),
(1, 'Pratos Principais', 'Salpicao', 'Bancada / Frio', 35, 'Baixa', 'M', 3, 'Backlog', 1),
(2, 'Pratos Principais', 'Farofa de natal', 'Fogao', 30, 'Baixa', 'M', 3, 'Backlog', 2),
(2, 'Pratos Principais', 'Tender', 'Forno Gas 2', 60, 'Media', 'M', 5, 'Backlog', 3),
(2, 'Doces', 'Rabanada', 'Fogao', 50, 'Media', 'M', 5, 'Backlog', 1),
(1, 'Doces', 'Pave da nana', 'Geladeira', 40, 'Baixa', 'M', 3, 'Backlog', 2),
(2, 'Doces', 'Pudim', 'Forno Gas 1', 90, 'Media', 'G', 8, 'Backlog', 3),
(1, 'Doces', 'Cheese cake', 'Geladeira', 80, 'Alta', 'G', 8, 'Backlog', 1),
(2, 'Doces', 'Bolo beija flor', 'Forno Gas 2', 70, 'Media', 'G', 8, 'Backlog', 2),
(1, 'Doces', 'Acai', 'Geladeira', 15, 'Baixa', 'P', 1, 'Backlog', 3),
(3, 'Doces', 'Calda de morango', 'Fogao', 15, 'Baixa', 'P', 1, 'Backlog', 4),
(2, 'Doces', 'Bolo casinha', 'Forno Gas 1', 55, 'Media', 'M', 5, 'Backlog', 4);

CREATE OR REPLACE VIEW vw_dashboard_ceia AS
SELECT
    b.item_id,
    s.sprint_id,
    s.nome_sprint,
    s.janela_horario,
    s.status_sprint,
    b.categoria,
    b.item_nome,
    b.equipamento,
    b.ordem_execucao,
    b.tempo_medio_preparo_min,
    ROUND(b.tempo_medio_preparo_min / 60.0, 2) AS tempo_medio_horas,
    b.dificuldade,
    b.complexidade,
    b.story_points,
    b.status_item,
    b.responsavel
FROM backlog_ceia b
JOIN sprints s ON b.sprint_id = s.sprint_id;

SHOW TABLES;
SELECT * FROM vw_dashboard_ceia LIMIT 10;