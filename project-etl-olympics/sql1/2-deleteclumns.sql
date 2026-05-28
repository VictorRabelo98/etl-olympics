ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "column1";

ALTER TABLE "C##VICPROJECT07"."summersd"   DROP COLUMN "column1";


ALTER TABLE "C##VICPROJECT07"."wintersd"    DROP COLUMN "column1";


ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "population";


ALTER TABLE "C##VICPROJECT07"."countriessd" DROP COLUMN "gdp per capita";


/*countriessd table 

column1 is just counting the lines , so we dont need it 
because there are idex 

country varchar  50 
code varchar 50

we deleted the column population and gpd from original table 
because we need update some datas and we dont know the right year
so we have some option 
1-add the data without knew the right years about the others 
2-update all th datas 
3-delete these columns 

we chose 3 

and for the questions we have we dont need it 
*/


/*summersd table 
 * 
 * 
 * column1 same thing from the countriessd
 * 
 * 
 * year is number 38
 * 
 * we dont needd country in the summer because of the code 
 * 
 * 
 * city,sport,discipline,athlete, code, gender, event, medal , country = varchar 50
 * 
 * */


/*wintersd table 
 * 
 * 
 *  * 
 * column1 same thing from the countriessd
 * 
 * 
 * year is number 38
 * 
 * 
 * city,sport,discipline,athlete, code, gender, event, medal  = varchar 50
 * 
 * */