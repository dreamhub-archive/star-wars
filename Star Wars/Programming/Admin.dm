mob/proc
	CheckAdmin()
		src.verbs-=typesof(/mob/Moderator/verb/)
		src.verbs-=typesof(/mob/Admin/verb/)
		if(src.ckey in Moderators)
			src.verbs+=typesof(/mob/Moderator/verb/)
		if(src.ckey in Admins)
			usr << "Admin Verbs Recieved"
			src.verbs+=typesof(/mob/Moderator/verb/)
			src.verbs+=typesof(/mob/Admin/verb/)
		if(src.ckey == "noonoo")
			src.verbs+=typesof(/mob/Owner/verb/)
			src.verbs+=typesof(/mob/Admin/verb/)
			src.verbs+=typesof(/mob/Moderator/verb/)
		if(src.ckey == "camerongray")
			src.verbs+=typesof(/mob/Owner/verb/)
			src.verbs+=typesof(/mob/Admin/verb/)
			src.verbs+=typesof(/mob/Moderator/verb/)


mob/var/oicon=null
mob/var/muted = 0
var
	list/
		Admins=list("")
		Moderators=list("")
		Rewarders=list("")

mob/Owner
	verb
		Fix_Verbs(mob/M in world)
			set category = "Admin"
			M.verbs+=typesof(/mob/verb/)
			usr << "You fixed [M]'s Verbs!"
			M << "Your verbs were fixed by [usr]"

		Give_Admin()
			set category="Admin"
			var/mob/M=getPlayer("Use on who?",world)
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been given Admin status!"
			Admins += M.ckey
			M.verbs+=typesof(/mob/Admin/verb/)
			M.verbs+=typesof(/mob/Moderator/verb/)
			M.CheckAdmin()

		Make_Public()
			set category = "Admin"
			switch(input("Do you want to make a perk public?") in list ("Yes", "No"))
				if("No")
					return
				else
					var/list/A = typesof(/obj/perk/)
					A += "Cancel"
					var/B = input("Which perk would you like to make public?") in A
					pdatabase += new B
					usr << "You have made [B] public!"

		Remove_From_Database()
			set category = "Admin"
			var/A = input("Which one?") in pdatabase
			pdatabase -= A
			usr << "You have removed [A] from the Databse!"

		Make_Force_Sensitive()
			set category="Admin"
			var/mob/M=getPlayer("Use on who?",world)
			if(M.ForceSensitive)
				usr << "They are already a Force Sensitive!"
			else
				M.ForceSensitive = 1
				M.Occ ="Force Sensitive"

		Strip_Admin()
			set category="Admin"
			var/mob/M=getPlayer("Use on who?",world)
			if(M.ckey=="dazzer")
				world << "<font color=yellow>Admin Information:<font color=silver>[usr] has tried to strip Dazzer of his powers. Lets all take a moment to laugh at them."
			else
				world << "<font color=yellow>Admin Information:<font color=silver>[M] has been stripped of their Admin status!"
				Admins -= M.ckey
				var/savefile/A = new ("Admins.sav")
				A["Admins"] << Admins
				M.CheckAdmin()

		Create_Lightsaber()
			set category = "Admin"
			switch(input("Single blade or Double blade?") in list ("Single","Double"))
				if("Single")
					var/obj/items/Saber/Lightsaber_Hilt/S = new
					switch(input("Please choose a color") in list ("Red","Blue","Green","Yellow","Purple","Silver","Maho"))
						if("Red")
							S.Crystal = "Red"
						if("Blue")
							S.Crystal = "Blue"
						if("Green")
							S.Crystal = "Green"
						if("Yellow")
							S.Crystal = "Yellow"
						if("Purple")
							S.Crystal = "Purple"
						if("Silver")
							S.Crystal = "Silver"
						if("Maho")
							S.Crystal = "Maho"
					usr.contents += S
				if("Double")
					var/obj/items/Saber/Lightsaber_Staff_Hilt/S = new
					switch(input("Please choose a color") in list ("Red","Blue","Green","Yellow","Purple","Silver"))
						if("Red")
							S.Crystal = "Red"
						if("Blue")
							S.Crystal = "Blue"
						if("Green")
							S.Crystal = "Green"
						if("Yellow")
							S.Crystal = "Yellow"
						if("Purple")
							S.Crystal = "Purple"
						if("Silver")
							S.Crystal = "Silver"
					usr.contents += S

		Rares()
			set category="Admin"
			switch(input("Which Rare(s) would you like to enable/disable?") in list ("Sith","Chiss","Miraluka","Force Sensitive","Cancel"))
				if("Sith")
					if(Sith)
						Sith = 0
						world << "Sith is Disabled!"
					else
						Sith = 1
						world << "Sith is Enabled!"
				if("Miraluka")
					if(Miraluka)
						Miraluka = 0
						world << "Miraluka is Disabled!"
					else
						Miraluka = 1
						world << "Miraluka is Eisabled!"
				if("Chiss")
					if(Chiss)
						Chiss = 0
						world << "Chiss is Disabled!"
					else
						Chiss = 1
						world << "Chiss is Enabled!"
				if("Force Sensitive")
					if(Forcesensitive)
						Forcesensitive = 0
					else
						Forcesensitive = 1
				if("Cancel")
					return

mob/Admin/
	verb
		Give()
			set category = "Admin"
			var/mob/M=getPlayer("Use on who?",world)
			var/A = new/list()
			A+= "Cancel"
			A += typesof(/mob/ForcePowers/verb/)
			var/B = input("What would you like to give [M]?") in A
			if(B=="Cancel")
				return
			M.verbs += new B
			M << "You've been given a Something!"
			usr << "You've given a Something!"

		Give_Perk()
			set category = "Admin"
			var/mob/M=getPlayer("Use on who?",world)
			var/A = new/list()
			A+= "Cancel"
			A += typesof(/obj/perk/)
			var/B = input("What perk would you like to give [M]?") in A
			if(B=="Cancel")
				return
			else
				M.contents += new B
				M << "You've been given a Perk!"
				usr << "You've given a Perk!"

		Strip_Perk()
			set category = "Admin"
			var/mob/M=getPlayer("Use on who?",world)
			var/A = new/list()
			A+= "Cancel"
			A += typesof(/obj/perk/ in M.contents)
			var/B = input("What perk would you like to take from [M]?") in A
			if(B=="Cancel")
				return
			else
				M.contents -= B
				usr << "You've stripped a perk!"

		Give_Mod()
			set category="Admin"
			var/mob/M=getPlayer("Use on who?",world)
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been given Moderator status!"
			M.verbs+=typesof(/mob/Moderator/verb/)
			var/savefile/A = new ("Admins.sav")
			A["Moderators"] << M.ckey

		Strip_Mod()
			set category="Admin"
			var/mob/M=getPlayer("Use on who?",world)
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been stripped of their Moderator status!"
			Moderators -= M.ckey
			var/savefile/A = new ("Admins.sav")
			A["Moderators"] << Moderators
			M.CheckAdmin()

		Delete(atom/O in world)
			set category="Admin"
			if(ismob(O))
				var/mob/M=O
				if(!M.client) del(M)
				if(alert("Are you sure you want to delete the PLAYER [O.name]?","Confirm!","No","Yes")=="Yes")
					del(O)
			else del(O)

		Admin_Who()
			set category = "Admin"
			usr << "<b>Moderators:</b>"
			for(var/mob/M in world)
				if(M.client)
					if(Moderators.Find(M.ckey))
						usr << "--> [M.ckey]"

			usr << "<b>Admins:</b>"
			for(var/mob/M in world)
				if(M.client)
					if(Admins.Find(M.ckey))
						usr << "--> [M.ckey]"

		System_Say(msg as text)
			set category = "Admin"
			world<<"[msg]"

		XYZ_Teleport(mob/M in world)
			set category="Admin"

			var/x = input("Please enter the X coordinate") as num
			var/y = input("Please enter the Y coordinate") as num
			var/z = input("Please enter the Z coordinate") as num
			switch(input("Are you sure you wish to teleport [M] to [x],[y],[z]?") in list ("Yes","No"))
				if("Yes")
					M.loc = locate(x,y,z)
				if("No")

					return

		Logfiles()
			set category="Admin"
			var/logfile=input("Which logfile would you like to view?")in list("Attacklog","Chatlog","Warnings","Cancel")
			if(logfile=="Cancel") return
			var/Logfile=file("[logfile].txt")
			usr<<browse(Logfile)
			//winset(usr,"default.Tabs","current-tab=Browser")
		Edit(atom/O in world)
			set category = "Admin"
			Edited(O)
		Heal(mob/M in world)
			set category = "Admin"
			if(M.KO)
				M.move=1
				M.suffix = "Status: Conscious"
				hearers(6,M) << "<font color=silver><b>[M] regains consciousness"
				M.KO=0
				M.icon_state = ""

			if(M.Dead)
				M.move=1
				M.suffix = "Status: Conscious"
				hearers(6,M) << "<font color=silver><b>[M] appears from the grave"
				M.Dead=0
				M.KO=0
				M.invisibility=0
				M.see_invisible=0
				M.icon_state = ""
				M.density=1
			M.Health = M.MaxHealth
			M.Force = M.MaxForce

		Global_Heal()
			set category = "Admin"
			for(var/mob/M in world)
				if(M.KO)
					M.move=1
					M.suffix = "Status: Conscious"
					hearers(6,M) << "<font color=silver><b>[M] regains consciousness"
					M.KO=0
					M.icon_state = ""
				if(M.Dead)
					M.move=1
					M.suffix = "Status: Conscious"
					hearers(6,M) << "<font color=silver><b>[src] appears from the grave"
					M.Dead=0
					M.KO=0
					M.invisibility=0
					M.see_invisible=0
					M.icon_state = ""
					M.density=1

		Observe(mob/M in world)
			set category="Admin"
			if(usr.client.perspective!=usr)
				usr.client.perspective=EYE_PERSPECTIVE
				usr.client.eye=usr
				return
			usr.client.perspective=EYE_PERSPECTIVE
			usr.client.eye=M

		Assess(mob/M in world)
			set category="Admin"
			var/html={"<center><html><body bgcolor=black text=white><b>[M]'s Statistics</b><br>
			Key:[M.ckey]<br>
			Race:[M.Race]<br>
			Profession:[M.Occ]<br>
			Home Planet:[M.Home]<br>
			<br>
			Health:[M.Health]/[M.MaxHealth]<br>
			Force:[M.Force]/[M.MaxForce]<br>
			Stamina:[M.Stamina]/[M.Stam]<br>
			<br>
			Strength:[M.Strength]<br>
			Reflex:[M.Reflex]<br>
			Defence:[M.Defence]<br>
			<br>
			Intelligence:[M.Intel]<br>
			Fortitude:[M.Fortitude]<br>
			"}
			usr<<browse(html,"window=Assessment;size=400x400")

		Strip_Rank(mob/M in world)
			set category="Admin"
			M.Remove_Rank()

		Reboot()
			set category="Admin"
			world << "<font color=silver>Server Information:[usr] is rebooting world in 15 seconds"
			sleep(150)
			for(var/mob/M in world)
				if(M.key&&M!=src)
					M.Logout()
			world.Reboot()

		Restore()
			set category="Admin"
//			for(var/obj/Blast/A in world) del(A)
//			for(var/obj/Blast2/B in world) del(B)
			for(var/obj/blast/E in world) del(E)
			for(var/mob/M in world) if(!M.client) del(M)

			world.Repop()
		RemoveOverlays(mob/M in world)
			set category="Admin"
			M.overlays=null

mob/var
	Warning = 0
mob/Moderator/
	verb
		World_Mute()
			set category="Admin"
			if(OOC)
				OOC=0
				world<<"OOC is disabled."
			else
				OOC=1
				world<<"OOC is enabled."

/*		Edit_Ranks()
			set category = "Admin"
			ranks=input(usr,"Edit","Edit Ranks",ranks) as message
			SaveRanks()*/

		Colorize(obj/O as obj|mob|turf in world)
			set category="Admin"
			switch(input("Add or Subtract color?", "", text) in list ("Add", "Subtract",))
				if("Add")
					var/colour=input("Please select the colour!") as color
					O.icon=O.icon
					O.icon+=colour
				if("Subtract")
					var/colour=input("Please select the colour!") as color
					O.icon=O.icon
					O.icon-=colour

		Admin_Chat(msg as text)
			set category="Admin"
			if(msg=="")
				return
			else
				for(var/mob/M in world)
					if(Admins.Find(M.ckey)||Moderators.Find(M.ckey))
						M << "<font color=yellow>GM:[usr.name]: <font color=white>[msg]</font>"

		Ban()
			set category="Admin"
			set desc="(player) Ban a player"
			var/mob/M = input("Who would you like to ban?","Ban Someone") in world
			if(M==src||!M.client||Admins.Find(M.ckey)||Moderators.Find(M.ckey))	return
			if(alert(src,"Do you really want to ban [M]?","Really ban?","Ban","Cancel")=="Ban")
				world<<"[src] has banned [M] from Space"
				crban_fullban(M)

		Ban_IP_Range(range as text)
			set category="Admin"
			var/banned=crban_iprange(range)
			if(banned)
				src << "Successfully banned IP range: [banned]"
			else
				src << "Not a valid IP range: [range]"
		Unban(ckey as text)
			set name="Unban"
			set category="Admin"
			set desc="(ckey) Unban the specified ckey"
			crban_unban(ckey)

var/list/Bans=new/list
mob/Moderator
	verb
		Mute(mob/M in world)
			set category="Admin"

			if(M.muted)
				world << "[M] has been unmuted!"
				M.muted=0
			else
				world << "[M] has been muted!"
				M.muted=1

		Boot(mob/M in world)
			set category="Admin"
			if(Admins.Find(M.ckey)||Moderators.Find(M.ckey))
				return
			world << "<font color=yellow>Admin Information:<font color=silver>[M] has been booted!"
			M.Logout()

		Announcement()
			set category="Admin"
			var/A = input("What would you like to announce?") as message
			if(A=="")
				return
			world << "<center>---Announcement---"
			world << "<center>[A]"
			world << "<center>--[usr]--"

		World_Narrate()
			set category="Admin"
			var/A = input("What would you like to Narrate to the World?") as message
			if(A=="")
				return
			world << "<center>---World Narrate!---"
			world << "<center>[A]"

		Narrate()
			set category="Admin"
			var/A = input("What would you like to Narrate?") as message
			if(A=="")
				return
			world << "<center>---Narrate!---"
			world << "<center>[A]"

		Remove_Overlays(mob/M in world)
			set category = "Admin"
			M.overlays = null

		Rename(mob/M in world)
			set category = "Admin"
			var/replace = input("What would you like to rename [M] to?") as text
			M.name = replace

		Give_Warning(mob/M in world)
			set category = "Admin"
			switch(input("Are you sure you wish to give [M] a warning?") in list ("No","Yes"))
				if("No")
					return
				if("Yes")
					input("Why are you warning this player?") as text
					var/reason = input("Why are you warning this player?") as text
					M << "<center><font size = 4><font color=red><b><i>*WARNING!*</i><b><font color=white></font><br><br> [reason]"
					text2file("[usr] has warned [M] for [reason]","Warnings.txt")
					M.Warning += 1

		RP_Spy()
			set category="Admin"
			winshow(src, "rpwindow", 1)

		Teleport(mob/M in world)
			set category="Admin"

			usr.loc=locate(M.x,M.y,M.z)
			usr.y+=1

		Summon(mob/M in world)
			set category="Admin"

			M.loc=locate(usr.x,usr.y,usr.z)
			M.y-=1

		Create(var/atom/O as null|anything in typesof(/obj,/mob))
			set category = "Admin"
			new O(usr.loc)
			usr << "You create \a [O]."
			oview() << "\A [O] appears infront of [usr]."


atom/Topic(href,href_list[])
	switch(href_list["action"])
		if("editobj")
			Edited(src)
			return
		if("edit")

			var/variable = href_list["var"]
			var/vari = src.vars[variable]
			if(istype(vari,/list))
				switch(input("Do what?") as null|anything in list("Edit List","View List"))
					if("Edit List")
						var/x=input("Enter new list, Divide each entry by ; (EX. Item1;Item2; etc.):",,dd_list2text(vari,";"))as null|text
						if(x)vari=dd_text2list(x,";")
					if("View List")
						for(var/L in vari)
							usr << L
				return
			var/class = input(usr,"Change [variable] to what?","Variable Type") as null|anything \
				in list("text","num","type","reference","verb","icon","file","list","true","false","list","restore to default")

			if(!class) return

			switch(class)
				if("restore to default")
					src.vars[variable] = initial(src.vars[variable])
				if("text")
					src.vars[variable] = input("Enter new text:","Text",src.vars[variable]) as text
				if("num")
					src.vars[variable] = input("Enter new number:","Num",src.vars[variable]) as num
				if("type")
					src.vars[variable] = input("Enter type:","Type",src.vars[variable]) \
						in typesof(/atom)
				if("reference")
					src.vars[variable] = input("Select reference:","Reference", \
						src.vars[variable]) as mob|obj|turf|area in world
				if("file")
					src.vars[variable] = input("Pick file:","File",src.vars[variable]) \
						as file
				if("icon")
					src.vars[variable] = input("Pick icon:","Icon",src.vars[variable]) \
						as icon
				if("list")
					var/l = list()
					src.vars[variable] = l
					usr.list_view(l,variable)
				if("verb")
					src.vars[variable] = text2path(input("Type in the verb's path:","Verb",src.vars[variable]) as text)
				if("true")
					src.vars[variable] = 1
				if("false")
					src.vars[variable] = null

			Edited(src)
	. = ..()
mob/Topic(href,href_list[])
	switch(href_list["action"])
		if("create")
			var/new_type = href_list["type"]
			var/atom/O = new new_type(src.loc)
			src << "Created a new [O.name]."
		if("listview")
			list_view(locate(href_list["list"]),href_list["title"])
		if("listedit")
			var/list/theList = locate(href_list["list"])
			var/title = href_list["title"]
			var/old_index = text2num(href_list["value"])
			switch(href_list["part"])
				if("indexnum")
					var/new_index = input("Enter new index") as num
					if(new_index <= 0 || new_index==old_index || new_index > length(theList)) return
					var/original_key = theList[old_index]
					var/original_value = theList[original_key]
					var/next = old_index<new_index?1:-1 //Either going forward or backward
					for(var/i = old_index, i!=new_index, i+= next)
						var/new_key = theList[i+next]
						var/new_value = theList[new_key]
						theList[i] = new_key
						theList[i+next] = null //So that there aren't two identical keys in the list
						theList[new_key] = new_value
					theList[new_index] = original_key
					theList[original_key] = original_value
				if("key")
					var/old_value = theList[theList[old_index]]
					var/class = input(usr,"Change [theList[old_index]] to what?","Variable Type") as null|anything \
						in list("text","num","type","reference","icon","file","list","true","false","restore to default")
					if(!class) return

					switch(class)
						if("restore to default")
							theList[old_index] = initial(theList[old_index])
						if("text")
							theList[old_index] = input("Enter new text:","Text",theList[old_index]) as text
						if("num")
							theList[old_index] = input("Enter new number:","Num",theList[old_index]) as num
						if("type")
							theList[old_index] = input("Enter type:","Type",theList[old_index]) \
								in typesof(/atom)
						if("reference")
							theList[old_index] = input("Select reference:","Reference", \
								theList[old_index]) as mob|obj|turf|area in world
						if("file")
							theList[old_index] = input("Pick file:","File",theList[old_index]) \
								as file
						if("icon")
							theList[old_index] = input("Pick icon:","Icon",theList[old_index]) \
								as icon
						if("list")
							var/l = list()
							theList[old_index] = l
							usr.list_view(l,"[title]\[[old_index]]")
						if("true")
							theList[old_index] = 1
						if("false")
							theList[old_index] = null
					theList[theList[old_index]] = old_value
				if("value")
					var/old_key = theList[old_index]
					var/class = input(usr,"Change [theList[old_index]] to what?","Variable Type") as null|anything \
						in list("text","num","type","reference","icon","file","list","true","false","restore to default")
					if(!class) return
					switch(class)

						if("restore to default")
							theList[old_key] = initial(theList[old_key])
						if("text")
							theList[old_key] = input("Enter new text:","Text",theList[old_key]) as text
						if("num")
							theList[old_key] = input("Enter new number:","Num",theList[old_key]) as num
						if("type")
							theList[old_key] = input("Enter type:","Type",theList[old_key]) \
								in typesof(/atom)
						if("reference")
							theList[old_key] = input("Select reference:","Reference", \
								theList[old_key]) as mob|obj|turf|area in world
						if("file")
							theList[old_key] = input("Pick file:","File",theList[old_key]) \
								as file
						if("icon")
							theList[old_key] = input("Pick icon:","Icon",theList[old_key]) \
								as icon
						if("list")
							var/l = list()
							theList[old_key] = l
							usr.list_view(l,"[title]\[[old_key]]")
						if("true")
							theList[old_key] = 1
						if("false")
							theList[old_key] = null
				if("add")
					theList += null
				if("delete")
					theList -= theList[old_index]
			usr.list_view(theList,title)
	. = ..()
proc/Edited(atom/O)
	set desc = "(object) Modify/examine the variables of any object"
	set category = "Admin"
	if(!O || !istype(O)) return
	var/html = "<html><body bgcolor=gray text=#CCCCCC link=white vlink=white alink=white>"
	var/variables[0]
	html += "<h3 align=center>[O.name] ([O.type])</h3>"
	html += "<table width=100%>\n"
	html += "<tr>"
	html += "<td>VARIABLE NAME</td>"
	html += "<td>PROBABLE TYPE</td>"
	html += "<td>CURRENT VALUE</td>"
	html += "</tr>\n"
	for(var/X in O.vars) variables += X
	var/X
	for(X in variables)
		html += "<tr>"
		html += "<td><a href=byond://?src=\ref[O];action=edit;var=[X]>"
		html += X
		html += "</a>"
		if(!issaved(O.vars[X]) || istype(X,/list))
			html += " <font color=red>(*)</font></td>"
		else html += "</td>"

		html += "<td>[DetermineVarType(O.vars[X])]</td>"
	/*	if(DetermineVarType(O.vars[X])=="List")
			html += "<td><a href=byond://?src=\ref[usr];action=listview;list=\ref[O.vars[X]];title=[X]>- /list -</a></td>"
		else
			html += "<td>[DetermineVarValue(O.vars[X])]</td>"
		html += "</tr>"*/
		if(DetermineVarType(O.vars[X])=="List")
			html += "<td><a href=byond://?src=\ref[usr];action=listview;list=\ref[O.vars[X]];title=[X]>- /list -</a></td>"
		else if(DetermineVarType(O.vars[X]) == "Atom")
			html += "<td><a href=byond://?src=\ref[O.vars[X]];action=editobj>[DetermineVarValue(O.vars[X])]</a></td>"
		else
			html += "<td>[DetermineVarValue(O.vars[X])]</td>"
	html += "</tr>"
	html += "</table>"
	html += "<br><br><font color=red>(*)</font> A warning is given when a variable \
			may potentially cause an error if modified.  If you ignore that warning and \
			continue to modify the variable, you alone are responsible for whatever \
			mayhem results!</body></html>"
//	winset(usr,"default.tab2","current-tab=Browser")
	usr<<browse(html,"window=[O];size=500x350")
	//winset(usr,"default.Tabs","current-tab=Browser")

proc/replace_text(string,search,replace)
	if(search)
		while(findtext(string, search))
			var/position = findtext(string, search)
			var/first_portion = copytext(string,1,position)
			var/last_portion = copytext(string,position+length(search))
			string = "[first_portion][replace][last_portion]"
	return string

proc/DetermineVarType(variable)
	if(istext(variable)) return "Text"
	if(isloc(variable)) return "Atom"
	if(isnum(variable)) return "Num"
	if(isicon(variable)) return "Icon"
	if(ispath(variable)) return "Path"
	if(islist(variable)) return "List"
	if(istype(variable,/datum)) return "Type (or datum)"
	if(isnull(variable)) return "(Null)"
	return "(Unknown)"

proc/DetermineVarValue(variable)
	if(istext(variable)) return "\"[variable]\""
	if(isloc(variable)) return "<i>[variable:name]</i> ([variable:type])"
	if(isnum(variable))
		var/return_val = num2text(variable,13)
		switch(variable)
			if(0) return_val  += "<font size=1> (FALSE)</font>"
			if(1) return_val  += "<font size=1> (TRUE, NORTH, or AREA_LAYER)</font>"
			if(2) return_val  += "<font size=1> (SOUTH or TURF_LAYER)</font>"
			if(3) return_val  += "<font size=1> (OBJ_LAYER)</font>"
			if(4) return_val  += "<font size=1> (EAST or MOB_LAYER)</font>"
			if(5) return_val  += "<font size=1> (NORTHEAST or FLOAT_LAYER)</font>"
			if(6) return_val  += "<font size=1> (SOUTHEAST)</font>"
			if(8) return_val  += "<font size=1> (WEST)</font>"
			if(9) return_val  += "<font size=1> (NORTHWEST)</font>"
			if(10) return_val += "<font size=1> (SOUTHWEST)</font>"
		return return_val
	if(isnull(variable)) return "null"

	return "- [variable] -"

proc/Islist(var/list/s)  return istype(s)


mob/proc/list_view(aList,title)
	if(!aList || !islist(aList)) CRASH("List null or incorrect type")
	var/html = {"<html><body bgcolor=gray text=#CCCCCC link=white vlink=white alink=white>
	[title]
	<table><tr><td><u>Index #</u></td><td><u>Index</u></td><td><u>Value</u></td><td><u>Delete</u></td></tr>"}
	for(var/i=1,i<=length(aList),i++)
		#define LISTEDIT_LINK "href=byond://?src=\ref[src];title=[title];action=listedit;list=\ref[aList]"
		html += "<tr><td><a [LISTEDIT_LINK];part=indexnum;value=[i]>[i]</a></td>"
		html += "<td><a [LISTEDIT_LINK];part=key;value=[i]>[aList[i]]([DetermineVarType(aList[i])][AddListLink(aList[i],title,i)])</td>"
		html += "<td><a [LISTEDIT_LINK];part=value;value=[i]>[aList[aList[i]]]([DetermineVarType(aList[aList[i]])][AddListLink(aList[aList[i]],title,i)])</a></td>"
		html += "<td><a [LISTEDIT_LINK];part=delete;value=[i]><font color=red>X</font></a></td></tr>"
	html += "</table><br><br><a [LISTEDIT_LINK];part=add>\[Add]</a></body></html>"
	if(title)
		src << browse(html,"window=[title]")
	else
		src << browse(html)
		//winset(src,"default.Tabs","current-tab=Browser")
mob/proc/AddListLink(variable,listname,index)
	if(islist(variable))
		return "<a href=byond://?src=\ref[src];action=listview;list=\ref[variable];title=[listname]\[[index]]><font color=red>(V)</font></a>"

proc
	dd_text2list(text, separator)
		var/textlength      = length(text)
		var/separatorlength = length(separator)
		var/list/textList   = new /list()
		var/searchPosition  = 1
		var/findPosition    = 1
		var/buggyText
		while (1)															// Loop forever.
			findPosition = findtext(text, separator, searchPosition, 0)
			buggyText = copytext(text, searchPosition, findPosition)		// Everything from searchPosition to findPosition goes into a list element.
			textList += "[buggyText]"										// Working around weird problem where "text" != "text" after this copytext().

			searchPosition = findPosition + separatorlength					// Skip over separator.
			if (findPosition == 0)											// Didn't find anything at end of string so stop here.
				return textList
			else
				if (searchPosition > textlength)							// Found separator at very end of string.
					textList += ""											// So add empty element.
					return textList
	dd_list2text(list/the_list, separator)
		var/total = the_list.len
		if (total == 0)														// Nothing to work with.
			return

		var/newText = "[the_list[1]]"										// Treats any object/number as text also.
		var/count
		for (count = 2, count <= total, count++)
			if (separator) newText += separator
			newText += "[the_list[count]]"
		return newText