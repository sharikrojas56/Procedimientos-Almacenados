   -- REPORTE 1
SELECT 
    c.nombre AS ciudad,
    COUNT(DISTINCT e.id_evento) AS total_ferias,
    COUNT(DISTINCT v.id_visitante) AS total_visitantes,
    COUNT(DISTINCT s.id_stand) AS total_stands,
    COUNT(DISTINCT p.id_pabellon) AS total_pabellones
FROM Ciudad c
LEFT JOIN Evento e ON e.id_evento = e.id_evento 
LEFT JOIN Visitantes v ON v.id_evento = e.id_evento
LEFT JOIN Stand s ON s.id_stand = s.id_stand
LEFT JOIN Pabellon p ON s.id_pabellon = p.id_pabellon
GROUP BY c.nombre
ORDER BY total_ferias DESC;

  -- REPORTE 2
SELECT 
    e.nombre AS empresa,
    COUNT(DISTINCT s.id_stand) AS total_stands
FROM Empresa e
LEFT JOIN Stand s ON e.id_empresa = s.id_empresa
GROUP BY e.nombre
ORDER BY total_stands DESC;

-- REPORTE 3
SELECT 
    pr.nombre AS producto,
    s.nombre AS stand,
    p.nombre AS pabellon,
    p.tematica AS tematica_pabellon,
    r.nombre AS responsable
FROM Producto pr
INNER JOIN Stand s ON pr.id_producto = s.id_producto
INNER JOIN Pabellon p ON s.id_pabellon = p.id_pabellon
INNER JOIN Responsable r ON pr.id_responsable = r.id_responsable
ORDER BY p.nombre, s.nombre;


