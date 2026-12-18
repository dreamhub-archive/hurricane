var
	Ambulance = 0
	Trigger = 0
	GameEnd = 0
obj
	Lights
		icon = 'Ambulance.dmi'
		name = "Light"
		One
			icon_state = "1"
			New()
				pixel_y += 32
		Two
			icon_state = "2"
			New()
				pixel_y += 32
				pixel_x += 32
		Three
			icon_state = "3"
			New()
				pixel_x += 32
	Ambulance
		icon = 'Ambulance.dmi'
		var/N = 47
		var/NE = 1
		var/E =2
		var/E2 = 40
		var/Sound = 0
		dir = NORTH
		layer = MOB_LAYER+99
		Click()
			if(src in view(usr,1))
				if(usr.icon_state == "Alive")
					src.contents += usr
					usr.IA = 1
		New()
			//src.overlays += new /obj/Dark/
			var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I
			//src.Check()
			GoCheck()
		Dir
			North
				dir = NORTH
			NorthEast
				dir = NORTHEAST
			East
				dir = EAST

		proc
			GoCheck()
				Start
				sleep(1)
				if(Ambulance == 1)
					if(src.N >= 1)
						src.N -= 1
						step(src,NORTH)
						goto Start
					else
						if(src.NE >= 1)
							src.NE -= 1
							step(src,NORTHEAST)
							goto Start
						else
							if(src.E >= 1)
								src.E -= 1
								step(src,EAST)
								if(E == 0)
									Minutes = 1
									Tens = 0
									Ones = 0
									world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>The Ambulance has arrived. You have 1 minute to board the ambulance."
									BeginN()
									goto Start
								else
									goto Start
							else
								Ambulance = 0
								goto Start
				else
					if(Trigger == 1)
						if(src.E2 >= 1)
							src.E2 -= 1
							step(src,EAST)
							goto Start
						else
							End()
					else
						goto Start