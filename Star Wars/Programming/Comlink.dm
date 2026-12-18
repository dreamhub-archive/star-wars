
obj/items/Comlink
	icon='Comlink.dmi'
	Verbs=1
	var
		mic_on=1
		speaker_on=1
		freq=1
	proc
		send_signal(T)
			for(var/obj/items/Comlink/R in world)
				spawn() if(R.freq==src.freq) R.recieve_signal(T)


		recieve_signal(T)
			if(!speaker_on)return
			if(istype(src,/obj/items/Comlink)) src.loc<<"<B>\[Radio - [freq]]</B> [T]"
	verb
		Radio(T as text)
			if(!T) return
			if(length(T)> 250) return
			if(usr.muted) return
			send_signal("[usr] radios: <i>[html_encode(T)]</i>")
			hearers()<<"<font color=blue>[usr] speaks into a comlink.</font>"
			text2file("[usr] radios ([freq]): [html_encode(T)]","Chatlog.txt")
		Toggle()
			speaker_on=!speaker_on
			usr<<"You set your radio to [speaker_on]."
		Frequency()
			for(var/obj/items/Comlink/R in usr)
				if(R.freq<5)
					R.freq++
					usr<<"You set your radio's frequency to [R.freq]."
				else
					R.freq=1
					usr<<"You reset your radio's frequency to [R.freq]."