mob/var
	tmp/meditating=0
	tmp/trainco=0
	tmp/training=0
	tmp/cantrain=1

/*mob/verb
	Meditate()
		set category = "Skills"
		var/counters=0
		if(usr.Dead) return
		if(usr.KO||usr.resting||training||usr.Dead)
			return
		usr.meditating=!usr.meditating
		while(usr.meditating&&!usr.KO&&StaminaCheck(2)&&counters<35&&!usr.Dead)
			usr.meditating=1
			usr.status = "Meditating"
			usr.icon_state="meditate"
			usr.move=0
			Med()
			counters++
			sleep(200)
		usr<<"You stop meditating."
		usr.meditating=0
		usr.status = "Conscious"
		usr.icon_state=""
		usr.move=1

mob/proc
	Med()
		if(usr.meditating&&!usr.KO)
			//Gain
			Force+=(usr.MaxForce/25)
			if(Force>MaxForce) Force=MaxForce
			usr.Med_Gain()

			spawn(50)
				usr.Med()
		else
			if(!usr.KO)
				usr.meditating=0*/