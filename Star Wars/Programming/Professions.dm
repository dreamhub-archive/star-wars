mob/var/tmp/Planet="Unknown Planet"
mob/var/Discount=1
mob/BountyHunter/verb/
	Track()
		set category="Skills"
		var/mob/M=getPlayer("Track whom?",world)
		src<<"Last known co-ordinates for [M.name] are [M.x],[M.y] on [M.Planet]."
mob/var/GivenOcc=0
mob/proc/UpdateProfession()
	if(src.Occ=="Cyberneticist"&&!GivenOcc)
		src.contents += new/obj/perk/Cyberneticist
		src.GivenOcc=1
	if(src.Occ=="Medical Expert"&&!src.GivenOcc)
		src.contents += new/obj/perk/Medical_Expert
		src.GivenOcc=1
	if(src.Occ=="Smuggler"&&!src.GivenOcc)
		src.contents += new/obj/perk/Smuggler
		src.GivenOcc=1
	if(src.Occ=="Demolitionist"&&!src.GivenOcc)
		src.contents += new/obj/perk/Demolitionist
		src.GivenOcc=1
	if(src.Occ=="Force Sensitive"&&!GivenOcc)
		ForceSensitive=1