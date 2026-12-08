USE logistica_frota;

-- 1. Cálculo de km rodados, valor total e média (km/L) por viagem (INNER JOIN + Expressões)
SELECT 
    v.viagem_id,
    v.placa_veiculo,
    v.modelo_veiculo,
    v.cidade_destino,
    (a.km_final - a.km_inicial) AS km_rodados,
    a.litros_abastecidos,
    ROUND((a.km_final - a.km_inicial) / a.litros_abastecidos, 2) AS media_kml,
    ROUND(a.litros_abastecidos * a.preco_por_litro, 2) AS custo_calculado
FROM viagens_frota v
INNER JOIN abastecimentos a ON v.viagem_id = a.viagem_id
ORDER BY media_kml ASC;

-- 2. Eficiência média consolidada por modelo de veículo (GROUP BY + AVG + SUM)
SELECT 
    v.modelo_veiculo,
    COUNT(a.abastecimento_id) AS total_abastecimentos,
    SUM(a.km_final - a.km_inicial) AS total_km_rodados,
    SUM(a.litros_abastecidos) AS total_litros,
    ROUND(SUM(a.km_final - a.km_inicial) / SUM(a.litros_abastecidos), 2) AS media_geral_kml,
    ROUND(AVG(a.preco_por_litro), 3) AS preco_medio_litro
FROM viagens_frota v
INNER JOIN abastecimentos a ON v.viagem_id = a.viagem_id
GROUP BY v.modelo_veiculo
ORDER BY media_geral_kml DESC;

-- 3. Auditoria de viagens sem abastecimento registrado (LEFT JOIN + IS NULL)
SELECT 
    v.viagem_id,
    v.placa_veiculo,
    v.motorista,
    v.cidade_destino,
    v.status_entrega
FROM viagens_frota v
LEFT JOIN abastecimentos a ON v.viagem_id = a.viagem_id
WHERE a.abastecimento_id IS NULL;

-- 4. Alerta de baixo rendimento abaixo de 3.2 km/L (HAVING)
SELECT 
    v.placa_veiculo,
    v.motorista,
    ROUND(SUM(a.km_final - a.km_inicial) / SUM(a.litros_abastecidos), 2) AS media_motorista_kml
FROM viagens_frota v
INNER JOIN abastecimentos a ON v.viagem_id = a.viagem_id
GROUP BY v.placa_veiculo, v.motorista
HAVING media_motorista_kml < 3.20
ORDER BY media_motorista_kml ASC;