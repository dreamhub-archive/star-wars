mob/var/Hair = null
mob/var/HairR = null
mob/var/HairG = null
mob/var/HairB = null
mob/proc
	Hair()
		if(usr.Race=="Twi'lek"|usr.Race=="Nautolan"|usr.Race=="Sith"|usr.Race=="Rodian"|usr.Race=="Kel Dor"|usr.Race=="Wookie")
			return
		if(usr.Race=="Nagai")
			switch(input("Please choose your characters Hair style") in list ("Bald","Dreadlocks","Short","Medium One","Medium Two","Mohawk","Long One","Long Two","Spikey One","Spikey Two","Afro"))
				if("Bald")
					usr.overlays -= Hair
					usr.Hair = null
				if("Short")
					var/newHair = 'Hair1.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Medium One")
					var/newHair = 'Hair2.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Medium Two")
					var/newHair = 'Hair10.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Mohawk")
					var/newHair = 'Hair8.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Dreadlocks")
					var/newHair = 'Hair9.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Long One")
					var/newHair = 'Hair3.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Long Two")
					var/newHair = 'Hair4.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Spikey One")
					var/newHair = 'Hair5.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Spikey Two")
					var/newHair = 'Hair6.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
				if("Afro")
					var/newHair = 'Hair7.dmi'
					newHair += input("Please select your Hair colour") as color
					Hair = newHair
					overlays += Hair
		else
			if(usr.Race=="Arkanian")
				switch(input("Please choose your characters Hair style") in list ("Bald","Short","Dreadlocks","Medium","Long One","Long Two","Mohawk","Spikey One","Spikey Two","Afro"))
					if("Bald")
						usr.overlays -= Hair
						usr.Hair = null
					if("Short")
						usr.overlays -= Hair
						Hair='Hair1.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
					if("Medium")
						usr.overlays -= Hair
						Hair='Hair2.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
					if("Mohawk")
						usr.overlays -= Hair
						Hair='Hair8.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
					if("Dreadlocks")
						usr.overlays -= Hair
						Hair='Hair9.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
					if("Long One")
						usr.overlays -= Hair
						Hair='Hair3.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
					if("Long Two")
						usr.overlays -= Hair
						Hair='Hair4.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
					if("Spikey One")
						usr.overlays -= Hair
						Hair='Hair5.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
					if("Spikey Two")
						usr.overlays -= Hair
						Hair='Hair6.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
					if("Afro")
						usr.overlays -= Hair
						Hair='Hair7.dmi'
						var/Hairred=150
						var/Hairgreen=150
						var/Hairblue=160
						Hair += rgb(Hairred,Hairgreen,Hairblue)
						HairR=Hairred
						HairG=Hairgreen
						HairB=Hairblue
						overlays+=Hair
			else
				if(usr.Race=="Chiss")
					switch(input("Please choose your characters Hair style") in list ("Bald","Short","Dreadlocks","Medium","Long One","Long Two","Mohawk","Spikey One","Spikey Two","Afro"))

						if("Mohawk")
							usr.overlays -= Hair
							Hair='Hair8.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
						if("Dreadlocks")
							usr.overlays -= Hair
							Hair='Hair9.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
						if("Bald")
							usr.overlays -= Hair
							usr.Hair = null
						if("Short")
							usr.overlays -= Hair
							Hair='Hair1.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
						if("Medium")
							usr.overlays -= Hair
							Hair='Hair2.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
						if("Long One")
							usr.overlays -= Hair
							Hair='Hair3.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
						if("Long Two")
							usr.overlays -= Hair
							Hair='Hair4.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
						if("Spikey One")
							usr.overlays -= Hair
							Hair='Hair5.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
						if("Spikey Two")
							usr.overlays -= Hair
							Hair='Hair6.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
						if("Afro")
							usr.overlays -= Hair
							Hair='Hair7.dmi'
							var/Hairred=0
							var/Hairgreen=0
							var/Hairblue=0
							Hair += rgb(Hairred,Hairgreen,Hairblue)
							HairR=Hairred
							HairG=Hairgreen
							HairB=Hairblue
							overlays+=Hair
				else
					switch(input("Please choose your characters Hair style") in list ("Bald","Short","Dreadlocks","Medium","Long One","Long Two","Mohawk","Spikey One","Spikey Two","Afro"))

						if("Mohawk")
							usr.overlays -= Hair
							Hair='Hair8.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair
						if("Dreadlocks")
							usr.overlays -= Hair
							Hair='Hair9.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair
						if("Bald")
							usr.overlays -= Hair
							usr.Hair = null
						if("Short")
							usr.overlays -= Hair
							Hair='Hair1.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair
						if("Medium")
							usr.overlays -= Hair
							Hair='Hair2.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair
						if("Long One")
							usr.overlays -= Hair
							Hair='Hair3.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair
						if("Long Two")
							usr.overlays -= Hair
							Hair='Hair4.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair
						if("Spikey One")
							usr.overlays -= Hair
							Hair='Hair5.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair
						if("Spikey Two")
							usr.overlays -= Hair
							Hair='Hair6.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair
						if("Afro")
							usr.overlays -= Hair
							Hair='Hair7.dmi'
							Hair +=input("Please choose a color") as color
							overlays+=Hair