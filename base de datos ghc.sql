CREATE DATABASE gestorCesde

USE gestorCesde

CREATE TABLE tipoPersona(
id_rol	INT PRIMARY KEY IDENTITY(1,1), 
rol_persona	VARCHAR(40) NOT NULL CHECK (rol_persona IN ('Administrador', 'Profesor')),
);

CREATE TABLE persona(
identificacionPersona VARCHAR(15) PRIMARY KEY, 
nombrePersona VARCHAR(40) NOT NULL,
correoPersona VARCHAR(40) NOT NULL UNIQUE,
contrasenaPersona VARCHAR(20)NOT NULL,
id_rol INT FOREIGN KEY REFERENCES tipoPersona(id_rol) NOT NULL,
);

CREATE TABLE materia(
id_Materia INT PRIMARY KEY IDENTITY(1,1),
nombreMateria VARCHAR(20) 
);

CREATE TABLE sede(
id_sede INT PRIMARY KEY IDENTITY(1,1),
nombreSede VARCHAR(20) 
);

CREATE TABLE aula(
id_aula INT PRIMARY KEY IDENTITY(1,1),
numeroAula VARCHAR(20)NOT NULL,
capacidadAula VARCHAR (20),  
id_sede INT FOREIGN KEY REFERENCES sede(id_sede) NOT NULL
);

CREATE TABLE horarioAdmin(
id_Horario INT PRIMARY KEY IDENTITY(1,1),
fechaInicio DATE NOT NULL,
fechaFin DATE NOT NULL,
horaInicio TIME NOT NULL,
horaFin TIME NOT NULL,
inicioPeriodo DATE NOT NULL,
finPeriodo DATE NOT NULL,
recurrenciaDiaAdmin VARCHAR(15) CHECK (recurrenciaDiaAdmin IN ('Lunes','Martes','Miercoles','Jueves','Viernes','Sabado')),
id_Materia INT FOREIGN KEY REFERENCES materia (id_Materia) NOT NULL,
id_sede INT FOREIGN KEY REFERENCES sede (id_sede)NOT NULL,
id_aula INT FOREIGN KEY REFERENCES aula (id_aula),
identificacionPersona VARCHAR(15) FOREIGN KEY REFERENCES persona (identificacionPersona)NOT NULL 
);

CREATE TABLE horarioProfesor(
id_HorarioProfesor INT PRIMARY KEY IDENTITY(1,1),
materiaProfesor VARCHAR(15)NOT NULL,
fechaInicioProfesor DATE NOT NULL,
horaInicioProfesor TIME NOT NULL,
horaFinProfesor TIME NOT NULL,
instituto VARCHAR(15)NOT NULL,
recurrenciaDiaProfesor VARCHAR(15)NOT NULL,
fechaFinalizacionProfesor DATE NOT NULL,
identificacionPersona VARCHAR(15) FOREIGN KEY REFERENCES persona (identificacionPersona)NOT NULL
);

ALTER TABLE materia
ALTER COLUMN nombreMateria VARCHAR(20) NOT NULL;

ALTER TABLE sede
ALTER COLUMN nombreSede VARCHAR(20) NOT NULL;

ALTER TABLE aula
ADD CONSTRAINT capacidadAula CHECK (capacidadAula > 0);

ALTER TABLE horarioAdmin
ALTER COLUMN id_aula INT NOT NULL;

ALTER TABLE horarioProfesor
ADD CONSTRAINT recurrenciaDiaProfesor CHECK (recurrenciaDiaProfesor IN ('Lunes','Martes','Miercoles','Jueves','Viernes','Sabado'));

INSERT INTO tipoPersona (rol_persona) VALUES
('Administrador'), ('Profesor');

INSERT INTO persona (identificacionPersona, nombrePersona, correoPersona, contrasenaPersona, id_rol) VALUES
('1001','Carlos Pérez','carlos.perez@example.com','pass123',1),
('1002','María Gómez','maria.gomez@example.com','pass123',2),
('1003','Ana Rodríguez','ana.rodriguez@example.com','pass123',2),
('1004','Pedro Ramírez','pedro.ramirez@example.com','pass123',2),
('1005','Laura Martínez','laura.martinez@example.com','pass123',2),
('1006','Jorge Hernández','jorge.hernandez@example.com','pass123',2),
('1007','Sofía Torres','sofia.torres@example.com','pass123',2),
('1008','Andrés Castillo','andres.castillo@example.com','pass123',2),
('1009','Valentina Morales','valentina.morales@example.com','pass123',2),
('1010','Miguel Sánchez','miguel.sanchez@example.com','pass123',2);

INSERT INTO materia (nombreMateria) VALUES
('Base de datos'), ('Logica'), ('Introduccion'), ('Back 1'),
('Metodologias'), ('WEB 1'), ('WEB 2'), ('Back 2'),
('Catedra'), ('fotografia');

SELECT *
FROM materia

INSERT INTO sede (nombreSede) VALUES
('Sede Bello'), ('Sede Medellin'), ('Sede Rionegro'), ('Sede Caldas'),
('Sede Bogota'), ('Sede Apartado'), ('Sede Pereira'),('Sede La Pintada');


INSERT INTO aula (numeroAula, capacidadAula, id_sede) VALUES
('501','30',1),
('502','25',2),
('503','40',3),
('504','35',4),
('505','50',5),
('506','20',6),
('507','45',7),
('508','30',8),
('509','60',1),
('510','55',1);

INSERT INTO horarioAdmin (fechaInicio, fechaFin, horaInicio, horaFin, inicioPeriodo, finPeriodo, recurrenciaDiaAdmin, id_Materia, id_sede, id_aula, identificacionPersona) VALUES
('2025-09-01','2025-09-30','08:00','10:00','2025-09-01','2025-12-15','Lunes',19,1,1,'1001'),
('2025-09-02','2025-09-30','10:00','12:00','2025-09-01','2025-12-15','Martes',20,2,3,'1002'),
('2025-09-03','2025-09-30','08:00','10:00','2025-09-01','2025-12-15','Miercoles',21,3,5,'1003'),
('2025-09-04','2025-09-30','14:00','16:00','2025-09-01','2025-12-15','Jueves',22,4,7,'1004'),
('2025-09-05','2025-09-30','16:00','18:00','2025-09-01','2025-12-15','Viernes',23,5,9,'1005'),
('2025-09-06','2025-09-30','08:00','10:00','2025-09-01','2025-12-15','Sabado',24,6,2,'1006'),
('2025-09-01','2025-09-30','12:00','14:00','2025-09-01','2025-12-15','Lunes',25,7,4,'1007'),
('2025-09-02','2025-09-30','14:00','16:00','2025-09-01','2025-12-15','Martes',26,8,6,'1008'),
('2025-09-03','2025-09-30','16:00','18:00','2025-09-01','2025-12-15','Miercoles',27,1,8,'1009'),
('2025-09-04','2025-09-30','18:00','20:00','2025-09-01','2025-12-15','Jueves',28,1,10,'1010');

INSERT INTO horarioProfesor (materiaProfesor, fechaInicioProfesor, horaInicioProfesor, horaFinProfesor, instituto, recurrenciaDiaProfesor, fechaFinalizacionProfesor, identificacionPersona) VALUES
('Matemáticas','2025-09-01','08:00','10:00','Cesde','Lunes','2025-12-15','1002'),
('Física','2025-09-02','10:00','12:00','Cesde','Martes','2025-12-15','1003'),
('Química','2025-09-03','08:00','10:00','Cesde','Miercoles','2025-12-15','1004'),
('Biología','2025-09-04','14:00','16:00','Cesde','Jueves','2025-12-15','1005'),
('Historia','2025-09-05','16:00','18:00','Cesde','Viernes','2025-12-15','1006'),
('Geografía','2025-09-06','08:00','10:00','Cesde','Sabado','2025-12-15','1007'),
('Lengua','2025-09-01','12:00','14:00','Cesde','Lunes','2025-12-15','1008'),
('Inglés','2025-09-02','14:00','16:00','Cesde','Martes','2025-12-15','1009'),
('Programación','2025-09-03','16:00','18:00','Cesde','Miercoles','2025-12-15','1010'),
('Diseño','2025-09-04','18:00','20:00','Cesde','Jueves','2025-12-15','1003');


SELECT p.nombrePersona, t.rol_persona
FROM persona p
INNER JOIN tipoPersona t ON p.id_rol = t.id_rol; 

SELECT s.nombreSede, a.numeroAula, a.capacidadAula
FROM sede s
INNER JOIN aula a ON s.id_sede = a.id_sede

SELECT p.nombrePersona, m.nombreMateria
FROM horarioAdmin h
INNER JOIN materia m ON h.id_Materia = m.id_Materia
INNER JOIN persona p ON h.identificacionPersona = p.identificacionPersona;

SELECT m.nombreMateria, a.numeroAula
FROM horarioAdmin h
INNER JOIN materia m ON h.id_Materia = m.id_Materia
INNER JOIN aula a ON h.id_aula = a.id_aula

SELECT p.nombrePersona, h.fechaInicioProfesor, h.fechaFinalizacionProfesor, h.horaInicioProfesor, h.horaFinProfesor, h.materiaProfesor
FROM persona p
INNER JOIN horarioProfesor h ON P.identificacionPersona = h.identificacionPersona
