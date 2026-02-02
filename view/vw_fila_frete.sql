CREATE VIEW vw_fila_frete AS
SELECT
    p.pedidoID,
    p.data_pedido,
    p.status,
    p.expedicao,
    c.nome AS nome_cliente,
    c.endereco
    FROM Pedidos p
    JOIN Clientes c ON p.cliente_id = c.clienteID
    WHERE  p.status = 'pago' AND p.expedicao IS NULL;