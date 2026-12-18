// SetIntensity

obj
	var/equiped = 0
	var/Fuel = 0
	Objects
		icon = 'Objects.dmi'
		Propane
			icon_state = "Propane"
			Fuel = 10
			DblClick()
				if(usr.icon_state == "Alive")
					if(src in usr.contents)
						return
					else
						if(src in view(usr,1))
							usr.contents += src
			verb
				Use()
					set category = "Objects"
					if(usr.icon_state == "Alive")
						var/list/W = new()
						for(var/obj/Objects/Welder/I in usr.contents)
							if(I:icon_state == "Welder")
								W += I
						W += "Cancel"
						var/Sel = input(usr,"What do you want to do with the propane?",world.name)in W
						if(Sel == "Cancel")
							return
						else
							Sel:icon_state = "WelderP"
							Sel:Fuel = src.Fuel
							Sel:suffix = "Fuel Left: [Sel:Fuel]"
							del(src)


				Drop()
					set category = "Objects"
					if(usr.icon_state == "Alive")
						usr.contents.Remove(src)
						src.loc = usr.loc
						src.equiped = 0
						src.suffix = ""
		Newspaper
			icon_state = "Newspaper"
			New()
				src.Loop()
			proc
				Loop()
					start
					for(var/obj/Wind/R in view(src,0))
						if(prob(25))
							for(var/obj/Wind/T in view(src,1))
								if(get_dir(src,T) == SOUTHEAST)
									for(var/turf/T1 in view(src,1))
										if(get_dir(src,T1) == SOUTHEAST)
											if(T1:name == "NoMob"||T1:name == "Deletion"||T1:name == "Door")
												..()
											else
												src:loc = locate(T:x,T:y,T:z)
					sleep(30)
					goto start
		Wire_Cutters
			icon_state = "Wire Cutters"
			DblClick()
				if(usr.icon_state == "Alive")
					if(src in usr.contents)
						return
					else
						if(src in view(usr,1))
							usr.contents += src
			verb
				Use()
					set category = "Objects"
					if(usr.icon_state == "Alive")
						if(src.equiped == 1)
							src.equiped = 0
							src.suffix = ""
						else
							for(var/obj/Objects/O in usr.contents)
								if(O:name == "Welder")
									O:icon_state = "WelderP"
									O:suffix = "Fuel Left: [O:Fuel]"
								O:equiped = 0
								O:suffix = ""
							src.equiped = 1
							src.suffix = "Using"
				Drop()
					set category = "Objects"
					if(usr.icon_state == "Alive")
						usr.contents.Remove(src)
						src.loc = usr.loc
						src.equiped = 0
						src.suffix = ""
		Welder
			icon_state = "Welder"
			DblClick()
				if(usr.icon_state == "Alive")
					if(src in usr.contents)
						if(src.icon_state == "WelderP")
							src.icon_state = "Welder"
							var/obj/O = new /obj/Objects/Propane
							O:Fuel = src.Fuel
							src.Fuel = 0
							src.suffix = ""
							O:suffix = "Fuel: [O:Fuel]"
							usr.contents += O
					else
						if(src in view(usr,1))
							usr.contents += src
			verb
				Use()
					set category = "Objects"
					if(usr.icon_state == "Alive")
						if(src.icon_state == "WelderP"||src.icon_state == "UWelderP")
							if(src.equiped == 1)
								src.equiped = 0
								src.suffix = ""
								src.icon_state = "WelderP"
								src.suffix = "Fuel Left: [src.Fuel]"
							else
								for(var/obj/Objects/O in usr.contents)
									if(O:name == "Welder")
										O:icon_state = "WelderP"
										O:suffix = "Fuel Left: [O:Fuel]"
									O:equiped = 0
									O:suffix = ""
								src.equiped = 1
								src.icon_state = "UWelderP"
								src.suffix = "Using, Fuel Left: [src.Fuel]"
				Drop()
					set category = "Objects"
					if(usr.icon_state == "Alive")
						usr.contents.Remove(src)
						src.loc = usr.loc
						src.equiped = 0
						src.suffix = ""