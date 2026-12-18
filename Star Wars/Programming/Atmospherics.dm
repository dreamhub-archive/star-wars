mob
	var/
		AirNeeded=60
	proc/Burn(length)
		spawn()
			while(length&&!src.Dead&&!src.KO)
				length--
				var/damage = rand(2,4)
				src.Health -= damage
				src<<"You are burned for [damage]!"
				src.Ko()
				sleep(10)
obj
	Atmos
		Fire
			icon_state="Fire"
			layer=MOB_LAYER+1
			var/Firerate=1
			New()
				..()
				Firerate=rand(1,1.5)
				spawn() Smoke()
				var/turf/T=src.loc
				if(!T.Burnable) del(src)
				T.Burning=1
				T.FireQuantity=100
				T.Firerate=Firerate
				spawn() T.Burn()
			proc/Smoke()
				while(src)
					if(prob(50))
						new/obj/Atmos/Smoke(src.loc)
					sleep(20)
		Smoke
			icon_state="Smoke"
			layer=MOB_LAYER+1
			proc/Wander()
				while(src)
					step_rand(src)
					sleep(rand(10,20))
			New()
				..()
				spawn() Wander()
				spawn(rand(100,200)) del(src)
obj/FX/
	Blood
		New()
			icon_state="blood[rand(1,8)]"
			spawn(1800) del(src)
turf
	var/
		FireQuantity=0
		Burning=0
		Firerate=1
		Oxygen=1
		Burnable=1
	New()
		..()
	proc/Explode()
		var/turf/Space/Stars/S=new(src)
		S.Oxygen=0
		S.Burnable=0
		for(var/mob/M in src)
			if(prob(80))
				for(var/i,i<4,i++)
					if(!M.Mortal) continue
					var/obj/FX/Blood/Blood=new()
					Blood.loc=locate(M.x+rand(-1,1),M.y+rand(-1,1),M.z)
					if(prob(30)) Blood.icon_state=pick("gibs1","gibs2")
				M.Death()
		for(var/turf/T in orange(2,src))
			if(prob(10)&&!locate(/obj/Atmos/Fire/) in T&&T.Burnable)
				T.FireQuantity=100
				T.Burning=1
				spawn() T.Burn()
			T.Oxygen=0
	proc/Burn()
		while(src&&Burning)
			if(!Burnable)
				FireQuantity=0
				Burning=0
			if(!locate(/obj/Atmos/Fire/) in src) new/obj/Atmos/Fire(src)
			var/DivideBy=1
			var/TotalFire=FireQuantity
			if(prob(50)) FireQuantity*=Firerate
			else FireQuantity/=Firerate
			for(var/turf/T in orange(1,src))
				if(src.GetTo(T))
					DivideBy++
					if(FireQuantity)
						T.FireQuantity+=(TotalFire/DivideBy)
						//FireQuantity-=(TotalFire/DivideBy)
						if(T.FireQuantity>100)
							T.Burning=1
							spawn() T.Burn()
						if(FireQuantity<100)
							var/obj/Fire=locate(/obj/Atmos/Fire/) in src
							del(Fire)
							Burning=0
			sleep(rand(100,300))
	proc/GetTo(turf/T)
		if(!T.density&&T.icon)
			return 1
