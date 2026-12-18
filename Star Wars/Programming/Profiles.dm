mob/var/Oprofile
mob/var
	profile={"<html>
<head><center><title>Character Profile</title></center></head>
<body bgcolor=black text=white><center>
<b>Name:</b> - <br>
<b>Race:</b> - <br>
<b>Coven/Faction:</b> - <br>
<b>Age:</b> - <br>
<b>Birth Place:</b> - <br>
<b>Personality:</b> - <br>
</center><hr><hr>
<b>Description:</b><br>
Not yet created.
<hr><hr>
<b>Background Story:</b><br>
Not yet created.
<br></body>
"}

mob/verb
	Edit_Profile()
		set category = "Commands"
		profile=input(usr,"Edit","Edit Profile",profile) as message

mob/DblClick()
	..()
	if(src.client)
		usr<<browse(src.profile,"window=[src];size=500x350")