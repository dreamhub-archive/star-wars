mob/var
	bountydescrip=""
	Race = ""
	Occ = ""
	Home = ""
	ForceSensitive = 0
	credit=100

	Health = 0
	MaxHealth = 0
	ArmourH = 0
	MaxArmourH = 0

	Force = 20
	MaxForce = 20
	ForceMastery = 0

	Percision = 0

	Stamina = 0
	Stam = 0

	Strength = 0

	Speed = 0

	Reflex = 0
	Refire=25

	Defence = 0


	Intel = 0

	Fortitude = 0

	JCouncil = 0
	SCouncil = 0
	tmp/move = 1
	bounty = 0
	dead = 0
	Hide=0
	tmp/mining=0
	KO=0
	owner
	attackable=1
	Rank=null
	locator = 0
	list/Dest=new/list

mob/Stat()
	statpanel("[usr.name]")
	stat("","")
	stat("--Character Information--")
	stat("Name:","[name]")
	stat("Race:","[Race]")
	stat("Home Planet:","You were born on [Home]")
	stat("Profession:","You are a [Occ]")
	if(usr.Rank) stat("Rank:","[usr.Rank]")
	stat("--Character Status--")
	stat("Vitality:","You have [usr.Health]/[usr.MaxHealth] Health")
	stat("Armour:","You have [usr.ArmourH]/[usr.MaxArmourH] Armour")
	if(usr.ForceSensitive)
		stat("Force:","You have [Force]/[MaxForce] Force")
	stat("Stamina:","You have [Stamina]/[Stam] Stamina")
	stat("--Character Attributes--")
	stat("Strength:","You have [Strength] Strength")
	stat("Speed:","You have [Speed] Speed")
	stat("Dexterity:","You have [Reflex] Dexterity")
	stat("Durability:","You have [Defence] Durability")
	stat("Precision:","You have [Percision] Precision")
	stat("Intelligence:","You have [Intel] Intelligence")
	stat("Fortitude:","You have [Fortitude] Fortitude")
	if(usr.locator)
		stat("Location:","You are at [x],[y]")
	statpanel("Inventory")
	stat("-->Credits:","You have [credit] credits")
	for(var/obj/items/O in usr.contents)
		stat(O)
	statpanel("Perks")
	stat("-->Roleplay Level:","Your RPL is [RPL]")
	stat("-->Stat Points:","You have [SP] Stat Points")
	stat("-->Roleplay Points:","You have [RPP] Roleplay Points")
	for(var/obj/perk/O in usr.contents)
		stat(O)
	statpanel("NPCS")
	for(var/obj/NPC/N in usr.contents)
		stat(N)