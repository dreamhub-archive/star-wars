var/Chronicle={"<html>
<head><center><title>Chronicle</title></center></head><body>
<center><body bgcolor="#000000"><font size=6><font color="red"><b>
<u>The Timeline!</u></center></font>
<br>
<br>

</body><html>"}

var/WritingChronicle=0
/*mob/verb/Chronicle()
	set category = "Commands"
	src<<browse(Chronicle)
	usr<<browse(Chronicle,"window=[Chronicle];size=500x350")


mob/Moderator/verb/EditChronicle()
	set category="Admin"
	if(!WritingChronicle)
		WritingChronicle=1
		for(var/mob/M) if(Admins.Find(M.ckey)) M<<"[usr] is editing the Chronicle..."
		Chronicle=input(usr,"Edit","Edit Chronicle",Chronicle) as message
		for(var/mob/F) if(Admins.Find(F.ckey)) F<<"[usr] is done editing the Chronicle..."
		WritingChronicle=0
		SaveChronicle()
		LoadChronicle()
	else usr<<"<b>Someone is already editing the Chronicle."*/
proc/SaveChronicle()
	var/savefile/S=new("Chronicle.sav")
	S["Chronicleline"]<<Chronicle
proc/LoadChronicle() if(fexists("Chronicle.sav"))
	var/savefile/S=new("Chronicle.sav")
	S["Chronicleline"]>>Chronicle