insert into sucursales (nombre, direccion)
values 
	('Peliculas el paisa', 'Zona Franca'),
	('PeliYa', 'Giron-Poblado'),
	('Peliculas-Cabecera', 'Bucaramanga-Cabecera'),
	('PeliPeli', 'Floridablanca-Anillo Vial'),
	('Peliculas', 'Bogota');
	
insert into clientes (nombre_completo, telefono, direccion, documento)
values
	('Juan Perez', '3102030423', 'Zona Franca', '1097099923'),
	('Juan Martinez', '3103456423', 'Campus Lands', '1097234923'),
	('Carlos Hernesto', '348992344', 'Paraiso bajo', '099878733'),
	('Henry Angulo', '316256417', 'Los robles', '28368173'),
	('Brayan Rueda', '143567262', 'Bert Media', '172347234'),
	('Andres Perez', '319274823', 'El puente', '28218385'),
	('Brian Claros', '310892783', 'Artemis', '123451234'),
	('Nicolas Gonzales', '3124893823', 'Giron- La fuente', '1238123412'),
	('Montero clavos', '31022938412', 'Zona Franca', '12314534'),
	('Juan Carlos', '+1 9238 112 123', 'Bucaramanga', '982679412');
	
insert into categorias_peliculas (nombre_categoria)
values
	('Comedia'),
	('Terror'),
	('Drama'),
	('Romance'),
	('Accion'),
	('Ficcion'),
	('Clasico'),
	('Contemporaneo');

insert into categorias_peliculas (nombre_categoria)
values
	('Hechos reales'),
	('Violencia'),
	('Drogas'),
	('Familia'),
	('Entretenimiento'),
	('Realitys'),
	('sensible'),
	('moderna');


insert into peliculas (id_categoria, cantidad, titulo, director,
						anio_lanzamiento, precio_alquiler, disponible)
values
	(1, 10, 'Son como ninos', 'Steve Rogers', '2008-01-01', '2000', default),
	(2, 2, 'Avengers', 'Jolgan Pardo', '2012-10-01', '2000', default),
	(3, 10, 'Iron Man', 'Brayan Rueda', '2010-04-11', '4000', default),
	(4, 20, 'Caramelo', 'Carlos Cisneros', '2025-10-08', '6000', default),
	(5, 10, 'Ant Man', 'Nicolar Ardilla', '2020-05-22', '2500', default),
	(6, 100, 'Avatar', 'Brigitte Claros', '2014-02-19', '5000', default),
	(7, 1, 'Avengers End Game', 'Steve Rogers', '2022-07-30', '7000', 'no_disponible'),
	(8, 1, 'Son como ninos 2', 'Steve Rogers', '2010-01-01', '3000', 'no_disponible'),
	(9, 22, 'Dark Water', 'Daniel Gonzales', '2023-04-06', '8000', default),
	(10, 1, 'Dark Waters', 'Brigitte Claros', '2012-12-12', '9000', 'no_disponible'),
	(11, 11, 'El nino que domo el viento', 'Steve Rogers', '2019-12-01', '4000', default),
	(12, 10, 'Alvin y las ardillas', 'Juan Andres', '2007-10-01', '2000', default),
	(13, 1, 'La era de hielo', 'Steve Rogers', '2008-11-01', '2000', 'no_disponible'),
	(14, 10, 'La era de hielo 2', 'Steve Rogers', '2010-10-22', '2000', default),
	(15, 10, 'La era de hielo 3', 'Steve Rogers', '2012-11-12', '2000', default),
	(16, 10, 'La era de hielo 4', 'Steve Rogers', '2014-03-15', '2000', default),
	(1, 10, 'La era de hielo 5', 'Steve Rogers', '2018-08-15', '2000', default);
	
insert into pagos (id_sucursal, fecha_pago, monto, id_cliente)
values 
	(1, default, 5000, 1),
	(1, default, 25000, 4),
	(2, default, 50000, 1),
	(2, default, 12000, 5),
	(3, default, 10000, 2),
	(3, default, 8000, 8),
	(4, default, 20000, 2),
	(4, default, 10000, 9),
	(5, default, 15000, 3),
	(5, default, 15000, 1);


insert into alquileres (id_cliente, id_pelicula, fecha_inicio,
						fecha_devolucion, costo_total, id_pagos)
values
	(1, 1, default, '2025-10-22', 50000, 1),
	(1, 2, default, '2025-10-22', 5000, 2),
	(2, 3, default, '2025-10-22', 50000, 3),
	(2, 4, default, '2025-10-22', 12000, 4),
	(3, 5, default, '2025-10-22', 10000, 5),
	(2, 6, default, '2025-10-22', 22000, 6),
	(4, 11, default, '2025-10-22', 6000, 7),
	(1, 12, default, '2025-10-22', 16000, 8),
	(9, 9, default, '2025-10-22', 18000, 9),
	(1, 15, default, '2025-10-22', 9000, 10);
