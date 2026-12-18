mob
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

mob/proc/ShowName(atom/movable/M)
	var/image/nameimage = locate() in client.images
	if(nameimage&&nameimage.tagname)
		client.images-=nameimage

	if(!M.tagname)M.tagname=new(M.name)
	var/image/nameimage2 = image(M.tagname,M)
	nameimage2.tagname=1
	client.images += nameimage2
	spawn(35)if(client)client.images -= nameimage2

atom/movable/var/tmp/obj/nametag
	tagname=null

image/var/tagname=0
obj/nametag
	layer=FLOAT_LAYER + 65
	maptext_height		= 32
	maptext_width = 256
	maptext_y = -20// x and y offsets to center the maptext bounds on src. totes obvi.
	maptext_x = (32 - 256) / 2
	mouse_opacity=0

	New(TEXT,OUTLINE="#000000",COLOR="#FFFFFF")
		maptext = "<span style='-dm-text-outline: 1px [OUTLINE] square; color: [COLOR]; font-size: 8pt; font-weight: bold; text-align: center;'>[TEXT]</span>"
