mob
	var
		Groupname = ""
		Groupleader = 0
		Guildrank = ""

	Group/verb
		Start_Group()
			set category = "Group"
			if(usr.Dead) return
			var/msg = input("What would you like to call your group?") as text
			if(msg=="")
				return
			else
				usr.Groupname = "[msg]"
				usr.Groupleader = 1
				usr.verbs -= /mob/Group/verb/Start_Group
				usr.verbs += /mob/Group/verb/Leave_Group
				usr.verbs += /mob/Group/verb/Change_Rank
				usr.verbs += /mob/Group/verb/Recruit
				usr.verbs += /mob/Group/verb/Boot_From_Group

		Leave_Group()
			set category = "Group"
			if(usr.Dead) return
			switch(input("Are you sure you wish to leave your group?") in list("Yes","No"))
				if("Yes")
					usr.Groupname = ""
					usr.Groupleader=0
					usr.verbs += /mob/Group/verb/Start_Group
					usr.verbs -= /mob/Group/verb/Leave_Group
					usr.verbs -= /mob/Group/verb/Recruit
					usr.verbs -= /mob/Group/verb/Boot_From_Group
					usr.verbs -= /mob/Group/verb/Change_Rank

		Recruit()
			set category = "Group"
			if(usr.Dead) return
			var/list/V = new/list
			for(var/mob/M in view())
				if(M.client)
					if(M.Groupname =="")
						V.Add(M)
			var/mob/A=input("Who would you like to ask to join your group?") in V
			if(A==null)
				return
			switch(alert(A,"[usr] has invited you to their group, [usr.Groupname]","","Accept","Deny"))
				if("Accept")
					A.Groupname = "[usr.Groupname]"
					A.verbs -= /mob/Group/verb/Start_Group
					usr.verbs += /mob/Group/verb/Leave_Group
					for(var/mob/B in world)
						if(B.Groupname=="[usr.Groupname]")
							B << "[A] has joined [usr.Groupname]"
		Change_Rank()
			set category = "Group"
			if(usr.Dead) return
			var/list/V = new/list
			for(var/mob/M in world)
				if(M.Groupname =="[usr.Groupname]")
					V.Add(M)
			var/mob/A=input("Whose rank would you like to change?") in V
			if(A==null)
				return
			if(A.Groupleader&&!usr==A)
				usr << alert("You cannot change other Guild Leaders ranks")
				return
			switch(input("What would you liek to change [A]'s rank to?") in list("Member","Recruiter","Leader"))
				if("Member")
					A.Guildrank = "Member"
					A.Groupleader = 0
				if("Recruiter")
					A.Guildrank = "Recruiter"
					A.Groupleader = 0
					A.verbs += /mob/Group/verb/Recruit
					A.verbs += /mob/Group/verb/Boot_From_Group
				if("Leader")
					A.Guildrank = "Leader"
					A.Groupleader = 1
					A.verbs += /mob/Group/verb/Recruit
					A.verbs += /mob/Group/verb/Change_Rank
					A.verbs += /mob/Group/verb/Boot_From_Group

		Boot_From_Group()
			set category = "Group"
			if(usr.Dead) return
			var/list/V = new/list
			for(var/mob/M in world)
				if(M.Groupname =="[usr.Groupname]")
					V.Add(M)
			var/mob/A=input("Who would you like to boot from your group?") in V
			if(A.Groupleader&&!A==usr)
				usr << alert("You cannot boot other guild leaders!")
				return
			for(var/mob/B in world)
				if(B.Groupname=="[usr.Groupname]")
					B << "[A] has been booted from the group!"
			A.Groupname = ""
			A.verbs += /mob/Group/verb/Start_Group
			A.verbs -= /mob/Group/verb/Leave_Group
			A.verbs -= /mob/Group/verb/Recruit
			A.verbs -= /mob/Group/verb/Boot_From_Group
			A.verbs -= /mob/Group/verb/Change_Rank