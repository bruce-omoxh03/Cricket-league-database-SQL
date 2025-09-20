-- this is the code for importing data from Team.csv into the Team table in tables.sql

load data local 
	infile "Team.csv"
	into table Team
	fields terminated by ',' enclosed by ''''
	lines terminated by '\r\n'
	ignore 1 rows;
