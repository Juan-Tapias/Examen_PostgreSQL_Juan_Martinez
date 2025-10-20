select s.nombre, s.direccion, sum(p.monto)
from sucursales s 
join pagos p on s.id = p.id_sucursal
where p.fecha_pago > '2025-09-30'
group by s.nombre, s.direccion;

select c.nombre_completo, p.monto 
from clientes c
join pagos p on c.id = p.id_cliente 
where p.monto = (select max(p.monto) 
				from pagos p);
			
select  p.id, cp.nombre_categoria, 
		(count(p.id) * count(a.id)) as porcentaje	
from alquileres a
join peliculas p on a.id_pelicula = p.id
join categorias_peliculas cp on p.id_categoria = cp.id
group by p.id, cp.nombre_categoria;


select s.nombre, count(a.id) as transacciones
from sucursales s
join pagos p on s.id = p.id_sucursal
join alquileres a ON p.id = a.id_pagos
group by s.nombre
order by transacciones desc;

select p.titulo, cp.nombre_categoria, p.anio_lanzamiento, p.disponible 
from peliculas p
join categorias_peliculas cp on p.id_categoria = cp.id 
where p.disponible = 'disponible';


select c.nombre_completo, c.documento, a.fecha_inicio
from clientes c
join alquileres a ON c.id = a.id_cliente
join peliculas p on a.id_pelicula = p.id
where c.documento = '1097099923';

select p.titulo, p.disponible
from peliculas p where p.precio_alquiler > '5000';

select p.titulo, p.anio_lanzamiento, p.disponible 
from peliculas p
where p.anio_lanzamiento > '2020-01-01' and p.disponible = 'disponible';


