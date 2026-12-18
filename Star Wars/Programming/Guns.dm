
mob/var/tmp/Sounds=1
mob/var/
	SkillBlaster = 1
	ModBlaster = 1.2
obj/items/Ammo
	var/Ammotype="Blaster"
	var/amount=20
	verb/Refill()
		set category="Skills"
		if(usr.Dead) return
		var/list/Guns=list()
		for(var/obj/items/Guns/G in usr)
			if(G.AmmoType==Ammotype)
				Guns+=G
		var/obj/items/Guns/gun=input("Which gun would you like to re-ammo?","Gun") in Guns + "Cancel"
		if(gun=="Cancel") return
		hearers()<<"<font color=blue>[usr] clicks an ammo casing into their [gun]."
		gun.ammo+=amount
obj/items/Guns
	Verbs=1
	var/equipped=0
	var/ammo=100
	var/powerlevel=30
	var/refire=10
	var/blaststate="Bullet"
	var/AmmoType="Blaster"
	var/BumpType="Bump"
	verb/Flash()
		range() << "<center>[usr.name] has flashed their [desc]</center>"

	Sword
		name="Vibro Blade"
		icon='Sword.dmi'
		desc="Vibroblade. This weapon does 35 damage to a single target. Cannot be reduced below 10! This weapons attack range is within 1 tile."
		var/damage = 0
		var/tmp/Worn=0
		Click() Wear()
		verb/Wear()
			set category = "Commands"
			if(usr.Dead) return
			if(src in usr.contents)
				if(!src.Worn)
					if(usr.ActiveHand=="RightHand"&&!usr.RightHand&&usr.LeftHand!=src)
						src.Worn = 1
						src.status = "Equipped"
						usr.Strength += src.damage
						usr.overlays += src.icon
						usr.RightHand=src
					if(usr.ActiveHand=="LeftHand"&&!usr.LeftHand&&usr.RightHand!=src)
						src.Worn = 1
						src.status = "Equipped"
						usr.Strength += src.damage
						var/icon/I=new(icon)
						I.Flip(EAST)
						usr.overlays += I
						usr.LeftHand=src
				else
					if(usr.ActiveHand=="RightHand"&&usr.RightHand==src)
						src.Worn = 0
						usr.Strength -= src.damage
						src.status=null
						usr.overlays -= src.icon
						usr.RightHand=null
					if(usr.ActiveHand=="LeftHand"&&usr.LeftHand==src)
						src.Worn = 0
						usr.Strength -= src.damage
						src.status=null
						var/icon/I=new(icon)
						I.Flip(EAST)
						usr.overlays -= I
						usr.LeftHand=null

/*	verb/Shoot()
		set category="Skills"
		if(usr.Dead) return
		if(usr.meditating==0 && usr.resting==0)
			if(usr.KO==0 && !usr.RecentVerbsCheck("Blasting",refire,1))
				if(ammo>=1)
					usr.RecentVerbs["Blasting"]=world.timeofday
					for(var/mob/M in hearers())
					var/obj/blast/A = new
					A.loc=locate(usr.x,usr.y,usr.z)
					A.icon='Blasts.dmi'
					A.icon_state=blaststate
					A.owner = usr
					A.density=1
					A.BumpType=BumpType
					A.dir=usr.dir
					walk(A,A.dir)
					A.firepower=powerlevel+(usr.SkillBlaster/2.5)
					usr.SkillBlaster+=(usr.ModBlaster *0.01)
					ammo-=1
				else
					usr << "<b>Out of ammo."*/
	Rocket_Launcher
		icon='GUNS.dmi'
		icon_state="Rocket"
		ammo=2
		powerlevel=100
		refire=400
		blaststate="Rocket"
		AmmoType="Rockets"
		BumpType="Nobump"
		desc="Rocket Launcher. Not To Be Used."
/*		Shoot()
			set category="Skills"
			if(usr.Dead) return
			if(usr.meditating==0 && usr.resting==0)
				if(usr.KO==0 && !usr.RecentVerbsCheck("Blasting",refire,1))
					if(ammo>=1)
						usr.RecentVerbs["Blasting"]=world.timeofday
						var/obj/blast/A = new
						A.loc=locate(usr.x,usr.y,usr.z)
						A.icon='Blasts.dmi'
						A.icon_state=blaststate
						A.BumpType=BumpType
						A.dir=usr.dir
						walk(A,A.dir)
						usr.SkillBlaster+=(usr.ModBlaster *0.01)
						spawn(6)
							for(var/turf/T in range(2,A)) T.Explode()
							del(A)
						ammo-=1
					else
						usr << "<b>Out of ammo."*/
	Grenade_Launcher
		icon='GUNS.dmi'
		icon_state="Rocket"
		ammo=4
		powerlevel=100
		refire=200
		blaststate="Rocket"
		AmmoType="Grenades"
		BumpType="Nobump"
		desc= "Grenade Launcher. Not To Be Used."
/*		Shoot()
			set category="Skills"
			if(usr.Dead) return
			if(usr.meditating==0 && usr.resting==0)
				if(usr.KO==0 && !usr.RecentVerbsCheck("Blasting",refire,1))
					if(ammo>=1)
						usr.RecentVerbs["Blasting"]=world.timeofday
						var/obj/blast/A = new
						A.loc=locate(usr.x,usr.y,usr.z)
						A.icon='Blasts.dmi'
						A.icon_state=blaststate
						A.BumpType=BumpType
						A.dir=usr.dir
						walk(A,A.dir)
						usr.SkillBlaster+=(usr.ModBlaster *0.01)
						spawn(3)
							for(var/turf/T in range(1,A)) T.Explode()
							del(A)
						ammo-=1
					else
						usr << "<b>Out of ammo."*/
	Blaster_Pistol
		icon='GUNS.dmi'
		icon_state="Handgun"
		ammo=100
		powerlevel=30
		refire=10
		desc = "Blaster Pistol. This weapon deals 15 damage at a single target. unable to be reduced below 5 damage on hit! This Weapons Attack Range is 6 Tiles"
	Blaster_Rifle
		icon='GUNS.dmi'
		icon_state="SMG"
		ammo=200
		powerlevel=50
		refire=5
		desc = "Blaster Rifle. This weapon deals 35 damage at a single target. Unable to be reduce below 15! This Weapons Attack Range Is 8 Tiles"
	Sniper_Rifle
		icon='GUNS.dmi'
		icon_state="Rifle"
		ammo=20
		powerlevel=80
		refire=20
		AmmoType="Arrow"
		desc = "Sniper Rifle. This weapon deals 55 damage at a single target. Unable to be reduced below 20! This Weapons Attack Range Is 12 Tiles."
	Flamethrower
		icon='GUNS.dmi'
		icon_state="Flamethrower"
		ammo=5
		powerlevel=100
		refire=400
		blaststate="Flame"
		AmmoType="Fuel"
		desc = "Flamethrower. This weapon deals 25 damage to a 3x3 area within 5 tiles of the attacker. Targets anyone within the 3x3. All hit are given Burning Status"
/*		Shoot()
			set category="Skills"
			if(usr.Dead) return
			if(usr.meditating==0 && usr.resting==0)
				if(usr.KO==0 && !usr.RecentVerbsCheck("Blasting",refire,1))
					if(ammo>=1)
						usr.RecentVerbs["Blasting"]=world.timeofday
						var/obj/blast/A = new
						A.loc=locate(usr.x,usr.y,usr.z)
						A.icon='Blasts.dmi'
						A.icon_state=blaststate
						A.dir=usr.dir
						step(A,A.dir)
						usr.SkillBlaster+=(usr.ModBlaster *0.01)
						for(var/mob/M in A.loc)
							hearers()<<"[M] is burned up in the flames!"
							M.Health=0
							if(prob(60)) M.Death(src)
							else M.Ko(src)
						ammo-=1
					else
						usr << "<b>Out of ammo."*/


obj/blast
	var/mob/owner
	var/firepower
	var/randir
	var/spam=1
	var/BumpType
	density=1
	New()
		spawn(35)
		del src
	Bump(mob/M)
		if(BumpType!="Bump") del(src)
		if(istype(M,/mob/))
			var/damage = (firepower-M.Defence)
			if(damage < 1)
				del(src)
			if(M.attackable)
				if(!Lightsabers.Find(M.GetRightHand())&&!Lightsabers.Find(M.GetLeftHand()))
					if(!M.KO)
						if(spam) hearers(M) << "[owner] manages to hit [M] with their weapon"
						if(M.ckey&&owner.ckey) text2file("[owner] shot [M]","Attacklog.txt")
						M.Health -= damage
						M.Ko(owner)
				else
					if(Lightsabers.Find(M.GetRightHand())||Lightsabers.Find(M.GetLeftHand())&&!M.KO&&prob(60))
						if(M.Force >= ((M.Force/M.MaxForce)*rand(3,6)))
							M.Force -= (M.Stamina*rand(3,6))
							if(M.Force < 0 )
								M.Force = 0
							var/random=rand(1,8)
							if(random==dir) random++
							src.density=0
							var/obj/blast/B = new
							B.icon=src.icon
							B.icon_state=src.icon_state
							B.owner = src.owner
							B.loc=locate(src.x,src.y,src.z)
							B.density=1
							B.firepower=src.firepower
							B.dir=src.dir
							walk(B,randir)
							del(src)

			del(src)
		else
			if(M.density) del(src)