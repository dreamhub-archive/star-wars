mob/proc
	getPlayer(message = "Use this on who?",var/list/List= oview())
		var/list/options = list()
		var/info
		for(var/mob/m in List)
			if(!m.key) continue
			info = "[m.name] ([m.key])"
			options[info] = m
		var/mob/M = input(message) as null|anything in options
		if(!M) return 0
		M = options[M]
		return M


var/mob/tmp/SeeAdmin=0


