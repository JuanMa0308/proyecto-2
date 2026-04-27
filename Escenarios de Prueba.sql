INSERT INTO CIUDAD VALUES (6, 'Valledupar', 'Colombia');
INSERT INTO CIUDAD VALUES (2, 'Medellín', 'Colombia');

INSERT INTO HOTEL VALUES (16, 'Hotel Santa Clara', 'Calle 120', 987654, 'Desc', 1, 1);
INSERT INTO HOTEL VALUES (17, 'Hotel Error', 'Dir X', 111111, 'Desc', 999, 1);

INSERT INTO SERVICIO VALUES (4, 'Cena', 'Buffet', 'porConsumo', 'porPersona', 30000);
INSERT INTO SERVICIO VALUES (5, 'ErrorServicio', 'Test', 'porConsumo', 'porPersona', -20000);

INSERT INTO TIPO_HABITACION VALUES (46, 'Presidencial', 4, 50, 'mar', 500000, 300000, 10, 1);
INSERT INTO TIPO_HABITACION VALUES (47, 'Error', 2, 20, 'calle', 200000, 150000, -5, 1);

UPDATE TIPO_HABITACION
SET costo_temporada_alta = 600000
WHERE id_tipo_habitacion = 1;
UPDATE TIPO_HABITACION
SET costo_temporada_alta = 700000
WHERE id_tipo_habitacion = 999;

INSERT INTO CLIENTE VALUES (301, 100301, 'Juan', 'Perez', 'juan@test.com', 1234567, '1234');
INSERT INTO CLIENTE VALUES (302, 100300, 'Pedro', 'Lopez', 'pedro@test.com', 987654, '1234');

UPDATE CLIENTE
SET telefono = 999999
WHERE id_cliente = 1;
UPDATE CLIENTE
SET telefono = 888888
WHERE id_cliente = 999;

INSERT INTO RESERVA VALUES (1, TO_DATE('2026-05-01','YYYY-MM-DD'), TO_DATE('2026-05-05','YYYY-MM-DD'), 2, 1, 1000000, 'ABC123', 'ACTIVA', SYSDATE, NULL, NULL, 1, 1);
INSERT INTO RESERVA VALUES (2, SYSDATE, SYSDATE + 2, 2, 0, 500000, 'XYZ999', 'ACTIVA', SYSDATE, NULL, NULL, 999, 1);
