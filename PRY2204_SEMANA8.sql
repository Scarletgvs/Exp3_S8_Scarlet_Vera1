
--Eliminar tablas si es que existen 

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE DETALLE_VENTA CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE VENTA CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE PRODUCTO CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE ADMINISTRATIVO CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE VENDEDOR CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE EMPLEADO CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE MEDIO_PAGO CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE PROVEEDOR CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE MARCA CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE CATEGORIA CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE SALUD CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE AFP CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE COMUNA CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE REGION CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

-- Eliminar secuencias si existen
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_SALUD';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_EMPLEADO';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/



--Creación de tablas 

CREATE TABLE REGION(
id_region NUMBER(4),
nom_region VARCHAR2(255) NOT NULL
);

CREATE TABLE COMUNA(
id_comuna NUMBER(4),
nom_comuna VARCHAR2(100) NOT NULL,
cod_region NUMBER(4) NOT NULL
);

CREATE TABLE PROVEEDOR(
id_proveedor NUMBER(5),
nom_proveedor VARCHAR2(150) NOT NULL,
rut_proveedor VARCHAR2(10) NOT NULL,
telef_proveedor VARCHAR2(10) NOT NULL, 
mail_proveedor VARCHAR2(200) NOT NULL,
dire_proveedor VARCHAR2(200) NOT NULL,
cod_comuna NUMBER(4) NOT NULL
);

CREATE TABLE MARCA(
id_marca NUMBER(3),
nom_marca VARCHAR2(25) NOT NULL
);

CREATE TABLE CATEGORIA (
id_categoria NUMBER(3),
nom_categoria VARCHAR2(255) NOT NULL
);

CREATE TABLE PRODUCTO (
id_producto NUMBER(4),
nom_producto VARCHAR2(100) NOT NULL,
precio_unitario NUMBER NOT NULL,
origen_nacional CHAR(1) NOT NULL,
stock_minimo NUMBER(3) NOT NULL,
activo CHAR(1) NOT NULL,
cod_marca NUMBER(3) NOT NULL,
cod_categoria NUMBER(3) NOT NULL,
cod_proveedor NUMBER(5) NOT NULL
);

CREATE TABLE SALUD (
id_salud NUMBER(4),
nom_salud VARCHAR2(40) NOT NULL
);

CREATE TABLE AFP (
id_afp NUMBER(5) GENERATED ALWAYS AS IDENTITY (START WITH 210 INCREMENT BY 6),
nom_afp VARCHAR2(255) NOT NULL
);

CREATE TABLE EMPLEADO (
id_empleado NUMBER(4),
rut_empleado VARCHAR2(10) NOT NULL,
nomb_empleado VARCHAR2(25) NOT NULL,
apellido_paterno VARCHAR2(25) NOT NULL,
apellido_materno VARCHAR2(25) NOT NULL,
fecha_contratacion DATE NOT NULL,
sueldo_base NUMBER(10) NOT NULL,
bono_jefatura NUMBER(10),
activo CHAR(1) NOT NULL,
tipo_empleado VARCHAR2(25),
cod_empleado NUMBER(4),
cod_salud NUMBER(4) NOT NULL,
cod_afp NUMBER(5) NOT NULL
);


CREATE TABLE VENDEDOR (
id_empleado NUMBER(4),
comision_venta NUMBER(5,2)
);

CREATE TABLE ADMINISTRATIVO (
id_empleado NUMBER(4)
);

CREATE TABLE MEDIO_PAGO (
id_mpago NUMBER(3),
nombre_mpago VARCHAR2(50) NOT NULL
);

CREATE TABLE VENTA (
id_venta NUMBER(4) GENERATED ALWAYS AS IDENTITY (START WITH 5050 INCREMENT BY 3),
fecha_venta DATE NOT NULL,
total_venta NUMBER(10) NOT NULL,
cod_mpago NUMBER(3) NOT NULL,
cod_empleado NUMBER(4) NOT NULL
);


CREATE TABLE DETALLE_VENTA (
cod_venta NUMBER(4) NOT NULL,
cod_producto NUMBER(4) NOT NULL,
cantidad NUMBER(8) NOT NULL
);

-- Primary keys 

ALTER TABLE REGION ADD CONSTRAINT REGION_PK PRIMARY KEY (id_region);
ALTER TABLE COMUNA ADD CONSTRAINT COMUNA_PK PRIMARY KEY (id_comuna);
ALTER TABLE PROVEEDOR ADD CONSTRAINT PROVEEDOR_PK PRIMARY KEY (id_proveedor);
ALTER TABLE MARCA ADD CONSTRAINT MARCA_PK PRIMARY KEY (id_marca);
ALTER TABLE CATEGORIA ADD CONSTRAINT CATEGORIA_PK PRIMARY KEY (id_categoria);
ALTER TABLE SALUD ADD CONSTRAINT SALUD_PK PRIMARY KEY (id_salud);
ALTER TABLE AFP ADD CONSTRAINT AFP_PK PRIMARY KEY (id_afp);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_PK PRIMARY KEY (id_empleado);
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_PK PRIMARY KEY (id_producto);
ALTER TABLE VENDEDOR ADD CONSTRAINT VENDEDOR_PK PRIMARY KEY (id_empleado);
ALTER TABLE ADMINISTRATIVO ADD CONSTRAINT ADMINISTRATIVO_PK PRIMARY KEY (id_empleado);
ALTER TABLE MEDIO_PAGO ADD CONSTRAINT MEDIO_PAGO_PK PRIMARY KEY (id_mpago);
ALTER TABLE VENTA ADD CONSTRAINT VENTA_PK PRIMARY KEY (id_venta);
ALTER TABLE DETALLE_VENTA ADD CONSTRAINT DETALLE_VENTA_PK PRIMARY KEY (cod_venta, cod_producto);


-- Foreign keys

ALTER TABLE COMUNA ADD CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (cod_region) REFERENCES REGION(id_region);
ALTER TABLE PROVEEDOR ADD CONSTRAINT PROVEEDOR_FK_COMUNA FOREIGN KEY (cod_comuna) REFERENCES COMUNA(id_comuna);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_FK_SALUD FOREIGN KEY (cod_salud) REFERENCES SALUD(id_salud);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_FK_AFP FOREIGN KEY (cod_afp) REFERENCES AFP(id_afp);
ALTER TABLE EMPLEADO ADD CONSTRAINT EMPLEADO_FK_EMPLEADO FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO(id_empleado);
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_FK_MARCA FOREIGN KEY (cod_marca) REFERENCES MARCA(id_marca);
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_FK_CATEGORIA FOREIGN KEY (cod_categoria) REFERENCES CATEGORIA(id_categoria);
ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_FK_PROVEEDOR FOREIGN KEY (cod_proveedor) REFERENCES PROVEEDOR(id_proveedor);
ALTER TABLE VENDEDOR ADD CONSTRAINT VENDEDOR_FK_EMPLEADO FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado);
ALTER TABLE ADMINISTRATIVO ADD CONSTRAINT ADMINISTRATIVO_FK_EMPLEADO FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado);
ALTER TABLE VENTA ADD CONSTRAINT VENTA_FK_MEDIO_PAGO FOREIGN KEY (cod_mpago) REFERENCES MEDIO_PAGO(id_mpago);
ALTER TABLE VENTA ADD CONSTRAINT VENTA_FK_EMPLEADO FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO(id_empleado);
ALTER TABLE DETALLE_VENTA ADD CONSTRAINT DETALLE_VENTA_FK_VENTA FOREIGN KEY (cod_venta) REFERENCES VENTA(id_venta);
ALTER TABLE DETALLE_VENTA ADD CONSTRAINT DETALLE_VENTA_FK_PRODUCTO FOREIGN KEY (cod_producto) REFERENCES PRODUCTO(id_producto);

-- Reglas de negocio
-- Sueldo mínimo 
ALTER TABLE EMPLEADO ADD CONSTRAINT CK_EMP_SUELDO_BASE CHECK (sueldo_base >= 400000);

-- Comisión entre 0 y 0.25
ALTER TABLE VENDEDOR ADD CONSTRAINT CK_VEND_COMISION CHECK (comision_venta BETWEEN 0 AND 0.25);

--Stock mínimo de 3 unidades
ALTER TABLE PRODUCTO ADD CONSTRAINT CK_PROD_STOCK_MIN CHECK (stock_minimo >= 3);

-- Email único en PROVEEDOR
ALTER TABLE PROVEEDOR ADD CONSTRAINT UQ_PROV_EMAIL UNIQUE (mail_proveedor);

-- Nombre único en MARCA
ALTER TABLE MARCA ADD CONSTRAINT UQ_MARCA_NOMBRE UNIQUE (nom_marca);

-- Cantidad mayor a 0 en DETALLE_VENTA
ALTER TABLE DETALLE_VENTA ADD CONSTRAINT CK_DET_VENTA_CANT CHECK (cantidad > 0);

--Secuencias
CREATE SEQUENCE SEQ_SALUD START WITH 2050 INCREMENT BY 10;
CREATE SEQUENCE SEQ_EMPLEADO START WITH 750 INCREMENT BY 3;

-- Poblamiento de tablas
-- Poblando tabla REGION
INSERT INTO REGION (id_region, nom_region) VALUES (1, 'Región de Tarapacá');
INSERT INTO REGION (id_region, nom_region) VALUES (2, 'Región de Antofagasta');
INSERT INTO REGION (id_region, nom_region) VALUES (3, 'Región de Atacama');
INSERT INTO REGION (id_region, nom_region) VALUES (4, 'Región de Coquimbo');
INSERT INTO REGION (id_region, nom_region) VALUES (5, 'Región de Valparaíso');
INSERT INTO REGION (id_region, nom_region) VALUES (6, 'Región Metropolitana');
INSERT INTO REGION (id_region, nom_region) VALUES (7, 'Región del Libertador Bernardo O''Higgins');
INSERT INTO REGION (id_region, nom_region) VALUES (8, 'Región del Maule');

-- Poblando tabla COMUNA
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (1, 'Arica', 1);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (2, 'Iquique', 1);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (3, 'Antofagasta', 2);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (4, 'Calama', 2);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (5, 'Copiapó', 3);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (6, 'Santiago', 6);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (7, 'Maipú', 6);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (8, 'Providencia', 6);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (9, 'Las Condes', 6);
INSERT INTO COMUNA (id_comuna, nom_comuna, cod_region) VALUES (10, 'Valparaíso', 5);

-- Poblando tabla MARCA
INSERT INTO MARCA (id_marca, nom_marca) VALUES (101, 'Soprole');
INSERT INTO MARCA (id_marca, nom_marca) VALUES (102, 'Nestlé');
INSERT INTO MARCA (id_marca, nom_marca) VALUES (103, 'Coca-Cola');
INSERT INTO MARCA (id_marca, nom_marca) VALUES (104, 'Lays');
INSERT INTO MARCA (id_marca, nom_marca) VALUES (105, 'Master');
INSERT INTO MARCA (id_marca, nom_marca) VALUES (106, 'Carozzi');
INSERT INTO MARCA (id_marca, nom_marca) VALUES (107, 'Watt''s');
INSERT INTO MARCA (id_marca, nom_marca) VALUES (108, 'Colgate');

-- Poblando tabla CATEGORIA
INSERT INTO CATEGORIA (id_categoria, nom_categoria) VALUES (201, 'Lácteos');
INSERT INTO CATEGORIA (id_categoria, nom_categoria) VALUES (202, 'Bebidas');
INSERT INTO CATEGORIA (id_categoria, nom_categoria) VALUES (203, 'Snacks');
INSERT INTO CATEGORIA (id_categoria, nom_categoria) VALUES (204, 'Aseo Personal');
INSERT INTO CATEGORIA (id_categoria, nom_categoria) VALUES (205, 'Abarrotes');
INSERT INTO CATEGORIA (id_categoria, nom_categoria) VALUES (206, 'Conservas');
INSERT INTO CATEGORIA (id_categoria, nom_categoria) VALUES (207, 'Limpieza Hogar');

-- Poblando tabla MEDIO_PAGO
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (1, 'Efectivo');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (2, 'Débito');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (3, 'Crédito');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (4, 'Transferencia');


-- Poblando tabla PROVEEDOR
INSERT INTO PROVEEDOR (id_proveedor, nom_proveedor, rut_proveedor, telef_proveedor, mail_proveedor, dire_proveedor, cod_comuna) 
VALUES (10001, 'Distribuidora Alimentos S.A.', '76123456-7', '223456789', 'contacto@dalimentos.cl', 'Av. Principal 123', 6);

INSERT INTO PROVEEDOR (id_proveedor, nom_proveedor, rut_proveedor, telef_proveedor, mail_proveedor, dire_proveedor, cod_comuna) 
VALUES (10002, 'Bebidas y Licores Ltda.', '76234567-8', '224567890', 'ventas@bebidaslicores.cl', 'Calle Secundaria 456', 7);

INSERT INTO PROVEEDOR (id_proveedor, nom_proveedor, rut_proveedor, telef_proveedor, mail_proveedor, dire_proveedor, cod_comuna) 
VALUES (10003, 'Aseo Hogar S.A.', '76345678-9', '225678901', 'info@aseohogar.cl', 'Pasaje Comercial 789', 8);

INSERT INTO PROVEEDOR (id_proveedor, nom_proveedor, rut_proveedor, telef_proveedor, mail_proveedor, dire_proveedor, cod_comuna) 
VALUES (10004, 'Lácteos del Sur SpA', '76456789-0', '226789012', 'lacteos@delsur.cl', 'Ruta 5 Sur Km 245', 9);

-- Poblando tabla SALUD
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SEQ_SALUD.NEXTVAL, 'Fonasa');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Colmena');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Consalud');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Vida Tres');

-- Poblando tabla AFP
INSERT INTO AFP (nom_afp) VALUES ('AFP Capital');
INSERT INTO AFP (nom_afp) VALUES ('AFP Cuprum');
INSERT INTO AFP (nom_afp) VALUES ('AFP Habitat');
INSERT INTO AFP (nom_afp) VALUES ('AFP Modelo');
INSERT INTO AFP (nom_afp) VALUES ('AFP Planvital');
INSERT INTO AFP (nom_afp) VALUES ('AFP Provida');

-- Poblando tabla PRODUCTO
INSERT INTO PRODUCTO (id_producto, nom_producto, precio_unitario, origen_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor) 
VALUES (5001, 'Leche Entera 1L', 1250, 'S', 10, 'S', 101, 201, 10004);

INSERT INTO PRODUCTO (id_producto, nom_producto, precio_unitario, origen_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor) 
VALUES (5002, 'Yogurt Natural 1Kg', 1890, 'S', 8, 'S', 101, 201, 10004);

INSERT INTO PRODUCTO (id_producto, nom_producto, precio_unitario, origen_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor) 
VALUES (5003, 'Coca-Cola 2L', 1850, 'S', 15, 'S', 103, 202, 10002);

INSERT INTO PRODUCTO (id_producto, nom_producto, precio_unitario, origen_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor) 
VALUES (5004, 'Papas Lays 90g', 1290, 'S', 20, 'S', 104, 203, 10001);

INSERT INTO PRODUCTO (id_producto, nom_producto, precio_unitario, origen_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor) 
VALUES (5005, 'Pasta Dental Colgate', 2450, 'N', 12, 'S', 108, 204, 10003);

INSERT INTO PRODUCTO (id_producto, nom_producto, precio_unitario, origen_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor) 
VALUES (5006, 'Arroz Grado 2 1Kg', 1290, 'S', 25, 'S', 106, 205, 10001);

INSERT INTO PRODUCTO (id_producto, nom_producto, precio_unitario, origen_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor) 
VALUES (5007, 'Durazno en Conserva', 2150, 'S', 8, 'S', 107, 206, 10001);

INSERT INTO PRODUCTO (id_producto, nom_producto, precio_unitario, origen_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor) 
VALUES (5008, 'Detergente Líquido', 3290, 'S', 10, 'S', 105, 207, 10003);

-- Poblando tabla EMPLEADO
INSERT INTO EMPLEADO (id_empleado, rut_empleado, nomb_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (SEQ_EMPLEADO.NEXTVAL, '12345678-9', 'Juan', 'Pérez', 'González', DATE '2023-01-15', 650000, 50000, 'S', 'Vendedor', NULL, 2050, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nomb_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (SEQ_EMPLEADO.NEXTVAL, '98765432-1', 'María', 'López', 'Rodríguez', DATE '2022-03-20', 580000, NULL, 'S', 'Administrativo', NULL, 2060, 216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nomb_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (SEQ_EMPLEADO.NEXTVAL, '45678901-2', 'Carlos', 'García', 'Martínez', DATE '2023-05-10', 720000, 75000, 'S', 'Vendedor', NULL, 2070, 222);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nomb_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (SEQ_EMPLEADO.NEXTVAL, '23456789-0', 'Ana', 'Silva', 'Fernández', DATE '2022-11-30', 520000, NULL, 'S', 'Administrativo', NULL, 2080, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nomb_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (SEQ_EMPLEADO.NEXTVAL, '34567890-1', 'Pedro', 'Muñoz', 'Vargas', DATE '2023-08-25', 480000, NULL, 'S', 'Vendedor', NULL, 2050, 234);


-- Poblando tabla VENDEDOR
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (750, 0.15);
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (756, 0.20);
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (762, 0.18);

-- Poblando tabla ADMINISTRATIVO
INSERT INTO ADMINISTRATIVO (id_empleado) VALUES (753);
INSERT INTO ADMINISTRATIVO (id_empleado) VALUES (759);

-- Poblando tabla VENTA 
INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado) 
VALUES (DATE '2024-01-15', 125000, 1, 750);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado) 
VALUES (DATE '2024-01-16', 85000, 2, 756);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado) 
VALUES (DATE '2024-01-17', 210000, 3, 750);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado) 
VALUES (DATE '2024-01-18', 156000, 1, 762);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado) 
VALUES (DATE '2024-01-19', 98000, 4, 756);


-- Poblando tabla DETALLE_VENTA
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5050, 5001, 5);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5050, 5003, 3);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5050, 5004, 8);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5053, 5002, 4);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5053, 5006, 10);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5056, 5001, 8);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5056, 5005, 6);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5056, 5008, 4);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5059, 5003, 5);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5059, 5007, 3);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5062, 5004, 12);
INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad) VALUES (5062, 5006, 5);




-- Consultas

-- Informe 1: Sueldo total con bono de jefatura
SELECT 
    id_empleado AS "IDENTIFICADOR",
    nomb_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS "NOMBRE COMPLETO",
    sueldo_base AS "SALARIO",
    bono_jefatura AS "BONIFICACION",
    (sueldo_base + NVL(bono_jefatura, 0)) AS "SALARIO SIMULADO"
FROM EMPLEADO
WHERE activo = 'S' 
    AND bono_jefatura IS NOT NULL
ORDER BY "SALARIO SIMULADO" DESC, apellido_paterno DESC;


-- INFORME 2: Empleados con sueldo en rango medio y posible aumento
SELECT 
    nomb_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS "EMPLEADO",
    sueldo_base AS "SUELDO",
    '8%' AS "POSIBLE AUMENTO",
    (sueldo_base * 1.08) AS "SALARIO SIMULADO"
FROM EMPLEADO
WHERE sueldo_base BETWEEN 550000 AND 800000
ORDER BY sueldo_base ASC;

COMMIT;