#define DEBUG
mob/var/Age=4
mob/var/DeclineAge=6080
mob/var/SAge=4
mob/var/Body=4
mob/var/InclineAge=10
mob/var/AgeStatus="Young"


proc/Initialize()
	world<<"Loading all files..."
	LoadYear()

proc/SaveYear()
	var/savefile/S=new("Year.sav")
	S["Year"]<<Year

proc/LoadYear() if(fexists("Year.sav"))
	var/savefile/S=new("Year.sav")
	S["Year"]>>Year

var/Year=5244
mob/var/BirthYear=0
mob/var/LastYear=1 //The last year they were logged on to the server.
mob/var/DeclineMod=1

proc/Years()
	Year+=0.1
	world<<"It is now month [round((Year-round(Year))*10)] of year [round(Year)] BBY"
	for(var/mob/M) if(M.client)
		M.SAge=Year+4-M.BirthYear
		M.Age+=Year-M.LastYear
		M.LastYear=Year
		if(M.Age<=M.InclineAge)
			M.Body=M.Age
			M.AgeStatus="Young"
		else if(M.Age>=M.DeclineAge) M.AgeStatus="Old"
		else M.AgeStatus="Adult"
		if(M.Age>=M.DeclineAge) M.Body=25-((M.Age-M.DeclineAge)*0.5*M.DeclineMod)
		if(M.Body<0.1)
			view(M)<<"[M] dies from old age."
			M.Death()
			M.Age=4
			M.Body=4
		sleep(1)
	spawn(30000)
	Years()

mob/proc/AgeCheck()
	src<<"It is now month [round((Year-round(Year))*10)] of year [round(Year)]"
	SAge=Year+4-BirthYear
	Age+=Year-LastYear
	LastYear=Year
	if(Age<=InclineAge)
		Body=Age
		AgeStatus="Young"
	else if(Age>=DeclineAge) AgeStatus="Old"
	else AgeStatus="Adult"
	if(Age>=25&&Age<DeclineAge) Body=25
	else if(Age>=DeclineAge) Body=25-(Age-DeclineAge)
	if(Body<0.1)
		view(src)<<"[src] dies from old age."
		Death()
		Age=4
		Body=4
