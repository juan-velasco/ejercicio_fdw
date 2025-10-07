-- Script SQL de ejemplo para PostgreSQL
-- Tema: Sistema de Tienda Online
-- Creado para curso de bases de datos

-- ===========================================
-- LIMPIEZA: Eliminar tablas si existen
-- ===========================================
DROP TABLE IF EXISTS detalle_pedido CASCADE;
DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS productos CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;

-- ===========================================
-- CREACIÓN DE TABLAS
-- ===========================================

-- Tabla: Categorías de productos
CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    activo BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla: Clientes
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT,
    ciudad VARCHAR(100),
    pais VARCHAR(100) DEFAULT 'España',
    fecha_registro DATE DEFAULT CURRENT_DATE,
    activo BOOLEAN DEFAULT true
);

-- Tabla: Productos
CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio NUMERIC(10, 2) NOT NULL CHECK (precio >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    id_categoria INTEGER REFERENCES categorias(id_categoria),
    imagen_url VARCHAR(255),
    fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT true
);

-- Tabla: Pedidos
CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes(id_cliente),
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(50) DEFAULT 'Pendiente' 
        CHECK (estado IN ('Pendiente', 'Procesando', 'Enviado', 'Entregado', 'Cancelado')),
    total NUMERIC(10, 2) NOT NULL CHECK (total >= 0),
    direccion_envio TEXT NOT NULL,
    notas TEXT
);

-- Tabla: Detalle de pedidos
CREATE TABLE detalle_pedido (
    id_detalle SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL REFERENCES pedidos(id_pedido) ON DELETE CASCADE,
    id_producto INTEGER NOT NULL REFERENCES productos(id_producto),
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMERIC(10, 2) NOT NULL CHECK (precio_unitario >= 0),
    subtotal NUMERIC(10, 2) NOT NULL CHECK (subtotal >= 0)
);

-- ===========================================
-- INSERCIÓN DE DATOS
-- ===========================================

-- Insertar Categorías
INSERT INTO categorias (nombre, descripcion) VALUES
('Electrónica', 'Dispositivos electrónicos y accesorios'),
('Ropa', 'Vestimenta y accesorios de moda'),
('Hogar', 'Artículos para el hogar y decoración'),
('Deportes', 'Equipamiento deportivo y fitness'),
('Libros', 'Libros físicos y digitales'),
('Juguetes', 'Juguetes y juegos para todas las edades'),
('Alimentación', 'Productos alimenticios y bebidas');

-- Insertar Clientes
INSERT INTO clientes (nombre, apellido, email, telefono, direccion, ciudad, pais) VALUES
('María', 'García', 'maria.garcia@email.com', '666123456', 'Calle Mayor 15', 'Madrid', 'España'),
('Juan', 'Martínez', 'juan.martinez@email.com', '677234567', 'Av. Diagonal 234', 'Barcelona', 'España'),
('Ana', 'López', 'ana.lopez@email.com', '688345678', 'Calle Real 45', 'Valencia', 'España'),
('Pedro', 'Sánchez', 'pedro.sanchez@email.com', '699456789', 'Plaza España 8', 'Sevilla', 'España'),
('Laura', 'Fernández', 'laura.fernandez@email.com', '611567890', 'Paseo Gracia 120', 'Barcelona', 'España'),
('Carlos', 'Rodríguez', 'carlos.rodriguez@email.com', '622678901', 'Gran Vía 67', 'Madrid', 'España'),
('Isabel', 'Gómez', 'isabel.gomez@email.com', '633789012', 'Calle Colón 23', 'Valencia', 'España'),
('Miguel', 'Ruiz', 'miguel.ruiz@email.com', '644890123', 'Ronda Universidad 5', 'Barcelona', 'España'),
('Carmen', 'Díaz', 'carmen.diaz@email.com', '655901234', 'Calle Sierpes 89', 'Sevilla', 'España'),
('David', 'Moreno', 'david.moreno@email.com', '666012345', 'Paseo Castellana 200', 'Madrid', 'España');

-- Insertar Productos
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria) VALUES
-- Electrónica
('Portátil HP 15"', 'Portátil con procesador Intel i5, 8GB RAM, 256GB SSD', 599.99, 15, 1),
('Smartphone Samsung Galaxy', 'Teléfono inteligente con pantalla 6.5", 128GB', 399.99, 25, 1),
('Auriculares Bluetooth', 'Auriculares inalámbricos con cancelación de ruido', 79.99, 50, 1),
('Tablet iPad', 'Tablet 10" con WiFi, 64GB', 349.99, 20, 1),
('Ratón Inalámbrico', 'Ratón ergonómico inalámbrico', 19.99, 100, 1),

-- Ropa
('Camiseta Básica', 'Camiseta 100% algodón, varios colores', 15.99, 200, 2),
('Vaqueros Slim', 'Pantalones vaqueros corte slim fit', 45.99, 80, 2),
('Chaqueta Deportiva', 'Chaqueta impermeable para deporte', 69.99, 40, 2),
('Zapatillas Running', 'Zapatillas deportivas para correr', 89.99, 60, 2),
('Bufanda Lana', 'Bufanda de lana merino', 25.99, 50, 2),

-- Hogar
('Lámpara LED', 'Lámpara de mesa LED regulable', 34.99, 45, 3),
('Juego de Sábanas', 'Sábanas 100% algodón, 150cm', 39.99, 30, 3),
('Cojines Decorativos', 'Set de 2 cojines decorativos', 24.99, 75, 3),
('Espejo Pared', 'Espejo decorativo 60x80cm', 54.99, 25, 3),
('Alfombra Salón', 'Alfombra moderna 200x300cm', 149.99, 15, 3),

-- Deportes
('Balón Fútbol', 'Balón oficial de fútbol', 29.99, 50, 4),
('Raqueta Tenis', 'Raqueta profesional de tenis', 119.99, 20, 4),
('Esterilla Yoga', 'Esterilla antideslizante para yoga', 24.99, 40, 4),
('Pesas Mancuernas 5kg', 'Par de mancuernas de 5kg', 34.99, 35, 4),
('Bicicleta Estática', 'Bicicleta estática para casa', 299.99, 10, 4),

-- Libros
('El Quijote', 'Edición ilustrada del clásico español', 18.99, 30, 5),
('Cien Años de Soledad', 'Novela de Gabriel García Márquez', 16.99, 25, 5),
('Sapiens', 'De animales a dioses - Yuval Noah Harari', 22.99, 40, 5),
('1984', 'Novela distópica de George Orwell', 14.99, 35, 5),
('El Principito', 'Clásico de Antoine de Saint-Exupéry', 12.99, 50, 5);

-- Insertar Pedidos
INSERT INTO pedidos (id_cliente, fecha_pedido, estado, total, direccion_envio, notas) VALUES
(1, '2024-09-15 10:30:00', 'Entregado', 615.98, 'Calle Mayor 15, Madrid', 'Dejar en conserjería'),
(2, '2024-09-18 14:20:00', 'Entregado', 135.98, 'Av. Diagonal 234, Barcelona', NULL),
(3, '2024-09-20 09:15:00', 'Enviado', 399.99, 'Calle Real 45, Valencia', 'Llamar antes de entregar'),
(1, '2024-09-22 16:45:00', 'Entregado', 89.98, 'Calle Mayor 15, Madrid', NULL),
(4, '2024-09-25 11:30:00', 'Procesando', 269.97, 'Plaza España 8, Sevilla', NULL),
(5, '2024-09-28 13:00:00', 'Pendiente', 454.97, 'Paseo Gracia 120, Barcelona', 'Entrega por la tarde'),
(6, '2024-10-01 10:00:00', 'Enviado', 79.99, 'Gran Vía 67, Madrid', NULL),
(7, '2024-10-02 15:30:00', 'Procesando', 164.97, 'Calle Colón 23, Valencia', NULL),
(8, '2024-10-03 12:15:00', 'Pendiente', 749.98, 'Ronda Universidad 5, Barcelona', 'Pago contrareembolso'),
(3, '2024-10-04 09:45:00', 'Pendiente', 119.99, 'Calle Real 45, Valencia', NULL);

-- Insertar Detalles de Pedidos
-- Pedido 1 (María)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(1, 1, 1, 599.99, 599.99),
(1, 5, 1, 15.99, 15.99);

-- Pedido 2 (Juan)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(2, 3, 1, 79.99, 79.99),
(2, 6, 2, 15.99, 31.98),
(2, 13, 1, 24.99, 24.99);

-- Pedido 3 (Ana)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(3, 2, 1, 399.99, 399.99);

-- Pedido 4 (María - segundo pedido)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(4, 9, 1, 89.99, 89.99);

-- Pedido 5 (Pedro)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(5, 16, 1, 29.99, 29.99),
(5, 18, 1, 24.99, 24.99),
(5, 21, 1, 18.99, 18.99),
(5, 22, 1, 16.99, 16.99),
(5, 24, 1, 14.99, 14.99),
(5, 25, 3, 12.99, 38.97),
(5, 10, 2, 25.99, 51.98),
(5, 17, 1, 119.99, 119.99);

-- Pedido 6 (Laura)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(6, 4, 1, 349.99, 349.99),
(6, 7, 1, 45.99, 45.99),
(6, 8, 1, 69.99, 69.99);

-- Pedido 7 (Carlos)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(7, 3, 1, 79.99, 79.99);

-- Pedido 8 (Isabel)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(8, 11, 2, 34.99, 69.98),
(8, 19, 1, 34.99, 34.99),
(8, 8, 1, 69.99, 69.99);

-- Pedido 9 (Miguel)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(9, 1, 1, 599.99, 599.99),
(9, 15, 1, 149.99, 149.99);

-- Pedido 10 (Ana - segundo pedido)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario, subtotal) VALUES
(10, 17, 1, 119.99, 119.99);

-- ===========================================
-- VISTAS ÚTILES
-- ===========================================

-- Vista: Resumen de ventas por categoría
CREATE OR REPLACE VIEW ventas_por_categoria AS
SELECT 
    c.nombre AS categoria,
    COUNT(DISTINCT p.id_pedido) AS num_pedidos,
    SUM(dp.cantidad) AS productos_vendidos,
    SUM(dp.subtotal) AS total_ventas
FROM categorias c
JOIN productos pr ON c.id_categoria = pr.id_categoria
JOIN detalle_pedido dp ON pr.id_producto = dp.id_producto
JOIN pedidos p ON dp.id_pedido = p.id_pedido
GROUP BY c.id_categoria, c.nombre
ORDER BY total_ventas DESC;

-- Vista: Clientes con más pedidos
CREATE OR REPLACE VIEW clientes_top AS
SELECT 
    cl.id_cliente,
    cl.nombre || ' ' || cl.apellido AS cliente,
    cl.email,
    cl.ciudad,
    COUNT(p.id_pedido) AS num_pedidos,
    SUM(p.total) AS total_gastado
FROM clientes cl
JOIN pedidos p ON cl.id_cliente = p.id_cliente
GROUP BY cl.id_cliente, cl.nombre, cl.apellido, cl.email, cl.ciudad
ORDER BY total_gastado DESC;

-- Vista: Productos más vendidos
CREATE OR REPLACE VIEW productos_mas_vendidos AS
SELECT 
    pr.id_producto,
    pr.nombre,
    c.nombre AS categoria,
    SUM(dp.cantidad) AS unidades_vendidas,
    SUM(dp.subtotal) AS ingresos_totales,
    pr.stock AS stock_actual
FROM productos pr
JOIN detalle_pedido dp ON pr.id_producto = dp.id_producto
JOIN categorias c ON pr.id_categoria = c.id_categoria
GROUP BY pr.id_producto, pr.nombre, c.nombre, pr.stock
ORDER BY unidades_vendidas DESC;

-- ===========================================
-- CONSULTAS DE EJEMPLO
-- ===========================================

-- Ver todas las categorías
-- SELECT * FROM categorias;

-- Ver todos los clientes
-- SELECT * FROM clientes;

-- Ver productos con bajo stock (menos de 20 unidades)
-- SELECT nombre, stock, precio FROM productos WHERE stock < 20 ORDER BY stock;

-- Ver pedidos pendientes
-- SELECT p.id_pedido, c.nombre, c.apellido, p.fecha_pedido, p.total 
-- FROM pedidos p
-- JOIN clientes c ON p.id_cliente = c.id_cliente
-- WHERE p.estado = 'Pendiente';

-- Ver detalle completo de un pedido
-- SELECT 
--     p.id_pedido,
--     p.fecha_pedido,
--     pr.nombre AS producto,
--     dp.cantidad,
--     dp.precio_unitario,
--     dp.subtotal
-- FROM pedidos p
-- JOIN detalle_pedido dp ON p.id_pedido = dp.id_pedido
-- JOIN productos pr ON dp.id_producto = pr.id_producto
-- WHERE p.id_pedido = 1;

-- Ver ventas por categoría usando la vista
-- SELECT * FROM ventas_por_categoria;

-- Ver top clientes usando la vista
-- SELECT * FROM clientes_top;

-- Ver productos más vendidos usando la vista
-- SELECT * FROM productos_mas_vendidos LIMIT 10;

-- ===========================================
-- FUNCIONES ÚTILES
-- ===========================================

-- Función: Calcular el total de un pedido
CREATE OR REPLACE FUNCTION calcular_total_pedido(p_id_pedido INTEGER)
RETURNS NUMERIC AS $$
DECLARE
    v_total NUMERIC;
BEGIN
    SELECT SUM(subtotal) INTO v_total
    FROM detalle_pedido
    WHERE id_pedido = p_id_pedido;
    
    RETURN COALESCE(v_total, 0);
END;
$$ LANGUAGE plpgsql;

-- Función: Verificar stock disponible
CREATE OR REPLACE FUNCTION verificar_stock(p_id_producto INTEGER, p_cantidad INTEGER)
RETURNS BOOLEAN AS $$
DECLARE
    v_stock INTEGER;
BEGIN
    SELECT stock INTO v_stock
    FROM productos
    WHERE id_producto = p_id_producto;
    
    RETURN v_stock >= p_cantidad;
END;
$$ LANGUAGE plpgsql;

-- ===========================================
-- ÍNDICES PARA MEJORAR RENDIMIENTO
-- ===========================================

CREATE INDEX idx_productos_categoria ON productos(id_categoria);
CREATE INDEX idx_pedidos_cliente ON pedidos(id_cliente);
CREATE INDEX idx_pedidos_estado ON pedidos(estado);
CREATE INDEX idx_pedidos_fecha ON pedidos(fecha_pedido);
CREATE INDEX idx_detalle_pedido ON detalle_pedido(id_pedido);
CREATE INDEX idx_detalle_producto ON detalle_pedido(id_producto);

-- ===========================================
-- ESTADÍSTICAS
-- ===========================================
SELECT 'Script ejecutado correctamente' AS mensaje;
SELECT COUNT(*) AS total_categorias FROM categorias;
SELECT COUNT(*) AS total_clientes FROM clientes;
SELECT COUNT(*) AS total_productos FROM productos;
SELECT COUNT(*) AS total_pedidos FROM pedidos;
SELECT COUNT(*) AS total_detalles FROM detalle_pedido;
