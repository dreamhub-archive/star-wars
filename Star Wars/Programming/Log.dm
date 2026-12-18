mob/Login()
	usr.verbs-=typesof(/mob/verb/)
	usr << "<font size = 2>Welcome to The Outer Rim!"
	usr.loc = locate(8,9,1)

mob/Logout()
	if(!ckey) del(src)
	if(loc in block(locate(1,1,1),locate(18,34,1)))
		world.log<<"[usr] did not meet proper params when logging out."
		del(src)
	text2file("Server Information: [name] has left us!","Chatlog.txt")
	var/savefile/F=new("Save/[ckey].sav")
	Restore_P()
	SaveChar()
	F["x"]<<src.x
	F["y"]<<src.y
	F["z"]<<src.z
	F["tverbs"]<<src.verbs
	sleep(2)
	Write(F)
	sleep(10)
	del src

mob/proc/
	Restore_P()
		for(var/obj/items/Saber/O in usr)
			var/icon/I=new('Saber_Red.dmi')
			if(istype(O,/obj/items/Saber/Lightsaber_Hilt))
				if(O.Crystal=="Blue")
					I=new('Saber_Blue.dmi')
				if(O.Crystal=="Green")
					I=new('Saber_Green.dmi')
				if(O.Crystal=="Yellow")
					I=new('Saber_Yellow.dmi')
				if(O.Crystal=="Purple")
					I=new('Saber_Purple.dmi')
				if(O.Crystal=="Red")
					I=new('Saber_Red.dmi')
				if(O.Crystal=="Silver")
					I=new('Saber_Silver.dmi')
				if(O.Crystal=="Maho")
					I=new('mahosaber1.dmi')
				if(O.Crystal=="Black")
					I=new('Saber_Black.dmi')
			if(istype(O,/obj/items/Saber/Lightsaber_Staff_Hilt))
				if(O.Crystal=="Blue")
					I=new('DblSaber_Blue.dmi')
				if(O.Crystal=="Green")
					I=new('DblSaber_Green.dmi')
				if(O.Crystal=="Yellow")
					I=new('DblSaber_Yellow.dmi')
				if(O.Crystal=="Purple")
					I=new('DblSaber_Purple.dmi')
				if(O.Crystal=="Red")
					I=new('DblSaber_Red.dmi')
				if(O.Crystal=="Silver")
					I=new('DblSaber_Silver.dmi')
				if(O.Crystal=="Black")
					I=new('DblSaber_Black.dmi')
			overlays-=I
			I.Flip(EAST)
			overlays-=I
			O.suffix=null
		for(var/obj/items/Guns/Sword/O in usr)
			var/icon/I=O.icon
			overlays-=I
			O.suffix=null

mob/proc
	Load()
		if(client)
			if(fexists("Save/[ckey].sav")) //var/savefile/F = new("[ckey].sav")
				Loadd()

				//var/savefile/F=new("Save/[src.ckey].sav")
				//Read(F)
				//sleep(2)
				//if(F["x"]&&F["y"]&&F["z"]) src.Move(locate(F["x"], F["y"], F["z"]))
				//else src.loc = locate(271,229,15)
				//if(!isnull(F["verbs"])) src.verbs.Add(F["verbs"])
				winset(usr,"default.Tabs","Tabs=\"Character,Inventory,Browser,Tabs\"")
				text2file("Server Information: [src] has joined us!","Chatlog.txt")
				//winset(src,"default.map","size=\"764x544\"")
				if(KO)
					icon_state="dead"
					UnKo()
				status = "Conscious"
				Droids=list()
				for(var/mob/droid/D in world) if(D.owner==ckey) Droids+=D
				if(!Droids.len) src.verbs-=typesof(/mob/droid/verb/)
				if(src.Dead)
					src.icon_state="ghost"
					src.overlays=null
					src.density=0
					src.Dead=1
					src.invisibility=5
					src.see_invisible=5
					src.move=1
					status = "Dead"
				spawn() AgeCheck()
				src.icon_state=""
				spawn() UpdateBars()
			//	spawn() Update_Inventory()
				spawn() UpdateProfession()
			//	spawn() Live()
				if(src.loc in block(locate(1,1,1),locate(18,34,1)))
					src.loc = locate(223,226,1)
				if(!src.loc||src.loc.type==/turf/Start/Space||src.loc.type==/turf/Space/Stars||src.loc.type==/turf/Start/Title1||src.loc.type==/turf)
					src.loc = locate(223,226,1)
			else
				alert("You do not have any characters on this server.")
				return