USE `ecommerce_zapatos`;
SELECT `pedido_id`, `producto_id`, `cantidad` FROM `PedidoProductoCompuesta`
WHERE `pedido_id` = 1;

SELECT * FROM `Usuarios`;
SELECT * FROM `Pedidos`;
SELECT * FROM `PedidoProducto`
WHERE `pedido_id` = 1;

SELECT `pedido_id`, `producto_id`, `cantidad` FROM `PedidoProducto`
WHERE `pedido_id` = 1;


---Mostrar pedidos de un cliente (x)

SELECT u.*, p.*
FROM usuarios AS u, pedidos p
WHERE u.usuario_id = p.usuario_id;

_____________________________________________________________________________

SELECT u.*, p.*
FROM usuarios as u
INNER JOIN pedidos p ON u.usuario_id = p.usuario_id;

_____________________________________________________________________________

SELECT u.*, p.*
FROM usuarios as u
INNER JOIN pedidos p ON u.usuario_id = p.usuario_id
INNER JOIN pedido_producto pp ON p.pedido_id = pp.pedido_id
INNER JOIN productos pr ON pp.producto_id = pr.producto_id;

_______________________________________________________________________________

SELECT u.correo, p.fecha_pedido, p.pedido_id, pr.nombre, pr.precio_unitario, pr.precio_venta, pp.cantidad
FROM usuarios as u
INNER JOIN pedidos p ON u.usuario_id = p.usuario_id
INNER JOIN pedido_producto pp ON p.pedido_id = pp.pedido_id
INNER JOIN productos pr ON pp.producto_id = pr.producto_id;

_________________________________________________________________________________

SELECT u.correo, p.fecha_pedido, p.pedido_id, pr.nombre, pr.precio_unitario, pr.precio_venta, pp.cantidad
FROM usuarios as u
INNER JOIN pedidos p ON u.usuario_id = p.usuario_id
INNER JOIN pedido_producto pp ON p.pedido_id = pp.pedido_id;
INNER JOIN productos pr ON pp.producto_id = pr.producto_id;

_____________________________________________________________________________


SELECT u.correo, p.pedido_id, p.fecha_pedido
FROM usuarios as u 
INNER JOIN pedidos p ON u.usuario_id = p.usuario_id
WHERE u.correo = 'adrian@gmail.com' OR u.correo = 'marcela@gmail.com'; 

_____________________________________________________________________________

----------los datos anteriores se agrupan con GROUP BY  al final, se le obliga a organizar eso 
SELECT u.correo, p.pedido_id, p.fecha_pedido, SUM(pp.cantidad)
FROM usuarios as u 
INNER JOIN pedidos p ON u.usuario_id = p.usuario_id
INNER JOIN pedido_producto as pp ON p.pedido_id = pp.pedido_id
WHERE u.correo = 'adrian@gmail.com'
GROUP BY p.pedido_id;
_____________________________________________________________________________

SELECT u.correo, p.pedido_id, p.fecha_pedido, SUM(pp.cantidad)
FROM usuarios as u 
INNER JOIN pedidos p ON u.usuario_id = p.usuario_id
INNER JOIN pedido_producto as pp ON p.pedido_id = pp.pedido_id
WHERE u.correo = 'adrian@gmail.com'
GROUP BY p.pedido_id;


