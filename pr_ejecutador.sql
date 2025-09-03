use ferias;
go

create or alter procedure pr_ejecutar_todo
as
begin
    exec pr_funcion_ejecuta;
    exec pr_funcion;
    exec pr_reportes;
end;
go
exec pr_ejecutar_todo;
