use ferias;
go
create or alter procedure pr_funcion
as
begin
    declare @sql nvarchar(max);

    set @sql = ' 
    insert into feria (feriaid, ciudad, fechainicio, fechafin) values
    (1, ''bogota'', ''2025-09-01'', ''2025-09-05''),
    (2, ''medellin'', ''2025-10-10'', ''2025-10-15''),
    (3, ''cali'', ''2025-11-20'', ''2025-11-25''),
    (4, ''barranquilla'', ''2025-01-15'', ''2025-01-20''),
    (5, ''cartagena'', ''2025-02-05'', ''2025-02-10''),
    (6, ''bucaramanga'', ''2025-03-22'', ''2025-03-27''),
    (7, ''pereira'', ''2025-04-18'', ''2025-04-23''),
    (8, ''manizales'', ''2025-05-08'', ''2025-05-13''),
    (9, ''cucuta'', ''2025-06-03'', ''2025-06-08''),
    (10, ''villavicencio'', ''2025-07-12'', ''2025-07-17'');

    insert into empresa (empresaid, nombre) values
    (1, ''ricon blog''),
    (2, ''dinamicgm''),
    (3, ''technology''),
    (4, '' systemsstic''),
    (5, ''enterprises''),
    (6, ''leapinc''),
    (7, ''pintechnologies''),
    (8, ''hoventures''),
    (9, ''synergy''),
    (10, ''optimaltd'');

    insert into pabellon (pabellonid, nombretema, capacidad) values
    (1, ''tecnologia'', 200),
    (2, ''ciberseguridad'', 150),
    (3, ''artefactos funcionales'', 180),
    (4, ''cursos basicos'', 250),
    (5, ''ia'', 100),
    (6, ''robotica avanzada'', 120),
    (7, ''arte y cultura digital'', 90),
    (8, ''educacion y futuro'', 170),
    (9, ''funciones de instrumentaria en adso'', 210),
    (10, ''finanzas digitales'', 140);

    insert into stand (standid, empresaid, pabellonid) values
    (1, 1, 1),
    (2, 2, 2),
    (3, 3, 1),
    (4, 4, 3),
    (5, 5, 4),
    (6, 6, 5),
    (7, 7, 6),
    (8, 8, 7),
    (9, 9, 8),
    (10, 10, 9);

    insert into producto (productoid, nombre, descripcion, standid) values
    (1, ''guia tecnologica'', ''un blog con guias y noticias.'', 1),
    (2, ''suite de seguridad'', ''proteccion total para tu empresa.'', 2),
    (3, ''kit de desarrollo'', ''herramientas para crear software.'', 3),
    (4, ''sensor inteligente'', ''un artefacto para control ambiental.'', 4),
    (5, ''curso de programacion'', ''aprende a programar desde cero.'', 5),
    (6, ''asistente con ia'', ''un bot de chat impulsado por ia.'', 6),
    (7, ''robot de ensamblaje'', ''brazo robotico de alta precision.'', 7),
    (8, ''creador de arte digital'', ''software para dibujar y animar.'', 8),
    (9, ''modulo educativo'', ''plataforma para gestionar clases.'', 9),
    (10, ''equipo de instrumentacion'', ''herramientas para adso.'', 10);

    insert into responsable (responsableid, nombre, telefono, correo) values
    (1, ''juan'', 3204840987, ''juan@example.com''),
    (2, ''maria'', 3205555678, ''maria@example.com''),
    (3, ''carlos'', 3005559012, ''carlos@example.com''),
    (4, ''ana'', 3155553456, ''ana@example.com''),
    (5, ''jorge'', 3185557890, ''jorge@example.com''),
    (6, ''sofia'', 3225552345, ''sofia@example.com''),
    (7, ''ricardo'', 3055556789, ''ricardo@example.com''),
    (8, ''valentina'', 3125551122, ''valentina@example.com''),
    (9, ''diego'', 3175553344, ''diego@example.com''),
    (10, ''laura'', 3015555566, ''laura@example.com'');

    insert into patrocinador (patrocinadorid, nombre) values
    (1, ''ricon blog''),
    (2, ''dinamicgm''),
    (3, ''technology''),
    (4, '' systemsstic''),
    (5, ''enterprises''),
    (6, ''leapinc''),
    (7, ''pintechnologies''),
    (8, ''hoventures''),
    (9, ''synergy''),
    (10, ''optimaltd'');

    insert into charla (charlaid, nombre, ponenteprincipal, patrocinadorid) values
    (1, ''el futuro de la ia'', ''elena rios'', 1),
    (2, ''la logica informatica es un lio?'', ''javier solis'', 2),
    (3, ''por que es bueno aprender ciberseguridad'', ''andrea parra'', 3),
    (4, ''estrategias de aprendizaje de codigo'', ''roberto casas'', 4),
    (5, ''tecnologias en la educacion'', ''patricia mora'', 5),
    (6, ''robotica y modo de uso'', ''gabriel pardo'', 6),
    (7, ''disenos de paginas'', ''ana rojas'', 7),
    (8, ''diseno grafico en 3d'', ''julian sosa'', 8),
    (9, ''ciberseguridad en la nube'', ''fernando vega'', 9),
    (10, ''diseno de prompts en ia'', ''camilo ochoa'', 10);

    -- aqui ya quite el "demo: "
    insert into demostracion (demostracionid, nombre, responsableid) values
    (1, ''sistema de ia en accion'', 1),
    (2, ''una logica'', 2),
    (3, ''ciberseguridad en uso'', 3),
    (4, ''ejemplos basicos'', 4),
    (5, ''uso de ia'', 5),
    (6, ''robot asistente'', 6),
    (7, ''motor de modelado'', 7),
    (8, ''clases primerisa de uso'', 8),
    (9, ''aplicacion movil de ejercicio'', 9),
    (10, ''logica para prompts'', 10);

    insert into visitante (visitanteid, nombre, apellido, tipoentrada, medioresgistro) values
    (1, ''luis'', ''garcia'', ''vip'', ''online''),
    (2, ''daniela'', ''ramirez'', ''general'', ''taquilla''),
    (3, ''andres'', ''silva'', ''vip'', ''online''),
    (4, ''felipe'', ''diaz'', ''general'', ''app''),
    (5, ''camila'', ''morales'', ''general'', ''online''),
    (6, ''pablo'', ''vargas'', ''vip'', ''taquilla''),
    (7, ''isabella'', ''sanchez'', ''general'', ''app''),
    (8, ''gabriela'', ''torres'', ''general'', ''online''),
    (9, ''mateo'', ''rojas'', ''vip'', ''online''),
    (10, ''sofia'', ''castro'', ''general'', ''taquilla'');

    insert into asistencia (asistenciaid, visitanteid, charlaid, demostracionid) values
    (1, 1, 1, 1),
    (2, 2, 2, 2),
    (3, 3, 3, 3),
    (4, 4, 4, 4),
    (5, 5, 5, 5),
    (6, 6, 6, 6),
    (7, 7, 7, 7),
    (8, 8, 8, 8),
    (9, 9, 9, 9),
    (10, 10, 10, 10);'

    exec(@sql);
end;
go 

exec pr_funcion;
