use ferias;
go

create or alter procedure pr_reportes
as
begin
    --el tipo de entrada y cuantos visitantes entraron por esa entrada
    select tipoentrada, count(*) as total_visitantes
    from visitante
    group by tipoentrada;

    --productos por empresa
    select e.nombre as empresa, p.nombre as producto, p.descripcion
    from empresa e
    inner join stand s on e.empresaid = s.empresaid
    inner join producto p on s.standid = p.standid
    order by e.nombre;

    -- asistencia a charlas y demostraciones 
    select v.nombre + ' ' + v.apellido as visitante,
           c.nombre as charla,
           d.nombre as demostracion
    from asistencia a
    inner join visitante v on a.visitanteid = v.visitanteid
    inner join charla c on a.charlaid = c.charlaid
    inner join demostracion d on a.demostracionid = d.demostracionid
    order by v.nombre;
end;
go
