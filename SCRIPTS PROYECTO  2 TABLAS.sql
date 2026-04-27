CREATE TABLE CIUDAD (
    id_ciudad NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    pais VARCHAR2(100) NOT NULL
);

CREATE TABLE ADMINISTRADOR (
    id_admin NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    correo VARCHAR2(100) UNIQUE NOT NULL,
    telefono NUMBER,
    contrasena VARCHAR2(100) NOT NULL
);

CREATE TABLE AMENIDAD (
    id_amenidad NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL
);

CREATE TABLE HOTEL (
    id_hotel NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    direccion VARCHAR2(150),
    telefono NUMBER,
    descripcion VARCHAR2(200),
    id_ciudad NUMBER NOT NULL,
    id_admin NUMBER NOT NULL,
    
    CONSTRAINT fk_hotel_ciudad
        FOREIGN KEY (id_ciudad) REFERENCES CIUDAD(id_ciudad),
        
    CONSTRAINT fk_hotel_admin
        FOREIGN KEY (id_admin) REFERENCES ADMINISTRADOR(id_admin)
);

CREATE TABLE TIPO_HABITACION (
    id_tipo_habitacion NUMBER PRIMARY KEY,
    nombre_tipo VARCHAR2(100) NOT NULL,
    capacidad_maxima NUMBER NOT NULL,
    tamano_m2 NUMBER,
    vista VARCHAR2(50),
    costo_temporada_alta FLOAT NOT NULL,
    costo_temporada_baja FLOAT NOT NULL,
    cantidad_disponible NUMBER NOT NULL,
    id_hotel NUMBER NOT NULL,

    CONSTRAINT fk_tipo_hotel
        FOREIGN KEY (id_hotel) REFERENCES HOTEL(id_hotel)
);

CREATE TABLE CLIENTE (
    id_cliente NUMBER PRIMARY KEY,
    numero_documento NUMBER UNIQUE NOT NULL,
    nombre VARCHAR2(100) NOT NULL,
    apellido VARCHAR2(100),
    correo VARCHAR2(100) UNIQUE NOT NULL,
    telefono NUMBER,
    contrasena VARCHAR2(100) NOT NULL
);

CREATE TABLE SERVICIO (
    id_servicio NUMBER PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    descripcion VARCHAR2(200),
    tipo_costo VARCHAR2(20),
    aplica_por VARCHAR2(20),
    precio FLOAT NOT NULL
);

CREATE TABLE CAMA (
    id_cama NUMBER PRIMARY KEY,
    tipo_cama VARCHAR2(50) NOT NULL
);

CREATE TABLE RESERVA (
    id_reserva NUMBER PRIMARY KEY,
    fecha_entrada DATE NOT NULL,
    fecha_salida DATE NOT NULL,
    cantidad_adultos NUMBER NOT NULL,
    cantidad_menores_3 NUMBER,
    precio_total FLOAT,
    codigo_confirmacion VARCHAR2(50),
    estado VARCHAR2(50),
    fecha_reserva DATE,
    fecha_cancelacion DATE,
    fecha_modificacion DATE,
    id_cliente NUMBER NOT NULL,
    id_tipo_habitacion NUMBER NOT NULL,

    CONSTRAINT fk_reserva_cliente
        FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),

    CONSTRAINT fk_reserva_tipo
        FOREIGN KEY (id_tipo_habitacion) REFERENCES TIPO_HABITACION(id_tipo_habitacion)
);

CREATE TABLE TIPO_HABITACION_CAMA (
    id_tipo_habitacion NUMBER,
    id_cama NUMBER,

    PRIMARY KEY (id_tipo_habitacion, id_cama),

    FOREIGN KEY (id_tipo_habitacion) REFERENCES TIPO_HABITACION(id_tipo_habitacion),
    FOREIGN KEY (id_cama) REFERENCES CAMA(id_cama)
);

CREATE TABLE TIPO_HABITACION_AMENIDAD (
    id_tipo_habitacion NUMBER,
    id_amenidad NUMBER,

    PRIMARY KEY (id_tipo_habitacion, id_amenidad),

    FOREIGN KEY (id_tipo_habitacion) REFERENCES TIPO_HABITACION(id_tipo_habitacion),
    FOREIGN KEY (id_amenidad) REFERENCES AMENIDAD(id_amenidad)
);

CREATE TABLE TIPO_HABITACION_SERVICIO (
    id_tipo_habitacion NUMBER,
    id_servicio NUMBER,

    PRIMARY KEY (id_tipo_habitacion, id_servicio),

    FOREIGN KEY (id_tipo_habitacion) REFERENCES TIPO_HABITACION(id_tipo_habitacion),
    FOREIGN KEY (id_servicio) REFERENCES SERVICIO(id_servicio)
);

CREATE TABLE RESERVA_SERVICIO (
    id_reserva NUMBER,
    id_servicio NUMBER,

    PRIMARY KEY (id_reserva, id_servicio),

    FOREIGN KEY (id_reserva) REFERENCES RESERVA(id_reserva),
    FOREIGN KEY (id_servicio) REFERENCES SERVICIO(id_servicio)
);