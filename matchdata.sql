-- this is the code for importing data from Game.csv into the Game table in tables.sql
  
load data local
        infile "Game.csv"
        into table Game
        fields terminated by ',' enclosed by ''''
        lines terminated by '\r\n'
        ignore 1 rows;

