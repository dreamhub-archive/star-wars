mob/Monsters
	Tusken_Raider
		icon='TuskenRaider.dmi'
	Black_Tusken_Raider
		icon='BlackTusken.dmi'
	Battle_Droid
		icon='BattleDroid.dmi'
	Droideka
		icon='Droideka.dmi'
	Jawa
		icon='Jawa.dmi'
	Rancor
		icon='Rancor.dmi'
		icon_state="5"
		New()
			overlays += /obj/Rancor/T1
			overlays += /obj/Rancor/T2
			overlays += /obj/Rancor/T3
			overlays += /obj/Rancor/T4
			overlays += /obj/Rancor/T5
			overlays += /obj/Rancor/T6
			overlays += /obj/Rancor/T7
			overlays += /obj/Rancor/T8
			..()
	Terentatek
		icon='Terentatek.dmi'
		icon_state="BL"

		New()
			overlays += /mob/Monsters/Terentatek/T1
			overlays += /mob/Monsters/Terentatek/T2
			overlays += /mob/Monsters/Terentatek/T3
			..()
		T1
			icon_state="BR"
			pixel_x = 32
			layer = MOB_LAYER+1
			density=1
		T2
			icon_state="TL"
			pixel_y = 32
			layer = MOB_LAYER+1
		T3
			icon_state="TR"
			pixel_y = 32
			pixel_x = 32
			layer = MOB_LAYER+1

obj/Rancor
	icon='Rancor.dmi'
	density = 0
	T1
		icon_state="1"
		pixel_y = -32
		pixel_x = -32
		layer = MOB_LAYER+1
		density=1
	T2
		icon_state="2"
		pixel_y = -32
		layer = MOB_LAYER+1
	T3
		icon_state="3"
		pixel_y = -32
		pixel_x = 32
		layer = MOB_LAYER+1
	T4
		icon_state="4"
		pixel_x = -32
		layer = MOB_LAYER+1
		density=1
	T5
		icon_state="6"
		pixel_x = 32
		layer = MOB_LAYER+1
	T6
		icon_state="7"
		pixel_y = 32
		pixel_x = -32
		layer = MOB_LAYER+1
	T7
		icon_state="8"
		pixel_y = 32
		layer = MOB_LAYER+1
	T8
		icon_state="9"
		pixel_y = 32
		pixel_x = 32
		layer = MOB_LAYER+1

