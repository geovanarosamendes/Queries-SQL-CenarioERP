# “Esses pedidos já estão pagos? Não vou separar pedido que ainda não foi pago.”

WITH p_pagos AS (
    SELECT *
    FROM Pedidos
    WHERE data_pedido BETWEEN DATE '2026-01-24' AND DATE '2026-01-30'
    AND status = 'pago'
)
SELECT *
FROM p_pagos;