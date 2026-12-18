
mob
	proc
		SaveChar()
			var/savefile/F = new("Save/[ckey].sav")
			Write(F)
      // Do not add anything more to be saved here
		Loadd()
			if(fexists("Save/[ckey].sav"))
				var/savefile/F = new("Save/[ckey].sav")
				Read(F)
			else
				src << output("You have no saved character","rpwindow.rpoutput")
        // Do not add anything more to be loaded here

mob
	Write(var/savefile/F)
		..()
    // Add any special processing for saving here
		F["x"] << x
		F["y"] << y
		F["z"] << z
		F["loc"] << loc
		F["tverbs"] << verbs

	Read(var/savefile/F)
		..()
		var/tverbs
		F["tverbs"] >> tverbs
		verbs += tverbs
    // Add any special processing for loading here
		if(F["x"]&&F["y"]&&F["z"])
			loc = locate(F["x"], F["y"], F["z"])
		else loc = locate(224,224,1)



				//var/savefile/F=new("Save/[src.ckey].sav")
				//Read(F)
				//sleep(2)
				//if(F["x"]&&F["y"]&&F["z"]) src.Move(locate(F["x"], F["y"], F["z"]))
				//else src.loc = locate(271,229,15)
				//if(!isnull(F["verbs"])) src.verbs.Add(F["verbs"])

// http://www.byond.com/developer/forum/?id=753819&single=1

