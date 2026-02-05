USE veterinary_clinic;

-- Obtener todos los dueños y sus mascotas.

-- Opcion 1 - Obteniendo toda la información de ambas tablas
SELECT 
	p.*, 
    o.* 
FROM pet p
INNER JOIN owner o ON p.owner_id = o.owner_id;

-- Opcion 2 - Obteniendo solo datos necesarios para una vista global
SELECT 
	p.name AS 'Nombre mascota', 
	pt.description AS 'Tipo de mascota', 
	o.name AS 'Nombre del dueño' 
FROM pet p
INNER JOIN owner o ON p.owner_id = o.owner_id
INNER JOIN pet_type pt ON p.type = pt.pet_type_id;

-- Obtener las atenciones realizadas a las mascotas con los detalles del profesional que atendió.

SELECT
	a.attention_id AS 'ID Atención',
    a.attention_date AS 'Fecha atención',
    pe.name AS 'Nombre paciente',
    CONCAT(TIMESTAMPDIFF(YEAR, pe.birthdate, a.attention_date), ' años') AS 'Edad en atención',
    o.name AS 'Dueño',
    CONCAT(pr.name, ' - ', s.description) AS 'Especialista',
    a.description AS 'Motivo'
FROM attention a
INNER JOIN professional pr ON a.professional_id = pr.professional_id
INNER JOIN specialty s ON pr.specialty_id = s.specialty_id
INNER JOIN pet pe ON a.pet_id = pe.pet_id
INNER JOIN owner o ON pe.owner_id = o.owner_id;

-- Contar la cantida de atenciones por profesional

-- Opcion 1 con sub consultas
SELECT 
	p.professional_id AS 'Identificador del profesional',
	p.name AS 'Nombre del profesional',
	(SELECT COUNT(a.attention_id) FROM attention a WHERE a.professional_id = p.professional_id) AS 'Cantidad de consultas realizadas'
FROM professional p;

-- Opcion 2 con left join
SELECT
	p.professional_id AS 'Identificador del profesional',
    p.name AS 'Nombre del profesional',
    COUNT(a.attention_id) AS 'Cantidad de consultas realizadas'
FROM professional p
LEFT JOIN attention a ON p.professional_id = a.professional_id
GROUP BY p.professional_id, p.name;

-- Actualizar la dirección de un dueño
SELECT * FROM owner WHERE owner_id = 1;

UPDATE owner
SET address = 'Avenida Falsa 789'
WHERE owner_id = 1;

-- Eliminar una atención
SELECT * FROM attention WHERE attention_id = 3;

DELETE FROM attention WHERE attention_id = 3;

-- Realizar una transacción para agregar una nueva mascota, atención y actualización de información.

-- Opcion 1 asumiendo que el dueño existe
START TRANSACTION;

INSERT INTO pet (name, type, birthdate, owner_id) 
VALUES ('Firulais', 1, '2022-05-20', 1);

SET @last_pet_id = LAST_INSERT_ID();

INSERT INTO attention (attention_date, description, pet_id, professional_id) 
VALUES (CURDATE(), 'Chequeo general preventivo', @last_pet_id, 2);

UPDATE owner 
SET address = 'Nueva Dirección 123', phone = '9876-5432' 
WHERE owner_id = 1;

COMMIT;

-- Opcion 2 Transaccion que incluye ingresar al dueño nuevo
START TRANSACTION;

INSERT INTO owner (name, address, phone) 
VALUES ('Luis Sanchez', 'Avenida Cauquenes', '555-0101');

SET @new_owner_id = LAST_INSERT_ID();

INSERT INTO pet (name, type, birthdate, owner_id) 
VALUES ('Beto Capitán Errante Amo de los Cielos y el Espacio', 2, '2023-10-15', @new_owner_id);

SET @new_pet_id = LAST_INSERT_ID();

INSERT INTO attention (attention_date, description, pet_id, professional_id) 
VALUES (CURDATE(), 'Vacunación inicial', @new_pet_id, 1);

UPDATE professional 
SET name = 'Dra. Smith' 
WHERE professional_id = 1;

COMMIT;