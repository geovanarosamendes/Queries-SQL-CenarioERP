# “Esse cliente tem mais de um pedido? Se for o mesmo cliente, posso mandar tudo junto.

SELECT 
    p.cliente_id 
    COUNT(p.pedidoID) AS  total_pedidos
FROM Pedidos p
JOIN Clientes c ON p.cliente_id = c.clienteID
WHERE p.data_pedido BETWEEN DATE '2026-01-24' AND DATE '2026-01-30'
    AND p.status = 'pago'
GROUP BY c.clienteID, c.nome_cliente
HAVING COUNT(p.pedidoID) > 1;