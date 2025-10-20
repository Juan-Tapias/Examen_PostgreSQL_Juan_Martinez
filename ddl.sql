create type disponibilidad_peliculas as enum('disponible', 'no_disponible');


create table sucursales(
	id serial primary key,
	nombre varchar(100) not null,
	direccion varchar(100) not null
);

create table clientes (
	id serial primary key,
	nombre_completo varchar(100) not null,
	telefono varchar(20) not null,
	direccion varchar(100) not null
);
		

create table categorias_peliculas(
	id serial primary key,
	nombre_categoria varchar(100) not null
);

select * from categorias_peliculas cp;

create table peliculas (
	id serial primary key,
	id_categoria integer not null,
	cantidad integer not null check(cantidad > 0),
	titulo varchar(100) not null,
	director varchar(100) not null,
	anio_lanzamiento date not null,
	precio_alquiler integer not null check (precio_alquiler > 0),
	disponible disponibilidad_peliculas default ('disponible'),
	foreign key (id_categoria) references categorias_peliculas(id)
);

create table pagos (
	id serial primary key,
	id_sucursal integer not null,
	fecha_pago timestamp default CURRENT_TIMESTAMP,
	monto integer not null check(monto > 0),
	id_cliente integer not null,
	foreign key (id_sucursal) references sucursales(id),
	foreign key (id_cliente) references clientes(id)
);

create table alquileres (
	id serial primary key,
	id_cliente integer not null,
	id_pelicula integer not null, 
	fecha_inicio timestamp default CURRENT_TIMESTAMP,
	fecha_devolucion date not null,
	costo_total integer not null check(costo_total > 0),
	foreign key (id_cliente) references clientes(id),
	foreign key (id_pelicula) references peliculas(id)
);

alter table clientes add column documento varchar(20);
alter table alquileres add column id_pagos integer not null;
alter table alquileres add foreign key (id_pagos) references pagos(id);

