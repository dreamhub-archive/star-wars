mob/var/progress_activity = 0
mob/var/reward_timer = 0
mob/var/can_progress = 1
var/ProgressionTimer=100

/proc/progress_loop()
	set background = 1
	for(var/mob/M)
		spawn(1)
			if(M.can_progress==0)

				if(M.progress_activity > 10)
					M.progress_activity--

				if(M.reward_timer != time2text(world.realtime, "MMM DD"))
					M.reward_timer = time2text(world.realtime, "MMM DD")
					var/bonus = get_point_bonus(M)

					M.SP += bonus
					M.RPP += bonus
					M.RPL += bonus
					M << output("You've been rewarded [bonus] point(s)")
			else
				return
	spawn(100) progress_loop()


/proc/get_point_bonus(mob/M)

	var/total = M.RPL
	if(total < 25)
		return pick(5)
	if(total < 50)
		return pick(3)
	if(total < 100)
		return pick(2)
	if(total >= 100)
		return pick(1)


mob/verb/Spend_Statpoints()
	switch(input("Which stat would you like to spend your stat points on?") in list ("Strength","Speed","Dexterity","Durability","Percision","Intelligence","Fortitude","Cancel"))
		if("Strength")
			var/amount = input("How much stat points would you like to spend? (You have [usr.SP] Remaining)") as num
			if(usr.SP < amount)
				usr << "Sorry you don't have enough Stat Points for that. You have [usr.SP] Stat Points total!"
			else
				usr.SP -= amount
				usr.Strength += amount
				usr << "You just spent [amount] stat points on Strength, making your strength [usr.Strength]!"
		if("Speed")
			var/amount = input("How much stat points would you like to spend? (You have [usr.SP] Remaining)") as num
			if(usr.SP < amount)
				usr << "Sorry you don't have enough Stat Points for that. You have [usr.SP] Stat Points total!"
			else
				usr.SP -= amount
				usr.Speed += amount
				usr << "You just spent [amount] stat points on Speed, making your Speed [usr.Speed]!"
		if("Dexterity")
			var/amount = input("How much stat points would you like to spend? (You have [usr.SP] Remaining)") as num
			if(usr.SP < amount)
				usr << "Sorry you don't have enough Stat Points for that. You have [usr.SP] Stat Points total!"
			else
				usr.SP -= amount
				usr.Reflex += amount
				usr << "You just spent [amount] stat points on Dexterity, making your Dexterity [usr.Reflex]!"
		if("Durability")
			var/amount = input("How much stat points would you like to spend? (You have [usr.SP] Remaining)") as num
			if(usr.SP < amount)
				usr << "Sorry you don't have enough Stat Points for that. You have [usr.SP] Stat Points total!"
			else
				usr.SP -= amount
				usr.Defence += amount
				usr << "You just spent [amount] stat points on Durability, making your Durability [usr.Defence]!"
		if("Percision")
			var/amount = input("How much stat points would you like to spend? (You have [usr.SP] Remaining)") as num
			if(usr.SP < amount)
				usr << "Sorry you don't have enough Stat Points for that. You have [usr.SP] Stat Points total!"
			else
				usr.SP -= amount
				usr.Percision += amount
				usr << "You just spent [amount] stat points on Percision, making your Percision [usr.Percision]!"
		if("Intelligence")
			var/amount = input("How much stat points would you like to spend? (You have [usr.SP] Remaining)") as num
			if(usr.SP < amount)
				usr << "Sorry you don't have enough Stat Points for that. You have [usr.SP] Stat Points total!"
			else
				usr.SP -= amount
				usr.Intel += amount
				usr << "You just spent [amount] stat points on Intelligence, making your Intelligence [usr.Intel]!"
		if("Fortitude")
			var/amount = input("How much stat points would you like to spend? (You have [usr.SP] Remaining)") as num
			if(usr.SP < amount)
				usr << "Sorry you don't have enough Stat Points for that. You have [usr.SP] Stat Points total!"
			else
				usr.SP -= amount
				usr.Fortitude += amount
				usr << "You just spent [amount] stat points on Fortitude, making your Fortitude [usr.Fortitude]!"
