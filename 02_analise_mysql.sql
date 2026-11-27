USE logistica_frota;

-- 1. Mapeamento de Frota Ativa (DISTINCT e ORDER BY)
SELECT DISTINCT modelo_veiculo
FROM viagens_frota
ORDER BY modelo_veiculo ASC;

-- 2. Auditoria de Falhas Operacionais (WHERE e IN)
SELECT viagem_id, motorista, cidade_destino, status_entrega
FROM viagens_frota
WHERE status_entrega IN ('Atrasada', 'Cancelada')
ORDER BY status_entrega ASC;

-- 3. Top 3 Rotas Mais Caras (ORDER BY DESC e LIMIT)
SELECT viagem_id, cidade_destino, estado_destino, distancia_km, custo_combustivel
FROM viagens_frota
ORDER BY custo_combustivel DESC
LIMIT 3;

-- 4. Filtro de Viagens Interestaduais de Média Distância (AND, != e BETWEEN)
SELECT viagem_id, motorista, cidade_destino, estado_destino, distancia_km
FROM viagens_frota
WHERE estado_destino != 'RS' 
  AND distancia_km BETWEEN 400 AND 800;

-- 5. Busca por Fabricante Específico (LIKE com coringa %)
SELECT viagem_id, placa_veiculo, modelo_veiculo, cidade_destino, custo_combustivel
FROM viagens_frota
WHERE modelo_veiculo LIKE 'Mercedes-Benz%';

-- 6. Paginação de Ranking de Distância (LIMIT e OFFSET)
SELECT viagem_id, cidade_destino, estado_destino, distancia_km
FROM viagens_frota
ORDER BY distancia_km DESC
LIMIT 2 OFFSET 1;