# “Será que tem algum pedido pago da semana que não entrou?” Confere se não ficou nada de fora

SELECT 
    p.pedidoID,
    p.data_pedido,
    p.status,
    p.expedicao
FROM Pedidos p
WHERE p.data_pedido BETWEEN DATE '2026-01-24' AND DATE '2026-01-30'
    AND p.status = 'pago'
    AND p.expedicao IS NULL;