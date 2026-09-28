use [AkirasBoutiques]

create table [dbo].[empleados](
[idEmpl] int Primary key not null,
[NombreEmpl] varchar(30) not null,
[DireccionEmpl] varchar(30) not null,
[TelEmpl] varchar(10) not null,
[EdadEmpl] varchar(2) not null,
[MailEmpl] varchar(30) not null,
[PasswordEmpl] varchar (12) not null,
);

CREATE TABLE [dbo].[sucursales](
    [NoSuc] int PRIMARY KEY NOT NULL,
    [NombreSuc] VARCHAR(100) NOT NULL,
    [Encargado] VARCHAR(100) NOT NULL,
    [Direccion] VARCHAR(150) NOT NULL,
    [TelSuc] VARCHAR(20) NOT NULL,
    [CiudadSuc] VARCHAR(50) NOT NULL,
    [EstadoSuc] VARCHAR(50) NOT NULL
);
 
 insert into [dbo].[sucursales]
 ([NoSuc], [NombreSuc], [Encargado], [Direccion], [TelSuc], [CiudadSuc], [EstadoSuc])
 Values
 (1, 'Akira’s Boutique: Las Mercedes', 'Sonia Alejandra Fernández Moreno', 'Calle Roble #507 Fracc. Las Mercedes', '444 783 1225', 'San Luis Potosí', 'San Luis Potosí'),
 (2, 'Akira’s Boutique: Obraje', 'Fernando Calderón Ayala', 'Calle Dr. Jesús Díaz de León #438 col. Obraje', '449 378 0921', 'Aguascalientes', 'Aguascalientes'),
 (3, 'Akira’s Boutique: Galerías Mazatlán', 'Daniela Fernanda Díaz Ordaz', 'Av. de la Marina #6204, Marina, local 35', '669 293 2059', 'Mazatlán ', 'Sinaloa'),
 (4, 'Akira’s Boutique: Zapopan', 'Mario Alberto Jiménez Salcido', 'Av. Manuel J. Clouthier 525 col. Benito Juárez', '333 784 1230', 'Zapopan ', 'Jalisco'),
 (5, 'Akira´s Boutique: Melchor', 'Yesenia Guadalupe Campos Rojo', 'Av. Melchor Ocampo #2528 Zona Centro', '614 390 6721', 'Chihuahua', 'Chihuahua'),
 (6, 'Akira’s Boutique: Constitución', 'Tamara Alejandra Bernal Ramos', 'Calle Constitución #106 Zona Centro', '618 196 2954', 'Durango', 'Durango'),
 (7, 'Akira’s Boutique: Centro', 'Samuel Enrique Barrios Enciso', 'Av. Hidalgo #338 Zacatecas Centro', '492 930 1250', 'Zacatecas', 'Zacatecas');

INSERT into [dbo].[empleados]
([idEmpl], [NombreEmpl], [DireccionEmpl], [TelEmpl], [EdadEmpl], [MailEmpl], [PasswordEmpl])

VALUES 
-- Sucursal 1
(101, 'Sonia Alejandra Fernández Moreno', 'San Luis Potosi, SLP', '4448476921', '36', 'soni36@gm.com', 's0ni43663'),
(102, 'Alejandra Sosa Barrientos', 'San Luis Potosi, SLP', '4446238914', '29', 'alesosita@gm.com', 'sosabar92' ),
(103, 'Jorge Gimenez Benitez', 'San Luis Potosi, SLP', '4447416389', '24', 'jorgebush44@gm.com', 'binladen911'),
(104, 'Mario Brosundette Lopez', 'San Luis Potosi, SLP', '4449361454', '22', 'luigibros@gm.com', 'peachismine'),
(105, 'Maria Luisa Baez Maldonado', 'San Luis Potosi, SLP', '4441256947', '20', 'wichita@gm.com', 'wicholove'),
(106, 'Gilberta Manrriquez Zea', 'San Luis Potosi, SLP', '4445235614', '26', 'gilbertona@gm.com', 'gilipollo'),
-- Sucursal 2
(201, 'Carlos Eduardo Ruiz', 'Aguascalientes, AGS', '4491234567', '28', 'carlos.ruiz@gm.com', 'pass201'),
(202, 'Ana Laura Perez', 'Aguascalientes, AGS', '4492345678', '32', 'ana.perez@gm.com', 'pass202'),
(203, 'Luis Fernando Gomez', 'Aguascalientes, AGS', '4493456789', '25', 'luis.gomez@gm.com', 'pass203'),
(204, 'Martha Cecilia Diaz', 'Aguascalientes, AGS', '4494567890', '30', 'martha.diaz@gm.com', 'pass204'),
(205, 'Roberto Carlos Sanchez', 'Aguascalientes, AGS', '4495678901', '27', 'roberto.sanchez@gm.com', 'pass205'),
(206, 'Patricia Elena Torres', 'Aguascalientes, AGS', '4496789012', '35', 'patricia.torres@gm.com', 'pass206'),
-- Sucursal 3
(301, 'Jose Manuel Lopez', 'Mazatlan, SIN', '6691234567', '40', 'jose.lopez@gm.com', 'pass301'),
(302, 'Laura Isabel Garcia', 'Mazatlan, SIN', '6692345678', '29', 'laura.garcia@gm.com', 'pass302'),
(303, 'Miguel Angel Hernandez', 'Mazatlan, SIN', '6693456789', '33', 'miguel.hernandez@gm.com', 'pass303'),
(304, 'Claudia Ivette Ramirez', 'Mazatlan, SIN', '6694567890', '26', 'claudia.ramirez@gm.com', 'pass304'),
(305, 'Fernando Javier Cruz', 'Mazatlan, SIN', '6695678901', '31', 'fernando.cruz@gm.com', 'pass305'),
(306, 'Rosa Maria Flores', 'Mazatlan, SIN', '6696789012', '38', 'rosa.flores@gm.com', 'pass306'),

-- Sucursal 4 (Zapopan)
(401, 'Ricardo Alberto Mendez', 'Zapopan, JAL', '3331234567', '42', 'ricardo.mendez@gm.com', 'pass401'),
(402, 'Gabriela Alejandra Ortiz', 'Zapopan, JAL', '3332345678', '30', 'gabriela.ortiz@gm.com', 'pass402'),
(403, 'Hector Hugo Delgado', 'Zapopan, JAL', '3333456789', '27', 'hector.delgado@gm.com', 'pass403'),
(404, 'Veronica Lynn Castro', 'Zapopan, JAL', '3334567890', '34', 'veronica.castro@gm.com', 'pass404'),
(405, 'Oscar Ivan Mendoza', 'Zapopan, JAL', '3335678901', '25', 'oscar.mendoza@gm.com', 'pass405'),
(406, 'Silvia Guadalupe Rios', 'Zapopan, JAL', '3336789012', '39', 'silvia.rios@gm.com', 'pass406'),

-- Sucursal 5 (Chihuahua)
(501, 'Pedro Antonio Solis', 'Chihuahua, CHIH', '6141234567', '45', 'pedro.solis@gm.com', 'pass501'),
(502, 'Leticia del Carmen Pena', 'Chihuahua, CHIH', '6142345678', '31', 'leticia.pena@gm.com', 'pass502'),
(503, 'Raul Eduardo Fierro', 'Chihuahua, CHIH', '6143456789', '28', 'raul.fierro@gm.com', 'pass503'),
(504, 'Norma Angelica Lozano', 'Chihuahua, CHIH', '6144567890', '36', 'norma.lozano@gm.com', 'pass504'),
(505, 'Sergio Alejandro Ponce', 'Chihuahua, CHIH', '6145678901', '24', 'sergio.ponce@gm.com', 'pass505'),
(506, 'Diana Laura Estrada', 'Chihuahua, CHIH', '6146789012', '33', 'diana.estrada@gm.com', 'pass506'),

-- Sucursal 6 (Durango)
(601, 'Juan Carlos Rivas', 'Durango, DGO', '6181234567', '41', 'juan.rivas@gm.com', 'pass601'),
(602, 'Monica Beatriz Nunez', 'Durango, DGO', '6182345678', '29', 'monica.nunez@gm.com', 'pass602'),
(603, 'Alberto Damian Rangel', 'Durango, DGO', '6183456789', '35', 'alberto.rangel@gm.com', 'pass603'),
(604, 'Karla Patricia Mejia', 'Durango, DGO', '6184567890', '27', 'karla.mejia@gm.com', 'pass604'),
(605, 'Gerardo Antonio Paredes', 'Durango, DGO', '6185678901', '30', 'gerardo.paredes@gm.com', 'pass605'),
(606, 'Elena Sofia Villalobos', 'Durango, DGO', '6186789012', '38', 'elena.villalobos@gm.com', 'pass606'),

-- Sucursal 7 (Zacatecas)
(701, 'Francisco Javier Alvarado', 'Zacatecas, ZAC', '4921234567', '44', 'francisco.alvarado@gm.com', 'pass701'),
(702, 'Lucia Fernanda Zapata', 'Zacatecas, ZAC', '4922345678', '26', 'lucia.zapata@gm.com', 'pass702'),
(703, 'Arturo Emmanuel Rosales', 'Zacatecas, ZAC', '4923456789', '32', 'arturo.rosales@gm.com', 'pass703'),
(704, 'Cecilia Margarita Cordero', 'Zacatecas, ZAC', '4924567890', '29', 'cecilia.cordero@gm.com', 'pass704'),
(705, 'Ramiro de Jesus Palacios', 'Zacatecas, ZAC', '4925678901', '37', 'ramiro.palacios@gm.com', 'pass705'),
(706, 'Alicia Guadalupe Mata', 'Zacatecas, ZAC', '4926789012', '31', 'alicia.mata@gm.com', 'pass706');
GO