turf
	Wall
		icon = 'Wall.dmi'
		icon_state = "10"
		Rcounter = 0
		density = 1
		opacity = 1
		var/OI = 'Wall.dmi'
		dir = SOUTHEAST
		DblClick()
			if(usr.icon_state == "Alive")
				if(src in view(usr,1))
					var/counter = 0
					for(var/obj/Objects/Welder/O in usr.contents)
						if(O:equiped == 1)
							if(O:Fuel >= 1)
								counter = 1
							else
								usr<<"<font color =red>Not enough propane!"
					if(counter == 1)
						if(usr.dismantling == 0)
							usr.dismantling = 1
							usr.DismantlingS = src
							for(var/obj/Objects/Welder/O in usr.contents)
								if(O:equiped == 1)
									O:Fuel -= 1
									var/Fuel1 = O:Fuel
									O:suffix = "Using, Fuel Left: [Fuel1]"
							usr<<"<font color =blue><b>You begin disassembling the wall!"
							sleep(100)
							if(usr.dismantling == 1)
								if(usr.DismantlingS == src)
									if(usr.icon_state == "Alive")
										usr.dismantling = 0
										usr.DismantlingS = null
										var/obj/O = new /obj/BYOS/Metal(src)
										O:loc = locate(src.x,src.y,src.z)
										usr<<"<font color =blue><b>You disassembled the wall!"
										new /turf/Tile(src)
		Enter(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					if(src.icon_state == "3")
						return 1
					else
						if(DAT == 0)
							view(src)<<'Bang.wav'
							if(a:name == "Tree")
								if(src.icon_state == "10")
									src.icon_state = "9"
									//if(/turf/Grass in view(1,src))
										//src.overlays += new /obj/Dark/
								else
									if(src.icon_state == "9")
										src.icon_state = "8"
									else
										if(src.icon_state == "8")
											src.icon_state = "7"
										else
											if(src.icon_state == "7")
												src.icon_state = "6"
											else
												if(src.icon_state == "6")
													src.icon_state = "5"
												else
													if(src.icon_state == "5")
														src.icon_state = "4"
													else
														if(src.icon_state == "4")
															src.icon_state = "3"
							else
								if(a:name == "Car")
									src.icon_state = "3"
									src.density = 0
									src.opacity = 0
									src.name = "Tile"
									del(a)
								else
									del(a)
							if(src.icon_state == "3")
								new /turf/Tile(src)
								/*src.icon = 'Turf.dmi'
								src.icon_state = "Tile"
								src.name = "Tile"
								src.density = 0
								src.opacity = 0*/
						else
							view(src)<<'Glass.wav'
							src.icon_state = "3"
							src.density = 0
							src.opacity = 0
							src.name = "Tile"
						del(a)
				else
					return 1
			else
				if(src.icon_state == "3")
					return 1
				else
					if(a:icon_state == "Dead")
						return 1
		New()
			if(GameStart == 1)
				for(var/obj/Rain/R in view(src,0))
					del(R)
				for(var/obj/Wind/R in view(src,0))
					del(R)
				for(var/obj/Rain2/R in view(src,0))
					del(R)
				for(var/obj/Wind2/R in view(src,0))
					del(R)
				for(var/obj/Water/R in view(src,0))
					R:Tick = 75
					R:icon_state = "Dead"
				for(var/obj/Fire/R in view(src,0))
					R:Tick = 50
					R:icon_state = "Dead"
				if(DAT == 1)
					src.icon_state = "10-2"
				if(DIR == NORTHEAST)
					src.dir = NORTHEAST
				else
					if(DIR == SOUTHEAST)
						src.dir = SOUTHEAST
					else
						if(DIR == SOUTHWEST)
							src.dir = SOUTHWEST
						else
							if(DIR == NORTHWEST)
								src.dir = NORTHWEST
				src.Check()
		proc
			Check()
				start
				if(Power == 1)
					sleep(10)
					goto start
				else
					var/icon/I = new(src.OI)
					I.SetIntensity(0.5,0.5,0.5)
					src.icon = I
					/*/src.overlays += new /obj/Dark/
					sleep(5)
					//src.overlays = 0
					I.SetIntensity(1,1,1)
					src.icon = I
					sleep(5)
					//src.overlays += new /obj/Dark/
					I.SetIntensity(0.5,0.5,0.5)
					src.icon = I
					sleep(5)
					//src.overlays = 0
					I.SetIntensity(1,1,1)
					src.icon = I
					sleep(5)
					//src.overlays += new /obj/Dark/
					I.SetIntensity(0.5,0.5,0.5)
					src.icon = I
					sleep(5)
					//src.overlays = 0
					I.SetIntensity(1,1,1)
					src.icon = I
					sleep(5)
					//src.overlays += new /obj/Dark/
					I.SetIntensity(0.5,0.5,0.5)
					src.icon = I*/