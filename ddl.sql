if not exists (select name from sys.databases where name = 'ferias')
begin
    create database ferias;
    end; 
   go
use ferias;
go

create or alter procedure pr_funcion_ejecuta
as
begin
    if object_id('dbo.asistencia', 'u') is not null drop table dbo.asistencia;
    if object_id('dbo.visitante', 'u') is not null drop table dbo.visitante;
    if object_id('dbo.demostracion', 'u') is not null drop table dbo.demostracion;
    if object_id('dbo.charla', 'u') is not null drop table dbo.charla;
    if object_id('dbo.patrocinador', 'u') is not null drop table dbo.patrocinador;
    if object_id('dbo.responsable', 'u') is not null drop table dbo.responsable;
    if object_id('dbo.producto', 'u') is not null drop table dbo.producto;
    if object_id('dbo.stand', 'u') is not null drop table dbo.stand;
    if object_id('dbo.pabellon', 'u') is not null drop table dbo.pabellon;
    if object_id('dbo.empresa', 'u') is not null drop table dbo.empresa;
    if object_id('dbo.feria', 'u') is not null drop table dbo.feria;

    create table feria(
        feriaid int primary key not null,
        ciudad varchar(50) not null,
        fechainicio date not null,
        fechafin date not null
    );

    create table empresa(
        empresaid int primary key not null,
        nombre varchar(100) not null
    );

    create table pabellon(
        pabellonid int primary key not null,
        nombretema varchar(50) not null,
        capacidad int not null
    );

    create table stand(
        standid int primary key not null,
        empresaid int not null,
        pabellonid int not null,
        foreign key (empresaid) references empresa(empresaid),
        foreign key (pabellonid) references pabellon(pabellonid)
    );

    create table producto(
        productoid int primary key not null,
        nombre varchar(100) not null,
        descripcion varchar(255) not null,
        standid int not null,
        foreign key (standid) references stand(standid)
    );

    create table responsable(
        responsableid int primary key not null,
        nombre varchar(100) not null,
        telefono varchar(20) not null,
        correo varchar(100) not null
    );

    create table patrocinador(
        patrocinadorid int primary key not null,
        nombre varchar(100) not null
    );

    create table charla(
        charlaid int primary key not null,
        nombre varchar(150),
        ponenteprincipal varchar(100),
        patrocinadorid int not null,
        foreign key (patrocinadorid) references patrocinador(patrocinadorid)
    );

    create table demostracion(
        demostracionid int primary key not null,
        nombre varchar(100),
        responsableid int not null,
        foreign key (responsableid) references responsable(responsableid)
    );

    create table visitante(
        visitanteid int primary key not null,
        nombre varchar(100) not null,
        apellido varchar(100) not null,
        tipoentrada varchar(20) not null,
        medioresgistro varchar(20) not null
    );

    create table asistencia(
        asistenciaid int primary key not null,
        visitanteid int not null,
        charlaid int not null,
        demostracionid int not null,
        foreign key (visitanteid) references visitante(visitanteid),
        foreign key (charlaid) references charla(charlaid),
        foreign key (demostracionid) references demostracion(demostracionid)
    );
end;
go
exec pr_funcion_ejecuta;

