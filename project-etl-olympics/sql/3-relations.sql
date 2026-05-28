/*ARE THERE RELATION IN SUMMERSD AND COUNTRIESSD?*/


SELECT COUNT  (DISTINCT(C."column1") ) 
FROM "C##VICPROJECT70"."countriessd" c ;

/*201 values em column 1 table countriessd*/

SELECT COUNT  (DISTINCT(s."column1") ) 
FROM "C##VICPROJECT70"."summersd" s  ;

/*distinct values in column1, summersd=31165*/

SELECT COUNT  (s."column1" ) 
FROM "C##VICPROJECT70"."summersd" s  ;
/* values in column1, summersd=31165*/



SELECT COUNT  (c."column1" ) 
FROM "C##VICPROJECT70"."countriessd" c   ;
/* values in column1, countriessd = 201*/


SELECT c."column1", s."column1"
FROM "C##VICPROJECT70"."countriessd" c
JOIN "C##VICPROJECT70"."summersd" s
    ON c."column1" = s."column1";

/* the equals values */


SELECT COUNT(*)
FROM (
	SELECT c."column1", s."column1"
	FROM "C##VICPROJECT70"."countriessd" c
	JOIN "C##VICPROJECT70"."summersd" s
    	ON c."column1" = s."column1")
;

/*201 = values */


/*CROSS JOIN INPLICIT*/


SELECT COUNT(*)
FROM (
	SELECT c."column1", s."column1"
	FROM "C##VICPROJECT70"."countriessd" c
	FULL JOIN "C##VICPROJECT70"."summersd" s
    	ON c."column1" != s."column1")
;

SELECT c."column1", s."column1"
FROM "C##VICPROJECT70"."countriessd" c,"C##VICPROJECT70"."summersd" s
WHERE  c."column1" != s."column1";

SELECT COUNT(*)
FROM (
SELECT c."column1", s."column1"
FROM "C##VICPROJECT70"."countriessd" c,"C##VICPROJECT70"."summersd" s
WHERE  c."column1" != s."column1");



/* NOW THE DIFERENT VALUES */

SELECT c."column1"
FROM "C##VICPROJECT70"."countriessd" c
WHERE c."column1" NOT IN (
    SELECT s."column1"
    FROM "C##VICPROJECT70"."summersd" s
);

SELECT s."column1"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."column1" NOT IN (
    SELECT c."column1"
    FROM "C##VICPROJECT70"."countriessd" c 
);
/* the values of countriessd there are not in countriessd*/

SELECT COUNT(*)
FROM (
SELECT s."column1"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."column1" NOT IN (
    SELECT c."column1"
    FROM "C##VICPROJECT70"."countriessd" c 
));


/*the values of countriessd there are not in countriessd = 30964*/



SELECT COUNT(*) AS qtd_valores_repetidos
FROM (
    SELECT s."column1"
    FROM "C##VICPROJECT70"."summersd" s
    WHERE s."column1" NOT IN (
        SELECT c."column1"
        FROM "C##VICPROJECT70"."countriessd" c
    )
    GROUP BY s."column1"
    HAVING COUNT(*) > 1
);



/* they are all different */



SELECT DISTINCT (count(*))
FROM (
SELECT s."column1"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."column1" NOT IN (
    SELECT c."column1"
    FROM "C##VICPROJECT70"."countriessd" c 
));

/* its right about the values be distinct*/


/*
 * 
 * so there is no relation in the tables about column1
 * 
 */
 

/*
 * code are there relation ??
 * 
 */



SELECT COUNT  (DISTINCT(C."code") ) 
FROM "C##VICPROJECT70"."countriessd" c ;

/*201 values em code table countriessd*/

SELECT COUNT  (DISTINCT(s."code") ) 
FROM "C##VICPROJECT70"."summersd" s  ;

/*distinct values in column1, summersd=147*/

SELECT COUNT  (s."code" ) 
FROM "C##VICPROJECT70"."summersd" s  ;
/* values in column1, summersd=31165*/



SELECT COUNT  (c."code" ) 
FROM "C##VICPROJECT70"."countriessd" c   ;
/* values in column1, countriessd = 201*/


SELECT c."code", s."code"
FROM "C##VICPROJECT70"."countriessd" c
JOIN "C##VICPROJECT70"."summersd" s
    ON c."code" = s."code";

/* the equals values */


SELECT COUNT(*)
FROM (
	SELECT c."code", s."code"
	FROM "C##VICPROJECT70"."countriessd" c
	JOIN "C##VICPROJECT70"."summersd" s
    	ON c."code" = s."code")
;

/*25742 = values */



/*CROSS JOIN INPLICIT*/

SELECT COUNT(*)
FROM (
	SELECT c."code", s."code"
	FROM "C##VICPROJECT70"."countriessd" c
	FULL JOIN "C##VICPROJECT70"."summersd" s
    	ON c."code" != s."code")
;

SELECT c."column1", s."column1"
FROM "C##VICPROJECT70"."countriessd" c,"C##VICPROJECT70"."summersd" s
WHERE  c."column1" != s."column1";

SELECT COUNT(*)
FROM (
SELECT c."column1", s."column1"
FROM "C##VICPROJECT70"."countriessd" c,"C##VICPROJECT70"."summersd" s
WHERE  c."column1" != s."column1");



/* NOW THE DIFERENT VALUES */

SELECT c."code"
FROM "C##VICPROJECT70"."countriessd" c
WHERE c."code" NOT IN (
    SELECT s."code"
    FROM "C##VICPROJECT70"."summersd" s
);

SELECT s."code"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."code" NOT IN (
    SELECT c."code"
    FROM "C##VICPROJECT70"."countriessd" c 
);


SELECT s."code"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."code" NOT IN (
    SELECT c."code"
    FROM "C##VICPROJECT70"."countriessd" c 
    )
GROUP BY s."code"; 

/* the values of summersd there are not in countriessd*/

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


SELECT COUNT(*)
FROM (
SELECT s."code"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."code" NOT IN (
    SELECT c."code"
    FROM "C##VICPROJECT70"."countriessd" c 
));


/*the values of summersd there are not in countriessd = 5419*/



SELECT COUNT(*) AS qtd_valores_repetidos
FROM (
    SELECT s."code"
    FROM "C##VICPROJECT70"."summersd" s
    WHERE s."code" NOT IN (
        SELECT c."code"
        FROM "C##VICPROJECT70"."countriessd" c
    )
    GROUP BY s."code"
    HAVING COUNT(*) > 1
);






/* 18  differents values  */



SELECT DISTINCT (count(*))
FROM (
SELECT s."column1"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."column1" NOT IN (
    SELECT c."column1"
    FROM "C##VICPROJECT70"."countriessd" c 
));

/* its right about the values, are distinct*/
/*30964*/


/*
 * 
 * so there is a relation about the code but there are 18 values that are repeated and and not ins countriessd
 * 
 */


/*ARE THERE RELATION IN wintersd AND COUNTRIESSD?*/


SELECT COUNT  (DISTINCT(C."column1") ) 
FROM "C##VICPROJECT70"."countriessd" c ;

/*201 values em column 1 table countriessd*/

SELECT COUNT  (DISTINCT(w."column1") ) 
FROM "C##VICPROJECT70"."wintersd" w  ;

/*distinct values in column1, summersd=5770*/

SELECT COUNT  (s."column1" ) 
FROM "C##VICPROJECT70"."summersd" s  ;
/* values in column1, summersd=31165*/



SELECT COUNT  (w."column1" ) 
FROM "C##VICPROJECT70"."wintersd" w    ;
/* values in column1, wintersd = 201*/


SELECT c."column1", w."column1"
FROM "C##VICPROJECT70"."countriessd" c
JOIN "C##VICPROJECT70"."wintersd" w 
    ON c."column1" = w."column1";

/* the equals values */


SELECT COUNT(*)
FROM (
		SELECT c."column1", w."column1"
		FROM "C##VICPROJECT70"."countriessd" c
		JOIN "C##VICPROJECT70"."wintersd" w 
   		 ON c."column1" = w."column1");
/*201 = values */




/* NOW THE DIFERENT VALUES */

SELECT c."column1"
FROM "C##VICPROJECT70"."countriessd" c
WHERE c."column1" NOT IN (
    SELECT w."column1"
    FROM "C##VICPROJECT70"."wintersd" w 
);

SELECT w."column1"
FROM "C##VICPROJECT70"."wintersd" w 
WHERE w."column1" NOT IN (
    SELECT c."column1"
    FROM "C##VICPROJECT70"."countriessd" c 
);
/* the values of wintersd there are not in countriessd*/

SELECT COUNT(*)
FROM (
SELECT w."column1"
FROM "C##VICPROJECT70"."wintersd" w 
WHERE w."column1" NOT IN (
    SELECT c."column1"
    FROM "C##VICPROJECT70"."countriessd" c 
));


/*the values of winterrsd there are not in countriessd = 5569*/



SELECT COUNT(*) AS qtd_valores_repetidos
FROM (
    SELECT w."column1"
    FROM "C##VICPROJECT70"."wintersd" w 
    WHERE w."column1" NOT IN (
        SELECT c."column1"
        FROM "C##VICPROJECT70"."countriessd" c
    )
    GROUP BY w."column1"
    HAVING COUNT(*) > 1
);



/* they are all different */



SELECT DISTINCT (count(*))
FROM (
SELECT w."column1"
FROM "C##VICPROJECT70"."wintersd" w 
WHERE w."column1" NOT IN (
    SELECT c."column1"
    FROM "C##VICPROJECT70"."countriessd" c 
));

/* its right about the values be distinct/5569*/


/*
 * 
 * so there is no relation in the tables about column1
 * 
 */
 

/*
 * code are there relation ??
 * 
 */



SELECT COUNT  (DISTINCT(C."code") ) 
FROM "C##VICPROJECT70"."countriessd" c ;

/*201 values em code table countriessd*/

SELECT COUNT  (DISTINCT(w."code" ) ) 
FROM "C##VICPROJECT70"."wintersd" w  ;

/*distinct values in column1, wintersd=45*/

SELECT COUNT  (w."code" ) 
FROM "C##VICPROJECT70"."wintersd" w   ;
/* values in column1, wintersd=5770*/



SELECT COUNT  (c."code" ) 
FROM "C##VICPROJECT70"."countriessd" c   ;
/* values in column1, countriessd = 201*/


SELECT c."code", w."code" 
FROM "C##VICPROJECT70"."countriessd" c
JOIN "C##VICPROJECT70"."wintersd" w 
    ON c."code" = w."code" ;

/* the equals values */


SELECT COUNT(*)
FROM (
SELECT c."code", w."code" 
FROM "C##VICPROJECT70"."countriessd" c
JOIN "C##VICPROJECT70"."wintersd" w 
    ON c."code" = w."code" )
;

/*4826 = values */




/* NOW THE DIFERENT VALUES */

SELECT c."code"
FROM "C##VICPROJECT70"."countriessd" c
WHERE c."code" NOT IN (
    SELECT w."code"
    FROM "C##VICPROJECT70"."wintersd" w 
);

SELECT w."code"
FROM "C##VICPROJECT70"."wintersd" w 
WHERE w."code" NOT IN (
    SELECT c."code"
    FROM "C##VICPROJECT70"."countriessd" c 
);


SELECT w."code"
FROM "C##VICPROJECT70"."wintersd" w 
WHERE w."code" NOT IN (
    SELECT c."code"
    FROM "C##VICPROJECT70"."countriessd" c 
)
GROUP BY w."code"; 

/* the values of wintersd there are not in countriessd*/

/*
 * 
 * URS
EUA
GDR
ROU
YUG
EUN
*/


SELECT COUNT(*)
FROM ( 
SELECT w."code"
FROM "C##VICPROJECT70"."wintersd" w 
WHERE w."code" NOT IN (
    SELECT c."code"
    FROM "C##VICPROJECT70"."countriessd" c 
));


/*the values of wintersd there are not in countriessd = 944*/



SELECT COUNT(*) AS qtd_valores_repetidos
FROM (
    SELECT w."code"
    FROM "C##VICPROJECT70"."wintersd" w 
    WHERE w."code" NOT IN (
        SELECT c."code"
        FROM "C##VICPROJECT70"."countriessd" c
    )
    GROUP BY w."code"
    HAVING COUNT(*) > 1
);






/* 8  differents values  */



SELECT DISTINCT (count(*))
FROM (
SELECT w."column1"
FROM "C##VICPROJECT70"."wintersd" w 
WHERE w."column1" NOT IN (
    SELECT c."column1"
    FROM "C##VICPROJECT70"."countriessd" c 
));

/* its right about the values, are distinct*/
/*5569*/


/*
 * 
 * so there is a relation about the code but there are 8 values that are repeated and and not in countriessd
 * 
 */




