obj/var/status
mob/var/status="Conscious"
mob/proc
	UpdateBars()
	//	set background=1
	//	while(src)
	/*		winset(src,"default.status","Text=\"[usr.status]\"")
			winset(src,"default.healthbar","value=[round((usr.Health/usr.MaxHealth)*100)]")
			winset(src,"default.staminabar","value=[round((usr.Stamina/usr.MaxStamina)*100)]")
			winset(src,"default.strengthbar","value=[round((usr.Strength/usr.MaxStrength)*100)]")
			winset(src,"default.reflexbar","value=[round((usr.Reflex/usr.MaxReflex)*100)]")
			winset(src,"default.defencebar","value=[round((usr.Defence/usr.MaxDefence)*100)]")
			winset(src,"default.intelbar","value=[round((usr.Intel/usr.MaxIntel)*100)]")
			winset(src,"default.fortitudebar","value=[round((usr.Fortitude/usr.MaxFortitude)*100)]")
			winset(src,"default.hungerbar","value=[round(usr.HungerLevel)]")
			winset(src,"default.thirstbar","value=[round(usr.ThirstLevel)]")*/
/*			if(ForceSensitive)
				winshow(src,"default.forceseen",1)
				winshow(src,"default.forcebar",1)
				winset(src,"default.forcebar","value=[round((usr.Force/usr.MaxForce)*100)]")
			winset(src,"Character.Charactername","Text=\" Character: [usr.name]\"")
			winset(src,"Character.Race","Text=\" Race: [usr.Race]\"")
			winset(src,"Character.Homeplanet","Text=\" Home: [usr.Home]\"")
			winset(src,"Character.Profession","Text=\" Profession: [usr.Occ]\"")
			if(usr.Rank)
				winshow(src,"Character.Rank",1)
				winset(src,"Character.Rank","Text=\" Rank: [usr.Rank]\"")
			else
				winshow(src,"Character.Rank",0)
			sleep(10)*/
/*	Update_Inventory()//You can place this proc anywhere within your program to update the grid.
		while(src)
			sleep(90)
		//	winset(src,"Inventory.Grid","cells=0x0")//Empties the grid of any existing values to avoid bugs.
			src << output("<center><font size =1><font color = white>You have [usr.credit] credits.","Grid:1,1")//Displays the heading "Name"
			src << output("<center><font size =1><font color = yellow>Item","Grid:1,2")//Displays the heading "Name"
			src << output("<center><font size =1><font color = yellow>Status","Grid:2,2")//Displays the heading "Key"
			var/Row = 2
			for(var/obj/O in usr)//Reads the list of players who should be displayed in the grid.
				Row++//For every person added the row is increased so they dont overlap and hide one another.
				src << output(O,"Grid:1,[Row]")
				//src << output("<center><font size =1>[O.name]","Inventory:1,[Row]")//Displays the player's name.
				src << output("<center><font size =1>[O.status]","Grid:2,[Row]")//Displays the player's key.
*/
mob/verb/
	SwitchCMD()
		set hidden=1
		winset(usr,"default.commandbar","command=\"\"")
	SwitchOOC()
		set hidden=1
		winset(usr,"default.commandbar","command=\"OOC\"")
	SwitchSay()
		set hidden=1
		winset(usr,"default.commandbar","command=\"say\"")
	SwitchThink()
		set hidden=1
		winset(usr,"default.commandbar","command=\"Think\"")
	SwitchShout()
		set hidden=1
		winset(usr,"default.commandbar","command=\"Shout\"")
	SwitchWhisper()
		set hidden=1
		winset(usr,"default.commandbar","command=\"Whisper\"")
	SwitchEmote()
		set hidden=1
		winset(usr,"default.commandbar","command=\"Emote\"")