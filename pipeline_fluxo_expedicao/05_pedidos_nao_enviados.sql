#  “Esse pedido já foi enviado antes? Não posso enviar duas vezes”

WITH p_pagos AS (
    SELECT *
    FROM Pedidos
    WHERE data_pedido BETWEEN DATE '2026-01-24' AND DATE '2026-01-30'
    AND status = 'pago'
)
SELECT *
FROM p_pagos 
WHERE expedicao IS NULL;
