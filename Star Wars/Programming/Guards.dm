proc/getOwner(ckey)
	for(var/mob/M in world)
		if(M.ckey==ckey) return M
	return 0
mob/var/tmp/list/Enemies=list()
mob/var/tmp/list/Soldiers=list()
mob/NPC/Guard
	Ko(mob/Killer)
		if(src.Health <= 0&&!src.KO)
			src.Health = 0
			src.move=0
			src.KO=1
			src.move=0
			src.icon_state = "dead"
			src.density=0
			if(Owner)
				var/mob/M=getOwner(Owner)
				M.Soldiers-=src
			spawn(300) del(src)
	Death()
		del(src)
	UnKo()
		return
	var/
		Owner
		mob/target
		mob/Follow
		ATKMIN=5
		ATKMAX=15
	New()
		..()
		spawn() CheckTargets()
		spawn() Follow()
	proc/Wander()
		set background=1
		spawn() while(src)
			step_rand(src)
			sleep(10)
	proc/Follow()
		set background=1
		while(src)
			if(src.Follow && src.z)
				sleep(1)
				if(Follow.Dead)
					Wander()
					return
				step_to(src,Follow,1)
				//sleep(1)
				if(get_dist(src,Follow) >= 5&&!src.Dead&&!src.KO)
					src.loc=locate(Follow.x,Follow.y,Follow.z)
			sleep(1)
	proc/CheckTargets()
		set background=1
		if(!Owner) return
		while(src)
			for(var/mob/M in oview())
				var/mob/Who=getOwner(Owner)
				if(Who.Enemies.Find(M))
					target=M
			if(target) Attack_()
			sleep(10)
	proc/Attack_()
		var/mob/LastFollow
		while(target)
			LastFollow=Follow
			Follow=null
			var/mob/M = target
			if(!M.KO && !src.KO && src.z==M.z)
				if(get_dist(src,M) >= 8)
					target = null
					return
				if(get_dist(src,M) >= 3)
					src.dir=get_dir(src,target)
					var/obj/blast/A=new(src.loc)
					A.icon='Blasts.dmi'
					A.icon_state="Bullet"
					A.owner = usr
					A.density=1
					A.spam=0
					walk(A,src.dir)
					A.firepower=rand(ATKMIN,ATKMAX)
				else step_towards(src,M)
			sleep(15)
		Follow=LastFollow
	Jedi
		RepublicCommando
			name="Republic Commando"
			icon='Stormtrooper.dmi'
	Sith
		Stormtrooper
			icon='Stormtrooper.dmi'