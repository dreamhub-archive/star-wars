var const/PERKS_PATH = "PerkDatabase.sav"
var perks[0]

proc/save_perks()
	var savefile/s = new (PERKS_PATH)
	s << perks

proc/load_perks()
	if(fexists(PERKS_PATH))
		var savefile/s = new (PERKS_PATH)
		s >> perks

atom/var
	note = ""
	requirement = 0
	list/prequirement

mob/var
	RPL = 0
	RPP = 0
	SP = 0

mob/Admin
	verb
		Give_RPL(mob/M in world)
			set category="Admin"
			var/amount = input("How many RPP do you wish to award?") as num
			M.RPL += amount
			M.RPP += amount
			M.SP += (amount)
		Give_Credits(mob/M in world)
			set category="Admin"
			var/amount = input("How many credits do you wish to award?") as num
			M.credit += amount

obj/perk
	var
		point_cost = 0
		reqs = ""
obj/perk
	Basic
		name = "YadaYada"
		icon_state = ""
		desc = ""
		note = ""
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><[icon]</BIG> [desc]<br><br> Notes: [note]"

	ArmourI
		name = "Light Armor Proficiency"
		icon = 'armour1.png'
		icon_state = ""
		desc = "This Character is able to wear the lowest forms of armor, not being able to wear anything that offers more than 20 armor points."
		note = "**Feat**"
		reqs = "None"
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br>[icon]<br><br> [desc]<br><br> Notes: [note]"

	ArmourII
		name = "Medium Armor Proficiency"
		icon = 'armour2.png'
		icon_state = ""
		desc = "This Character is able to wear medium level armours. Not being able to wear anything that offers more than 40 armour."
		note = "**Feat**"
		reqs = "Light Armour Proficiency"
		prequirement = list(/obj/perk/ArmourI)
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG><br><br> [desc]<br><br> Notes: [note]"

	ArmourIII
		name = "Heavy Armour Proficiency"
		icon = 'armour3.png'
		icon_state = ""
		desc = "This Character is capable of wearing any armours. With no limit on the maximum benefit they can gain from them."
		note = "**Feat**"
		reqs = "Medium Armour Proficiency"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG><br><br> [desc]<br><br> Notes: [note]"

	CautionI
		name = "Natural Caution"
		icon = 'caution1.png'
		desc = "This Character has an understanding of his surroundings due to their above average level of caution. The debuff taken from Flank and Back Attacks are reduced by 2."
		note = "**Feat**"
		reqs = "None"
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br>[icon]<br><br> [desc]<br><br> Notes: [note]"

	CautionII
		name = "Trained Caution"
		icon = 'caution2.png'
		desc = "This Character is extremely aware of things happening around them due to their very high levels of caution. The debuff taken from Flank and Back Attacks are reduced by 4."
		note = "**Feat**"
		reqs = "Natural Caution"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG><br><br> [desc]<br><br> Notes: [note]"

	CautionIII
		name = "Innate Caution"
		icon = 'caution3.png'
		desc = "This Character is almost all-knowing of things happening around them due to their extreme levels of caution. They are now immune to the Flank Debuff and reduce Back Attacks Debuff by 6"
		note = "**Feat**"
		reqs = "Trained Caution"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	ConditioningI
		name = "Natural Conditioning"
		icon = 'conditioning1.png'
		desc = "This character has got a naturally high stamina reserve, which enables them to do more within fights. Raises their stamina by 10 Points!"
		note = "**Feat**"
		reqs = ""
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	ConditioningII
		name = "Heightened Conditioning"
		icon = 'conditioning2.png'
		desc = "With dedication, and a natural heightened reserve this character has managed to push their stamina levels far higher than they were previously. Now known to be a persistent fighter. Boosts Stamina by 20 Points! (Including Previous 10)"
		note = "**Feat**"
		reqs = "Natural Conditioning"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	ConditioningIII
		name = "Unbound Conditioning"
		icon = 'condition3.png'
		desc = "The pinnacle of their races physical condition, seeming having a stamina reserve that is endless to those whom they fight. Their stamina levels are boosted by 30 points! (Including all previous boosts)"
		note = "**Feat**"
		reqs = "Heightend Conditioning"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	ToughnessI
		name = "Natural Toughness"
		icon = 'toughness1.png'
		desc = "This character has a natural toughness to their being, which in turn gives them increased vitality compared to others of their race. Boosts Vitality by 10 points."
		note = "**Feat**"
		reqs = ""
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	ToughnessII
		name = "Honed Toughness"
		icon = 'toughness2.png'
		desc = "On top of their natural toughness, this characters has taken efforts to go above and beyond that level and trained in order to achieve a further level of toughness. Boosts Vitality by 30 Points (Including prior 10 from Natural)"
		note = "**Feat**"
		reqs = "Natural Toughness"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	ToughnessIII
		name = "Untold Toughness"
		icon = 'toughness3.png'
		desc = "This character has managed to reach a level of toughness that puts them among the top beings in the galaxy in such regard, through a natural gift and insane dedication they have achieved the most tough being possible for their person. Boosts Vitality by 50 Points. (Including the previous 30 from other perks)"
		note = "**Feat**"
		reqs = "Honed Toughness"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	GearHeadI
		name = "Level One Gear Head"
		icon = 'gearhead1.png'
		desc = "This droid has undergone upgrades to it's armored plating that encased it's hardware. With this in mind, it has become far more protected against assaults. Armor Stat is boosted by 20 Points!"
		note = "**Feat**"
		reqs = ""
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	GearHeadII
		name = "Level Two Gear Head"
		icon = 'gearhead2.png'
		desc = "On top of undergoing upgrades to its armored plating, this droid has also reinforced it's bionic skeleton and in turn has gained even further levels of protection than the previous level. Boosts Armor by 40 Points!"
		note = "**Feat**"
		reqs = "Level One Gear Head"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	GearHeadIII
		name = "Level Three Gear Head"
		icon = 'gearhead3.png'
		desc = "Along with all the other upgrades it had received, this droid has also managed to cover up any openings in it's mechanisms, meaning the opportunity to cause lasting damage is reduced somewhat. Boosts Armor by 60 Points!"
		note = "**Feat**"
		reqs = "Level Two Gear Head"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	EmpathyI
		name = "Empathy"
		icon = 'empathy1.png'
		desc = "This character is empathetic to others around them, and have a general affinity to healing and taking care of others physically, through this their efforts at healing garner boost to their healing of +3"
		note = "**Feat**"
		reqs = ""
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	EmpathyII
		name = "Heightened Empathy"
		icon = 'empathy2.png'
		desc = "This characters Empathy is on another level entirely, not only are they an great healer and capable of soothing wounds that anyone suffers with ease; but through this their healing efforts are increased by +6."
		note = "**Feat**"
		reqs = "Empathy"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	EmpathyIII
		name = "Absolute Empathy"
		icon = 'empathy3.png'
		desc = "This character's empathy is second to none, and their ability to tend to the injured; including themselves is also on a different level entirely. With this in mind, their healing efforts are boosted by +12."
		note = "**Feat**"
		reqs = "Heightened Empathy"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	DuelingI
		name = "Novice Dueling"
		icon = 'dueling1.png'
		desc = "This character has taken up the art of dueling, specifically with melee weapons. When using weapons with ranges of One or Two tiles, they may gain the added debuff to their opponent. At the Novice Level this is -2 Dexterity to their target. This also stacks with the Staggered Status."
		note = "**Feat**"
		reqs = ""
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	DuelingII
		name = "Intermediate Dueling"
		icon = 'dueling2.png'
		desc = "Through a lot of dedication and time, this character has in turn become somewhat proficient with dueling and has managed to increase the debuff they apply to an opponent when using weapons which only have a range of one or two tiles. The debuff at Intermediate level is -4 Dexterity to their Target. Stacks with Staggered Status."
		note = "**Feat**"
		reqs = "Novice Dueling"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	DuelingIII
		name = "Master Dueling"
		icon = 'dueling3.png'
		desc = "This character is a master of dueling in their own right, capable of many incredible feats and truly a force to be reckoned with should one engage them within melee based combat. When using a weapon with One or Two tile range, they benefit from the debuff at master level; which is -6 to their target. Stacking with Staggered Status."
		note = "**Feat**"
		reqs = ""
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	BlasterI
		name = "Blaster Proficiency I"
		icon = 'blaster.png'
		desc = "This character has gained a further understanding of a blaster pistol, and in turn can now fire Two shots a turn!"
		note = "**Feat**"
		reqs = ""
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	BlasterII
		name = "Blaster Proficiency II"
		icon = 'blaster.png'
		desc = "This character has gained a great level of understanding of a blaster pistol, and in turn can now fire Three shots a turn!"
		note = "**Feat**"
		reqs = "Blaster Proficiency I"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	BlasterIII
		name = "Blaster Proficiency III"
		icon = 'blaster.png'
		desc = "This character has reached the pinnacle of mastery with a blaster pistol, and in turn can now fire Four shots a turn!"
		note = "**Feat**"
		reqs = "Blaster Proficiency II"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	BlasterRifleI
		name = "Blaster Rifle Proficiency I"
		icon = 'blasterrifle.png'
		desc = "This character has gained a further understanding of a blaster rifle, gaining access to it's charged blast. Increasing the damage of the blast by 10 points!"
		note = "**Feat**"
		reqs = ""
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	BlasterRifleII
		name = "Blaster Rifle Proficiency II"
		icon = 'blasterrifle.png'
		desc = "This character has gained a further understanding of a blaster rifle, gaining access to it's charged blast. Increasing the damage of the blast by 20 points!"
		note = "**Feat**"
		reqs = "Blaster Rifle Proficiency I"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	BlasterRifleIII
		name = "Blaster Rifle Proficiency III"
		icon = 'blasterrifle.png'
		desc = "This character has gained a further understanding of a blaster rifle, gaining access to it's charged blast. Increasing the damage of the blast by 30 points!"
		note = "**Feat**"
		reqs = "Blaster Rifle Proficiency II"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	SniperRifleI
		name = "Sniper Rifle Proficiency I"
		icon = 'blasterrifle.png'
		desc = "This character has gained a further understanding of a Sniper rifle, able to take advantage of it's range and in turn debuff their opponent by -1 dexterity per tile between them, maxing at -4."
		note = "**Feat**"
		reqs = ""
		point_cost = 5
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	SniperRifleII
		name = "Sniper Rifle Proficiency II"
		icon = 'blasterrifle.png'
		desc = "This character has gained a further understanding of a Sniper rifle, able to take advantage of it's range and in turn debuff their opponent by -2 dexterity per tile between them, maxing at -8."
		note = "**Feat**"
		reqs = "Sniper Rifle Proficiency I"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	SniperRifleIII
		name = "Sniper Rifle Proficiency III"
		icon = 'blasterrifle.png'
		desc = "This character has gained a further understanding of a Sniper rifle, able to take advantage of it's range and in turn debuff their opponent by -3 dexterity per tile between them, maxing at -15."
		note = "**Feat**"
		reqs = "Sniper Rifle Proficiency II"
		point_cost = 500
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

// Weapon Focus Feats

	BlasterFocus
		name = "Weapon Focus: Blaster"
		icon = 'blaster.png'
		desc = "This character's primary weapon of choice is a Blaster, or otherwise known as a blaster Pistol. With this, their blaster shots gain an additional 5 damage."
		note = "**Feat**"
		reqs = ""
		point_cost = 10
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	BlasterRifleFocus
		name = "Weapon Focus: Blaster Rifle"
		icon = 'blaster.png'
		desc = "This character's primary weapon of choice is a Blaster Rifle, in any form that fits under the type 'Blaster Rifle'. Their shots gain an additional 5 damage."
		note = "**Feat**"
		reqs = ""
		point_cost = 10
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	SniperRifleFocus
		name = "Weapon Focus: Sniper Rifle"
		icon = 'sniper.png'
		desc = "This characters primary weapon of choice is a Sniper Rifle, any weapons that fit under this type of weapon gain an additional 5 damage when used by this character."
		note = "**Feat**"
		reqs = ""
		point_cost = 10
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	FlameThrowerFocus
		name = "Weapon Focus: Flamethrower"
		icon = 'sniper.png'
		desc = "This characters primary weapon of choice is a Flamethrower, from this any Flamethrower type weapon will apply an extra 5 damage to the burn status' damage, per turn."
		note = "**Feat**"
		reqs = ""
		point_cost = 10
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	BladedWeaponFocus
		name = "Weapon Focus: Bladed Weapon"
		icon = 'sword.png'
		desc = "This character's primary weapon of choice is a Bladed Weapon, any weapon that falls into this type will benefit from an increase in damage of 10 points."
		note = "**Feat**"
		reqs = ""
		point_cost = 10
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

	SaberFocus
		name = "Weapon Focus: Lightsaber"
		icon = 'sword.png'
		desc = "This character's primary weapon of choice is a Bladed Weapon, any weapon that falls into this type will benefit from an increase in damage of 10 points."
		note = "**Feat**"
		reqs = ""
		point_cost = 10
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> <br><br>[desc]<br><br> Notes: [note]"

// Rank Feats
///Upper Ranks Feats

	GrandM
		name = "Jedi Grandmaster"
		desc = "The Jedi Grandmaster. The leader of the Jedi, and the one guiding all others of the force. <bold> This Character gains +5 Fortitude for each Force Sensitive under their wing, Cappting at +20. The current boost is: 0 (Add to Flashable Stat)</bold>"
		note = "Rank Feat"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

	DarkLord
		name = "Dark Lord of the Sith"
		desc = "The Dark Lord of the Sith. A being believed only in legends and myths. <bold>This character gains +5 Intel per Force Sensitive they kill. Hitting a cap of +20. The current boost is: 0 (Add to Flashable Stat)</bold>"
		note = "**Rank Feat**"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

///Medium Ranks Feats

	Mandalore
		name = "Mandalore"
		desc = "The Legendary Mandalore; Ruler of the Mandalorians and one many believe to be myth. <bold> .</bold>"
		note = "**Rank Feat**"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

	Chancellor
		name = "Chancellor"
		desc = "This character is the legendary Mandalore; an individual feared across the galaxy due to their feats in combat. Furthermore this individual is the leader of the Mandalorians."
		note = "This character is the leader of the Mandalorians and as such, any Mandalorians fighting alongside him gain a +10 to strength and vitality."
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

///Lesser Rank Feats

	Pirate_Lord
		name = "Pirate Lord"
		desc = "The Pirate Lord, the being solely responsible for Piracy in the universe and a being acquainted with the shadier side of the galaxy. <bold>This Character has access to one NPC Enforcer, any species. It will the same stats as the pirate lord, except it will have 70 Strength and 80 Health.</bold>"
		note = "**Rank Feat**"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

	Colony_Leader
		name = "Colony Leader"
		desc = "The Colony Leader, is the individual who is in charge of the charter to Taris. Capable of calling support when needed! <bold>This Character may have two NPC Bodyguards join him in combat once it begins. These bodyguards may hold one weapon of the player's choice, and operate as equal to his own stats but only have 35 Health.</bold>"
		note = "**Rank Feat**"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

//Occupation Feats

	Medical_Expert
		name = "Medical Expert"
		desc = "This character has an indepth knowledge of current medical practices and are capable of inventing their own with enough time devoted."
		note = "**Occupational Feat**"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

	Smuggler
		name = "Smuggler"
		desc= "This character has an indepth knowledge of the 'back alleyes' of this world, and are the primary source of gathering anything in this galaxy."
		note = "**Occupational Feat**"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

	Cyberneticist
		name = "Cyberneticist"
		desc = "This character has an indepth knowledge of cybernetics, making them capable of many things should they dedicate the time to them."
		note = "**Occupational Feat**"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> Notes: [note]"

	Demolitionist
		name = "Demolitionist"
		desc = "This character has an indepth knowledge of explosives and weaponry alike, finding their place in the world arming those at the top."
		note = "**Occupational Feat**"
		point_cost = 0
	Click()
		view() << "<center><font color=grey>*[usr] uses [name]* <br><br><BIG>\icon[icon]</BIG> [desc]<br><br> [note]"