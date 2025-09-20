/* creating Team table from schema*/
create table Team(
        teamid  INT(2) NOT NULL PRIMARY KEY, -- the teamid is the primary key
        teamname VARCHAR(50) NOT NULL -- user must input a teamname
);


/*creating the Player table from the schema*/ 
create table Player(
	playerid INT(3) NOT NULL PRIMARY KEY,
	playername VARCHAR(50) NOT NULL,
	DOB DATE,
	Nationality VARCHAR(50),
	Role VARCHAR(15),
	Battinghand VARCHAR(50),
	Bowlingskill VARCHAR(50),
	playerteamid INT(2) NOT NULL, /*this will become our fk as derived from mapping Team and Player tables*/
	FOREIGN KEY (playerteamid) REFERENCES Team(teamid) 
);


/*creating Match table from schema*/
create table Game(
        gameid CHAR(6) NOT NULL PRIMARY KEY,
        hometeam VARCHAR(50) NOT NULL,
        hometeamid INT(2) NOT NULL,
        awayteam VARCHAR(50) NOT NULL,
        awayteamid INT(2) NOT NULL,
        gamedate DATE,
        venue VARCHAR(100),
        country VARCHAR(50),
        tosswinner VARCHAR(50),
        tossname VARCHAR(10),
        gamewinner VARCHAR(50),
        wintype VARCHAR(10),
        outcome VARCHAR(15),
        motm VARCHAR(50),
        winmargin INT(3),
	FOREIGN KEY (hometeamid) REFERENCES Team(teamid), /*these both reference the teamid so we have a connection between the two tables*/
	FOREIGN KEY (awayteamid) REFERENCES Team(teamid)
);

