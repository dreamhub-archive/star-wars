client/script="<STYLE>BODY {background: #000000; color:white; font-size: 1; font-weight: bold; font-family: 'Verdana'}</STYLE>"
var/list/objs = list ()

world
	hub="Dazzer.TheOuterRim"
	hub_password="DazzCam"
	view = "16x16"
	name = "The Outer Rim!"
	status = "Version 1.0"
	tick_lag=1
	cache_lifespan=0
	loop_checks=0
	map_format = TOPDOWN_MAP
	//map_format = ISOMETRIC_MAP
	New()
		..()
		if(fexists("Admins.sav"))
			var/savefile/F = new ("Admins.sav")
			F["Moderator"] >> Moderators //load the Admin list
			if(isnull(Moderators)) //if this is the first time starting up
				Moderators = new /list //initialise.
			F["Admins"] >> Admins //load the Admin list
			if(isnull(Admins)) //if this is the first time starting up
				Admins = new /list //initialise.
		if(fexists("Perks.sav"))
			var/savefile/B = new ("Perks.sav")
			B >> pdatabase
		Begin()
		spawn(500) progress_loop()

	Del()
		var/savefile/A = new ("Admins.sav")
		A["Moderator"] << Moderators //save the GM
		A["Admins"] << Admins //save the GM list
		var/savefile/B = new ("Perks.sav")
		B << pdatabase
		End()
		..()

proc/Begin()
	spawn() LoadRanks()
	spawn() LoadChronicle()
	spawn() LoadYear()
	spawn() Years()
	spawn() SaveYear()
proc/End()
	spawn() SaveRanks()
	spawn() SaveChronicle()
	spawn() SaveYear()
