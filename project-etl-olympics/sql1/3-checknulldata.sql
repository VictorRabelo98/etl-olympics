
/*countriessd table */

/*column country we dont have any null values and any repeated values 
 * column code we dont have any null values and any repeated values 
 * 
 * */



/*summersd table */
/* code */
/* there are 4 null values */
/* country  */
/*  5423 null values */








/* WINTERSD*/
/* 0 null datas in all columns*/





/*functions*/

CREATE OR REPLACE FUNCTION fn_count_distinct (
    p_table  IN VARCHAR2,
    p_column IN VARCHAR2
)
RETURN NUMBER
AUTHID CURRENT_USER
IS
    v_result NUMBER;
    v_sql    VARCHAR2(4000);
BEGIN
    v_sql := 'SELECT COUNT(DISTINCT ' || p_column ||
             ') FROM ' || p_table;

    EXECUTE IMMEDIATE v_sql INTO v_result;
    RETURN v_result;
END;


/*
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

*/

/*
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
*/
/*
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
 * 
 */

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






/*--------------------------------------------------------*/

/*countriessd table */

/*column country we dont have any null values and any repeated values 
 * column code we dont have any null values and any repeated values 
 * 
 * */



/* country*/

ALTER FUNCTION fn_count_distinct COMPILE;

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."countriessd"',
    '"country"'
) FROM dual;

/* distinct 201*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."countriessd"',
    '"country"'
) FROM dual;

/*total 201*/

SELECT DISTINCT (c."country"   ) 
		FROM "C##VICPROJECT07"."countriessd" c  
;

/*THE countriess */


SELECT fn_count_repeated(
    '"C##VICPROJECT07"."countriessd"',
    '"country"'
) FROM dual;
/*0*/

SELECT fn_count_null(
   '"C##VICPROJECT07"."countriessd"',
    '"country"'
) FROM dual;




    
    
/*0 null values */





/* code*/

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."countriessd"',
    '"code"'
) FROM dual;

/* distinct 201*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."countriessd"',
    '"code"'
) FROM dual;

/*total 201*/

SELECT DISTINCT (c."code"   ) 
		FROM "C##VICPROJECT07"."countriessd" c  
;

/*THE code */


SELECT fn_count_repeated(
    '"C##VICPROJECT07"."countriessd"',
    '"code"'
) FROM dual;
/*0*/

SELECT fn_count_null(
   '"C##VICPROJECT07"."countriessd"',
    '"code"'
) FROM dual;

/*0 null values */

/*--------------------------------------------------------------*/


/*summersd table */
/* code */
/* there are 4 null values */
/* country  */
/*  5423 null values */





/* year*/

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"year"'
) FROM dual;

/* distinct 27*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"year"'
) FROM dual;

/*total 31165*/

SELECT DISTINCT (S."year"  ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE year */


SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"year"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"year"'
) FROM dual;


/* 0 null values */









/* city*/

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"city"'
) FROM dual;

/* distinct 22*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"city"'
) FROM dual;

/*total 31165*/

SELECT DISTINCT (S."city"  ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE city */


SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"city"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"city"'
) FROM dual;


/* 0 null values */








/* sport*/

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"sport"'
) FROM dual;

/* distinct sports 43*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"sport"'
) FROM dual;

/*total 31165*/

SELECT DISTINCT (S."sport"  ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE sports */


SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"sport"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"sport"'
) FROM dual;


/* 0 null values */




/* discipline */

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"discipline"'
) FROM dual;

/* distinct discipline 67*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"discipline"'
) FROM dual;
/*total 31165*/

SELECT DISTINCT (S."discipline"  ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE disciplines */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"discipline"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"discipline"'
) FROM dual;


/* 0 null values */










/* athlete*/

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"athlete"'
) FROM dual;

/* distinct discipline 22759*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"athlete"'
) FROM dual;
/*total 31165*/

SELECT DISTINCT (S."athlete"   ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE athletes */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"athlete"'
) FROM dual;
/*13674*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"athlete"'
) FROM dual;


/* 0 null values */




/* code */

/* there are 4 null values */

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"code"'
) FROM dual;

/* distinct code 147*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"code"'
) FROM dual;

/*total 31161=table with 31165 so where are the 4 values ?*/


SELECT DISTINCT (S."code"  ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE codes */

 


SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"code"'
) FROM dual;
/*31137 > 1*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"code"'
) FROM dual;


/* there are 4 values */





/* gender  */

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"gender"'
) FROM dual;

/* distinct code 2*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"gender"'
) FROM dual;

/*total 31165*/


SELECT DISTINCT (S."gender"  ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE gender */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"gender"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"gender"'
) FROM dual;


/* there are 0 values */




/* event  */

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"event"'
) FROM dual;

/* distinct event 666*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"event"'
) FROM dual;

/*total 31165*/


SELECT DISTINCT (S."event"  ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE events*/




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"event"'
) FROM dual;
/*31164*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"event"'
) FROM dual;


/* there are 0 values */





/* medal   */

SELECT fn_count_distinct(
    '"C##VICPROJECT07"."summersd"',
    '"medal"'
) FROM dual;

/* distinct medal 3*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."summersd"',
    '"medal"'
) FROM dual;

/*total 31165*/


SELECT DISTINCT (S."medal"  ) 
		FROM "C##VICPROJECT07"."summersd" s  
; /*THE medals  */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."summersd"',
    '"medal"'
) FROM dual;
/*31165*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."summersd"',
    '"medal"'
) FROM dual;


/* there are 0 values */





/*------------------------------------------------------------------------------*/

/* WINTERSD*/
/* 0 null datas in all columns*/


/*year*/


SELECT fn_count_distinct(
    '"C##VICPROJECT07"."wintersd"',
    '"year"'
) FROM dual;

/* distinct values 22*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."wintersd"',
    '"year"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."year"  ) 
		FROM "C##VICPROJECT07"."wintersd" w;  
 /*THE years */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."wintersd"',
    '"year"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."wintersd"',
    '"year"'
) FROM dual;

/*0 null values */



/*city*/


SELECT fn_count_distinct(
    '"C##VICPROJECT07"."wintersd"',
    '"city"'
) FROM dual;

/* distinct values 19*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."wintersd"',
    '"city"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."city"  ) 
		FROM "C##VICPROJECT07"."wintersd" w;  
 /*THE countries */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."wintersd"',
    '"city"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."wintersd"',
    '"city"'
) FROM dual;

/*0 null values */


/*sport*/


SELECT fn_count_distinct(
    '"C##VICPROJECT07"."wintersd"',
    '"sport"'
) FROM dual;

/* distinct values 7*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."wintersd"',
    '"sport"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."sport"  ) 
		FROM "C##VICPROJECT07"."wintersd" w;  
 /*THE sports */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."wintersd"',
    '"sport"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."wintersd"',
    '"sport"'
) FROM dual;

/*0 null values */

/*discipline*/


SELECT fn_count_distinct(
    '"C##VICPROJECT07"."wintersd"',
    '"discipline"'
) FROM dual;

/* distinct values 15*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."wintersd"',
    '"discipline"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."discipline"  ) 
		FROM "C##VICPROJECT07"."wintersd" w;  
 /*THE disciplines  */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."wintersd"',
    '"discipline"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."wintersd"',
    '"discipline"'
) FROM dual;

/*0 null values */


/*athlete*/


SELECT fn_count_distinct(
    '"C##VICPROJECT07"."wintersd"',
    '"athlete"'
) FROM dual;

/* distinct values 3761*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."wintersd"',
    '"athlete"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."athlete"  ) 
		FROM "C##VICPROJECT07"."wintersd" w;  
 /*THE athletes  */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."wintersd"',
    '"athlete"'
) FROM dual;
/*3136*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."wintersd"',
    '"athlete"'
) FROM dual;

/*0 null values */






/*GENDER*/


SELECT fn_count_distinct(
    '"C##VICPROJECT07"."wintersd"',
    '"gender"'
) FROM dual;

/* distinct values 2*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."wintersd"',
    '"gender"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."gender"  ) 
		FROM "C##VICPROJECT07"."wintersd" w;  
 /*THE GENDER  */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."wintersd"',
    '"gender"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."wintersd"',
    '"gender"'
) FROM dual;

/*0 null values */




/*event*/


SELECT fn_count_distinct(
'"C##VICPROJECT07"."wintersd"',
    '"event"'
) FROM dual;

/* distinct values 83*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."wintersd"',
    '"event"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."event"  ) 
		FROM "C##VICPROJECT07"."wintersd" w;  
 /*THE event  */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."wintersd"',
    '"event"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."wintersd"',
    '"event"'
) FROM dual;

/*0 null values */





/*medal*/


SELECT fn_count_distinct(
'"C##VICPROJECT07"."wintersd"',
    '"medal"'
) FROM dual;

/* distinct values 3*/

SELECT fn_count_total(
    '"C##VICPROJECT07"."wintersd"',
    '"medal"'
) FROM dual;

/*total 5770*/


SELECT DISTINCT (w."medal"  ) 
		FROM "C##VICPROJECT07"."wintersd" w;  
 /*THE medal  */




SELECT fn_count_repeated(
    '"C##VICPROJECT07"."wintersd"',
    '"medal"'
) FROM dual;
/*5770*/

SELECT fn_count_null(
    '"C##VICPROJECT07"."wintersd"',
    '"medal"'
) FROM dual;

/*0 null values */











