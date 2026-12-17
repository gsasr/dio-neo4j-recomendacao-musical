// Altere 'lia' no WITH para experimentar outro perfil, como 'sol' (sem histórico).
WITH 'lia' AS idAlvo
MATCH (alvo:Ouvinte {id:idAlvo})-[:OUVIU]->(faixa:Faixa)
WITH alvo, collect(DISTINCT faixa) AS conhecidas
MATCH (vizinho:Ouvinte)-[:OUVIU]->(ouvida:Faixa)
WHERE vizinho <> alvo
WITH conhecidas, vizinho, collect(DISTINCT ouvida) AS historico
WITH conhecidas, vizinho, historico, [f IN historico WHERE f IN conhecidas] AS emComum
WHERE size(emComum) > 0
WITH conhecidas, vizinho, historico, emComum,
     toFloat(size(emComum)) / (size(conhecidas) + size(historico) - size(emComum)) AS peso
UNWIND historico AS candidata
WITH conhecidas, vizinho, emComum, peso, candidata
WHERE NOT candidata IN conhecidas
WITH candidata, vizinho, peso, emComum ORDER BY vizinho.id
WITH candidata, sum(peso) AS pontuacao,
     collect({ouvinte: vizinho.nome, em_comum: [f IN emComum | f.nome]}) AS evidencia
ORDER BY pontuacao DESC, candidata.id
RETURN candidata.id AS id, candidata.nome AS sugestao, round(pontuacao, 4) AS pontuacao, evidencia
LIMIT 5;
