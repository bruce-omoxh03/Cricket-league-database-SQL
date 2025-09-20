/*QUERIES*/
/* Question 1: What are the names, playerid and teamid of players from India who bat with their righthand?*/
select Nationality,playername AS name, playerid AS id, playerteamid, Battinghand 
from Player 
where Nationality='India' and Battinghand='Right-hand bat';

/*Question 2: At what dates did Kolkata Knight Riders play at home during the 2008 season? Date should be shown as only the month name and the date, not including the year as this is the same year.
 According to Google, their home stadium in the 2008 season was Eden Gardens*/
select gameid, hometeam as team, hometeamid as teamid, venue AS homestadium, DATE_FORMAT(gamedate,'%M %e') as gameday
from Game
where hometeam='Kolkata Knight Riders' and venue='Eden Gardens';

/*Question 3: Show the gameid,hometeam,awayteam,gamewinner,wintype,winmargin for the games that ended in a blowout.
In this case, a blowout will be determined as having a win margin of more than 40 runs*/
select  gameid,hometeam,awayteam,gamewinner,wintype,winmargin
from Game
where winmargin>40;

/*Question 4: The largest win margin by wickets record is at 10 wickets. For this question, show the gameid,hometeam,awayteam,gamewinner,wintype, and winmargin for winmargins between 1-10 (inclusive) by wickets.*/
select gameid,hometeam,awayteam,gamewinner,wintype,winmargin 
from Game
where winmargin between 1 and 10 and wintype like 'w%';

/*Question 5: Display the highest and lowest winmargin for each win type  */ 
select wintype,MIN(winmargin) as lowestmargin, MAX(winmargin) as highestmargin
from Game
group by wintype DESC;

/*Question 6: Display the gameid,hometeam,awayteam,gamewinner,and winmargin in descending order of winmargin for winmargins of more than 10 runs*/
select gameid,hometeam,awayteam,gamewinner,winmargin
from Game
where winmargin>10 and wintype='runs'
order by winmargin DESC;

/*Question 7:Join Player and Team tables to display the playername,teamname,Role, and teamid for players who are captains*/
select playername,teamname,Role as role, playerteamid   
from Player inner join Team on
Role='Captain' and Team.teamid=Player.playerteamid;

/*Question 8: The South African sports ministry wants to award players from South Africa who played in the first edition of the IPL competition in 2008. Find the id,name,dob,nationality, and role of South African players who played in the league in 2008*/
select playerid as ID, playername AS Name, DOB, Nationality,Role AS Teamrole
from Team left outer join Player on
Nationality='South Africa' and Player.playerteamid=Team.teamid;

/*Question 9: Out of the 2008 IPL champions, Rajasthan Royals, which players were not from India?*/
select playerid,playername,Nationality
from Player 
where Nationality!='India' and playerteamid in (select playerteamid
			  			from Player
			  			where playerteamid=5);

/*Question 10: Display the gameid,hometeam,awayteam,gamewinner,and winmargin for the games where the hometeam won and their winmargin was greater than any game where the awayteam won*/
select gameid,hometeam,awayteam,gamewinner,winmargin
from Game
where gamewinner=hometeam
and winmargin > any(
		select winmargin 
		from Game
		where gamewinner=awayteam);

