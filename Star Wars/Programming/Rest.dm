mob/var/tmp/resting=0
mob/verb
	Rest()
		set category = "Roleplay"
		if(usr.Dead) return
		if(usr.KO||usr.meditating||usr.training||usr.Dead)
			return
		if(!usr.resting)
			usr.resting=1
			usr.status = "Resting"
			usr.icon_state="rest"
			usr.move=0
			usr.rest()
		else
			usr.resting=0
			usr.status = "Conscious"
			usr.icon_state=""
			usr.move=1
mob/proc
	rest()
		if(usr.resting)

			spawn(20)
				usr.rest()