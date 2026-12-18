var/list/Lightsabers=list(/obj/items/Saber/Lightsaber_Hilt,/obj/items/Saber/Lightsaber_Staff_Hilt)
mob/var/tmp/list/RecentVerbs=list()
mob/var/PL=0
mob/proc/RecentVerbsCheck(var/verbs, var/timer, var/spam = 0)
	if(usr.RecentVerbs[verbs])
		if(world.timeofday-RecentVerbs["[verbs]"] < timer)
			if(spam) usr << "You must wait before using this again."
			return 1
	return 0
/*
To Do Before Release!
Make the Public Database check prerequirements.
Change All Playable Races to new Bases.
Map New Space Station. Needed for launch.
Tidy up where possible.
Get new tilesets.
*/