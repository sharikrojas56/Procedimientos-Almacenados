USE Feria;
DELIMITER $$

CREATE PROCEDURE sp_Reportes(IN tipo_reporte INT)
BEGIN
    -- Reporte 1
    IF tipo_reporte = 1 THEN
        SELECT c.nombre AS ciudad,
               COUNT(DISTINCT v.id_visitante) AS total_visitantes
        FROM Ciudad c
        LEFT JOIN Visitantes v ON v.id_evento = v.id_evento
        GROUP BY c.nombre;

    -- Reporte 2
    ELSEIF tipo_reporte = 2 THEN
        SELECT e.nombre AS empresa,
               COUNT(DISTINCT s.id_stand) AS total_stands
        FROM Empresa e
        LEFT JOIN Stand s ON e.id_empresa = s.id_empresa
        GROUP BY e.nombre
        ORDER BY total_stands DESC;

    -- Reporte 3
    ELSEIF tipo_reporte = 3 THEN
        SELECT pr.nombre AS producto,
               s.nombre AS stand,
               p.nombre AS pabellon,
               p.tematica AS tematica_pabellon,
               r.nombre AS responsable
        FROM Producto pr
        INNER JOIN Stand s ON pr.id_producto = s.id_producto
        INNER JOIN Pabellon p ON s.id_pabellon = p.id_pabellon
        INNER JOIN Responsable r ON pr.id_responsable = r.id_responsable
        ORDER BY p.nombre, s.nombre;
    END IF;
END$$

DELIMITER ;
