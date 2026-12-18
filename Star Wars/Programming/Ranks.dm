var/ranks={"
<html><center><body bgcolor=black><font size = 4><font color ="black"><MARQUEE BEHAVIOR="alternate" bgcolor="white">The Ranks</MARQUEE></font><font color ="white"><br><br>
King of Naboo:<br>
More To Be Revealed Soon!
</body><html>"}

mob/Moderator/verb/GiveRank()
	set category="Admin"
	var/mob/M=getPlayer("Give the rank to whom?",world)
	switch(input("Give Rank", "", text) in list ("Dantooine Grandmaster", "Dark Lord of the Sith", "Crime Lord","Supreme Commander","Mandalorian Leader","Pirate Lord","King of Naboo","None",))
		if("Dantooine Grandmaster")
			Dantooine_Grandmaster = M.ckey
			M.Give_Rank()
			M.Rank = "Grandmaster"
		if("Dark Lord of the Sith")
			Dark_Lord_of_the_Sith = M.ckey
			M.Give_Rank()
			M.Rank = "Sith Lord"
		if("Crime Lord")
			Crime_Lord = M.ckey
			M.Give_Rank()
			M.Rank = "Crime Lord"
		if("Supreme Commander")
			Supreme_Commander = M.ckey
			M.Give_Rank()
			M.Rank = "Supreme Commander"
		if("Mandalorian Leader")
			Mandalorian_Leader = M.ckey
			M.Give_Rank()
			M.Rank = "Mandalorian Leader"
		if("Pirate Lord")
			PL = M.ckey
			M.Give_Rank()
			M.Rank = "Pirate Lord"
		if("King of Naboo")
			KOB = M.ckey
			M.Give_Rank()
			M.Rank = "King of Naboo"
		if("None")
			return
mob/verb
/*	View_Ranks()
		set category = "Commands"
		usr<<browse(ranks)
		usr<<browse(ranks,"window=[ranks];size=500x350")*/

var
	Dantooine_Grandmaster
	Dark_Lord_of_the_Sith
	Crime_Lord
	Supreme_Commander
	Mandalorian_Leader
	PL
	KOB

proc/SaveRanks()
	var/savefile/F=new("Ranks.sav")
	F["Dantooine_Grandmaster"]<<Dantooine_Grandmaster
	F["Dark_Lord_of_the_Sith"]<<Dark_Lord_of_the_Sith
	F["Crime_Lord"]<<Crime_Lord
	F["Supreme_Commander"]<<Supreme_Commander
	F["Mandalorian_Leader"]<<Mandalorian_Leader
	F["PL"]<<PL
	F["KOB"]<<KOB
	F["A1"]<<ranks

proc/LoadRanks()
	if(fexists("Ranks"))
		var/savefile/F=new("Ranks.sav")
		F["Dantooine_Grandmaster"]>>Dantooine_Grandmaster
		F["Dark_Lord_of_the_Sith"]>>Dark_Lord_of_the_Sith
		F["Crime_Lord"]>>Crime_Lord
		F["Supreme_Commander"]>>Supreme_Commander
		F["Mandalorian_Leader"]>>Mandalorian_Leader
		F["PL"]>>PL
		F["KOB"]>>KOB
		F["A1"]>>ranks

mob/proc
	Remove_Rank()
		if(Dantooine_Grandmaster == src.ckey) Dantooine_Grandmaster=null
		if(Dark_Lord_of_the_Sith == src.ckey) Dark_Lord_of_the_Sith=null
		if(Crime_Lord == src.ckey) Crime_Lord=null
		if(Supreme_Commander == src.ckey) Supreme_Commander=null
		if(Mandalorian_Leader == src.ckey) Mandalorian_Leader=null
		if(PL == src.ckey) PL=null
		if(KOB == src.ckey) KOB=null
		TakeRank(1,1,1,1)
		SaveRanks()
	GivingRank(JGM,DL,SC,Rank,PL,KOB)
		if(JGM) src.verbs+=typesof(/mob/Ranks/JGM/verb/)
		if(DL) src.verbs+=typesof(/mob/Ranks/DL/verb/)
		if(SC) src.verbs+=typesof(/mob/Ranks/SC/verb/)
		if(Rank) src.verbs+=typesof(/mob/Ranks/Mando/verb/)
		if(PL) src.verbs+=typesof(/mob/Ranks/PL/verb/)
		if(KOB) src.verbs+=typesof(/mob/Ranks/KOB/verb/)
	TakeRank(JGM,DL,SC,Rank,PL,KOB)
		if(JGM) src.verbs-=typesof(/mob/Ranks/JGM/verb/)
		if(DL) src.verbs-=typesof(/mob/Ranks/DL/verb/)
		if(SC) src.verbs=typesof(/mob/Ranks/SC/verb/)
		if(Rank) src.verbs-=typesof(/mob/Ranks/Mando/verb/)
		if(KOB) src.verbs-=typesof(/mob/Ranks/KOB/verb/)
		if(PL) src.verbs-=typesof(/mob/Ranks/PL/verb/)
mob/proc
	Give_Rank()
		if(Dantooine_Grandmaster == src.ckey)
			GivingRank(1,0,0,0)
		if(Dark_Lord_of_the_Sith == src.ckey)
			GivingRank(0,1,0,0)
		if(Crime_Lord == src.ckey)
			src.verbs+=typesof(/mob/Ranks/CL/verb/)
		if(Supreme_Commander == src.ckey)
			src.verbs+=typesof(/mob/Ranks/SC/verb/)
		if(Mandalorian_Leader == src.ckey)
			src.verbs+=typesof(/mob/Ranks/Mando/verb/)
		if(PL == src.ckey)
			src.verbs+=typesof(/mob/Ranks/PL/verb/)
		if(KOB == src.ckey)
			src.verbs+=typesof(/mob/Ranks/KOB/verb/)
		SaveRanks()

mob/Ranks/JGM/
	verb
		Recruit()
			set category = "Rank"
			var/mob/M=getPlayer("Give the rank to whom?",view())
			if(M.ForceSensitive)
				if(M.Rank=="Jedi Youngling"||M.Rank=="Jedi Padawan"||M.Rank=="Jedi Knight"||M.Rank=="Jedi Master")
					return
				else
					M.Rank = "Jedi Youngling"
					M<<"You have been recruited by [usr]"

		Exile()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.ForceSensitive)
				if(M.Rank=="Jedi Youngling"||M.Rank=="Jedi Padawan"||M.Rank=="Jedi Knight"||M.Rank=="Jedi Master")
					M.Rank = "Jedi Exile"

		Select_Councilor()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.Rank=="Jedi Youngling"||M.Rank=="Jedi Padawan"||M.Rank=="Jedi Knight"||M.Rank=="Jedi Master")
				if(M.JCouncil)
					M.JCouncil = 0
					M << alert("[usr] has removed your Councilor status!")
					M.TakeRank(1,0,0,0)
				else
					M.JCouncil = 1
					M << alert("[usr] has give you Councilor status!")
					M.verbs += /mob/Ranks/JGM/verb/Recruit
					M.verbs += /mob/Ranks/JGM/verb/Exile
		Create_Holocron()
			set category = "Rank"
			var/obj/H = new/obj/items/Holocrons/Jedi(usr)
			var/list/A=new/list
			A.Add("Battle Meditation")
			A.Add("Push")
			A.Add("Pull")
			A.Add("Listening")
			A.Add("Precoginition")
			A.Add("Sense")
			A.Add("Sense Area")
			A.Add("Conceal")
			A.Add("Heal")
			A.Add("Speed")
			A.Add("Stun")
			A.Add("Shield")
			A.Add("Echo")
			A.Add("Cancel")
			switch(input("Please choose the Force Power you'd like to place into the holocron") in A)
				if("Push")
					H.Type="Push"
				if("Pull")
					H.Type="Pull"
				if("Listening")
					H.Type="Listening"
				if("Precoginition")
					H.Type="Precoginition"
				if("Sense")
					H.Type="Sense"
				if("Sense Area")
					H.Type="Sense Area"
				if("Conceal")
					H.Type="Conceal"
				if("Heal")
					H.Type="Heal"
				if("Speed")
					H.Type="Speed"
				if("Stun")
					H.Type="Stun"
				if("Shield")
					H.Type="Shield"
				if("Echo")
					H.Type="Echo"

		Change_Rank()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.ForceSensitive)
				if(M.Rank=="Jedi Youngling"||M.Rank=="Jedi Padawan"||M.Rank=="Jedi Knight"||M.Rank=="Jedi Master"||M.Rank=="Jedi Exile")
					switch(input("Please choose the rank you wish to give them") in list ("Jedi Youngling","Jedi Padawan","Jedi Knight","Jedi Master","Cancel"))
						if("Jedi Youngling")
							M.Rank = "Jedi Youngling"
							M<<"Your rank has been changed."
						if("Jedi Padawan")
							M.Rank = "Jedi Padawan"
							M<<"Your rank has been changed."
						if("Jedi Knight")
							M.Rank = "Jedi Knight"
							M<<"Your rank has been changed."
						if("Jedi Master")
							M.Rank = "Jedi Master"
							M<<"Your rank has been changed."
mob/Ranks/DL
	verb
		Recruit()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.ForceSensitive)
				if(M.Rank=="Sith Adept"||M.Rank=="Sith Apprentice"||M.Rank =="Sith Knight"||M.Rank=="Sith Master")
					return
				else
					M.Rank = "Sith Adept"
					M<<"You have been recruited by [usr]"

		Exile()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.ForceSensitive)
				if(M.Rank=="Sith Adept"||M.Rank=="Sith Apprentice"||M.Rank =="Sith Knight"||M.Rank=="Sith Master")
					M.Rank = "Sith Exile"

		Select_Councilor()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.Rank=="Sith Adept"||M.Rank=="Sith Apprentice"||M.Rank =="Sith Knight"||M.Rank=="Sith Master")
				if(M.SCouncil)
					M.SCouncil = 0
					M << alert("[usr] has removed your Councilor status!")
					M.TakeRank(0,1,0,0)
				else
					M.SCouncil = 1
					M << alert("[usr] has give you Councilor status!")
					M.verbs += /mob/Ranks/DL/verb/Recruit
					M.verbs += /mob/Ranks/DL/verb/Exile

		Change_Rank()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.ForceSensitive)
				if(M.Rank=="Sith Adept"||M.Rank=="Sith Apprentice"||M.Rank =="Sith Knight"||M.Rank=="Sith Master")
					switch(input("Please choose the rank you wish to give them") in list ("Sith Adept","Sith Apprentice","Sith Knight","Sith Master","Cancel"))
						if("Sith Adept")
							M.Rank = "Sith Adept"
							M<<"Your rank has been changed."
						if("Sith Apprentice")
							M.Rank = "Sith Apprentice"
							M<<"Your rank has been changed."
						if("Sith Knight")
							M.Rank = "Sith Master"
							M<<"Your rank has been changed."
						if("Sith Master")
							M.Rank = "Sith Master"
							M<<"Your rank has been changed."

		Create_Holocron()
			set category = "Rank"
			var/obj/H = new/obj/items/Holocrons/Sith(usr)
			var/list/A=new/list
			A.Add("Lightning")
			A.Add("Choke")
			A.Add("Force Blast")
			A.Add("Push")
			A.Add("Pull")
			A.Add("Listening")
			A.Add("Precoginition")
			A.Add("Sense")
			A.Add("Sense Area")
			A.Add("Conceal")
			A.Add("Speed")
			A.Add("Stun")
			A.Add("Echo")
			A.Add("Cancel")
			switch(input("Please choose the Force Power you'd like to place into the holocron") in A)
				if("Push")
					H.Type="Push"
				if("Pull")
					H.Type="Pull"
				if("Listening")
					H.Type="Listening"
				if("Precoginition")
					H.Type="Precoginition"
				if("Sense")
					H.Type="Sense"
				if("Sense Area")
					H.Type="Sense Area"
				if("Conceal")
					H.Type="Conceal"
				if("Lightning")
					H.Type="Lightning"
				if("Force Blast")
					H.Type="Force Blast"
				if("Speed")
					H.Type="Speed"
				if("Stun")
					H.Type="Stun"
				if("Choke")
					H.Type="Choke"
				if("Echo")
					H.Type="Echo"

mob/Ranks/CL
	verb
		Recruit()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			switch(input(M, "Would you like to join forces with the Crime Lord?") in list ("Yes","No"))
				if("Yes")
					M.Rank ="Rookie"
					M<<"You are now a Rookie in the Crime Lord's forces."
					src<<"[M.name] joined your forces."

		Decomission()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.Rank=="Rookie"||M.Rank=="Loan Shark"||M.Rank=="Drug Dealer"||M.Rank=="Gangster")
				M.Rank="Unemployed"

		Change_Rank()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			switch(input("What rank would you like to give them?") in list ("Rookie","Loan Shark","Drug Dealer","Gangster","Cancel"))
				if("Rookie")
					M.Rank="Rookie"
				if("Loan Shark")
					M.Rank="Loan Shark"
				if("Drug Dealer")
					M.Rank="Drug Dealer"
				if("Gangster")
					M.Rank="Gangster"

		Bounty()
			set category = "Rank"

			if(alert("Place bounties, or view bounties?","Selection","Place Bounty","View Bounties")=="Place Bounty")
				var/mob/M=input("Whom?") in world
				var/money = input("How many credits would you like to put on their head?") as num
				var/descrip = input("Please provide a description for the client.") as text
				if(money > usr.credit)
					return
				else
					usr.credit -= money
					M.bounty += money
					M.bountydescrip = descrip
			else
				for(var/mob/M in world)
					if(M.bounty > 0)
						usr<<"[M]'s bounty description: [M.bountydescrip]"

mob/Ranks/SC
	verb
		Recruit()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			switch(input(M, "Would you like to join the Galactic Police Force?") in list ("Yes","No"))
				if("Yes")
					M.Rank ="PeaceKeeper"

		Change_Rank()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			switch(input("What rank would you like to give them?") in list ("Peace Keeper","Officer","Commanding Offier","Cancel"))
				if("Peace Keeper")
					M.Rank="Peace Keeper"
				if("Officer")
					M.Rank="Officer"
				if("Commanding Officer")
					M.Rank="Commanding Officer"

		Decomission()
			set category = "Rank"
			var/mob/M=getPlayer("Use on who?",view())
			if(M.Rank=="Peace Keeper"||M.Rank=="Officer"||M.Rank=="Commanding Officer")
				M.Rank="Unemployed"
				TakeRank(0,0,1,0)

		Bounty()
			set category = "Rank"
			if(alert("Place bounties, or view bounties?","Selection","Place Bounty","View Bounties")=="Place Bounty")
				var/mob/M=input("Whom?") in world
				var/money = input("How many credits would you like to put on their head?") as num
				var/descrip = input("Please provide a description for the client.") as text
				if(money > usr.credit)
					return
				else
					usr.credit -= money
					M.bounty += money
					M.bountydescrip = descrip
			else
				for(var/mob/M in world)
					if(M.bounty > 0)
						usr<<"[M]'s bounty description: [M.bountydescrip]"

mob/Ranks/Mando/verb/

	Recruit()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		switch(input(M, "Would you like to join the Mandalorians") in list ("Yes","No"))
			if("Yes")
				M.Rank ="Alor'uus"

	Decomission()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		if(M.Rank=="Alor'uus"||M.Rank=="Ver'alor"||M.Rank=="Al'verde")
			M.Rank="Unemployed"
			TakeRank(0,0,1,0)

	Change_Rank()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		switch(input("What rank would you like to give them?") in list ("Alor'uus","Ver'alor","Al'verde","Cancel"))
			if("Alor'uus")
				M.Rank="Alor'uus"
			if("Ver'alor")
				M.Rank="Ver'alor"
			if("Al'verde")
				M.Rank="Al'verde"

mob/Ranks/PL/verb/

	Recruit()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		switch(input(M, "Would you like to join the Pirates?") in list ("Yes","No"))
			if("Yes")
				M.Rank ="First Mate"

	Decomission()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		if(M.Rank=="First Mate"||M.Rank=="Ver'alor"||M.Rank=="Al'verde")
			M.Rank="Unemployed"
			TakeRank(0,0,1,0)

	Change_Rank()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		switch(input("What rank would you like to give them?") in list ("First Mate","Crew member.","Captain","Cancel"))
			if("First Mate")
				M.Rank="First Mate"
			if("Crew member.")
				M.Rank="Crew member"
			if("Captain")
				M.Rank="Captain"


mob/Ranks/KOB/verb/

	Recruit()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		switch(input(M, "Would you like to be one of the King of Naboo's Bodyguards??") in list ("Yes","No"))
			if("Yes")
				M.Rank ="Bodyguard"

	Change_Rank()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		switch(input("What rank would you like to give them?") in list ("Bodyguard","Head Bodyguard","Cancel"))
			if("Bodyguard")
				M.Rank="Bodyguard"
			if("Head Bodyguard")
				M.Rank="Head Bodyguard"

	Decomission()
		set category = "Rank"
		var/mob/M=getPlayer("Use on who?",view())
		if(M.Rank=="Bodyguard"||M.Rank=="Cheif Bodyguard")
			M.Rank="Unemployed"
			TakeRank(0,0,1,0)