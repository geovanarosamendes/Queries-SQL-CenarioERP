# “Será que tem algum pedido pago da semana que não entrou?” Confere se não ficou nada de fora

WITH p_pagos AS (
    SELECT *
    FROM Pedidos
    WHERE data_pedido BETWEEN DATE '2026-01-24' AND DATE '2026-01-30'
    AND status = 'pago'
),
p_info_cliente AS (
    SELECT 
    p.pedidoID,
    p.data_pedido,
    c.clienteID,
    c.name AS nome_cliente,
    c.endereco
    FROM p_pagos p
    JOIN Clientes c ON p.cliente_id = c.ClienteID
),
p_nao_enviados AS (
    SELECT *
    FROM p_info_cliente
    WHERE p.expedicao = 'Pendente'
),
p_fila_frete AS (
    SELECT *
    FROM p_nao_enviados
    ORDER BY d.data_pedido ASC

)
SELECT * 
FROM p_pagos
WHERE pedidoID NOT IN (
    SELECT pedidoID
    FROM p_fila_frete
);