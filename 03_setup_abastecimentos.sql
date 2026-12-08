USE logistica_frota;

-- 1. Cria a tabela de abastecimentos vinculada às viagens
CREATE TABLE abastecimentos (
    abastecimento_id INT NOT NULL PRIMARY KEY,
    viagem_id INT NOT NULL,
    data_abastecimento DATE NOT NULL,
    posto_combustivel VARCHAR(60) NOT NULL,
    km_inicial INT NOT NULL,
    km_final INT NOT NULL,
    litros_abastecidos DECIMAL(8, 2) NOT NULL,
    preco_por_litro DECIMAL(6, 3) NOT NULL,
    CONSTRAINT fk_abastecimento_viagem 
        FOREIGN KEY (viagem_id) REFERENCES viagens_frota(viagem_id)
) ENGINE=InnoDB;

-- 2. Insere registros de abastecimento correspondentes às viagens já existentes
INSERT INTO abastecimentos 
(abastecimento_id, viagem_id, data_abastecimento, posto_combustivel, km_inicial, km_final, litros_abastecidos, preco_por_litro) 
VALUES
(1, 101, '2026-11-02', 'Posto Rota Sul', 45100, 45230, 35.50, 5.930),
(2, 102, '2026-11-03', 'Posto Canoas Diesel', 78200, 78345, 38.00, 6.315),
(3, 103, '2026-11-05', 'Rede Graal Curitiba', 112000, 112710, 240.00, 6.045),
(4, 104, '2026-11-07', 'Posto Pelotas BR-116', 45230, 45370, 38.20, 5.890),
(5, 105, '2026-11-10', 'Posto Litoral SC', 93400, 93860, 150.00, 6.136),
(6, 107, '2026-11-14', 'Posto Bandeirantes SP', 112710, 113860, 395.00, 6.025),
(7, 108, '2026-11-16', 'Posto Guaíba Express', 61000, 61130, 36.10, 5.955),
(8, 109, '2026-11-19', 'Posto Norte SC', 93860, 94470, 200.00, 5.950),
(9, 110, '2026-11-22', 'Posto Vale dos Sinos', 45370, 45540, 46.50, 5.920);