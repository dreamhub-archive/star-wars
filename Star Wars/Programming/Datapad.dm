obj/items
	Datapad
		Verbs=1
		icon='Datapad.dmi'
		var/Data = {" <html> <center><b><font color=red><u>Datapad
</center></b></u>
The datapad does not contain any data.
"}
		verb
			Edit_Datapad()
				set src in usr
				if(usr.Dead) return
				src.Data=input(usr,"Edit!","Edit Story",src.Data) as message
			View_Data()
				set src in usr
				if(usr.Dead) return
				usr<<browse(Data)
				winset(usr,"default.Tabs","current-tab=Browser")