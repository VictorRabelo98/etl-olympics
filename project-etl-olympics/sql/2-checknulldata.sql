
/* TABELA COUNTRIESSD*/


SELECT DISTINCT (C."column1" ) 
FROM "C##VICPROJECT70"."countriessd" c ;/* NO DUPLICATED VALUES */

SELECT COUNT  (DISTINCT(C."column1") ) 
FROM "C##VICPROJECT70"."countriessd" c ;

SELECT DISTINCT (C."country"  ) 
FROM "C##VICPROJECT70"."countriessd" c ;/* NO DUPLICATED VALUES*/

SELECT COUNT  (DISTINCT(C."country" ) ) 
FROM "C##VICPROJECT70"."countriessd" c; 


SELECT DISTINCT (C."population"  ) 
FROM "C##VICPROJECT70"."countriessd" c ;/*ARE THERE POPULATIONS WITH EQUALS VALUES??*/

SELECT c."population"
FROM "C##VICPROJECT70"."countriessd" c
GROUP BY c."population"
HAVING COUNT(*) > 1;
;
/*THERE ARe EQUALS VALUES*/


SELECT  (C."population"  ) 
FROM "C##VICPROJECT70"."countriessd" c
WHERE c."population" IS NULL
;

/* THERE ARE 4 NULL NUMBERS */


SELECT DISTINCT (C."gdp per capita"  ) 
FROM "C##VICPROJECT70"."countriessd" c ;/* ARE THERE  GDP WITH EQUALS VALUES?? */


SELECT c."gdp per capita" 
FROM "C##VICPROJECT70"."countriessd" c
GROUP BY c."gdp per capita" 
HAVING COUNT(*) > 1;


/*THERE ARE EQUALS VALUES, SO What is this  VALUES ??*/



SELECT  (C."gdp per capita"   ) 
FROM "C##VICPROJECT70"."countriessd" c
WHERE c."gdp per capita" IS NULL
;


/*THERE ARE 25 NULL VALUES */



/* TABELA SUMMERSD*/


/*ATHLETE*/



/*
 * WHAT IS THAT?THE DIFFERENE BEATWEEN THE QUERYS IS THE DUPLICATED VALUES 
 * 
SELECT COUNT (S."athlete") AS "numb_athlete"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."athlete" IN(

		SELECT DISTINCT (S."athlete"  ) 
		FROM "C##VICPROJECT70"."summersd" s  )
;*/


SELECT COUNT(DISTINCT s."athlete") AS "numb_athlete"
FROM "C##VICPROJECT70"."summersd" s;/*DISTINCT ATHELES 22759*/

SELECT DISTINCT (S."athlete"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE ATHLETS */

SELECT COUNT( s."athlete") AS "numb_athlete"
FROM "C##VICPROJECT70"."summersd" s;/* ATHELES 31165*/



SELECT COUNT (S."athlete") AS "numb_athlete"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."athlete" IN(
			SELECT s."athlete"  
			FROM "C##VICPROJECT70"."summersd" s  
			GROUP BY s."athlete" 
			HAVING COUNT(*) > 1);

/*THERE ARE EQUALS VALUES,13674 ATHLETS*/
					
SELECT  (s."athlete"  ) 
FROM "C##VICPROJECT70"."summersd" s 
WHERE s."athlete"  IS NULL	;				

/*THERE ARENT NULL VALUES*/







/*CITY*/






SELECT COUNT(DISTINCT s."city") AS "numb_dist_city"
FROM "C##VICPROJECT70"."summersd" s;/*DISTINCT cities 22*/

SELECT DISTINCT (S."city"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE CITIES */

SELECT COUNT( s."city") AS "numb_city"
FROM "C##VICPROJECT70"."summersd" s;/* cities 31165*/



SELECT COUNT (S."city") AS "numb_rep_city"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."city"  IN(
			SELECT s."city"  
			FROM "C##VICPROJECT70"."summersd" s  
			GROUP BY s."city" 
			HAVING COUNT(*) > 1);

/*THERE ARE EQUALS VALUES,311165*/
					
SELECT  (s."city"  ) 
FROM "C##VICPROJECT70"."summersd" s 
WHERE s."city"  IS NULL	;				

/*THERE ARENT NULL VALUES*/



/*YEAR*/






SELECT COUNT(DISTINCT s."year") AS "numb_dist_year"
FROM "C##VICPROJECT70"."summersd" s;/*DISTINCT years 27*/

SELECT DISTINCT (S."year"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE years */

SELECT COUNT( s."year") AS "numb_years"
FROM "C##VICPROJECT70"."summersd" s;/* years 31165*/



SELECT COUNT (S."year") AS "numb_rep_year"
FROM "C##VICPROJECT70"."summersd" s
WHERE s."year" IN(
			SELECT s."year"  
			FROM "C##VICPROJECT70"."summersd" s  
			GROUP BY s."year" 
			HAVING COUNT(*) > 1);

/*THERE ARE EQUALS VALUES,31165*/
					
SELECT  (s."year"  ) 
FROM "C##VICPROJECT70"."summersd" s 
WHERE s."year"  IS NULL	;				

/*THERE ARENT NULL VALUES*/

/*functions*/
CREATE OR REPLACE FUNCTION fn_count_distinct (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql := 'SELECT COUNT(DISTINCT ' || p_column ||
             ') FROM ' || p_table;

    EXECUTE IMMEDIATE v_sql INTO v_result;

    RETURN v_result;
END;
/


CREATE OR REPLACE FUNCTION fn_count_total (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql := 'SELECT COUNT(' || p_column ||
             ') FROM ' || p_table;

    EXECUTE IMMEDIATE v_sql INTO v_result;

    RETURN v_result;
END;


CREATE OR REPLACE FUNCTION fn_count_repeated (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql :=
        'SELECT COUNT(' || p_column || ') ' ||
        'FROM ' || p_table || ' t ' ||
        'WHERE ' || p_column || ' IN ( ' ||
        '   SELECT ' || p_column ||
        '   FROM ' || p_table ||
        '   GROUP BY ' || p_column ||
        '   HAVING COUNT(*) > 1 ' ||
        ')';

    EXECUTE IMMEDIATE v_sql INTO v_result;

    RETURN v_result;
END;


CREATE OR REPLACE FUNCTION fn_count_null (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql := 'SELECT COUNT(*) FROM ' || p_table ||
             ' WHERE ' || p_column || ' IS NULL';

    EXECUTE IMMEDIATE v_sql INTO v_result;

    RETURN v_result;
END;
/





/* sport*/

SELECT fn_count_distinct(
    '"C##VICPROJECT70"."summersd"',
    '"sport"'
) FROM dual;

/* distinct sports 43*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."summersd"',
    '"sport"'
) FROM dual;

/*total 31165*/

SELECT DISTINCT (S."sport"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE sports */


SELECT fn_count_repeated(
    '"C##VICPROJECT70"."summersd"',
    '"sport"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."summersd"',
    '"sport"'
) FROM dual;


/* there arent null values */




/* discipline */

SELECT fn_count_distinct(
    '"C##VICPROJECT70"."summersd"',
    '"discipline"'
) FROM dual;

/* distinct discipline 67*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."summersd"',
    '"discipline"'
) FROM dual;


SELECT DISTINCT (S."discipline"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE disciplines */

/*total 31165*/


SELECT fn_count_repeated(
    '"C##VICPROJECT70"."summersd"',
    '"discipline"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."summersd"',
    '"discipline"'
) FROM dual;


/* there arent null values */



/* column1 */

SELECT fn_count_distinct(
    '"C##VICPROJECT70"."summersd"',
    '"column1"'
) FROM dual;

/* distinct column1 31165*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."summersd"',
    '"column1"'
) FROM dual;

/*total 31165*/


SELECT DISTINCT (S."column1"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE values of column1 */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."summersd"',
    '"column1"'
) FROM dual;
/*0*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."summersd"',
    '"column1"'
) FROM dual;


/* there arent null values */



/* code */

SELECT fn_count_distinct(
    '"C##VICPROJECT70"."summersd"',
    '"code"'
) FROM dual;

/* distinct code 147*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."summersd"',
    '"code"'
) FROM dual;

/*total 31161=table with 31165 so where are the 4 values ?*/


SELECT DISTINCT (S."code"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE codes */

 


SELECT fn_count_repeated(
    '"C##VICPROJECT70"."summersd"',
    '"code"'
) FROM dual;
/*31137*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."summersd"',
    '"code"'
) FROM dual;


/* there are 4 values */





/* gender  */

SELECT fn_count_distinct(
    '"C##VICPROJECT70"."summersd"',
    '"gender"'
) FROM dual;

/* distinct code 2*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."summersd"',
    '"gender"'
) FROM dual;

/*total 31165*/


SELECT DISTINCT (S."gender"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE gender */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."summersd"',
    '"gender"'
) FROM dual;
/*31137*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."summersd"',
    '"gender"'
) FROM dual;


/* there are 0 values */




/* event  */

SELECT fn_count_distinct(
    '"C##VICPROJECT70"."summersd"',
    '"event"'
) FROM dual;

/* distinct event 666*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."summersd"',
    '"event"'
) FROM dual;

/*total 31165*/


SELECT DISTINCT (S."event"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE events*/




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."summersd"',
    '"event"'
) FROM dual;
/*31164*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."summersd"',
    '"gender"'
) FROM dual;


/* there are 0 values */





/* medal   */

SELECT fn_count_distinct(
    '"C##VICPROJECT70"."summersd"',
    '"medal"'
) FROM dual;

/* distinct medal 3*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."summersd"',
    '"medal"'
) FROM dual;

/*total 31165*/


SELECT DISTINCT (S."medal"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE medals  */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."summersd"',
    '"medal"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."summersd"',
    '"gender"'
) FROM dual;


/* there are 0 values */



/* country  */

SELECT fn_count_distinct(
    '"C##VICPROJECT70"."summersd"',
    '"country"'
) FROM dual;

/* distinct country 129*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."summersd"',
    '"country"'
) FROM dual;

/*total 25742, where arre the others values, the total values of the column is 31165*/


SELECT DISTINCT (S."country"  ) 
		FROM "C##VICPROJECT70"."summersd" s  
; /*THE countries */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."summersd"',
    '"country"'
) FROM dual;
/*25718*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."summersd"',
    '"country"'
) FROM dual;


/* there are 5423 values */



/* WINTERSD*/

/*column1*/


SELECT fn_count_distinct(
    '"C##VICPROJECT70"."wintersd"',
    '"column1"'
) FROM dual;

/* distinct values 5770*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"column1"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."column1"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE countries */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"column1"'
) FROM dual;
/*0*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"column1"'
) FROM dual;

/*0 null values */


/*year*/


SELECT fn_count_distinct(
    '"C##VICPROJECT70"."wintersd"',
    '"year"'
) FROM dual;

/* distinct values 22*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"year"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."year"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE countries */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"year"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"year"'
) FROM dual;

/*0 null values */



/*city*/


SELECT fn_count_distinct(
    '"C##VICPROJECT70"."wintersd"',
    '"city"'
) FROM dual;

/* distinct values 19*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"city"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."city"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE countries */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"city"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"city"'
) FROM dual;

/*0 null values */


/*sport*/


SELECT fn_count_distinct(
    '"C##VICPROJECT70"."wintersd"',
    '"sport"'
) FROM dual;

/* distinct values 7*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"sport"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."sport"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE sports */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"sport"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"sport"'
) FROM dual;

/*0 null values */

/*discipline*/


SELECT fn_count_distinct(
    '"C##VICPROJECT70"."wintersd"',
    '"discipline"'
) FROM dual;

/* distinct values 15*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"discipline"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."discipline"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE disciplines  */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"discipline"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"discipline"'
) FROM dual;

/*0 null values */


/*athlete*/


SELECT fn_count_distinct(
    '"C##VICPROJECT70"."wintersd"',
    '"athlete"'
) FROM dual;

/* distinct values 3761*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"athlete"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."athlete"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE athletes  */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"athlete"'
) FROM dual;
/*3136*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"athlete"'
) FROM dual;

/*0 null values */





/*country*/


SELECT fn_count_distinct(
    '"C##VICPROJECT70"."wintersd"',
    '"country"'
) FROM dual;

/* distinct values 45*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"country"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."country"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE countries  */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"country"'
) FROM dual;
/*5768*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"country"'
) FROM dual;

/*0 null values */



/*GENDER*/


SELECT fn_count_distinct(
    '"C##VICPROJECT70"."wintersd"',
    '"gender"'
) FROM dual;

/* distinct values 2*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"gender"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."gender"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE GENDER  */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"gender"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"gender"'
) FROM dual;

/*0 null values */




/*event*/


SELECT fn_count_distinct(
'"C##VICPROJECT70"."wintersd"',
    '"event"'
) FROM dual;

/* distinct values 83*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"event"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."event"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE event  */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"event"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"event"'
) FROM dual;

/*0 null values */





/*medal*/


SELECT fn_count_distinct(
'"C##VICPROJECT70"."wintersd"',
    '"medal"'
) FROM dual;

/* distinct values 3*/

SELECT fn_count_total(
    '"C##VICPROJECT70"."wintersd"',
    '"medal"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."medal"  ) 
		FROM "C##VICPROJECT70"."wintersd" w;  
 /*THE medal  */




SELECT fn_count_repeated(
    '"C##VICPROJECT70"."wintersd"',
    '"medal"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT70"."wintersd"',
    '"medal"'
) FROM dual;

/*0 null values */






