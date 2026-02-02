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
    p.status,
    c.clienteID,
    c.name AS nome_cliente,
    c.endereco
    FROM p_pagos p
    JOIN Clientes c ON p.cliente_id = c.ClienteID
),
p_nao_enviados AS (
    SELECT *
    FROM p_info_cliente
    WHERE expedicao IS NULL
),
p_fila_frete AS (
    SELECT *
    FROM p_nao_enviados
    ORDER BY data_pedido ASC

)
SELECT * 
FROM p_fila_frete;