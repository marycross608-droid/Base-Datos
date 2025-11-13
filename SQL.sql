CREATE DATABASE TrazabilidadCannabis;
GO
use TrazabilidadCannabis;

create table Inicio (
idInicio int primary key IDENTITY,
procedencia varchar(100)
);

create table Batch (
idBatch int primary key IDENTITY,
Batch varchar(100),
genetica varchar(100),
Cantidad int
);

create table EtapaCultivo (
idEtapa int primary key identity,
Batch varchar(100),
nombreEtapa varchar(100) not null,
fechaInicio date not null,
fechaFin date null,
fechaRegistro datetime default getdate()
);

create table Eliminaciones (
idEliminaciones int primary key identity,
idBatch int not null,
idEtapa int not null,
motivo varchar(100),
 cantidad int,
 fechaEliminacion date,
 foreign key (idBatch) references batch(idBatch),
 foreign key (idEtapa) references EtapaCultivo(idEtapa)
 );
