client
	North()
		..()
	South()
		..()
	East()
		..()
	West()
		..()
	Northeast()
		return
	Southeast()
		return
	Northwest()
		return
	Southwest()
		return
	Center()
		..()
mob
	var
		Stamina = 100
		dismantling = 0
		Hypo = 0
	Move()
		if(usr.icon_state == "Alive")
			if(usr.Hypo == 0)
				if(usr.Stamina <= 0)
					return
				else
					usr.dismantling = 0
					usr.DismantlingS = null
					usr.Stamina -= 0.5
					var/counter = 0
					for(var/obj/Wind/R in view(usr,0))
						counter = 1
					for(var/obj/Wind2/W in view(usr,0))
						counter = 1
					if(counter == 1)
						usr.Stamina -= 0.5
					..()
		else
			..()