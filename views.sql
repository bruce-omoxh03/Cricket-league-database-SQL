/*VIEWS*/
/*Example 1:Create a view named Awaywin which contains the gameid,hometeam,awayteam,gamewinner,and winmargin of games where the away team won.Then query the view to display the gameid,gamewinner,and winmargin for games where the winmargin was more than 50, and have the output in descending order of winmargin*/
create view Awaywin as 
select gameid, hometeam,awayteam,gamewinner,winmargin
from Game
where gamewinner=awayteam;

select gameid,gamewinner,winmargin
from Awaywin
where winmargin > 50
order by winmargin DESC;

/*Example 2:For this example, I want to try natural joins so I need to rename playerteamid in Player table to teamid so it can match the teamid from Team table, which facilitates Natural Joins between the two. Create a view named Keep to store the output. Then display the name,teamname,and roleof players who are in the Keep view and whose role is Keeper*/ 

alter table Player change playerteamid teamid INT(2);
create view Keep as 
select * from Player natural join Team
order by teamid;

select playername,teamname,Role 
from Keep 
where Role='Keeper';

/*remember to edit the Player table afterwards to change the teamid attribute back to playerteamid, by copying this command into mysql terminal (without comment marks)*/
/* alter table Player change teamid playerteamid INT(2); */

/*you can confirm that the attribute is back to original by copying the following command(without the comment marks) into mysql terminal and running it*/
/* desc Player; */ 

/*to see a list of the created views, copy the following command into mysql terminal(without the comment marks) and run it*/
/* show tables; */ 

/*to delete the views, copy the following command into mysql terminal(without the comment marks) and run it*/
/* drop views Keep, Awaywin; */

/* copy the following command into mysql terminal(without the comment marks) and run it to see if the views still exist after deletion*/
/* show tables; */
