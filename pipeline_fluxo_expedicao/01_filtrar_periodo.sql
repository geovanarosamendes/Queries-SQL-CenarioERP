# Quais pedidos entraram desde a última sexta até hoje?

    SELECT *
    FROM Pedidos
    WHERE data_pedido BETWEEN DATE '2026-01-24' AND DATE '2026-01-30';

