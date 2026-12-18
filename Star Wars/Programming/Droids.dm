mob/droid
	verb
		Follow()
			set category = "Droid"
			if(usr.Dead) return
			if(usr.owner)
				for(var/mob/droid/G in world)
					if(G.owner == usr.ckey)
						walk(G,usr)
mob/droid
	verb
		Follow_Other()
			set category = "Droid"
			var/mob/M=getPlayer("Use on who?",view())
			if(usr.Dead) return
			if(usr.owner)
				for(var/mob/droid/G in world)
					if(G.owner == usr.ckey)
						walk(G,M)
mob/droid
	verb
		Stay()
			set category = "Droid"
			if(usr.Dead) return
			if(usr.owner)
				for(var/mob/droid/G in world)
					if(G.owner == usr.ckey)
						G.move=0
						if(G.move==0)
							G.move=1
	verb
		MarkEnemy()
			set category = "Droid"
			var/mob/M=getPlayer("Use on who?",view())
			if(usr.Dead) return
			if(src.Enemies.Find(M))
				src.Enemies-=M
			else src.Enemies+=M
	New()
		..()
		spawn() FindEnemies()
mob/var/list/Droids=list()
mob/spacedroid
	verb
		Hyper_Space()
			if(usr.Dead) return
			switch(input("Do you want to enter Hyperspace?") in list ("Yes","No"))
				if("Yes")
					switch(input("Where to?") in list ("Naboo","Dantooine","Hoth","Kashyyyk","Coruscant","Korriban"))
						if("Naboo")
							sleep(20)
							usr.loc = locate(17,134,12)
						if("Hoth")
							sleep(20)
							usr.loc = locate(311,333,12)
						if("Dantooine")
							sleep(20)
							usr.loc = locate(171,150,12)
						if("Kashyyyk")
							sleep(20)
							usr.loc = locate(134,254,12)
						if("Korriban")
							sleep(20)
							usr.loc = locate(340,63,12)
						if("Coruscant")
							sleep(20)
							usr.loc = locate(176,60,12)
mob/droid
	proc
		FindEnemies()
			while(src)
				sleep(10)
				for(var/mob/M in oview())
					if(Enemies.Find(M))
						src.dir=get_dir(src,M)
						Shoot()
		Shoot()
			if(usr.owner)
				for(var/mob/droid/Adroid/G in world)
					if(G.owner == usr)
						if(!G.RecentVerbsCheck("Blasting",3,1))
							RecentVerbs["Blasting"]=world.timeofday
							var/obj/blast/A = new
							A.loc=locate(G.x,G.y,G.z)
							A.icon='Blasts.dmi'
							A.icon_state="Bullet"
							A.owner = usr
							A.density=1
							A.firepower=15
							walk(A,G.dir)
				for(var/mob/droid/bdroid/d in world)
					if(d.owner == usr)
						if(!d.RecentVerbsCheck("Blasting",9,1))
							RecentVerbs["Blasting"]=world.timeofday
							var/obj/blast/A = new
							A.loc=locate(d.x,d.y,d.z)
							A.icon='Blasts.dmi'
							A.icon_state="Bullet"
							A.owner = usr
							A.density=1
							A.firepower=65
							walk(A,d.dir)
atom
	Click()
		..()
		for(var/mob/droid/Adroid/K in world)
			if(K.owner == usr.ckey)
				walk_to(K,src,1,2)
		for(var/mob/droid/bdroid/K in world)
			if(K.owner == usr.ckey)
				walk_to(K,src,1,2)
turf
	Click()
		..()
		for(var/mob/droid/Adroid/K in world)
			if(K.owner == usr.ckey)
				walk_to(K,src,1,2)
		for(var/mob/droid/bdroid/K in world)
			if(K.owner == usr.ckey)
				walk_to(K,src,1,2)
mob/droid
	Adroid
		name = "Astromech Droid"
		icon = '(NPC)AstromechDroid(imcomplete).dmi'
		icon_state = "0%"
		density = 1
		layer = 30
		Move()
			..()
			for(var/mob/M in oview(0))
				if(istype(M,/mob/droid)) return
				if(M.ckey == src.owner) return
mob
	Bump(A)
		if(ismob(A))
			src.move=0
			sleep(7)
			src.move=1
mob/droid
	bdroid
		name = "Battle Droid"
		icon = 'Droid_Tan.dmi'
		density = 1
		layer = 30
		Move()
			..()
			for(var/mob/M in oview(0))
				if(istype(M,/mob/droid)) return
				if(M.ckey == src.owner) return

	Ko(mob/killer)
		killer<<"You destroyed the [src]."
		for(var/mob/M in world)
			if(M.ckey==src.owner)
				M.Droids-=src
		del(src)
mob
	Bump(A)
		if(ismob(A))
			src.move=0
			sleep(1)
			src.move=1
mob/proc/
	TakeCommonOre(var/CommonOreTake)
		Taking_Ore
			while(CommonOreTake)
				CommonOreTake--
				for(var/obj/items/Resources/Common_Ore/O in usr)
					del O;continue Taking_Ore
	TakeWiring(var/WiringTake)
		Taking_Wiring
			while(WiringTake)
				WiringTake--
				for(var/obj/items/Resources/Wiring/O in usr)
					del O;continue Taking_Wiring
	TakeAluminite(var/AluminiteTake)
		Taking_Aluminite
			while(AluminiteTake)
				AluminiteTake--
				for(var/obj/items/Resources/Aluminite/O in usr)
					del O;continue Taking_Aluminite
/*mob/create/verb/
	Create_Weapon()
		set category="Craft"
		if(usr.Dead) return
		var/Wiring
		var/CommonOre
		//var/Batteries
		//var/Aluminite
		for(var/obj/items/Resources/Wiring/O in usr)
			if(O) Wiring++
		//for(var/obj/items/Resources/Battery/O in usr)
			//if(O) Batteries++
		for(var/obj/items/Resources/Common_Ore/O in usr)
			if(O) CommonOre++
		//for(var/obj/items/Resources/Aluminite/O in usr)
			//if(O) Aluminite++
		switch(input("Would you like to make a weapon?") in list ("Yes","No"))
			if("Yes")
				switch(input("What weapon do you want to make?") in list ("Blaster","Blaster Rifle","Vibro Blade","Lightsaber Hilt","Lightsaber Staff Hilt"))
					if("Vibro Blade")
						if(CommonOre<4)
							usr<<"Need 4 Common Ore"
							return
						TakeCommonOre(4)
						if(prob(45)) new/obj/items/Clothing/Sword(usr)
						else
							usr<<"You failed to create a vibro blade."
							return
					if("Blaster")
						if(CommonOre<3)
							usr<<"Need 3 Common Ore"
							return
						if(Wiring<3)
							usr<<"You need 3 wires."
							return
						TakeCommonOre(3)
						TakeWiring(3)
						if(prob(45)) new/obj/items/Guns/Blaster_Pistol(usr)
						else
							usr<<"You failed to create a blaster."
							return
					if("Blaster Rifle")
						if(CommonOre<10)
							usr<<"Need 10 Common Ore"
							return
						if(Wiring<7)
							usr<<"You need 7 wires."
							return
						TakeCommonOre(10)
						TakeWiring(7)
						if(prob(45)) new/obj/items/Guns/Blaster_Rifle(usr)
						else
							usr<<"You failed to create a blaster rifle."
							return
					if("Lightsaber Hilt")
						if(CommonOre<15)
							usr<<"Need 15 Common Ore"
							return
						if(Wiring<10)
							usr<<"You need 10 wires."
							return
						TakeCommonOre(15)
						TakeWiring(10)
						if(prob(80)) new/obj/items/Saber/Lightsaber_Hilt(usr)
						else
							usr<<"You failed to create a lightsaber hilt."
							return
					if("Lightsaber Staff Hilt")
						if(CommonOre<20)
							usr<<"Need 20 Common Ore"
							return
						if(Wiring<10)
							usr<<"You need 10 wires."
							return
						TakeCommonOre(20)
						TakeWiring(10)
						if(prob(80)) new/obj/items/Saber/Lightsaber_Staff_Hilt(usr)
						else
							usr<<"You failed to create a lightsaber staff hilt."
							return
	Create_Droid()
		set category="Craft"
		if(usr.Dead) return
		if(Droids.len>2)
			usr<<"You already have too many droids."
			return
		var/Wiring
		var/CommonOre
		//var/Batteries
		var/Aluminite
		for(var/obj/items/Resources/Wiring/O in usr)
			if(O) Wiring++
		//for(var/obj/items/Resources/Battery/O in usr)
			//if(O) Batteries++
		for(var/obj/items/Resources/Common_Ore/O in usr)
			if(O) CommonOre++
		for(var/obj/items/Resources/Aluminite/O in usr)
			if(O) Aluminite++
		switch(input("What kind of droid do you want to make?") in list ("Astromech Droid","Battle Droid"))
			if("Astromech Droid")
				var/color=input("What color droid do you want to make?") in list ("Blue","Green","Red")
				if(CommonOre<5)
					usr<<"Need 5 common ore"
					return
				if(Wiring<8)
					usr<<"You need 8 wires."
					return
				if(!Aluminite)
					usr<<"You need 1 Aluminite Ore"
					return
				TakeCommonOre(5)
				TakeWiring(8)
				TakeAluminite(1)
				sleep(10)
				var/mob/A = new/mob/droid/Adroid(usr.loc)
				A:move=0
				A:loc=usr.loc
				usr.move=0
				sleep(5)
				var/list/Icons=list(5,15,25,45,65,85,100)
				while(A.icon_state!="100%")
					sleep(20)
					icon_state="[Icons[1]]%"
					Icons-=Icons[1]
				if(color=="Blue") A:icon='(NPC)astromechdroid(blue).dmi'
				if(color=="Green") A:icon='(NPC)astromechdroid(green).dmi'
				if(color=="Red") A:icon='(NPC)astromechdroid(red).dmi'
				A:icon_state=""
				A:owner=usr.ckey
				A:move=1
				usr.verbs+=typesof(/mob/droid/verb)
				usr.Droids+=src
				usr.move=1
		if("Battle Droid")
			var/color=input("What color droid do you want to make?") in list ("Tan","Silver","Orange")
			if(CommonOre<8)
				usr<<"Need 8 Common Ore"
				return
			if(Wiring<8)
				usr<<"You need 8 wires."
				return
			if(Aluminite<8)
				usr<<"You need 1 Aluminite."
				return
			TakeCommonOre(8)
			TakeWiring(8)
			TakeAluminite(1)
			var/mob/droid/A = new/mob/droid/bdroid
			if(color=="Tan") A.icon='Droid_Tan.dmi'
			if(color=="Silver") A.icon='Droid_Silver.dmi'
			if(color=="Orange") A.icon='Droid_Orange.dmi'
			usr.verbs+=typesof(/mob/droid/verb)
			A:loc=usr.loc
			A:owner=usr.ckey
			usr.Droids+=src*/
