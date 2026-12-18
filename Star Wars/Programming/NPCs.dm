mob/var/deposited_credits=0
mob/NPC/proc/WearClothes()
	var/obj/A = new /obj/items/Clothing/Trousers
	A.icon += rgb(rand(0,100),rand(0,100),rand(0,100))
	src.overlays += A.icon
	var/obj/items/Clothing/Shoes/B = new
	B.icon += rgb(rand(0,100),rand(0,100),rand(0,100))
	src.overlays += B.icon
	var/random
	random=rand(1,2)
	if(random==1)
		var/obj/items/Clothing/Shirt/C = new(src)
		C.icon += rgb(rand(0,100),rand(0,100),rand(0,100))
		src.overlays += C.icon
	if(random==2)
		var/obj/items/Clothing/Vest/D = new(src)
		D.icon += rgb(rand(0,100),rand(0,100),rand(0,100))
		src.overlays += D.icon
	random=rand(1,3)
	if(random==2)
		var/obj/items/Clothing/Jacket/E = new(src)
		E.icon += rgb(rand(0,100),rand(0,100),rand(0,100))
		src.overlays += E.icon
mob/NPC
	Hair_Stylist
		attackable=0
		icon='Base_MaleBlack.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			src.WearClothes()
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			usr.Hair()
	Banker
		attackable=0
		icon='Base_MaleWhite.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			src.WearClothes()
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			usr<<"You currently have [usr.deposited_credits] credits in your account."
			switch(input("What would you like to do today?", "",text) in list("Nothing","Deposit","Withdraw"))
				if("Deposit")
					var/amount=input("How much would you like to deposit?") as num
					if(amount>usr.credit) alert("You cannot put in more money than you have.")
					else if(amount<1) alert("You must put atleast 1 credit in the bank.")
					else
						if(amount>usr.credit) amount=usr.credit
						alert("You have deposited [amount] credit in the bank.")
						usr.deposited_credits+=amount
						usr.credit-=amount
				if("Withdraw")
					var/amount=input("How much would you like to withdraw? You currently have [usr.deposited_credits] credits in your account.") as num
					if(amount>usr.deposited_credits) alert("You cannot take out more than you have in your account.")
					else if(amount<0) alert("You must atleast take out 1 credit.")
					else
						usr.deposited_credits-=amount
						usr.credit+=amount
	Junk_Dealer
		attackable=0
		icon='Base_MaleBlack.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			src.WearClothes()
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			switch(input("What would you like to purchase?") in list ("Datapad","Blaster","Blaster Rifle","Vibro Blade","Comlink","Cancel"))
				if("Comlink")
					if(usr.credit >=round(250/usr.Discount))
						usr.credit -= round(250/usr.Discount)
						var/obj/A = new/obj/items/Comlink
						usr.contents+=A
					else
						usr << "This costs [round(250/usr.Discount)] credits"
				if("Datapad")
					if(usr.credit >=round(100/usr.Discount))
						usr.credit -= round(100/usr.Discount)
						var/obj/A = new/obj/items/Datapad
						usr.contents+=A
					else
						usr << "This costs [round(100/usr.Discount)] credits"
				if("Blaster Pistol")
					if(usr.credit >=round(200/usr.Discount))
						usr.credit -= round(200/usr.Discount)
						var/obj/A = new/obj/items/Guns/Blaster_Pistol
						usr.contents+=A
					else
						usr << "This costs [round(200/usr.Discount)] credits"
				if("Blaster Rifle")
					if(usr.credit >=round(400/usr.Discount))
						usr.credit -= round(400/usr.Discount)
						var/obj/A = new/obj/items/Guns/Blaster_Rifle
						usr.contents+=A
					else
						usr << "This costs [round(400/usr.Discount)] credits"
				if("Mining Tools")
					if(usr.credit >=round(75/usr.Discount))
						usr.credit -= round(75/usr.Discount)
						var/obj/A = new/obj/items/Mining_Tool
						usr.contents+=A
					else
						usr << "This costs [round(75/usr.Discount)] credits"
				if("Locator")
					if(usr.credit >=round(25/usr.Discount))
						usr.credit -= round(25/usr.Discount)
						var/obj/A = new/obj/items/Clothing/Locator
						usr.contents+=A
					else
						usr << "This costs [round(25/usr.Discount)] credits"
				if("Battery")
					if(usr.credit >=round(25/usr.Discount))
						usr.credit -= round(25/usr.Discount)
						var/obj/A = new/obj/items/Resources/Battery
						usr.contents+=A
					else
						usr << "This costs [round(25/usr.Discount)] credits"
				if("Vibro Blade")
					if(usr.credit >=round(500/usr.Discount))
						usr.credit -= round(500/usr.Discount)
						var/obj/A = new/obj/items/Guns/Sword
						usr.contents+=A
					else
						usr << "This costs [round(500/usr.Discount)] credits"
				if("Wiring")
					if(usr.credit >=round(25/usr.Discount))
						usr.credit -= round(25/usr.Discount)
						var/obj/A = new/obj/items/Resources/Wiring
						usr.contents+=A
					else
						usr << "This costs [round(25/usr.Discount)] credits"
	Dark_Jedi_Clothier
		attackable=0
		icon='Base_FemaleWhite.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			overlays += 'Clothing_robeb.dmi'
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			switch(input("What would you like to purchase? \n(All clothes cost 25 credits)") in list ("Robe","Cloak","Cancel"))
				if("Robe")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(25/usr.Discount))
								usr.credit -= round(25/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Dark_Jedi_Robe
								usr.contents+=A
				if("Cloak")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(25/usr.Discount))
								usr.credit -= round(25/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Dark_Jedi_Cloak
								usr.contents+=A
				if("Cancel")
					return

	Jedi_Clothier
		attackable=0
		icon='Base_MaleTan.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			overlays += 'Clothing_robe.dmi'
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			switch(input("What would you like to purchase? \n(All clothes cost 25 credits)") in list ("Robe","Cloak","Cancel"))
				if("Robe")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(25/usr.Discount))
								usr.credit -= round(25/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Jedi_Robe
								usr.contents+=A
				if("Cloak")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(25/usr.Discount))
								usr.credit -= round(25/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Jedi_Cloak
								usr.contents+=A
				if("Cancel")
					return

/*	Ticket_Collector
		attackable=0
		icon='Droid_Silver.dmi'
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			var/list/A=new/list
			A.Add("Space Station")
			if(usr.Occ=="Pirate"||usr.Occ=="Pirate Lord")
				A.Add("Pirate Station")
			switch(input("Are you sure you wish to take off to the space station?") in A)
				if("Space Station")
					usr.loc = locate(271,229,15)*/
	Bounty_Hunter
		attackable=0
		icon='Base_MaleChiss.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			src.WearClothes()
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			if(alert("Place bounties, or view bounties?","Selection","Place Bounty","View Bounties")=="Place Bounty")
				var/Players[]
				for(var/mob/M in world) if(M.key) Players+=M
				var/mob/M=input("Whom?") in Players
				var/money = input("How many credits would you like to put on their head?") as num
				var/descrip = input("Please provide a description for the client.") as text
				if(money > usr.credit)
					return
				else
					usr.credit -= money
					M.bounty += money
					M.bountydescrip = descrip
			else
				for(var/mob/M in world)
					if(M.bounty > 0)
						usr<<"[M]'s bounty description: [M.bountydescrip]"
	Armour_Dealer
		attackable=0
		icon='Base_MaleTan.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			src.WearClothes()
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			switch(input("What would you like to purchase? \n(All armour cost 1350 credits)") in list ("Blue","Green","Red","Yellow","Cancel"))
				if("Blue")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(1350/usr.Discount))
								usr.credit -= round(1350/usr.Discount)
								var/obj/A = new/obj/items/Armour/Basic/Blue
								usr.contents += A
				if("Green")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(1350/usr.Discount))
								usr.credit -= round(1350/usr.Discount)
								var/obj/A = new/obj/items/Armour/Basic/Green
								usr.contents += A
				if("Red")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(1350/usr.Discount))
								usr.credit -= round(1350/usr.Discount)
								var/obj/A = new/obj/items/Armour/Basic/Red
								usr.contents += A
				if("Yellow")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(1350/usr.Discount))
								usr.credit -= round(1350/usr.Discount)
								var/obj/A = new/obj/items/Armour/Basic/Yellow
								usr.contents += A

	Clothier
		attackable=0
		icon='Base_MaleTan.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			src.WearClothes()
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			switch(input("What would you like to purchase? \n(All clothes cost 25 credits)") in list ("Belt","Eye Patch","Gloves","Headpiece","Jacket","Shirt","Shoes","Skirt","Trousers","Vest","","Cancel"))
				if("Belt")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Belt
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Gloves")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Gloves
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Headpiece")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Headpiece
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Eye Patch")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Eye_Patch
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Jacket")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Jacket
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Shirt")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Shirt
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Shoes")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= 10
								var/obj/A = new/obj/items/Clothing/Shoes
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Skirt")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Skirt
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Trousers")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Trousers
								A.icon +=input("Please choose a color") as color
								usr.contents += A
				if("Vest")
					switch(input("Are you sure you wish to purchase this?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >= round(10/usr.Discount))
								usr.credit -= round(10/usr.Discount)
								var/obj/A = new/obj/items/Clothing/Vest
								A.icon +=input("Please choose a color") as color
								usr.contents += A
mob/NPC
	Red_Twilek_Dancer
		icon='TwilekDR.dmi'
	Blue_Twilek_Dancer
		icon='TwilekDB.dmi'
	Human_Bassist
		icon='HumanBass.dmi'
	Rodian_Guitarist
		icon='RodianGuitar.dmi'
	Bith_Flute_Player
		icon='Bith.dmi'
	Advance_Weapon_Dealer
		attackable=0
		icon='Base_MaleBlack.dmi'
		New()
			src.overlays += pick('Hair1.dmi','Hair2.dmi','Hair3.dmi','Hair4.dmi','Hair5.dmi','Hair6.dmi','Hair7.dmi')
			src.WearClothes()
			..()
		DblClick()
			if(usr.Dead) return
			if(get_dist(src,usr)>2) return
			switch(input("What would you like to purchase?") in list ("Vibro Blade","Blaster Pistol","Blaster Rifle","Sniper Rifle","Flamethrower","Cancel"))
				if("Vibro Blade")
					switch(input("The Vibro Blade costs 500 Credits, Do you want it still?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >=round(500/usr.Discount))
								usr.credit -= round(500/usr.Discount)
								var/obj/A = new/obj/items/Guns/Sword
								usr.contents+=A
							else
								usr << "This costs [round(500/usr.Discount)] credits"
						if("No")
							return
				if("Blaster Pistol")
					switch(input("The Blaster Piston costs 200 Credits, Do you want it still?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >=round(200/usr.Discount))
								usr.credit -= round(200/usr.Discount)
								var/obj/A = new/obj/items/Guns/Blaster_Pistol
								usr.contents+=A
							else
								usr << "This costs [round(200/usr.Discount)] credits"
						if("No")
							return
				if("Blaster Rifle")
					switch(input("The Blaster Rifle costs 400 Credits, Do you want it still?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >=round(400/usr.Discount))
								usr.credit -= round(400/usr.Discount)
								var/obj/A = new/obj/items/Guns/Blaster_Rifle
								usr.contents+=A
							else
								usr << "This costs [round(400/usr.Discount)] credits"
						if("No")
							return
				if("Sniper Rifle")
					switch(input("The Sniper Rifle costs 2225 Credits, Do you want it still?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >=round(2225/usr.Discount))
								usr.credit -= round(2225/usr.Discount)
								var/obj/A = new/obj/items/Guns/Sniper_Rifle
								usr.contents+=A
							else
								usr << "This costs [round(2225/usr.Discount)] credits"
						if("No")
							return
				if("Flamethrower")
					switch(input("The Flamethrower costs 2500 Credits, Do you want it still?") in list ("Yes","No"))
						if("Yes")
							if(usr.credit >=round(2500/usr.Discount))
								usr.credit -= round(2500/usr.Discount)
								var/obj/A = new/obj/items/Guns/Flamethrower
								usr.contents+=A
							else
								usr << "This costs [round(2500/usr.Discount)] credits"
						if("No")
							return