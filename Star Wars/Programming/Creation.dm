var/Sith = 0
var/Miraluka = 0
var/Chiss = 0
var/Forcesensitive = 0
var/list/Moderator=list()
proc/uppercase(var/string, var/pos=1)
	if(!string || !pos) return
	return uppertext(copytext(string, pos, pos+1))+copytext(string, pos+1)
turf/Creation/Buttons
	layer = 4
	Start
		icon='button.dmi'
		Click()
			switch(input("Welcome to The Outer Rim \n What would you like to do?") in list ("Create a new character","Continue an existing character"))
				if("Create a new character")
					if(fexists("Save/[usr.ckey].sav"))
						switch(input("Are you sure? Doing this will delete your previous character!") in list ("Yes","Cancel"))
							if("Yes")
								usr.loc = locate(8,26,1)
							else
								return
					else
						usr.loc = locate(8,26,1)
				if("Continue an existing character")
					usr.Load()
	Name
		layer = 4
		density=1
		icon='Creation.dmi'
		icon_state="n"
		Click()
			var/ck = uppercase(usr.ckey, 1)
			usr.name=null
			while(!usr.name && usr.client)
				usr.name = input(usr, "Please create a name for your character. (Remember this is a RP game)", "Name", ck) as text
				if(!usr.client) return
				var/leng = length(usr.name)
				if((leng>20) || (leng<3))
					usr << "The name must be between 3 and 20 characters."
					usr.name = null
					continue
				if(uppertext(usr.name) == usr.name)
					usr << "Your name may not consist entirely of capital letters."
					usr.name = null
					continue
			usr.name = uppercase(html_encode(usr.name), 1)

	Race
		layer = 4
		density=1
		icon='Creation.dmi'
		icon_state="r"
		Click()
			usr.icon=null
			usr.overlays -= usr.Hair
			usr.Hair=null
			usr.overlays -= 'ZabrakHorns.dmi'
			usr.overlays -= 'Eyes_Arkanian.dmi'
			usr.ForceSensitive=0
			var/list/A=new/list
			var/random
			A.Add("Arkanian")
			A.Add("Bith")
			if(Chiss||Admins.Find(usr.ckey)||Moderator.Find(usr.ckey))
				random=rand(1,100)
				if(random==1||Admins.Find(usr.ckey)||Moderator.Find(usr.ckey))
					A.Add("Chiss")
			A.Add("Human")
			A.Add("Kel Dor")
			if(Miraluka||Admins.Find(usr.ckey)||Moderator.Find(usr.ckey))
				random=rand(1,100)
				if(random==1||Admins.Find(usr.ckey)||Moderator.Find(usr.ckey))
					A.Add("Miraluka")
			A.Add("Nautolan")
			A.Add("Rodian")
			if(Sith||Admins.Find(usr.ckey)||Moderator.Find(usr.ckey))
				random=rand(1,100)
				if(random==1||Admins.Find(usr.ckey)||Moderator.Find(usr.ckey))
					A.Add("Sith")
			A.Add("Twi'lek")
			A.Add("Droid")
			A.Add("Wookie")
			A.Add("Zabrak")
			switch(input("Please choose which race you wish to be") in A)
				if("Arkanian")
					usr.Race="Arkanian"
					usr.MaxHealth = 80
					usr.MaxForce = 120
					usr.Stam = 15

					usr.Strength = 15
					usr.Speed = 20
					usr.Reflex = 20
					usr.Defence = 10
					usr.Percision = 20
					usr.Intel = 25
					usr.Fortitude = 25

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam
					usr.overlays += 'Eyes_Arkanian.dmi'

				if("Bith")
					usr.Race="Bith"

					usr.MaxHealth = 70
					usr.MaxForce = 120
					usr.Stam = 20

					usr.Strength = 15
					usr.Speed = 15
					usr.Reflex = 30
					usr.Defence = 10
					usr.Percision = 30
					usr.Intel = 25
					usr.Fortitude = 15

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

				if("Chiss")
					usr.Race="Chiss"

					usr.MaxHealth = 100
					usr.MaxForce = 140
					usr.Stam = 20

					usr.Strength = 10
					usr.Speed = 15
					usr.Reflex = 20
					usr.Defence = 15
					usr.Percision = 20
					usr.Intel = 30
					usr.Fortitude = 30

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam
					usr.ForceSensitive = 1

				if("Human")
					usr.Race="Human"

					usr.MaxHealth = 100
					usr.MaxForce = 100
					usr.Stam = 10

					usr.Strength = 15
					usr.Speed = 15
					usr.Reflex = 10
					usr.Defence = 15
					usr.Percision = 10
					usr.Intel = 10
					usr.Fortitude = 15

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

				if("Droid")
					usr.Race="Droid"

					usr.MaxHealth = 160
					usr.MaxForce = 0
					usr.Stam = 40

					usr.Strength = 30
					usr.Speed = 30
					usr.Reflex = 30
					usr.Defence = 30
					usr.Percision = 30
					usr.Intel = 0
					usr.Fortitude = 0

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

				if("Kel Dor")
					usr.Race="Kel Dor"

					usr.MaxHealth = 120
					usr.MaxForce = 80
					usr.Stam = 20

					usr.Strength = 25
					usr.Speed = 20
					usr.Reflex = 15
					usr.Defence = 15
					usr.Percision = 25
					usr.Intel = 20
					usr.Fortitude = 10

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

				if("Miraluka")
					usr.Race="Miraluka"
					usr.MaxHealth = 70
					usr.MaxForce = 150
					usr.Stam = 20

					usr.Strength = 10
					usr.Speed = 30
					usr.Reflex = 30
					usr.Defence = 10
					usr.Percision = 20
					usr.Intel = 20
					usr.Fortitude = 40

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam
					usr.ForceSensitive=1

				if("Nautolan")
					usr.Race="Nautolan"

					usr.MaxHealth = 90
					usr.MaxForce = 110
					usr.Stam = 20

					usr.Strength = 15
					usr.Speed = 20
					usr.Reflex = 25
					usr.Defence = 10
					usr.Percision = 25
					usr.Intel = 10
					usr.Fortitude = 25

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

				if("Rodian")
					usr.Race="Rodian"
					usr.MaxHealth = 70
					usr.MaxForce = 100
					usr.Stam = 30

					usr.Strength = 15
					usr.Speed = 30
					usr.Reflex = 20
					usr.Defence = 10
					usr.Percision = 30
					usr.Intel = 15
					usr.Fortitude = 30

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

				if("Sith")
					usr.Race="Sith"

					usr.MaxHealth = 100
					usr.MaxForce = 100
					usr.Stam = 20

					usr.Strength = 35
					usr.Speed = 25
					usr.Reflex = 10
					usr.Defence = 25
					usr.Percision = 25
					usr.Intel = 40
					usr.Fortitude = 20

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

					usr.ForceSensitive=1

				if("Twi'lek")
					usr.Race="Twi'lek"

					usr.MaxHealth = 70
					usr.MaxForce = 100
					usr.Stam = 40

					usr.Strength = 10
					usr.Speed = 30
					usr.Reflex = 30
					usr.Defence = 10
					usr.Percision = 20
					usr.Intel = 20
					usr.Fortitude = 20

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

				if("Wookie")
					usr.Race="Wookie"

					usr.MaxHealth = 140
					usr.MaxForce = 50
					usr.Stam = 20

					usr.Strength = 40
					usr.Speed = 20
					usr.Reflex = 10
					usr.Defence = 30
					usr.Percision = 20
					usr.Intel = 10
					usr.Fortitude = 10

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam

				if("Zabrak")
					usr.Race="Zabrak"

					usr.MaxHealth = 130
					usr.MaxForce = 70
					usr.Stam = 25

					usr.Strength = 15
					usr.Speed = 10
					usr.Reflex = 10
					usr.Defence = 40
					usr.Percision = 20
					usr.Intel = 15
					usr.Fortitude = 15

					usr.Force = usr.MaxForce
					usr.Health = usr.MaxForce
					usr.Stamina = usr.Stam
					usr.overlays += 'ZabrakHorns.dmi'


	Skin
		layer = 4
		density=1
		icon='Creation.dmi'
		icon_state="s"
		Click()
			switch(input("Please choose your characters gender") in list ("Male","Female"))
				if("Male")
					if(usr.Race=="Droid")
						switch(input("Please choose your characters skin tone") in list ("Green","Silver","Tan","Orange"))
							if("Green")
								usr.icon='Droid_Green.dmi'
								usr.oicon='Droid_Green.dmi'

							if("Silver")
								usr.icon='Droid_Silver.dmi'
								usr.icon='Droid_Silver.dmi'

							if("Tan")
								usr.icon='Droid_Tan.dmi'
								usr.oicon='Droid_Tan.dmi'

							if("Orange")
								usr.icon='Droid_Orange.dmi'
								usr.oicon='Droid_Orange.dmi'
					if(usr.Race=="Twi'lek")
						switch(input("Please choose your characters skin tone") in list ("Blue","Green","Grey","Red","Tan","Yellow"))
							if("Blue")
								usr.icon='Base_TwilekBlue.dmi'
								usr.oicon='Base_TwilekBlue.dmi'

							if("Green")
								usr.icon='Base_TwilekGreen.dmi'
								usr.icon='Base_TwilekGreen.dmi'

							if("Grey")
								usr.icon='Base_TwilekGrey.dmi'
								usr.oicon='Base_TwilekGrey.dmi'

							if("Red")
								usr.icon='Base_TwilekRed.dmi'
								usr.oicon='Base_TwilekRed.dmi'

							if("Tan")
								usr.icon='Base_TwilekTan.dmi'
								usr.oicon='Base_TwilekTan.dmi'

							if("Yellow")
								usr.icon='Base_TwilekYellow.dmi'
								usr.oicon='Base_TwilekYellow.dmi'

					if(usr.Race=="Human"|usr.Race=="Ubese"|usr.Race=="Zabrak"|usr.Race=="Miraluka"|usr.Race=="Sephi"|usr.Race=="Arkanian")
						switch(input("Please choose your characters skin tone") in list ("Black","Tan","White"))
							if("Black")
								usr.icon='Base_MaleBlack.dmi'
								usr.oicon='Base_MaleBlack.dmi'
							if("Tan")
								usr.icon='Base_MaleTan.dmi'
								usr.oicon='Base_MaleTan.dmi'
							if("White")
								usr.icon='Base_MaleWhite.dmi'
								usr.oicon='Base_MaleWhite.dmi'
					if(usr.Race=="Nagai")
						usr.icon='Base_MaleUmbaran.dmi'
						usr.oicon='Base_MaleUmbaran.dmi'

					if(usr.Race=="Bith")
						usr.icon='Base_MaleBith.dmi'
						usr.oicon='Base_MaleBith.dmi'

					if(usr.Race=="Devaronian")
						usr.icon='Base_MaleDevaronian.dmi'
						usr.oicon='Base_MaleDevaronian.dmi'

					if(usr.Race=="Chiss")
						usr.icon='Base_MaleChiss.dmi'
						usr.oicon='Base_MaleChiss.dmi'

					if(usr.Race=="Nautolan")
						usr.icon='Base_Nautolan.dmi'
						usr.oicon='Base_Nautolan.dmi'

					if(usr.Race=="Sith")
						usr.icon='Base_MaleSith.dmi'
						usr.oicon='Base_MaleSith.dmi'

					if(usr.Race=="Rodian")
						usr.icon='Base_Rodian.dmi'
						usr.oicon='Base_Rodian.dmi'

					if(usr.Race=="Kel Dor")
						usr.icon='Base_KelDor.dmi'
						usr.oicon='Base_KelDor.dmi'

					if(usr.Race=="Wookie")
						usr.icon='Base_Wookie.dmi'
						usr.oicon='Base_Wookie.dmi'




				if("Female")
					if(usr.Race=="Droid")
						switch(input("Please choose your characters skin tone") in list ("Green","Silver","Tan","Orange"))
							if("Green")
								usr.icon='Droid_Green.dmi'
								usr.oicon='Droid_Green.dmi'

							if("Silver")
								usr.icon='Droid_Silver.dmi'
								usr.icon='Droid_Silver.dmi'

							if("Tan")
								usr.icon='Droid_Tan.dmi'
								usr.oicon='Droid_Tan.dmi'

							if("Orange")
								usr.icon='Droid_Orange.dmi'
								usr.oicon='Droid_Orange.dmi'
					if(usr.Race=="Twi'lek")
						switch(input("Please choose your characters skin tone") in list ("Blue","Green","Grey","Red","Tan","Yellow"))
							if("Blue")
								usr.icon='Base_FemaleTwilekBlue.dmi'
								usr.oicon='Base_FemaleTwilekBlue.dmi'

							if("Green")
								usr.icon='Base_FemaleTwilekGreen.dmi'
								usr.icon='Base_FemaleTwilekGreen.dmi'

							if("Grey")
								usr.icon='Base_FemaleTwilekGrey.dmi'
								usr.oicon='Base_FemaleTwilekGrey.dmi'

							if("Red")
								usr.icon='Base_FemaleTwilekRed.dmi'
								usr.oicon='Base_FemaleTwilekRed.dmi'

							if("Tan")
								usr.icon='Base_FemaleTwilekTan.dmi'
								usr.oicon='Base_FemaleTwilekTan.dmi'

							if("Yellow")
								usr.icon='Base_FemaleTwilekYellow.dmi'
								usr.oicon='Base_FemaleTwilekYellow.dmi'

					if(usr.Race=="Human"|usr.Race=="Ubese"|usr.Race=="Zabrak"|usr.Race=="Miraluka"|usr.Race=="Sephi"|usr.Race=="Arkanian")
						switch(input("Please choose your characters skin tone") in list ("Black","Tan","White"))
							if("Black")
								usr.icon='Base_femaleBlack.dmi'
								usr.oicon='Base_femaleBlack.dmi'
							if("Tan")
								usr.icon='Base_femaleTan.dmi'
								usr.oicon='Base_femaleTan.dmi'
							if("White")
								usr.icon='Base_femaleWhite.dmi'
								usr.oicon='Base_femaleWhite.dmi'
					if(usr.Race=="Nagai")
						usr.icon='Base_femaleUmbaran.dmi'
						usr.oicon='Base_femaleUmbaran.dmi'

					if(usr.Race=="Bith")
						usr.icon='Base_FemaleBith.dmi'
						usr.oicon='Base_FemaleBith.dmi'

					if(usr.Race=="Chiss")
						usr.icon='Base_femaleChiss.dmi'
						usr.oicon='Base_femaleChiss.dmi'

					if(usr.Race=="Devaronian")
						usr.icon='Base_FemaleDevaronian.dmi'
						usr.oicon='Base_FemaleDevaronian.dmi'

					if(usr.Race=="Nautolan")
						usr.icon='Base_femaleNautolan.dmi'
						usr.oicon='Base_femaleNautolan.dmi'

					if(usr.Race=="Rodian")
						usr.icon='Base_FemaleRodian.dmi'
						usr.oicon='Base_FemaleRodian.dmi'

					if(usr.Race=="Sith")
						usr.icon='Base_femaleSith.dmi'
						usr.oicon='Base_femaleSith.dmi'

					if(usr.Race=="Wookie")
						usr.icon='Base_Wookie.dmi'
						usr.oicon='Base_Wookie.dmi'

					if(usr.Race=="Kel Dor")
						usr.icon='Base_KelDor.dmi'
						usr.oicon='Base_KelDor.dmi'

	Hair
		layer = 4
		density=1
		icon='Creation.dmi'
		icon_state="h"
		Click()
			usr.Hair()

	Occupation
		layer = 4
		density=1
		icon='Creation.dmi'
		icon_state="o"
		Occ1
			icon='Creation.dmi'
			icon_state="o1"
		Occ2
			icon='Creation.dmi'
			icon_state="o2"
		Click()
			var/list/A=new/list
			A.Add("Cyberneticist")
			A.Add("Demolitionist")
			A.Add("Medical Expert")
			A.Add("Smuggler")
			A.Add("None")
			if(Forcesensitive||Admins.Find(usr.ckey)||Moderator.Find(usr.ckey))
				if(prob(7)||Admins.Find(usr.ckey)||Moderator.Find(usr.ckey))
					A.Add("Force Sensitive")
			switch(input("Please choose your characters profession.") in A)
				if("Cyberneticist")
					usr.Occ = "Cyberneticist"
				if("Demolitionist")
					usr.Occ = "Demolitionist"
				if("Medical Expert")
					usr.Occ = "Medical Expert"
				if("Smuggler")
					usr.Occ = "Smuggler"
				if("Force Sensitive")
					usr.Occ = "Force Sensitive"
	Home
		layer = 4
		density=1
		icon='Creation.dmi'
		icon_state="ho"
		Click()
			switch(input("Please choose your home planet") in list ("Dantooine","Hoth","Korriban","Naboo","Tatooine","Space","Kashyyyk","Coruscant",))
				if("Dantooine")
					usr.Home = "Dantooine"
				if("Hoth")
					usr.Home = "Hoth"
				if("Korriban")
					usr.Home = "Korriban"
				if("Naboo")
					usr.Home = "Naboo"
				if("Tatooine")
					usr.Home = "Tatooine"
				if("Space")
					usr.Home = "Space"
				if("Kashyyyk")
					usr.Home = "Kashyyyk"
				if("Coruscant")
					usr.Home = "Coruscant"

	Begin
		layer = 4
		density=1
		icon='done.bmp'
		var/random
		Click()
			if(usr.Race==""|usr.Home==""|usr.Occ==""|usr.icon==null|usr.name==usr.ckey)
				return
			else
				world << "<font color=silver>Server Information: [usr] has begun their adventure!"
				text2file("Server Information: [usr] has begun their adventure!","Chatlog.txt")
				usr.AgeCheck()
				if(usr.Home=="Naboo")
					usr.loc = locate(223,226,1)
				if(usr.Home=="Dantooine")
					usr.loc = locate(223,226,1)
				if(usr.Home=="Hoth")
					usr.loc = locate(223,226,1)
				if(usr.Home=="Korriban")
					usr.loc = locate(223,226,1)
				if(usr.Home=="Tatooine")
					usr.loc = locate(223,226,1)
				if(usr.Home=="Space")
					usr.loc = locate(223,226,1)
				if(usr.Home=="Kashyyyk")
					usr.loc = locate(223,226,1)
				if(usr.Home=="Coruscant")
					usr.loc = locate(223,226,1)
				if(usr.Occ=="Smuggler")
					usr.contents += new/obj/perk/Smuggler
				usr.verbs+=typesof(/mob/verb/)
				usr.CheckAdmin()
				usr.can_progress=0
				usr.credit = rand(500,1000)
				winset(usr,"default.Tabs","Tabs=\"Character,Inventory,Browser,Tabs\"")
				usr.status = "Conscious"
				usr.Dest.Add("Naboo")
				usr.Dest.Add("Korriban")
				usr.Dest.Add("Hoth")
				usr.Dest.Add("Dantooine")
				usr.Dest.Add("Kashyyyk")
				usr.Dest.Add("Coruscant")
				usr.Dest.Add("Tatooine")
				usr.Dest.Add("Cancel")
				//winset(usr,"default.map","size=\"764x544\"")
				//spawn() usr.UpdateBars()
	//			spawn() usr.Update_Inventory()
				spawn() usr.UpdateProfession()
	//			spawn() usr.Live()