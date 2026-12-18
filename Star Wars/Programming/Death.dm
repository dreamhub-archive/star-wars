/* When you die, you'll go to the med bay of your home planet.
with a 50% chance of living.
25% of becoming a clone, losing all of your equipment,
25% chance you die.
if FS 25% chance of becoming a ghost */
mob/Corpse
	Ko()
		return
	UnKo()
		return
	Death()
		return
mob/var/Dead
mob/proc
	Death(mob/killer)
		if(src.bounty&&killer.Occ=="Bounty Hunter")
			killer<<"You claimed the bounty on [src]."
			killer.credit+=bounty
			bounty=null
			bountydescrip=null
		if(src.ckey) text2file("[src.name] killed by [killer]","Attacklog.txt")
		hearers()<<"The life fades from [src.name]'s eyes.."
		var/mob/Corpse/C=new/mob/Corpse(src.loc)
		C.overlays+=src.overlays
		C.icon=src.icon
		C.icon_state="dead"
		C.name="[src.name]'s Corpse"
		src.icon_state="ghost"
		src.overlays=null
		src.density=0
		src.Dead=1
		src.invisibility=5
		src.see_invisible=5
		src.move=1
		usr.status = "Dead"