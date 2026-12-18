mob/var/Gowner
mob/ForcePowers/verb/
	Force_Blast()
		set category = "Skills"
		if(usr.KO||!usr.move) return
		if(usr.Force <= 25)
			usr << "You do not have enough Force to use this!"
			return
		if(!usr.RecentVerbsCheck("Firing",45,1))
			usr.RecentVerbs["Firing"]=world.timeofday
			usr.Force -= 25
//			var/K = new/obj/Blast(usr.loc)
//			K:Gowner = usr
//			K:dir = usr.dir
//			walk(K,usr.dir)

/*obj
	Blast
		icon = 'Blast.dmi'
		icon_state = "Head"
		density = 1
		var/Gowner
		New()
			spawn(100)
				del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
					del src
					return
				var/mob/O = src.Gowner
				var/damage = O.Intel*4 / M.Fortitude
				if(damage < 1)
					damage = 0
				if(M.attackable)
					M.Health -= damage
					view(O,8) << "[O] manages to hit [M] with their force blast!"
					for(var/obj/lightning2/K in world)
						if(K.link == src)
							del K
				M.Ko(Gowner)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					for(var/obj/Blast2/K in world)
						if(K.link == src)
							del K
			if(istype(A,/obj/))
				for(var/obj/Blast2/K in world)
					if(K.link == src)
						del K
			del src

		Move()
			var/K = new/obj/Blast2(src.loc)
			K:link = src
			K:dir = src.dir
			..()

obj
	Blast2
		icon = 'Blast.dmi'
		icon_state = "Trail"
		var/link
		New()
			spawn(20)
			del src*/