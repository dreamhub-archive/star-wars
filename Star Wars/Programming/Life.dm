/*mob/var/HungerLevel=0
mob/var/ThirstLevel=0
mob/proc/
	Live()
		while(src)
			sleep(100)
			if(Dead||KO) continue
			var/turf/T=src.loc
			if(T.Burning)
				Burn(4)
			if(!T.Oxygen)
				src<<"You gasp for air, but none is recieved."
				src.Health-=10
			if(HungerLevel<100) HungerLevel+=0.05
			if(ThirstLevel<100) ThirstLevel+=0.05
			LifeCheck()
	LifeCheck()
		if(HungerLevel==50)
			src<<"You feel hungry."
		if(ThirstLevel==50)
			src<<"You feel thirsty."
		if(HungerLevel==96)
			src<<"You feel <i>really</i> hungry."
		if(ThirstLevel==96)
			src<<"You feel <i>really</i> hungry."
		if(HungerLevel>=100||ThirstLevel>=100)
			src<<"Your body is exhausted, and you feel sick with pain."
			src.Health-=10
			src.Ko()

obj/Food/
	var/Fill=10
	var/Price=0
	Verbs=1
	Hunger
		Pear
		Apple
		Bantha_Burger
		Hot_Chubas
		Jingloo_Melon
		Strackleberry_Nuts
		verb/Eat()
			usr.HungerLevel-=Fill
			if(usr.HungerLevel<0) usr.HungerLevel=0
			if(usr.HungerLevel<50)
				usr<<"You eat the [src],and feel much more rejuvinated."
			else usr<<"You eat the [src], but still feel hungry."
			del(src)
	Thirst
		Wampa_Milk
		Horstberry_Cider
		Chocolate_Milk
		Bantha_Blaster
		verb/Drink()
			usr.ThirstLevel-=Fill
			if(usr.ThirstLevel<0) usr.ThirstLevel=0
			if(usr.ThirstLevel<50)
				usr<<"You drink the [src],and feel much more rejuvinated."
			else usr<<"You drink the [src], but still feel thirsty."
			del(src)
obj/VendingMachines
	icon='table.dmi'
	var/Distributes
	density=1
	Food
		icon_state="food"
		Distributes=/obj/Food/Hunger/
	Drink
		icon_state="drink"
		Distributes=/obj/Food/Thirst/
	New()
		..()
		if(!ispath(Distributes)) Distributes=null
	verb/Use()
		set src in oview(1)
		if(!Distributes)
			usr<<"This vending machine is out of order."
			return
		var/obj/Food/Food=input("What would you like to buy?","Vending Machine") as anything in typesof(Distributes) - /obj/Food/Hunger - /obj/Food/Thirst
		var/obj/Food/F=new Food()
		if(usr.credit>=F.Price)
			usr<<"You purchase the [F.name] for [F.Price]."
			usr.credit-=F.Price
			F.loc=usr
		else
			usr<<"The [F.name] is [F.Price]."
			return*/