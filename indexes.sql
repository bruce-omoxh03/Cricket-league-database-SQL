/*INDEXES*/
/*Example 1: Using an index on the Battinghand in the Player table, display the playerid,playerteamid,playername,and Batting hand of the playerson the league-winning team, Rajasthan Royals, who were Left-Hand batters*/
create index BatInd on Player(Battinghand);
select playerid,playerteamid,playername,Battinghand
from Player 
where Battinghand like '%Left%' and playerteamid=5;

/*Example 2: Using indexes on the tossname and the tosswinner from the Game table, display the gameid,hometeam,awayteam,tosswinner, and tossname of the games where the tosswinner was the league-winning team, Rajasthan Royals, and the tossname is field*/ 
create index tossInd on Game(tossname);
create index tossWin on Game(tosswinner);
select gameid,hometeam,awayteam,tosswinner,tossname
from Game
where tosswinner='Rajasthan Royals' and tossname='field';

/*Example 3: Use indexes on Player and Team to find the playerid,playername,DOB, and teamname of players who played for the winning team, Rajasthan Royals, and were born before 1980-01-01*/
create index teamInd on Team(teamname);
create index dobInd on Player(DOB);

select playerid as ID, playername as Name, DOB,teamname
from Player left outer join Team on 
teamname='Rajasthan Royals' and DOB<'1980-01-01'
order by DOB;

/* to see a list of the indexes in each table after creating the indexes, copy and run these lines into the mysql terminal(without the comment marks)*/
/* 
show indexes from Game; 
show indexes from Team;
show indexes from Player;
*/

/*you can also see the indexes in tabular format by copying these commands(without comment marks) into mysql terminal and running them*/  
/* 
desc Game;
desc Player;
desc Team;
*/

/*you can copy and run these lines into the mysql terminal(without the comment marks) to drop the indexes after the output has been shown*/
/*
drop index BatInd on Player;
drop index tossInd on Game;
drop index tossWin on Game;
drop index teamInd on Team;
drop index dobInd on Player; */

/*to confirm that the created indexes are gone, copy and run these DESC commands to mysql terminal to check the keys on each table*/
/*
desc Game;
desc Player;
desc Team; */


