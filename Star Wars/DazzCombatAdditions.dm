mob/verb
	Position_Marker()
		set category="Commands"
		var/mob/P=src
		if(P.positionmarkers.len<10)
			var/obj/M=new
			P.positionmarkers+=M
			M.maptext="<span style='text-align: center;'>[P.positionmarkers.len]</span>"
			M.icon=P.icon
			M.maptext_y=35
			M.overlays=P.overlays.Copy()
			M.alpha=180
			M.dir=P.dir
			M.loc=P.loc
		else
			P<<"You already have 10 Position Markers set!"

	Clear_Position_Markers()
		set category="Commands"
		var/mob/P=src
		for(var/obj/X as () in P.positionmarkers)
			P.positionmarkers-=X
			X.loc=null
		P.positionmarkers=list()

mob/var
	tmp
		list
			positionmarkers=list()
			npcsplaced=list()

obj
	NPC
		layer=MOB_LAYER
		var/tmp/owner=""
		appearance_flags = KEEP_TOGETHER | PIXEL_SCALE | LONG_GLIDE

		MouseEntered()
			..()
			var/mob/P=usr
			P.ShowName(src)
		MouseExited()
			..()
			var/mob/P=usr
			var/image/nameimage = locate() in P.client.images
			if(nameimage&&nameimage.tagname)
				P.client.images-=nameimage

		Click()
			..()
			var/mob/P=usr
			if(src in P.npcsplaced)
				P.npcsplaced-=src
				owner=null
				loc=null
				P.contents+=src
			else if(src in P.contents)
				P.contents-=src
				src.loc=get_step(P,P.dir)
				P.npcsplaced+=src
				owner=P.key

		Bodyguard
			icon='Base_Rodian.dmi'


mob/verb
	Clear_NPCS()
		set category="Commands"
		var/mob/P=src
		for(var/obj/NPC/X as () in P.npcsplaced)
			P.npcsplaced-=X
			X.loc=null
			X.owner=null
			P.contents+=X
		P.npcsplaced=list()


mob/Admin/verb/Give_NPC(mob/M in world)
	set category = "Admin"
	switch(input("Are you sure you want to give them a default NPC?") in list ("Yes","No"))
		if("Yes")
			var/obj/NPC/Bodyguard/X=new
			M.contents += X
			usr << "You gave [M] a NPC!"
			M << "You were given a NPC!"