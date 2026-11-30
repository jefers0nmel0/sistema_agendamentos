-- 1. Criação do Banco de Dados
CREATE DATABASE IF NOT EXISTS chibebe_odontologia;
USE chibebe_odontologia;

-- 2. Tabela de Pacientes
CREATE TABLE IF NOT EXISTS Pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    data_nascimento DATE NOT NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Tabela de Dentistas
CREATE TABLE IF NOT EXISTS Dentistas (
    id_dentista INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    cro VARCHAR(20) UNIQUE NOT NULL,
    especialidade VARCHAR(50)
);

-- 4. Tabela de Agendamentos (Tabela Relacional N:M)
CREATE TABLE IF NOT EXISTS Agendamentos (
    id_agendamento INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_dentista INT NOT NULL,
    data_hora DATETIME NOT NULL,
    status ENUM('Agendado', 'Confirmado', 'Cancelado', 'Realizado') NOT NULL DEFAULT 'Agendado',
    motivo VARCHAR(255),
    FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente) ON DELETE RESTRICT,
    FOREIGN KEY (id_dentista) REFERENCES Dentistas(id_dentista) ON DELETE RESTRICT
);

-- 5. Criação de Índice para Otimização de Buscas
-- Acelera o carregamento da agenda diária para as recepcionistas
CREATE INDEX idx_data_hora ON Agendamentos(data_hora);

-- ==========================================
-- DADOS DE TESTE (POPULAÇÃO DO BANCO)
-- ==========================================

-- Inserindo Dentistas
INSERT INTO Dentistas (nome_completo, cro, especialidade) VALUES
('Dra. Ana Silva', 'CRO-SP 12345', 'Ortodontia'),
('Dr. Carlos Mendes', 'CRO-SP 67890', 'Clínico Geral'),
('Dra. Beatriz Costa', 'CRO-SP 54321', 'Endodontia');

-- Inserindo Pacientes
INSERT INTO Pacientes (nome_completo, cpf, telefone, data_nascimento) VALUES
('João Souza', '111.222.333-44', '(11) 98765-4321', '1985-06-15'),
('Mariana Oliveira', '555.666.777-88', '(11) 91234-5678', '1992-09-20'),
('Lucas Pereira', '999.888.777-66', '(11) 99887-7665', '2005-03-10');

-- Inserindo Agendamentos
INSERT INTO Agendamentos (id_paciente, id_dentista, data_hora, status, motivo) VALUES
(1, 2, '2026-11-12 09:00:00', 'Confirmado', 'Limpeza de rotina'),
(2, 1, '2026-11-12 10:30:00', 'Agendado', 'Manutenção de aparelho'),
(3, 3, '2026-11-13 14:00:00', 'Cancelado', 'Dor de dente aguda'),
(1, 1, '2026-11-20 09:00:00', 'Agendado', 'Avaliação ortodôntica');