CREATE DATABASE sistema_ventas;
\c sistema_ventas

CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    precio NUMERIC(10,2)
);

CREATE TABLE ventas (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos(id),
    cantidad INT
);

INSERT INTO productos (nombre, precio) VALUES ('Monitor', 150.00), ('Mouse', 20.00);
INSERT INTO ventas (producto_id, cantidad) VALUES (1, 1), (2, 3);

SELECT p.nombre, SUM(v.cantidad) AS vendidos, SUM(v.cantidad * p.precio) AS total
FROM productos p
JOIN ventas v ON p.id = v.producto_id
GROUP BY p.nombre;
