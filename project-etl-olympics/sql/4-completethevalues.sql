/* the values  there are not in countriessd*/

/* dont use de population data and gdp per capita data 


/*ZZX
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
TTO
*/



/*start wiht null values */


SELECT  (C."population"  ) 
FROM "C##VICPROJECT70"."countriessd" c
WHERE c."population" IS NULL
;

/* THERE ARE 4 NULL NUMBERS */

/*where are they ?*/

SELECT * 
FROM "C##VICPROJECT70"."countriessd" c
WHERE c."population" IS NULL
;

/* THERE ARE 4 NULL lines */

/*
 
ZZX: Participantes Olímpicos Independentes (usado em situações especiais)
BOH: Boêmia (antigo império/região, histórico)
ANZ: Australásia (equipe combinada Austrália/Nova Zelândia no início do séc. XX)
RU1: Império Russo (histórico)
TCH: Tchecoslováquia (histórico)
YUG: Iugoslávia (histórico)
ROU: Romênia
URS: União Soviética (histórico)
FRG: Alemanha Ocidental (República Federal da Alemanha, histórico)
GDR: Alemanha Oriental (República Democrática Alemã, histórico)
EUA: Estados Unidos da América
BWI: Federação das Índias Ocidentais (histórico)
SRB: Sérvia
EUN: Equipe Unificada (ex-repúblicas soviéticas, 1992)
IOP: Participantes Olímpicos Independentes (sigla alternativa)
MNE: Montenegro
SGP: Singapura
TTO: Trinidad e Tobago 
*/

INSERT ALL
INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('201','EUN','Equipe Unificada')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('202','ZZX','Participantes Olímpicos Independentes')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('203','BOH','Boêmia')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('204','ANZ','Australásia')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('205','RU1','Império Russo')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('206','TCH','Tchecoslováquia')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('207','YUG','Iugoslávia')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('208','ROU','Romênia')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('209','URS','União Soviética')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('210','FRG','Alemanha Ocidental (República Federal da Alemanha)')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('211','GDR','Alemanha Oriental (República Democrática Alemã)')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('212','EUA','Estados Unidos da América')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('213','BWI','Federação das Índias Ocidentais')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('214','SRB','Sérvia')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('215','IOP','Participantes Olímpicos Independentes')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('216','MNE','Montenegro')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('217','SGP','Singapura')

INTO "C##VICPROJECT70"."countriessd" ("column1","code","country")
VALUES ('218','TTO','Trinidad e Tobago')
SELECT 1 FROM dual;



SELECT *
FROM (
    SELECT *
    FROM "C##VICPROJECT70"."countriessd"
    ORDER BY "column1" asc
);











