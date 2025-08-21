-- Script para criar banco do MusicGallery

-- Cria o banco de dados
CREATE DATABASE IF NOT EXISTS MusicGallery CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE MusicGallery;

-- Tabela de usuários
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de configurações disponíveis
CREATE TABLE IF NOT EXISTS settings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  key_name VARCHAR(50) NOT NULL UNIQUE,
  description VARCHAR(255)
);

-- Inserção dos tipos de configuração
INSERT INTO IF NOT EXISTS settings (key_name, description) VALUES
('theme', 'Tema do site (dark, light, system)'),
('language', 'Idioma preferido do usuário'),
('notifications', 'Receber notificações (enabled, disable)');

-- Tabela de configurações por usuário
CREATE TABLE IF NOT EXISTS user_settings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  setting_id INT NOT NULL,
  value VARCHAR(100) NOT NULL,
  UNIQUE KEY unique_user_setting (user_id, setting_id),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (setting_id) REFERENCES settings(id) ON DELETE CASCADE
);

-- Tabela de histórico de buscas
CREATE TABLE IF NOT EXISTS search_history (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  term VARCHAR(255) NOT NULL,
  timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Tabela de controle de envio de email's
CREATE TABLE email_suggestions (
  user_id INT PRIMARY KEY,
  sent_at DATETIME NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);