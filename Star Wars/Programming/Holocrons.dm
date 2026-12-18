obj/var/Type
obj/items/Holocrons
	icon='Holocrons.dmi'
	Verbs=1
	Jedi
		icon_state="Jedi"
		name="Jedi Holocron"
	Sith
		icon_state="Sith"
		name="Sith Holocron"
	verb/Learn()
		if(!Type)
			usr<<"The holocron has no data, and vanishes."
			del(src)
			return
		switch(Type)
			if("Battle Meditation")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Push")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Pull")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Listening")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Precoginition")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Sense")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Sense Area")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Conceal")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Heal")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Speed")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Stun")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Shield")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Echo")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Force Blast")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Lightning")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Choke")
				usr<<"The Holocron gives you knowledge of a new force skill."
			if("Drain")
				usr<<"The Holocron gives you knowledge of a new force skill."
		del(src)