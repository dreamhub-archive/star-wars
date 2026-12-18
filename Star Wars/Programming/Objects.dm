mob/var/tmp/PreviousOverlays=list()
obj
	var/Verbs=0
	New()
		if(Verbs)
			src.verbs += /obj/NoVerb/verb/Drop
			src.verbs += /obj/NoVerb/verb/Take
		..()
obj/proc/take(mob/M)
	if(M.Dead||M.KO) return
	hearers()<<"[M] picks up [src]."
	Move(M)
obj/NoVerb/verb/Take()
	set src in oview(1)
	take(usr)
obj/proc/drop(mob/M)
	if(M.Dead||M.KO) return
	hearers()<<"[M] drops [src]."
	Move(M.loc)
obj/NoVerb/verb/Drop()
	src.drop(usr)

obj/turf
	Trees
	icon='Tree.dmi'
	TL
		icon_state="TL"
		layer = MOB_LAYER+1
	TR
		icon_state="TR"
		layer = MOB_LAYER+1
	BL
		icon_state="BL"
		density=1
	BR
		icon_state="BR"
		density=1
	Statues
		icon='Statue.dmi'
		Stat1
			icon_state="AnuB"
			density=1
		Stat2
			icon_state="AnuT"
			layer = MOB_LAYER+1
		Stat3
			icon_state="AnuB1"
			density=1
		Stat4
			icon_state="AnuT1"
			layer = MOB_LAYER+1
		Stat5
			icon_state="HorB"
			density=1
		Stat6
			icon_state="HorT"
			layer = MOB_LAYER+1
		Stat7
			icon_state="HorB1"
			density=1
		Stat8
			icon_state="HorT1"
			layer = MOB_LAYER+1
	Barrel
		icon='Koriban.dmi'
		icon_state="barrel"
		density=1
	Bed
		icon='bed.dmi'
		Top1
			icon_state="top1"
		Top
			icon_state="top"
			layer = MOB_LAYER+1
		Bottom
			icon_state="bottom"
			density=1
			layer = MOB_LAYER+1
	Table
		icon='table.dmi'
		TableL
			icon_state="TableL"
			density=1
		TableM
			icon_state="Table"
			density=1
		Tabletop
			icon_state="Table3"
			density=1
		TableR
			icon_state="TableR"
			density=1
		ChairL
			icon_state="1"
			layer = MOB_LAYER+1
		ChairR
			icon_state="2"
			layer = MOB_LAYER+1
		ChairM
			icon_state="3"
			layer = MOB_LAYER+1
		ChairT
			icon_state="4"
	Signs
		icon='Signs.dmi'
		Clothing
			icon_state="Clothing"
		Weapons
			icon_state="Weapons"
		Bank
			icon_state="Bank"
		Hair
			icon_state="Hair"
		Pawn
			icon_state="Pawn"
	Round_Table
		icon='table.dmi'
		icon_state="round"
		density=1
obj
	Credit_Chip
		icon='Credit.dmi'
		var/value = 0
		Verbs=1
		take()
			..()
			usr.credit += src.value
			usr<<"You found a credit chip worth [src.value]!"
			del(src)
obj/var/worn=0
obj/items/Clothing
	var/icon_color = "#000000"
	Verbs=1
	drop()
		set src in usr.contents
		if(usr.Dead) return
		if(!src.worn)
			src.Move(usr.loc)
	Locator
		icon='Locater.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.locator=1
				else
					src.worn = 0
					usr.locator=0
					src.status=null
	Crown
		icon='Crown.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Mask
		icon='Mask.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Jedi_Robe
		icon='Clothing_Robe.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon

	Jedi_Cloak
		icon='Clothing_cloak.dmi'
		var/Hood=0
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					if(src.Hood)
						usr.overlays -= usr.Hair
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					if(src.Hood)
						usr.overlays += usr.Hair
					usr.overlays -= src.icon
		verb
			Hood()
				set src in usr
				if(usr.Dead) return
				if(!src.Hood&&src.worn)
					usr.overlays -= src.icon
					src.icon = 'Clothing_Hooded1.dmi'
					usr.overlays += src.icon
					usr.overlays -= usr.Hair
					src.Hood=1
				else
					if(src.worn)
						usr.overlays -= src.icon
						src.icon = 'Clothing_cloak.dmi'
						usr.overlays += src.icon
						usr.overlays += usr.Hair
						src.Hood=0

	Snow_Robe
		icon='Clothing_Robew.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Snow_Cloak
		icon='Clothing_cloakw.dmi'
		var/Hood=0
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					if(src.Hood)
						usr.overlays -= usr.Hair
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					if(src.Hood)
						usr.overlays += usr.Hair
					usr.overlays -= src.icon
		verb
			Hood()
				set src in usr
				if(usr.Dead) return
				if(!src.Hood&&src.worn)
					usr.overlays -= src.icon
					src.icon = 'Clothing_Hoodedw1.dmi'
					usr.overlays += src.icon
					usr.overlays -= usr.Hair
					src.Hood=1
				else
					if(src.worn)
						usr.overlays -= src.icon
						src.icon = 'Clothing_cloakw.dmi'
						usr.overlays += src.icon
						usr.overlays += usr.Hair
						src.Hood=0
	Dark_Jedi_Robe
		icon='Clothing_Robeb.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Dark_Jedi_Cloak
		icon='Clothing_cloakb.dmi'
		var/Hood=0
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					if(src.Hood)
						usr.overlays -= usr.Hair
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					if(src.Hood)
						usr.overlays += usr.Hair
					usr.overlays -= src.icon
		verb
			Hood()
				set src in usr
				if(usr.Dead) return
				if(!src.Hood&&src.worn)
					usr.overlays -= src.icon
					src.icon = 'Clothing_Hoodedb1.dmi'
					usr.overlays += src.icon
					usr.overlays -= usr.Hair
					src.Hood=1
				else
					if(src.worn)
						usr.overlays -= src.icon
						src.icon = 'Clothing_cloakb.dmi'
						usr.overlays += src.icon
						usr.overlays += usr.Hair
						src.Hood=0
	Gloves
		icon='Clothing_Gloves.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Belt
		icon='Clothing_Belt.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Headpiece
		icon='Clothing_Headpiece.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Pilot_Helmet
		icon='FPH1.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Pilot_Helmet_Visor
		icon='FPH2.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Eye_Patch
		icon='Clothing_EyePatch.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Jacket
		icon='Clothing_Jacket.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Shirt
		icon='Clothing_Shirt.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Shoes
		icon='Clothing_Shoes.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Skirt
		icon='Clothing_Skirt.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Trousers
		icon='Clothing_Trousers.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Vest
		icon='Clothing_Vest.dmi'
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
	Stealth_Field_Generator
		icon='Clothing_Belt.dmi'
		var/Active=0
		Click()
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.worn)
					src.worn = 1
					src.status = "Equipped"
					usr.overlays += src.icon
				else
					src.worn = 0
					src.status=null
					usr.overlays -= src.icon
		verb
			Activate()
				set src in usr
				if(usr.Dead) return
				if(!src.Active)
					usr.PreviousOverlays=usr.overlays
					usr.overlays = null
					usr.icon='Base_Conceal.dmi'
					src.Active=1
				else
					usr.overlays=usr.PreviousOverlays
					usr.icon = usr.oicon
					src.Active=0
obj/var/Health=500
obj/proc/Destroy()
	..()
obj/Blastdoors
	icon='Techturf.dmi'
	icon_state="open"
	density=0
	opacity=0
	Health=1000
	var/Space=0
	proc/Close()
		if(!density)
			flick("closing",src)
			icon_state="closed"
			density=1
			opacity=1
			sleep(600)
			flick("opening",src)
			icon_state="open"
			density=0
			opacity=0
		else return
	Destroy()
		if(Health<=0)
			if(density&&icon_state=="closed"&&!Space)
				hearers()<<"The blast door sparks and explodes, instantly opening."
				density=0
				opacity=0
				icon_state="openspark"
obj/Computer
	name="Terminal"
	icon='Techturf.dmi'
	icon_state="Computer"
	var/list/Doors=list()
	var/Planetside
	var/Used
	density=1
	Destroy()
		if(Health<=0)
			hearers()<<"The computer's screen is smashed, and malfunctions."
			Used=1
			icon_state="Computerbroken"
	verb
		Use()
			set src in oview(1)
			if(Used) return
			if(usr.Dead) return
			usr << "Sorry but Space Travel is not avaliable right now, due to a blockade!"
/*			var/list/Destinations=usr.Dest.Copy()
			if(Planetside)
				Destinations-="Cancel"
				Destinations+="Ship Deck"
				Destinations+="Cancel"
			var/dest=input("Where would you like to go?") in Destinations
			if(dest=="Cancel") return
			var/time=600
			for(var/obj/Blastdoors/D in Doors)
				spawn() D.Close()
				spawn() D.Space=1
			for(var/obj/Computer/C in view(8,src)) C.Used=1
			hearers(8,src)<<"AI: Please stand clear of the doors, you are now heading to [dest] and will arrive soon."
			sleep(time)
			switch(dest)
				if("Coruscant")
					for(var/mob/M in view(8,src))
						M.loc = locate(332,427,7)
						M.Planet=dest
				if("Dantooine")
					for(var/mob/M in view(8,src))
						M.loc = locate(274,385,5)
						M.Planet=dest
				if("Kashyyyk")
					for(var/mob/M in view(8,src))
						M.loc = locate(60,450,3)
						M.Planet=dest
				if("Hoth")
					for(var/mob/M in view(8,src))
						M.loc = locate(60,229,6)
						M.Planet=dest
				if("Korriban")
					for(var/mob/M in view(8,src))
						M.loc = locate(81,126,4)
						M.Planet=dest
				if("Naboo")
					for(var/mob/M in view(8,src))
						M.loc = locate(84,382,2)
						M.Planet=dest
				if("Tatooine")
					for(var/mob/M in view(8,src))
						M.loc = locate(23,313,9)
						M.Planet=dest
				if("Ship Deck")
					for(var/mob/M in view(8,src))
						M.loc = locate(290,208,15)
						M.Planet=dest
				if("Raxus Prime")
				if("Csilla")
				if("Nar Shaddaa")
				if("Madalore")

			hearers(8,src)<<"AI: The bay doors will slowly open, you have arrived at [dest], thank you for flying."
			for(var/obj/Computer/C in view(8,src)) C.Used=0
	New()
		..()
		sleep(100)
		if(z!=15) Planetside=1
		for(var/obj/Blastdoors/D in orange(8,src))
			Doors+=D*/


obj/Crate
	icon='Crate.dmi'
	Crate
		icon_state="Crate"
		density=1
		opacity=0

obj/BactaTanks
	icon='Bacta Tanks.dmi'
	KoltoTank
		icon_state="Kolto"
		density=1
		opacity=0

obj/Tent
	icon='Desert tent.dmi'
	Tent
		icon_state="Tent"
		density=1
		opacity=0

obj/ZHut
	icon='Zabrak Hut.dmi'
	ZHut
		icon_state="ZHut"
		density=1
		opacity=0

obj/Monument
	icon='Desert Monument.dmi'
	Monument
		icon_state="Monument"
		density= 1
		opacity= 0

obj/Table
	icon='Table.dmi'
	Table
		icon_state="Table"
		density= 1
		opacity= 0
obj/Cactus
	icon='Flower Cactus.dmi'
	Cactus
		icon_state="Flower Cactus"
		density= 0
		opacity= 0

obj/Skull_Pile
	icon='Skulls.dmi'
	Skulls
		icon_state="Skulls"
		density=1
		opacity=0

obj/MetalLocker
	icon='Metal Locker.dmi'
	Locker
		icon_state="Locker"
		density=1
		opacity=0

obj/StatusConsole
	icon='Status Console.dmi'
	StatusConsole
		icon_state="Status"
		density=1
		opacity=0

obj/Terminal
	icon='Terminal.dmi'
	Terminal
		icon_state="Terminal"
		density=1
		opacity=0

obj/BookShelf
	icon='BookShelf.dmi'
	BookShelf
		icon_state="Bookshelf"
		density=1
		opacity=0

obj/Chair
	icon='Chair.dmi'
	Chair
		icon_state="Chair"
		density=0
		opacity=0

obj/ColdStorage
	icon='ColdStorage.dmi'
	Fridge
		icon_state="ColdStorage"
		density=1
		opacity=0

obj/DesertPlant
	icon='Desert Plant.dmi'
	Weed
		icon_state="Desert Weed"
		density=0
		opacity=0

obj/DesertFlower
	icon='DesertFlower.dmi'
	Flower
		icon_state="Flower2"
		density=0
		opacity=0

obj/Desk
	icon='Desk.dmi'
	Desk
		icon_state="Desk"
		density=1
		opacity=0

obj/Hyperdrive
	icon='Hyperdrive.dmi'
	Hyperdrive
		icon_state="Hyperdrive"
		density=1
		opacity=0

obj/MetalLocker
	icon='Metal Locker.dmi'
	Locker
		icon_state="Locker"
		density=1
		opacity=0

obj/KeyRequired
	icon='KeyRequired.dmi'
	KeyAccess
		icon_state="KeyAccess"
		density=1
		opacity=0

obj/CorbosFlow
	icon='CorbosFlow.dmi'
	FungusFlower
		icon_state="FungusFlow"
		density=0
		opacity=0

obj/Circuit
	icon='ExposedWires.dmi'
	OpenCircuits
		icon_state="OpenCircuits"
		density=1
		opacity=0

obj/Maintenance
	icon='Maintenance Screen.dmi'
	Maintenance
		icon_state="Screen"
		density=1
		opacity=0

obj/Navigation
	icon='Navigation.dmi'
	Navigation
		icon_state="NavComp"
		density=1
		opacity=0

obj/OpenAccess
	icon='OpenAccess.dmi'
	OpenAccess
		icon_state="GreenAccess"
		density=1
		opacity=0

obj/PowerControls
	icon='PowerControls.dmi'
	PControls
		icon_state="PowerControls"
		density=1
		opacity=0

obj/PowerCoupling
	icon='PowerCoupling.dmi'
	Couplings
		icon_state="Coupling"
		density=1
		opacity=0

obj/Rations
	icon='Rations.dmi'
	Rations
		icon_state="Rations"
		density=1
		opacity=0

obj/ShipBed
	icon='ShipBed.dmi'
	Bed
		icon_state="Bed"
		density=0
		opacity=0

obj/Vines
	icon='Vines.dmi'
	Vines
		icon_state="Vines"
		density=1
		opacity=0

obj/Wires
	icon='Wires.dmi'
	Cables
		icon_state="Cables"
		density=1
		opacity=0
