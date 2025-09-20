/* This file contains all the code we use for this project
Run it to create the tables, import data, manipulate the data, show the different functionalities, connect to Python,etc.*/

/*MUST READ THIS LINE!!
Uncomment the commented commmand below upon startup and after connecting to mySQL server to check what databases are available*/
/*show databases;*/

/*You should see 2008cricket_20074027 among the listed databases. If you do not, then uncomment the following 2 lines of code. However, if you did see it as one of the listed databases, uncomment only the second line of code,i.e., "use ...." and proceed with the rest of the work*/

/*create database 2008cricket_20074027;*/
/*use 2008cricket_20074027;*/

/*PART 2:Implementing the designed database*/
/*to create the tables*/
source tables.sql; /*creates all the tables with their constraints and domains*/

/*to check the table structure and domains as well as other constraints, and to confirm that the tables are indeed empty after creating them*/
show tables; 
show columns from Team;
show columns from Player;
show columns from Game;

/*to populate the tables with their respective data*/
source teamdata.sql; /*this populates the Team table*/
source playerdata.sql;/*this populates the Player table*/
source matchdata.sql;/*this populates the Game table*/

/*to check that the data matches the attributes correctly*/
select * from Team; /*this will show you all the columns and tuples in the Team table*/
select * from Player; /*this shows all columns and tuples in Player table*/
select * from Game; /*all columns and tuples in Game table*/

