
/*
Languages:
	Basic
	Cheunh = Chiss
	Binary = Droid
	Mando'a = Mandalorians
	Sith = Sith
	Shyriiwook = Wookie
	Rodese = Rodian
	Kel Dorian = Kel Dor
	Miralukese = Miraluka
	Arkanian = Arkanian
	Nagaian = Nagai
	Anselminan = Nautolan
	Ryl = Twi'lek
	Zabraki = Zabrak
	Ubese  = Ubese
*/
mob/var
	AFK = 0
var
	OOC=1
mob/var
		OOCon=1
		flag=0
mob/verb
	Show_Stat()
		switch(input("Which stat would you like to show?") in list ("Vitality","Stamina","Strength","Speed","Reflex","Endurance","Precision","Intelligence","Fortitude", "Cancel"))
			if("Vitality")
				range() << "[usr] is using [Health]/[MaxHealth] Vitality"
			if("Stamina")
				range() << "[usr] has [Stamina]/[Stam]"
			if("Strength")
				range() << "[usr] has [Strength] Strength"
			if("Speed")
				range() << "[usr] has [Speed] Speed"
			if("Reflex")
				range() << "[usr] has [Reflex] Reflex"
			if("Endurance")
				range() << "[usr] has [Defence] Endurance"
			if("Precision")
				range() << "[usr] has [Percision] Precision"
			if("Intelligence")
				range() << "[usr] has [Intel] Intel"
			if("Fortitude")
				range() << "[usr] has [Fortitude] Fortitude"

	Reduce_Stat()
		switch(input("Which stat would you like to reduce?") in list ("Vitality","Armour","Stamina","Force"))
			if("Vitality")
				var/A = input("How much would you like to lower it by?") as num
				if(A > usr.Health)
					usr.Health = 0
					range() << "[usr] has been defeated! [Health]/[MaxHealth]"
				else
					Health -= A
					range() << "[usr] health has been lowered by [A]. [Health]/[MaxHealth]"
			if("Armour")
				var/A = input("How much would you like to lower it by?") as num
				if(A > usr.ArmourH)
					usr.ArmourH = 0
					range() << "[usr] armour has been broken! [ArmourH]/[MaxArmourH]"
				else
					ArmourH -= A
					range() << "[usr] armour has sustained [A] damage!. [ArmourH]/[MaxArmourH]"
			if("Stamina")
				var/A = input("How much would you like to lower it by?") as num
				if(A > usr.Stamina)
					usr.Stamina = 0
					range() << "[usr] is to tired to continue battling!"
				else
					usr.Stamina -= A
					range() << "[usr] Stamina has been lowered by [A]. [Stamina]/[Stam]"
			if("Force")
				var/A = input("How much would you like to lower it by?") as num
				if(A > usr.Force)
					usr.Force = 0
					range() << "[usr] has drained their force!"
				else
					usr.Force -= A
					range() << "[usr] health has been lowered by [A]. [Force]/[MaxForce]"

	Restore_Stat()
		switch(input("Which stat would you like to Increase?") in list ("Vitality","Armour","Stamina","Force"))
			if("Vitality")
				var/A = input("How much would you like to increase it by?") as num
				if(A + usr.Health > usr.MaxHealth)
					usr.Health = usr.MaxHealth
					range() << "[usr] has been fully restored their health! [Health]/[MaxHealth]"
				else
					Health += A
					range() << "[usr] health has been increased by [A]. [Health]/[MaxHealth]"
			if("Armour")
				var/A = input("How much would you like to increase it by?") as num
				if(A + usr.ArmourH > usr.MaxArmourH)
					usr.ArmourH = usr.MaxArmourH
					range() << "[usr] has been fully restored their armour! [ArmourH]/[MaxArmourH]"
				else
					ArmourH += A
					range() << "[usr] armour has been increased by [A]. [ArmourH]/[MaxArmourH]"
			if("Stamina")
				var/A = input("How much would you like to increase it by?") as num
				if(A + usr.Stamina > Stam)
					usr.Stamina = usr.Stam
					range() << "[usr] has fully restored his Stamina! [Stamina]/[Stam]"
				else
					usr.Stamina += A
					range() << "[usr] Stamina has been increased by [A]. [Stamina]/[Stam]"
			if("Force")
				var/A = input("How much would you like to lower it by?") as num
				if(A + usr.Force > usr.MaxForce)
					usr.Force = usr.MaxForce
					range() << "[usr] has restored all their force. [Force]/[MaxForce]"
				else
					usr.Force += A
					range() << "[usr] force has been restored by [A]. [Force]/[MaxForce]"

//Lets players turn their OOC off.
	OOC_Switch()
		set category="Commands"
		if(OOCon)
			OOCon=0
			usr<<"OOC text is now off."
		else
			OOCon=1
			usr<<"OOC text is now visible."

mob/var
	OOCFont = "white"
	SayFont = "blue"
	talk=1
mob/verb
	//Lets players ignore one another.
	Save()
		set category = "Commands"
		SaveChar()
		usr << "You just Saved your Character!"
	Chat_Color()
		set category = "Commands"
		switch(input("Which would you like to change?") in list ("IC","OOC"))
			if("IC")
				var/c = input ("Select a color to change your In Character chat to") as color
				SayFont="[c]"
			if("OOC")
				var/c = input ("Select a color to change your In Character chat to") as color
				OOCFont="[c]"
	OOC(msg as text)
		set category="Commands"
		msg=copytext(msg,1,500)
		if(Moderators.Find(usr.ckey))
			if(OOC)
				if(talk)
					for(var/mob/M)
						if(M.OOCon)
							M << "<font color=[OOCFont]><b>[key]:</font><font color=white> [html_encode(msg)]</b>"
		else
			if(findtext(msg,"<font")==0|findtext(msg,"   ")==0&&msg)
				if(OOC)
					if(talk)
						for(var/mob/M)
							if(M.OOCon)
								M<< "OOC: <font color=[OOCFont]>[key]:</font><font color=white> [html_encode(msg)]"
				else usr<<"OOC is disabled currently."


	Say(msg as text)
		set category = "Roleplay"
		if(usr.Dead) return
		if(!msg) return
		msg=copytext(msg,1,600)
		if(usr.Groupname=="")
			range() << "<font color=[usr.SayFont]>[usr] says<font color = white>: [html_encode(msg)]"
		else
			range() <<  "<font color = white>(</font>[usr.Groupname]<font color = white>)</font><font color=[usr.SayFont]>[usr] says:<font color = white> [html_encode(msg)]</font>"
		text2file("[usr] says: [html_encode(msg)]","Chatlog.txt")
	Shout(msg as text)
		set category = "Roleplay"
		if(usr.Dead) return
		if(!msg) return
		msg=copytext(msg,1,600)
		if(usr.Groupname=="")
			range(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: [html_encode(msg)]"
		else
			range(16) << "<font color = white>(</font><font color = white>)</font><font color=[usr.SayFont]>[usr] yells: [html_encode(msg)]"
		text2file("[usr] shouts: [html_encode(msg)]","Chatlog.txt")

	Think(msg as text)
		set category = "Roleplay"
		if(usr.Dead) return
		if(!msg) return
		msg=copytext(msg,1,600)
		if(usr.Groupname=="")
			range() << "<font color=[usr.SayFont]>[usr] thinks<font color = white>:<i> [html_encode(msg)]</i>"
		else
			range() << "<font color = white>(</font>[usr.Groupname]<font color = white>)</font><font color=[usr.SayFont]>[usr] thinks:<i> [html_encode(msg)]</i>"
		text2file("[usr] thinks: [html_encode(msg)]","Chatlog.txt")
	Whisper(msg as text)
		set category = "Roleplay"
		if(usr.Dead) return
		if(!msg) return
		msg=copytext(msg,1,600)
		for(var/mob/M in range())
			M << "<font color=[usr.SayFont]>[usr] whispers something..."
		for(var/mob/M in range(2))
			M << "<font color=[usr.SayFont]>[usr] whispers: [html_encode(msg)]"
		text2file("[usr] whispers: [html_encode(msg)]","Chatlog.txt")
	Emote()
		set name = "Roleplay"
		set category = "Roleplay"
		usr.overlays += 'RPflag.dmi'
		var/msg = input("Roleplay") as message | null
		if(msg == null)
			usr.overlays -= 'RPflag.dmi'
			return
		if(msg == "")
			usr.overlays -= 'RPflag.dmi'
			return
		if(msg == " ")
			usr.overlays -= 'RPflag.dmi'
			return
		else
			range() << "<i><b><font color=[usr.SayFont]>---| [usr] [msg] |---"
			usr.progress_activity += 1
			usr.overlays -= 'RPflag.dmi'
			SaveChar()
			for(var/mob/M in world)
				if (Moderators.Find(M.ckey))
					M << output("<i><b><font color='#FFFF00'>---| [usr] [msg] |---", "rpwindow.rpoutput")
				if (Admins.Find(M.ckey))
					M << output("<i><b><font color='#FFFF00'>---| [usr] [msg] |---", "rpwindow.rpoutput")

	Dice()
		set name = "Roll Dice"
		set category = "Roleplay"
		switch(input("Are you sure you wish to roll a 10 sided dice?") in list ("Yes","No"))
			if("Yes")
				var/amout = rand(1,10)
				range() << "[usr] has rolled a 10 sided dice! They have rolled [amout]!"
			if("No")
				return

	Turn()
		set category = "Roleplay"
		if(usr.Dead) return
		if(usr.dir==NORTH)
			usr.dir=EAST
			return
		if(usr.dir==EAST)
			usr.dir=SOUTH
			return
		if(usr.dir==SOUTH)
			usr.dir=WEST
			return
		if(usr.dir==WEST)
			usr.dir=NORTH
			return

	Steal()
		set category = "Roleplay"
		var/amount = 0
		if(usr.Dead) return
		for(var/mob/M in get_step(src,dir))
			if(M.KO&&usr.move&&M.credit&&M.client)
				amount = rand(1,M.credit)
				M.credit -= amount
				usr.credit += amount
				range(5) << "[usr] has stolen [amount] credits from [M]!"
				if(M.ckey&&src.ckey) text2file("[usr] steals [amount] credits from [M]","Attacklog.txt")

	AFK()
		set category="Commands"
		if(usr.AFK > 1)
			usr.AFK = 0
			usr << "You've returned, your AFK status is fixed."
		if(usr.AFK < 1)
			world << "[usr] has gone AFK."
			usr.overlays += 'AFK.dmi'
			usr.AFK = 1
		else
			world << "[usr] has returned from AFK."
			usr.overlays -= 'AFK.dmi'
			usr.AFK = 0
	Drop_Credits()
		set category = "Commands"
		if(usr.Dead) return
		var/obj/Credit_Chip/A = new
		var/amount = input("How much would you like to drop?") as num
		if(amount > usr.credit)
			return
		if(amount <= 0)
			return
		A.value = amount
		usr.credit -= amount
		A.loc = usr.loc

mob/verb/Who()
	set category = "Commands"
	var/amount=0
	var/Who={"<html><center>
<head><title>Who's Online</title><body>
<body bgcolor="#000000"><font family='Comic Sans MS'><font size=2><font color="#0099FF"><b>
</body><html>"}
	for(var/mob/M) if(M.client) amount+=1
	for(var/mob/M) if(M.client) Who+={"<html><center>
<head><title>Who's Online</title><body>
<body bgcolor="#000000"><font family='Comic Sans MS'><font size=2><font color="#0099FF"><b>
<br><font color=white>[M.key]
</body><html>"}
	Who+={"<html>
	<head><title></head></title><body>
	<body bgcolor="#000000"><font family='Comic Sans MS'><font size=2><font color=red><b>
	<br><u>[amount] player(s) online</u>
	</body><html>"}
	usr<<browse(Who,"window=Who;size=200x400")
	Who={"<html><center>
<head><title>Who's Online</title><body>
<body bgcolor="#000000"><font family='Comic Sans MS'><font size=2><font color="#0099FF"><b>
</body><html>"}