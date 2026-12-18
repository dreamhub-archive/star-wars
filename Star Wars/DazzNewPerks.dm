var/list/pdatabase = list()

client
	Click(A,B,C)
		if(C == "PerkShop.PerkShopGrid")
			if(istype(A,/obj/perk/))
				usr.databaseperk=A
				usr.refreshpublicdatabasemini()
				return
		..()

mob/var/tmp/obj/perk/databaseperk

mob
	var
		PublicDBOpen=0
	verb

		BuySelectedPerk()
			set hidden = 1

			switch(input("Are you sure you wish to buy this perk [src.databaseperk.name]?","Confirmation") in list("No","Yes"))
				if("No")
					return
			if(src.databaseperk.point_cost < 500)
				if(RPP >= src.databaseperk.point_cost)
					if(src.databaseperk in contents)
						alert(src,"You already have [src.databaseperk.name]")
						return
					else
						RPP -= src.databaseperk.point_cost
						alert(src,"You have purchased [src.databaseperk.name] for [src.databaseperk.point_cost]!")
						src.contents += src.databaseperk
mob
	verb
		Public_Database()
			set category = "Commands"
			usr.PublicDBOpen=1
			winset(usr,"PerkShopGrid", "cells=0x0")
			winset(usr,"PerkShop","is-visible=true")
			refreshpublicdatabase()

		ClosePublicDatabase()
			set hidden = 1
			winset(usr,"PerkShop","is-visible=false")
			usr.PublicDBOpen=0

mob
	proc
		refreshpublicdatabasemini()
			if(istype(src.databaseperk,/obj/perk/))
				src<<output(null,"PerkShop.Name")
				src<<output(null,"PerkShop.Reqs")
				src<<output(null,"PerkShop.Type")
				src<<output(null,"PerkShop.Desc")
				src<<output(null,"PerkShop.RPPC")
				src<<output("[src.databaseperk.name]","PerkShop.Name")
				src<<output("<center>[src.databaseperk.reqs]</center>","PerkShop.Reqs")
				src<<output("<center>[src.databaseperk.note]</center>","PerkShop.Type")
				src<<output("<center>[src.databaseperk.desc]</center>","PerkShop.Desc")
				src<<output("<center>[src.databaseperk.point_cost]</center>","PerkShop.RPPC")

		databasetidy()


		refreshpublicdatabase()
			winset(src,"PerkShop.RPPDisplay","text=\"[src.RPP]\"")
			var/count = 0
			for(var/obj/perk/I in pdatabase)
				src << output(I, "PerkShopGrid:1,[++count]")

			winset(src, "PerkShopGrid", "cells=\"1x[count]\"")

mob
	verb
		//CheckDatabase()
		//	usr << pdatabase
		//	usr << Admins
