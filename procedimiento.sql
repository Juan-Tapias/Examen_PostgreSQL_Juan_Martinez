
create procedure realizar_pago (documento integer)
returns text as 
declare 
existe integer;
$$
begin
	
	if (select c.id from clientes c 
		where c.documento = documento) == null then 
		raise exception 'Cliente no existe';
	end if;
	
end;
$$ language plpgsql;
