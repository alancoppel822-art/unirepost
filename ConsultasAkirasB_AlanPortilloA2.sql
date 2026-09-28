use AkirasBoutiques --Alan Portillo 28/09/2026 A2--
--1
SELECT DISTINCT 
    c.id_cliente,
    c.nombre + ' ' + c.apellido AS [Cliente],
    c.email,
    f.fecha
FROM [dbo].[factura] f
INNER JOIN [dbo].[cliente] c ON f.id_cliente = c.id_cliente
WHERE YEAR(f.fecha) = 2021
ORDER BY f.fecha;
--2
SELECT DISTINCT 
    c.id_cliente,
    c.nombre + ' ' + c.apellido AS [Cliente],
    c.email,
    f.fecha
FROM [dbo].[factura] f
INNER JOIN [dbo].[cliente] c ON f.id_cliente = c.id_cliente
WHERE YEAR(f.fecha) = 2022
ORDER BY f.fecha;
--3
SELECT DISTINCT 
    c.id_cliente,
    c.nombre + ' ' + c.apellido AS [Cliente],
    c.email,
    f.fecha
FROM [dbo].[factura] f
INNER JOIN [dbo].[cliente] c ON f.id_cliente = c.id_cliente
WHERE YEAR(f.fecha) = 2021 AND MONTH(f.fecha) = 12
ORDER BY f.fecha;
--4
SELECT 
    c.nombre + ' ' + c.apellido AS [Cliente],
    f.id_factura AS [No. Factura],
    f.fecha AS [Fecha],
    p.nombre AS [Producto],
    d.cantidad AS [Cantidad],
    d.precio AS [Precio Unitario],
    (d.cantidad * d.precio) AS [Total]
FROM [dbo].[cliente] c
INNER JOIN [dbo].[factura] f ON c.id_cliente = f.id_cliente
INNER JOIN [dbo].[detalle] d ON f.id_detalle = d.id_detalle
INNER JOIN [dbo].[producto] p ON d.id_producto = p.id_producto
WHERE c.nombre + ' ' + c.apellido IN (
    'Valentina Anastasia Huerta Corral',
    'Zayra Manuela Gómez López',
    'Dante Eduardo Dolores Meza',
    'Ana Maribel Cedillo Núñez',
    'Rodrigo Ismael Silva Ugarte'
)
ORDER BY c.nombre, f.fecha;
--5
SELECT TOP 1
    p.nombre AS [Producto],
    SUM(d.cantidad) AS [Total Vendido]
FROM [dbo].[detalle] d
INNER JOIN [dbo].[producto] p ON d.id_producto = p.id_producto
GROUP BY p.nombre
ORDER BY [Total Vendido] DESC;
--6
SELECT TOP 1
    nombre AS [Producto],
    stock AS [Stock Disponible]
FROM [dbo].[producto]
ORDER BY stock DESC;
--7
SELECT 
    f.id_factura AS [No. Factura],
    f.fecha AS [Fecha],
    c.nombre + ' ' + c.apellido AS [Cliente],
    p.nombre AS [Producto],
    d.cantidad AS [Cantidad]
FROM [dbo].[factura] f
INNER JOIN [dbo].[cliente] c ON f.id_cliente = c.id_cliente
INNER JOIN [dbo].[detalle] d ON f.id_detalle = d.id_detalle
INNER JOIN [dbo].[producto] p ON d.id_producto = p.id_producto
ORDER BY f.fecha ASC;
-- 8
SELECT 
    id_cliente,
    nombre + ' ' + apellido AS [Cliente],
    email
FROM [dbo].[cliente]
ORDER BY nombre ASC;
--9
SELECT 
    c.nombre AS [Categoría],
    p.nombre AS [Producto],
    p.precio AS [Precio],
    p.stock AS [Stock]
FROM [dbo].[producto] p
INNER JOIN [dbo].[categoria] c ON p.id_categoria = c.id_categoria
WHERE c.nombre IN ('Falda', 'Pantalón', 'Chamarra', 'Zapato', 'Accesorios')
ORDER BY c.nombre, p.nombre;
--10
SELECT 
    NoSuc AS [No. Sucursal],
    NombreSuc AS [Sucursal],
    Encargado AS [Encargado],
    CiudadSuc AS [Ciudad]
FROM [dbo].[sucursales]
ORDER BY NoSuc;
--11
SELECT 
    idEmpl AS [ID Empleado],
    NombreEmpl AS [Nombre],
    MailEmpl AS [Correo],
    TelEmpl AS [Teléfono],
    EdadEmpl AS [Edad]
FROM [dbo].[empleados]
WHERE LEFT(idEmpl, 1) = '6'  -- El 6 corresponde a la sucursal Constitución
ORDER BY idEmpl;
--12
SELECT 
    id_cliente,
    nombre + ' ' + apellido AS [Cliente],
    fec_nac AS [Fecha de Nacimiento],
    DATEDIFF(YEAR, fec_nac, GETDATE()) AS [Edad]
FROM [dbo].[cliente]
WHERE DATEDIFF(YEAR, fec_nac, GETDATE()) > 30
ORDER BY [Edad] DESC;