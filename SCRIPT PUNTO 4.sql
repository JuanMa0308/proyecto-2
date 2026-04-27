-- REQUERMIENTO 1

SELECT th.id_tipo_habitacion, th.nombre_tipo, h.nombre AS hotel
FROM TIPO_HABITACION th
JOIN HOTEL h ON th.id_hotel = h.id_hotel
LEFT JOIN RESERVA r 
    ON th.id_tipo_habitacion = r.id_tipo_habitacion
    AND NOT (
        r.fecha_salida <= :fecha_inicio OR 
        r.fecha_entrada >= :fecha_fin
    )
WHERE h.id_hotel = :id_hotel
AND r.id_reserva IS NULL;

-- REQUERIMIENTO 2

SELECT r.fecha_reserva, COUNT(*) AS total_reservas
FROM RESERVA r
JOIN TIPO_HABITACION th ON r.id_tipo_habitacion = th.id_tipo_habitacion
JOIN HOTEL h ON th.id_hotel = h.id_hotel
JOIN CIUDAD c ON h.id_ciudad = c.id_ciudad
WHERE r.fecha_reserva BETWEEN :fecha_inicio AND :fecha_fin
AND (:id_hotel IS NULL OR h.id_hotel = :id_hotel)
AND (:id_ciudad IS NULL OR c.id_ciudad = :id_ciudad)
GROUP BY r.fecha_reserva
ORDER BY r.fecha_reserva;

-- REQUERIMIENTO 3

SELECT c.nombre AS ciudad,
       h.nombre AS hotel,
       SUM(r.cantidad_adultos + r.cantidad_menores_3) AS total_huespedes
FROM RESERVA r
JOIN TIPO_HABITACION th ON r.id_tipo_habitacion = th.id_tipo_habitacion
JOIN HOTEL h ON th.id_hotel = h.id_hotel
JOIN CIUDAD c ON h.id_ciudad = c.id_ciudad
WHERE r.fecha_entrada BETWEEN :fecha_inicio AND :fecha_fin
AND (:id_hotel IS NULL OR h.id_hotel = :id_hotel)
GROUP BY c.nombre, h.nombre
ORDER BY c.nombre, total_huespedes DESC;


-- REQUERIMIENTO 4

SELECT c.nombre AS ciudad,
       h.nombre AS hotel,
       SUM(r.precio_total) AS ingresos
FROM RESERVA r
JOIN TIPO_HABITACION th ON r.id_tipo_habitacion = th.id_tipo_habitacion
JOIN HOTEL h ON th.id_hotel = h.id_hotel
JOIN CIUDAD c ON h.id_ciudad = c.id_ciudad
WHERE r.fecha_entrada BETWEEN :fecha_inicio AND :fecha_fin
GROUP BY c.nombre, h.nombre
ORDER BY ingresos DESC;


-- REQUERMIENTO 5.1

SELECT s.nombre, COUNT(*) AS veces_usado
FROM RESERVA_SERVICIO rs
JOIN SERVICIO s ON rs.id_servicio = s.id_servicio
GROUP BY s.nombre
ORDER BY veces_usado DESC;

-- REQUERMIENTO 5.2
SELECT h.nombre AS hotel,
       th.nombre_tipo,
       COUNT(*) AS total_reservas
FROM RESERVA r
JOIN TIPO_HABITACION th ON r.id_tipo_habitacion = th.id_tipo_habitacion
JOIN HOTEL h ON th.id_hotel = h.id_hotel
WHERE r.fecha_entrada BETWEEN :fecha_inicio AND :fecha_fin
GROUP BY h.nombre, th.nombre_tipo
ORDER BY total_reservas DESC;