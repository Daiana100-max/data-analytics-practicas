CREATE TABLE clientes (
    -- INT guarda el identificador del cliente como un número entero.
    id_cliente INT PRIMARY KEY,
    -- VARCHAR(100) admite nombres de longitud variable de hasta 100 caracteres.
    nombre VARCHAR(100),
    -- VARCHAR(MAX) admite biografías o notas de texto largo.
    perfil_bio VARCHAR(MAX),
    -- DATE guarda la fecha de registro sin la hora.
    fecha_registro DATE
);

CREATE TABLE productos (
    -- INT guarda el identificador del producto como un número entero.
    id_producto INT PRIMARY KEY,
    -- VARCHAR(255) admite descripciones de longitud variable de hasta 255 caracteres.
    descripcion VARCHAR(255),
    -- DECIMAL(10,2) guarda importes exactos con 10 dígitos en total y 2 decimales.
    precio DECIMAL(10,2),
    -- BIT representa el estado del producto: 1 para activo y 0 para inactivo.
    esta_activo BIT
);
