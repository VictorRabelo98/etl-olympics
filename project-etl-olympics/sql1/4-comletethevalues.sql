
/*summersd table */
/* code */
/* there are 4 null values */
/* country  */
/*  5423 null values */



SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."code" IS NULL;

/* london city what code we have to put fot it */

/* reino unido(UK) =Inglaterra, Escócia, Gales, Irlanda do Norte	ENG,  SCO, WAL,NIR*/

/*---------CHECK THE CODES -------*/


SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."code" = 'WAL';


SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."code" = 'ENG';

SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."code" = 'SCO';


SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."code" = 'NIR';


SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."code" = 'UK';


/*--------------CHECK THE COUNTRIES--------*/

SELECT DISTINCT(S."country" )
FROM "C##VICPROJECT07"."summersd" s; 

/* no countriess from uk */



/*------------resume---------*/

/*we dont have countries from uk and now we going to put the uk for all thesec ountries because that it what olimpics put*/



UPDATE "C##VICPROJECT07"."summersd"
SET "code" = 'UK'
WHERE "code" IS NULL;



SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."code" = 'UK' ;




/*----------------CHECK THE COUNTRIESS----------*/

SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."country"  IS NULL;

/* ALL THE NULL VALUES FOR SUMMERSD*/


SELECT DISTINCT(S."code") 
FROM "C##VICPROJECT07"."summersd" s ;





/*
 * ZZX
BOH
ANZ
RU1
TCH
YUG
ROU
URS
FRG
GDR
EUA
BWI
SRB
EUN
IOP
MNE
SGP
UK
TTO
*/

/*-------------CHECK IF THESE CODES ARE IN COUNTRIESS------------*/




SELECT *
FROM "C##VICPROJECT07"."countriessd" c
WHERE c."code" IN (
    'ZZX', 'BOH', 'ANZ', 'RU1', 'TCH', 'YUG', 'ROU', 'URS', 
    'FRG', 'GDR', 'EUA', 'BWI', 'SRB', 'EUN', 'IOP', 'MNE', 
    'SGP', 'UK', 'TTO'
);


/*THE CODES ARE NOT IN THE COUTRIESSD TABLE*/




/*-------------------- INSERT THE VALUES IN THE COUNTRIESSD----------------*/

ALTER TABLE "C##VICPROJECT07"."countriessd" MODIFY "country" VARCHAR2(100);




INSERT ALL
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('EUN', 'Equipe Unificada')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('ZZX', 'Participantes Olímpicos Independentes')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('BOH', 'Boêmia')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('ANZ', 'Australásia')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('RU1', 'Império Russo')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('TCH', 'Tchecoslováquia')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('YUG', 'Iugoslávia')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('ROU', 'Romênia')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('URS', 'União Soviética')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('FRG', 'Alemanha Ocidental (República Federal da Alemanha)')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('GDR', 'Alemanha Oriental (República Democrática Alemã)')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('EUA', 'Estados Unidos da América')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('BWI', 'Federação das Índias Ocidentais')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('SRB', 'Sérvia')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('IOP', 'Participantes Olímpicos Independentes')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('MNE', 'Montenegro')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('SGP', 'Singapura')
  INTO "C##VICPROJECT07"."countriessd" ("code", "country") VALUES ('TTO', 'Trinidad e Tobago')
SELECT * FROM dual;


SELECT *
FROM "C##VICPROJECT07"."countriessd" c
WHERE c."code" IN (
    'ZZX', 'BOH', 'ANZ', 'RU1', 'TCH', 'YUG', 'ROU', 'URS', 
    'FRG', 'GDR', 'EUA', 'BWI', 'SRB', 'EUN', 'IOP', 'MNE', 
    'SGP', 'UK', 'TTO'
);



/*------------ NOW THE CODES ARE IN TEH COUNTRIESSD---------*/



/* ------------ NOW WE NEED TO PUT THE VALUES IN SUMMERSD-----------*/


SELECT DISTINCT(S."code" )
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."country"  IS NULL;


/*
 * 
 * 
 * ZZX
BOH
ANZ
RU1
TCH
YUG
ROU
URS
FRG
GDR
EUA
BWI
SRB
EUN
IOP
MNE
SGP
UK
TTO
 * 
 * 
 * 
 * 
 * 
 * 
 * 
 */

/*THESE ARE THE CODES WITH NULL VALUES */
/*

ALTER TABLE "C##VICPROJECT07"."summersd" MODIFY "country" VARCHAR2(100);


INSERT ALL
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('EUN', 'Equipe Unificada')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('ZZX', 'Participantes Olímpicos Independentes')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('BOH', 'Boêmia')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('ANZ', 'Australásia')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('RU1', 'Império Russo')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('TCH', 'Tchecoslováquia')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('YUG', 'Iugoslávia')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('ROU', 'Romênia')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('URS', 'União Soviética')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('FRG', 'Alemanha Ocidental (República Federal da Alemanha)')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('GDR', 'Alemanha Oriental (República Democrática Alemã)')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('EUA', 'Estados Unidos da América')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('BWI', 'Federação das Índias Ocidentais')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('SRB', 'Sérvia')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('IOP', 'Participantes Olímpicos Independentes')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('MNE', 'Montenegro')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('SGP', 'Singapura')
  INTO "C##VICPROJECT07"."summersd" ("code", "country") VALUES ('TTO', 'Trinidad e Tobago')
SELECT * FROM dual;




SELECT DISTINCT(S."code" )
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."country"  IS NULL;


SELECT *
FROM "C##VICPROJECT07"."summersd" s 
WHERE S."country"  IS NULL;

/*----WRONG WAY TO DO, YOU USE INSERT ANS MUST USE UPDATE-----*/

/* SO WE DELETE ALL INSERT VALUES IN THE SUMMER */

/*

DELETE
FROM "C##VICPROJECT07"."summersd" 
WHERE  "code" IN (
    'ZZX', 'BOH', 'ANZ', 'RU1', 'TCH', 'YUG', 'ROU', 'URS', 
    'FRG', 'GDR', 'EUA', 'BWI', 'SRB', 'EUN', 'IOP', 'MNE', 
    'SGP', 'UK', 'TTO'
);

ROLLBACK;
*/