obj/items/Crystals
	icon='Crystals.dmi'
	Verbs=1
	Blue
		icon_state="blue"
	Green
		icon_state="green"
	Red
		icon_state="red"
	Purple
		icon_state="purple"
	Yellow
		icon_state="yellow"
	Silver
		icon_state="silver"
	Maho
		icon_state="maho"
	Black
		icon_state="black"
	White
		icon_state="white"
	Pink
		icon_state="pink"
	Cyan
		icon_state="cyan"
	Teal
		icon_state="teal"
	Artusian
		icon_state="green"
	Cyrus
		icon_state="cyrus"
	Kaiburr
		icon_state="kaiburr"
	Sigil
		icon_state="sigil"
	Sunriders_Destiny
		icon_state="srd"
	Banes_Heart
		icon_state="bh"
	Ankarres_Sapphire
		icon_state="as"
	Lorrdian
		icon_state="l"
	Pearl
		icon_state="pearl"
obj/items/Resources
	Verbs=1
	icon='Metal.dmi'
	icon_state="Ore"
	Common_Ore
	Terilian
	Hfredium
	Hibridium
	Aluminite
	Wiring
		icon='Metal.dmi'
		icon_state="Wire"
	Battery
		icon='Metal.dmi'
		icon_state="Battery"


obj/Mine
	icon='Crystals.dmi'
	name="Vein"
	Blue1
		icon_state="blue1"
		density=1
		Type="Blue"

	Blue2
		icon_state="blue2"
		density=1
		Type="Blue"

	Green1
		icon_state="green1"
		density=1
		Type="Green"

	Green2
		icon_state="green2"
		density=1
		Type="Green"

	Red1
		icon_state="red1"
		density=1
		Type="Red"

	Red2
		icon_state="red2"
		density=1
		Type="Red"

	Purple1
		icon_state="purple1"
		density=1
		Type="Purple"

	Purple2
		icon_state="purple2"
		density=1
		Type="Purple"
	Cyan1
		icon_state="cyan1"
		density=1
		Type="Cyan"

	Cyan2
		icon_state="cyan2"
		density=1
		Type="Cyan"

	Teal1
		icon_state="teal1"
		density=1
		Type="Teal"

	Teal2
		icon_state="teal2"
		density=1
		Type="Teal"
	Yellow1
		icon_state="yellow1"
		density=1
		Type="Yellow"

	Yellow2
		icon_state="yellow2"
		density=1
		Type="Yellow"
	Black1
		icon_state="black1"
		density=1
		Type="Black"

	Black2
		icon_state="black2"
		density=1
		Type="Black"
	White1
		icon_state="white1"
		density=1
		Type="White"

	White2
		icon_state="white2"
		density=1
		Type="White"
	Pink1
		icon_state="pink1"
		density=1
		Type="Pink"

	Pink2
		icon_state="pink2"
		density=1
		Type="Pink"
	Silver1
		icon_state="silver1"
		density=1
		Type="Silver"

	Silver2
		icon_state="silver2"
		density=1
		Type="Silver"

	Metal_Pile
		icon_state="Metal"
		density=1
		Type="Metal Pile"

obj/items/Mining_Tool
	icon='crystals.dmi'
	icon_state="Mine"
	Verbs=1
	verb
		Mine()
			set category = "Skills"
			set src in usr
			if(usr.Dead) return
			var/random
			for(var/obj/Mine/O in get_step(usr,usr.dir))
				if(O.Type=="Metal"||O.Type=="Metal Pile")
					random=rand(1,40)
					if(random>=22&&usr.Occ=="Worker")
						if(prob(60))
							usr <<"You chipped off some common ore"
							new/obj/items/Resources/Common_Ore(usr)
						else
							usr <<"You chipped off some aluminite"
							new/obj/items/Resources/Aluminite(usr)
					if(random<=5)
						if(prob(60))
							usr <<"You chipped off some common ore"
							new/obj/items/Resources/Common_Ore(usr)
						else
							usr<<"You chipped off some aluminite."
							new/obj/items/Resources/Aluminite(usr)
				else
					if(O.Type=="Blue")
						random=rand(1,40)
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Blue

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Blue

							usr <<"You gained a Crystal and peices of it"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Red")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Red

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Red

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Yellow")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Yellow

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Yellow

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Green")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Green

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Green

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Purple")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Purple

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Purple

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Pink")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Pink

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Pink

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Cyan")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Cyan

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Cyan

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="White")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/White

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/White

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Teal")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Teal

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Teal

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Silver")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Silver

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Silver

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"
					if(O.Type=="Black")
						random=rand(1,40)
						if(random>=22&&usr.Occ=="Worker")
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						if(random<=11&&usr.Occ=="Worker")
							sleep(12)
							usr.contents += new/obj/items/Crystals/Black

							usr <<"You gained a Crystal and peices of it"
						if(random==2)
							sleep(12)
							usr.contents += new/obj/items/Crystals/Black

							usr <<"You gained a Crystal and peices of it"
						if(random==25||random==20||random==12)
							sleep(12)

							usr <<"You gained a few peices of a crystal"
						else
							usr <<"You failed to gather a useable amount"


