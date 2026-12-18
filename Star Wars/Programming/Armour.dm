mob/var/Armour = 1
mob/var/list/PlayerLog=list()
obj/items/Armour
	var/Defend = 5
	var/Helmet = 0
	Verbs=1
	drop()
		set src in usr.contents
		if(usr.Dead) return
		if(!src.worn)
			src.Move(usr.loc)
	Mandalorian
		Justice
			icon='Mandalorian_Black.dmi'
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 50
						usr.MaxArmourH += 50
						usr.overlays += src.icon
					else
						src.worn = 0
						usr.Armour=0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
		Reliability
			icon='Mandalorian_Blue.dmi'
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 50
						usr.MaxArmourH += 50
						usr.overlays += src.icon
					else
						src.worn = 0
						usr.Armour=0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
		Duty
			icon='Mandalorian_Green.dmi'
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 50
						usr.MaxArmourH += 50
						usr.overlays += src.icon
					else
						src.worn = 0
						usr.Armour=0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
		Honour
			icon='Mandalorian_Red.dmi'
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 50
						usr.MaxArmourH += 50
						usr.overlays += src.icon
					else
						src.worn = 0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
		Mourning
			icon='Mandalorian_Silver.dmi'
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 50
						usr.MaxArmourH += 50
						usr.overlays += src.icon
					else
						src.worn = 0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
		Vengeance
			icon='Mandalorian_Yellow.dmi'
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 50
						usr.MaxArmourH += 50
						usr.overlays += src.icon
					else
						src.worn = 0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
	Basic
		Yellow
			icon='ArmourYellow.dmi'
			Defend = 3
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 20
						usr.MaxArmourH += 20
						usr.overlays += src.icon
					else
						src.worn = 0
						usr.Armour=0
						if(src.Helmet)
							usr.overlays -= 'helmetYellow.dmi'
							src.Helmet=0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
			verb
				Helmet()
					if(usr.Dead) return
					if(src in usr.contents)
						if(src.worn&&usr.Armour)
							if(!src.Helmet)
								usr.overlays += 'helmetYellow.dmi'
								src.Helmet=1
							else
								usr.overlays -= 'helmetYellow.dmi'
								src.Helmet=0

		Blue
			icon='Armour.dmi'
			Defend = 3
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 20
						usr.MaxArmourH += 20
					else
						src.worn = 0
						usr.Armour=0
						if(src.Helmet)
							usr.overlays -= 'helmetYellow.dmi'
							src.Helmet=0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
			verb
				Helmet()
					if(usr.Dead) return
					if(src in usr.contents)
						if(src.worn&&usr.Armour)
							if(!src.Helmet)
								usr.overlays += 'helmet.dmi'
								src.Helmet=1
							else
								usr.overlays -= 'helmet.dmi'
								src.Helmet=0
		Green
			icon='ArmourGreen.dmi'
			Defend = 3
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 20
						usr.MaxArmourH += 20
						usr.overlays += src.icon
					else
						src.worn = 0
						usr.Armour=0
						if(src.Helmet)
							usr.overlays -= 'helmetYellow.dmi'
							src.Helmet=0
						usr.ArmourH = 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
			verb
				Helmet()
					if(usr.Dead) return
					if(src in usr.contents)
						if(src.worn&&usr.Armour)
							if(!src.Helmet)
								usr.overlays += 'helmetGreen.dmi'
								src.Helmet=1
							else
								usr.overlays -= 'helmetGreen.dmi'
								src.Helmet=0
		Red
			icon='ArmourRed.dmi'
			Defend = 3
			Click()
				if(usr.Dead) return
				if(src in usr.contents)
					if(!src.worn)
						src.worn = 1
						usr.Armour=1
						usr.ArmourH += 20
						usr.MaxArmourH += 20
						usr.overlays += src.icon
					else
						src.worn = 0
						if(src.Helmet)
							usr.overlays -= 'helmetYellow.dmi'
							src.Helmet=0
						usr.ArmourH += 0
						usr.MaxArmourH = 0
						usr.overlays -= src.icon
			verb
				Helmet()
					if(usr.Dead) return
					if(src in usr.contents)
						if(src.worn&&usr.Armour)
							if(!src.Helmet)
								usr.overlays += 'helmetRed.dmi'
								src.Helmet=1
							else
								usr.overlays -= 'helmetRed.dmi'
								src.Helmet=0