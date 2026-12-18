//sith acadmy teleport

turf/teleport/Sithin//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/Sithout)
turf/teleport/Sithout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/Sithin)



//Jedi Acadmey Teleport
turf/teleport/Jediin//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/Jediout)
turf/teleport/Jediout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/Jediin)




//Hoth Acadmy teleport

turf/teleport/HothAcadmyiin
	Entered(mob/M)
		if(istype(M,/mob))
			M.loc=locate(/turf/teleport/HothAcadmyout)
turf/teleport/HothAcadmyout
	Entered(mob/M)
		if(istype(M,/mob))
			M.loc=locate(/turf/teleport/HothAcadmyiin)


turf
	CouncilersCHair
		name = "Councilers CHair"
		icon = 'Star wars icons.dmi'
		icon_state = "Councilers CHair"
		density = 0

//Naboo Cave1 teleport

turf/teleport/cave1in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cave1out)
turf/teleport/cave1out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cave1in)


//Naboo Cave1top teleport

turf/teleport/cave1topin//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cave1topout)
turf/teleport/cave1topout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cave1topin)


//Naboo Cave2 teleport

turf/teleport/cave2in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cave2out)
turf/teleport/cave2out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cave2in)


//Naboo Cave3 teleport

turf/teleport/cave3in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cave3out)
turf/teleport/cave3out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cave3in)

//sith hideout teleport

turf/teleport/sithhidein//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/sithhideout)
turf/teleport/sithhideout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/sithhidein)

//space1 teleport

turf/teleport/space1in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/space1out)
turf/teleport/space1out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/space1in)

//space2 teleport

turf/teleport/space2in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/space2out)
turf/teleport/space2out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/space2in)


//space1 teleport

turf/teleport/space3in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/space3out)
turf/teleport/space3out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/space3in)

//dant teleport

turf/teleport/dantin//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/dantout)
turf/teleport/dantout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/dantin)

//a teleport

turf/teleport/ain//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/aout)
turf/teleport/aout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/ain)

//b teleport

turf/teleport/bin//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/bout)
turf/teleport/bout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/bin)

//c teleport

turf/teleport/cin//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cout)
turf/teleport/cout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/cin)

//d teleport

turf/teleport/din//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/dout)
turf/teleport/dout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/din)

//e teleport

turf/teleport/ein//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/eout)
turf/teleport/eout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/ein)

//under teleport

turf/teleport/underin//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/underout)
turf/teleport/underout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/underin)

//under1 teleport

turf/teleport/under1in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/under1out)
turf/teleport/under1out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/under1in)

//ever1 teleport

turf/teleport/ever1in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/ever1out)
turf/teleport/ever1out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/ever1in)

//ever2 teleport

turf/teleport/ever2in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/ever2out)
turf/teleport/ever2out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/ever2in)

//tin teleport

turf/teleport/tinin//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/tinout)
turf/teleport/tinout//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/tinin)

//tin1 teleport

turf/teleport/tin1in//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/tin1out)
turf/teleport/tin1out//the name of our turf
	Entered(mob/M)
		if(istype(M,/mob))//is it a mob that entered?
			M.loc=locate(/turf/teleport/tin1in)

