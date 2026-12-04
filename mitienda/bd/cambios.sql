-- MiTienda · pedidos, repetir pedido y valoraciones (se ejecuta sobre la BD de la práctica)
alter table carritos add column if not exists fecha_compra timestamptz;
alter table carrito_productos add column if not exists precio_unitario numeric(8,2);

-- Datos ya existentes: carritos comprados antiguos (supone estado 'comprado')
update carritos set fecha_compra = now() - interval '30 days' where estado = 'comprado' and fecha_compra is null;
update carrito_productos cp set precio_unitario = p.precio from productos p
  where p.id = cp.producto_id and cp.precio_unitario is null;

create table if not exists valoraciones (
  cliente_id bigint references clientes(id),
  producto_id bigint references productos(id),
  puntuacion int not null check (puntuacion between 1 and 5),
  primary key (cliente_id, producto_id));   -- una por producto; cambiar nota = upsert

alter table valoraciones enable row level security;
grant select, insert, update on valoraciones to anon;
create policy "ver valoraciones" on valoraciones for select to anon using (true);
-- solo se valora lo comprado
create policy "valorar lo comprado" on valoraciones for insert to anon with check (
  exists (select 1 from carritos c join carrito_productos cp on cp.carrito_id = c.id
          where c.cliente_id = valoraciones.cliente_id and cp.producto_id = valoraciones.producto_id and c.estado = 'comprado'));
create policy "cambiar nota" on valoraciones for update to anon
  using (true) with check (
  exists (select 1 from carritos c join carrito_productos cp on cp.carrito_id = c.id
          where c.cliente_id = valoraciones.cliente_id and cp.producto_id = valoraciones.producto_id and c.estado = 'comprado'));

-- media y total por producto (vista que lee con permisos del propietario)
create or replace view producto_stats as
  select producto_id, round(avg(puntuacion),1) as media, count(*) as total from valoraciones group by producto_id;
grant select on producto_stats to anon;
