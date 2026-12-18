mob/var/Mortal=1
mob/proc
	Ko(mob/Killer)
		if(Mortal)
			for(var/i,i<rand(1,3),i++)
				var/obj/FX/Blood/Blood=new()
				Blood.loc=locate(x+rand(-1,1),y+rand(-1,1),z)
		if(!Enemies.Find(Killer)) src.Enemies+=Killer
		if(src.Health <= 0 )
			if(src.Health <0)
				src.Health = 0
			src.suffix = "Status: Unconscious"
			src.move=0
			src.KO=1
			src.icon_state = "dead"
			view(6) << "<font color=silver><b>[src] has been knocked-out"
			if(src.ckey&&Killer.ckey) text2file("[src] knocked-out by [Killer]","Attacklog.txt")
			spawn() while(KO)
				sleep(100)
				if(prob(2))
					src.Death(Killer)
			src.UnKo()
	UnKo()
		spawn(1500)
			if(src.Dead) return
			if(src.KO)
				src.move=1
				src.suffix = "Status: Conscious"
				view(6) << "<font color=silver><b>[src] regains consciousness"
				src.KO=0
				src.icon_state = ""