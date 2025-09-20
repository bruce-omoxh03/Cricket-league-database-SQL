/*TRIGGERS*/
/*Example: Create an after insert trigger to the Player to check that any new player entries into the table have a playerteamid that already exists, i.e., playerteamid should be between 1 and 13 inclusive. Display an error message if the id is invalid*/ 
delimiter //
create trigger after_newplayer
after insert on Player
for each row 
	begin 
		declare err_msg VARCHAR(255);
		set err_msg=('ERROR!! The new playerteamid has to be between 1 and 13 inclusive, refer back to the end of triggers.sql for next steps');
		if NEW.playerteamid<1 or NEW.playerteamid>13 then
			SIGNAL SQLSTATE '45000'
			set message_text=err_msg;
		end if;
	end //
delimiter ;

/*To test out the trigger, we will insert 2 values into the Player table to see if the trigger will flag the violation. But first, just for the purpose of this example, we will drop the foreign key checks*/
set foreign_key_checks=0;
insert into Player 
values(470,'Bruce Omondi','1980-02-28','Kenya','Captain','Right-hand bat','Right-arm fast',5);

insert into Player
values(471,'Van der Merwe','1982-11-04','South Africa','Player','Left-hand bat','Legbreak',15);*/

/* NEXT STEPS AFTER OUTPUT AND ERROR MESSAGE*/
/*copy the following command(without the comment marks into mysql terminal) to see if the tuples were inserted into Player table. You should see the first one was inserted, but the second one was not.*/
/* select * from Player; */

/*Do not forget to re-enable foreign key checks in the mysql terminal after you receive the output from the code above. Copy this command into mysql terminal (without the comment marks)*/
/* set foreign_key_checks=1; */

/*You can also drop the triggers and delete the tuple you added to the Player table afterwards by copying these commands into mysql terminal(without the comment marks)*/
/* drop trigger after_newplayer; */
/* delete from Player where playerid=470; */

/*you can confirm that the trigger has been dropped and the tuple you added has been deleted by copying these commands into mysql terminal(without the comment marks). You should see that the triggers is now an empty set and the tuple you added has been removed*/
/* show triggers; */ 
/* select * from Player; */

