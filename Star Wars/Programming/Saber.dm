mob/var/tmp/obj/RightHand
mob/var/tmp/obj/LeftHand
mob/var/tmp/ActiveHand="RightHand"
obj
	var/lastx
	var/lasty
	var/lastz
mob/proc/
	GetRightHand()
		if(!isnull(RightHand)&&RightHand.type) return RightHand.type
		else return "nothing"
	GetLeftHand()
		if(!isnull(LeftHand)&&LeftHand.type) return LeftHand.type
		else return "nothing"
mob/var/Saber = 0
mob/var/ran = 0
obj/items/Saber
	var/Crystal = ""
	var/tmp/Active = 0
	Verbs=1
	verb/Flash()
		range() << "<center><font color=[src.Crystal]>[usr] flashes his [src.name]. [desc]</font></center>"
	drop()
		set src in usr.contents
		if(usr.Dead) return
		if(!src.Active)
			src.Move(usr.loc)
	Lightsaber_Hilt
		icon='Saber.dmi'
		icon_state="Qui-Gon"
		name = "Lightsaber"
		desc = "This weapon deals 65 damage. It cannot be reduced below 30 damage."
		verb
			Activate()
				if(!usr.ForceSensitive)
					usr<<"You cannot use such a weapon with your level of skill."
					return
				if(usr.Dead) return
				if(!src.Crystal)
					var/list/Crystals=list()
					for(var/obj/items/Crystals/A in usr)
						if(A) Crystals+=A
					if(!Crystals.len)
						alert("This lightsaber hilt does not have a crystal.")
						return
					if(alert("This lightsaber does not have a crystal, would you like to add one?","Crystals","Yes","No")=="Yes")
						var/obj/CrystalAdd=input("Which crystal would you like to add to the hilt?","Add Crystal") in Crystals
						if(CrystalAdd)
							usr<<"You add the [CrystalAdd] crystal to the hilt's power supply."
							src.Crystal=CrystalAdd.name
							del(CrystalAdd)
				if(!src.Active)
					var/icon/I
					//if(usr.Saber)
					//	return
					if(!src.Crystal)
						return
					if(src.Crystal=="Blue")
						I=new('Saber_Blue.dmi')
					if(src.Crystal=="Green")
						I=new('Saber_Green.dmi')
					if(src.Crystal=="Yellow")
						I=new('Saber_Yellow.dmi')
					if(src.Crystal=="Purple")
						I=new('Saber_Purple.dmi')
					if(src.Crystal=="Red")
						I=new('Saber_Red.dmi')
					if(src.Crystal=="Silver")
						I=new('Saber_Silver.dmi')
					if(src.Crystal=="Maho")
						I=new('mahosaber1.dmi')
					if(src.Crystal=="Black")
						I=new('Saber_Black.dmi')
					if(usr.ActiveHand=="RightHand"&&!usr.RightHand&&usr.LeftHand!=src)
						view() << "<font color = white>(*<font color=[src.Crystal]>[usr] activates their lightsaber! <font color = white>*)"
						for(var/mob/M in hearers())
							if(M.Sounds&&M.client)
								M <<'saber.wav'
						src.status="Equipped"
						src.Active=1
						usr.RightHand=src
						usr.overlays+=I
						return
					if(usr.ActiveHand=="LeftHand"&&!usr.LeftHand&&usr.RightHand!=src)
						view() << "<font color = white>(*<font color=[src.Crystal]>[usr] activates their lightsaber! <font color = white>*)"
						for(var/mob/M in hearers())
							if(M.Sounds&&M.client)
								M <<'saber.wav'
						src.status="Equipped"
						src.Active=1
						usr.LeftHand=src
						I.Flip(EAST)
						usr.overlays+=I
						return
				else
					var/icon/I
					if(src.Crystal=="Blue")
						I=new('Saber_Blue.dmi')
					if(src.Crystal=="Green")
						I=new('Saber_Green.dmi')
					if(src.Crystal=="Yellow")
						I=new('Saber_Yellow.dmi')
					if(src.Crystal=="Purple")
						I=new('Saber_Purple.dmi')
					if(src.Crystal=="Red")
						I=new('Saber_Red.dmi')
					if(src.Crystal=="Silver")
						I=new('Saber_Silver.dmi')
					if(src.Crystal=="Maho")
						I=new('mahosaber1.dmi')
					if(src.Crystal=="Black")
						I=new('Saber_Black.dmi')
					if(usr.ActiveHand=="RightHand"&&usr.RightHand==src)
						src.Active=0
						usr.overlays-=I
						view() << "<font color = white>(*<font color=[src.Crystal]>[usr] deactivates their lightsaber! <font color = white>*)"
						usr.RightHand=null
						src.status=null
						for(var/mob/M in hearers())
							if(M.Sounds&&M.client)
								M<<'saberoff.wav'
					if(usr.ActiveHand=="LeftHand"&&usr.LeftHand==src)
						src.Active=0
						I.Flip(EAST)
						usr.overlays-=I
						view() << "<font color = white>(*<font color=[src.Crystal]>[usr] deactivates their lightsaber! <font color = white>*)"
						src.status=null
						usr.LeftHand=null
						for(var/mob/M in hearers())
							if(M.Sounds&&M.client)
								M<<'saberoff.wav'


	Lightsaber_Staff_Hilt
		icon='Saber.dmi'
		icon_state="Staff"
		desc = "This weapon deals 65 damage. It cannot be reduced below 30 damage."
		verb
			Activate()
				if(!usr.ForceSensitive)
					usr<<"You cannot use such a weapon with your level of skill."
					return
				if(usr.Dead) return
				if(!src.Crystal)
					var/list/Crystals=list()
					for(var/obj/items/Crystals/A in usr)
						if(A) Crystals+=A
					if(!Crystals.len)
						alert("This lightsaber hilt does not have a crystal.")
						return
					if(alert("This lightsaber does not have a crystal, would you like to add one?","Crystals","Yes","No")=="Yes")
						var/obj/CrystalAdd=input("Which crystal would you like to add to the hilt?","Add Crystal") in Crystals
						if(CrystalAdd)
							usr<<"You add the [CrystalAdd] to the hilt's power supply."
							src.Crystal=CrystalAdd.name
							del(CrystalAdd)
				if(!src.Active)
					var/icon/I
					//if(usr.Saber)
					//	return
					if(src.Crystal=="")
						return
					if(src.Crystal=="Blue")
						I=new('DblSaber_Blue.dmi')
					if(src.Crystal=="Green")
						I=new('DblSaber_Green.dmi')
					if(src.Crystal=="Yellow")
						I=new('DblSaber_Yellow.dmi')
					if(src.Crystal=="Purple")
						I=new('DblSaber_Purple.dmi')
					if(src.Crystal=="Red")
						I=new('DblSaber_Red.dmi')
					if(src.Crystal=="Silver")
						I=new('DblSaber_Silver.dmi')
					if(src.Crystal=="Black")
						I=new('DblSaber_Black.dmi')
					if(usr.ActiveHand=="RightHand"&&!usr.RightHand&&!usr.LeftHand&&usr.LeftHand!=src)
						view() << "<font color = white>(*<font color=[src.Crystal]>[usr] activates their lightsaber! <font color = white>*)"
						src.Active=1
						usr.RightHand=src
						usr.LeftHand=src
						usr.overlays+=I
						src.status="Equipped"
						for(var/mob/M in hearers())
							if(M.Sounds&&M.client)
								M<<'saber.wav'
					if(usr.ActiveHand=="LeftHand"&&!usr.LeftHand&&usr.RightHand!=src&&!usr.RightHand)
						view() << "<font color = white>(*<font color=[src.Crystal]>[usr] activates their lightsaber! <font color = white>*)"
						src.Active=1
						usr.RightHand=src
						usr.LeftHand=src
						I.Flip(EAST)
						usr.overlays+=I
						src.status="Equipped"
						for(var/mob/M in hearers())
							if(M.Sounds&&M.client)
								M<<'saber.wav'
				else
					var/icon/I
					if(src.Crystal=="Blue")
						I=new('DblSaber_Blue.dmi')
					if(src.Crystal=="Green")
						I=new('DblSaber_Green.dmi')
					if(src.Crystal=="Yellow")
						I=new('DblSaber_Yellow.dmi')
					if(src.Crystal=="Purple")
						I=new('DblSaber_Purple.dmi')
					if(src.Crystal=="Red")
						I=new('DblSaber_Red.dmi')
					if(src.Crystal=="Silver")
						I=new('DblSaber_Silver.dmi')
					if(src.Crystal=="Black")
						I=new('DblSaber_Black.dmi')
					if(usr.ActiveHand=="RightHand"&&usr.RightHand==src&&usr.LeftHand==src)
						src.Active=0
						usr.overlays-=I
						view() << "<font color = white>(*<font color=[src.Crystal]>[usr] deactivates their lightsaber! <font color = white>*)"
						usr.RightHand=null
						usr.LeftHand=null
						src.status=null
						for(var/mob/M in hearers())
							if(M.Sounds&&M.client)
								M<<'saberoff.wav'
					if(usr.ActiveHand=="LeftHand"&&usr.LeftHand==src&&usr.RightHand==src)
						src.Active=0
						I.Flip(EAST)
						usr.overlays-=I
						view() << "<font color = white>(*<font color=[src.Crystal]>[usr] deactivates their lightsaber! <font color = white>*)"
						usr.LeftHand=null
						usr.RightHand=null
						src.status=null
						for(var/mob/M in hearers())
							if(M.Sounds&&M.client)
								M<<'saberoff.wav'