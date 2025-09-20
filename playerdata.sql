-- this is the code for importing data from Player.csv into the Player table in tables.sql
  
load data local
        infile "Player.csv"
        into table Player
        fields terminated by ',' enclosed by ''''
        lines terminated by '\r\n'
        ignore 1 rows;

