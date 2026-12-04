-- Datos
insert into categorias (nombre) values ('Periféricos'),('Almacenamiento'),('Audio'),('Accesorios');
insert into productos (nombre, descripcion, precio, stock, categoria_id) values
('Ratón inalámbrico','Ratón óptico de 2,4 GHz con receptor USB',19.90,20,1),
('Teclado mecánico','Interruptores rojos y retroiluminación',59.90,10,1),
('Monitor 24 pulgadas','Full HD, panel IPS a 75 Hz',139.00,5,1),
('Webcam Full HD','1080p con micrófono integrado',34.50,0,1),
('Disco SSD 1 TB','NVMe M.2, hasta 3500 MB/s',79.90,8,2),
('Memoria USB 64 GB','USB 3.2 con tapa',9.95,30,2),
('Disco externo 2 TB','USB-C, formato de 2,5 pulgadas',74.00,6,2),
('Auriculares con micro','Diadema con cable USB',29.90,15,3),
('Altavoces 2.0','20 W con conexión jack',24.50,12,3),
('Micrófono USB','Cardioide, para clases y streaming',49.00,7,3),
('Alfombrilla XL','90 × 40 cm con base antideslizante',14.90,25,4),
('Soporte para portátil','Aluminio, altura regulable',27.50,9,4);
insert into clientes (nombre, email) values
('Lucía Martín','lucia@mitienda.es'),('Mario Gil','mario@mitienda.es'),
('Ana Ruiz','ana@mitienda.es'),('Pablo Sanz','pablo@mitienda.es');
-- Lucía: carrito abierto; Mario: pedido ya comprado
insert into carritos (cliente_id, estado) values (1,'abierto'),(2,'comprado');
insert into carrito_productos (carrito_id, producto_id, cantidad) values
(1,1,2),(1,11,1),(2,5,1),(2,6,3);
