-- 1. Criei o banco de dados com suporte a acentos
CREATE DATABASE IF NOT EXISTS logistica_frota 
DEFAULT CHARACTER SET utf8mb4 
DEFAULT COLLATE utf8mb4_unicode_ci;

USE logistica_frota;

-- 2. Criei a tabela de controle de viagens (Sintaxe MySQL)
CREATE TABLE viagens_frota (
    viagem_id INT NOT NULL PRIMARY KEY,
    placa_veiculo VARCHAR(10) NOT NULL,
    modelo_veiculo VARCHAR(50) NOT NULL,
    motorista VARCHAR(50) NOT NULL,
    cidade_destino VARCHAR(50) NOT NULL,
    estado_destino CHAR(2) NOT NULL,
    distancia_km INT NOT NULL,
    custo_combustivel DECIMAL(10, 2) NOT NULL,
    status_entrega VARCHAR(20) NOT NULL
) ENGINE=InnoDB;

-- 3. Inseri os dados operacionais

INSERT INTO viagens_frota 
(viagem_id, placa_veiculo, modelo_veiculo, motorista, cidade_destino, estado_destino, distancia_km, custo_combustivel, status_entrega) 
VALUES
(101, 'ABC-1234', 'Mercedes-Benz Accelo', 'Carlos Silva', 'Porto Alegre', 'RS', 130, 210.50, 'Concluida'),
(102, 'DEF-5678', 'Volkswagen Delivery', 'Marcos Souza', 'Canoas', 'RS', 145, 240.00, 'Concluida'),
(103, 'GHI-9012', 'Volvo FH 540', 'Roberto Lima', 'Curitiba', 'PR', 710, 1450.80, 'Concluida'),
(104, 'ABC-1234', 'Mercedes-Benz Accelo', 'Carlos Silva', 'Pelotas', 'RS', 140, 225.00, 'Atrasada'),
(105, 'JKL-3456', 'Scania R450', 'Fernando Alves', 'Florianopolis', 'SC', 460, 920.40, 'Concluida'),
(106, 'DEF-5678', 'Volkswagen Delivery', 'Marcos Souza', 'Caxias do Sul', 'RS', 250, 410.00, 'Cancelada'),
(107, 'GHI-9012', 'Volvo FH 540', 'Roberto Lima', 'Sao Paulo', 'SP', 1150, 2380.00, 'Concluida'),
(108, 'MNO-7890', 'Mercedes-Benz Atego', 'Paulo Mendes', 'Porto Alegre', 'RS', 130, 215.00, 'Atrasada'),
(109, 'JKL-3456', 'Scania R450', 'Fernando Alves', 'Joinville', 'SC', 610, 1190.00, 'Concluida'),
(110, 'ABC-1234', 'Mercedes-Benz Accelo', 'Carlos Silva', 'Novo Hamburgo', 'RS', 170, 275.30, 'Concluida');