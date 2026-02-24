USE optica_culdampolla;

SELECT
    c.name AS clients_name,
    COUNT(s.sale_id) AS total_invoices
FROM sale s
JOIN clients c ON s.clients_id = c.clients_id
WHERE c.clients_id = 1
AND s.sale_date BETWEEN '2025-01-01' AND '2026-02-01'
GROUP BY c.clients_id, c.name;

SELECT DISTINCT g.glasses_id, g.frame_color, g.price
FROM sale s
JOIN glasses g ON s.glasses_id = g.glasses_id
JOIN worker w ON s.worker_id = w.worker_id
WHERE w.name = 'David Martin'
AND s.sale_date BETWEEN '2025-01-01' AND '2025-12-31';

SELECT DISTINCT s.supplier_id, s.name
FROM supplier s
JOIN brand b ON s.supplier_id = b.supplier_id
JOIN glasses g ON b.brand_id = g.brand_id
JOIN sale sa ON g.glasses_id = sa.glasses_id;
