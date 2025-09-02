SELECT * FROM empresa;

SELECT nombre FROM ciudad WHERE id_ciudad=1;

SELECT nombre FROM responsable WHERE id_responsable=5;

SELECT nombre, id_responsable FROM Producto WHERE id_producto=7;

SELECT tematica FROM pabellon;

SELECT * FROM stand;

SELECT * FROM evento;

SELECT nombre FROM Charlas;

SELECT nombre, equipo FROM actividades;

SELECT * FROM Comite;

SELECT * FROM visitantes;

UPDATE Ciudad SET nombre = 'Bogota' WHERE id_ciudad = 3;
SELECT nombre FROM ciudad WHERE id_ciudad=3;

UPDATE empresa SET nombre = "comida de andres" WHERE id_empresa = 10;
SELECT nombre FROM empresa WHERE id_empresa=10;

UPDATE responsable SET nombre = "Johan Smith " WHERE id_responsable = 8;
SELECT nombre FROM responsable WHERE id_responsable=8;

UPDATE producto SET id_responsable ="5" WHERE id_producto = 1;
SELECT nombre, id_responsable FROM producto WHERE id_producto = 1;

UPDATE pabellon SET tematica = "NATURAL" WHERE id_pabellon = 8;
SELECT nombre, tematica FROM pabellon WHERE id_pabellon = 8;

DELETE FROM Ciudad WHERE id_ciudad = 2;
SELECT * FROM ciudad;

DELETE FROM Stand WHERE id_stand = 8;
SELECT * FROM Stand;

UPDATE Ciudad SET fecha_inicio = '2025-09-01', fecha_fin = '2025-09-07' WHERE id_ciudad = 1;
SELECT id_ciudad, nombre, fecha_inicio, fecha_fin FROM Ciudad;
UPDATE Empresa SET nombre = 'Expo Mundial Tech' WHERE id_empresa = 5;
SELECT id_empresa, nombre FROM Empresa;

DELETE FROM empresa WHERE id_empresa = 10;
SELECT * FROM empresa;

UPDATE Responsable SET nombre = 'Laura González' WHERE id_responsable = 3;
SELECT id_responsable, nombre FROM Responsable;

DELETE FROM Responsable WHERE id_responsable = 9;
SELECT * FROM Responsable;

UPDATE Producto SET nombre = 'Impresora 3D Pro' WHERE id_producto = 4;
SELECT p.id_producto, p.nombre AS producto, r.nombre FROM Producto;

DELETE FROM Producto WHERE id_producto = 10;
SELECT * FROM Producto;

UPDATE Pabellon SET nombre = 'Innovación Digital', tematica = 'Tecnología' WHERE id_pabellon = 5;
SELECT id_pabellon, nombre, tematica FROM Pabellon ORDER BY nombre ASC;

DELETE FROM Pabellon WHERE id_pabellon = 10;
SELECT * FROM Pabellon;

UPDATE Stand SET nombre = 'Tech Zone Premium' WHERE id_stand = 2;
SELECT id_stand, nombre FROM Stand;

DELETE FROM Stand WHERE id_stand = 10;
SELECT * FROM Stand;

UPDATE Evento SET nombre = 'Expo Internacional 2025' WHERE id_evento = 3;
SELECT id_evento, nombre FROM Evento;

DELETE FROM Evento WHERE id_evento = 7;
SELECT * FROM Evento;

UPDATE Charlas SET nombre = 'Nuevas Tendencias Tecnológicas' WHERE id_charla = 4;
SELECT id_charla, nombre FROM Charlas;

DELETE FROM Charlas WHERE id_charla = 10;
SELECT * FROM Charlas;

UPDATE Actividades SET nombre = 'Demostración Realidad Virtual', hora = '16:00' WHERE id_actividad = 2;
SELECT id_actividad, nombre, equipo, hora FROM Actividades;

DELETE FROM Actividades WHERE id_actividad = 6;
SELECT * FROM Actividades;

UPDATE Comite SET nombre = 'Organización Central' WHERE id_comite = 3;
SELECT id_comite, nombre FROM Comite;

DELETE FROM Comite WHERE id_comite = 7;
SELECT * FROM Comite;

UPDATE Visitantes SET nombre = 'Juan Pérez', correo = 'juanperez@gmail.com' WHERE id_visitante = 5;
SELECT id_visitante, nombre, correo, tipo_entrada FROM Visitantes;

DELETE FROM Visitantes WHERE id_visitante = 10;
SELECT * FROM Visitantes;
