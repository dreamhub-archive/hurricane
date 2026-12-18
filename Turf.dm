obj
	Cot
		icon = 'Turf.dmi'
		icon_state = "Cot"
turf
	var
		Wcounter = 0
	Table
		icon = 'Turf.dmi'
		icon_state = "Table"
		density = 1
		var/OI = 'Turf.dmi'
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
									O:suffix = "Using, Fuel Left: [O:Fuel]"
							usr<<"<font color =blue><b>You begin disassembling the table!"
							sleep(100)
							if(usr.dismantling == 1)
								if(usr.DismantlingS == src)
									if(usr.icon_state == "Alive")
										usr.dismantling = 0
										usr.DismantlingS = null
										var/obj/O = new /obj/BYOS/Metal(src)
										O:loc = locate(src.x,src.y,src.z)
										usr<<"<font color =blue><b>You disassembled the table!"
										new /turf/Tile(src)
		Enter(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					view(src)<<'Bang.wav'
					new /turf/Tile(src)
					del(a)
				else
					return 1
			else
				if(a:icon_state == "Dead")
					return 1
		New()
			for(var/obj/Rain/R in view(src,0))
				del(R)
			for(var/obj/Wind/R in view(src,0))
				del(R)
			for(var/obj/Rain2/R in view(src,0))
				del(R)
			for(var/obj/Wind2/R in view(src,0))
				del(R)
			if(Power == 0)
				var/icon/I = new(src.OI)
				I.SetIntensity(0.5,0.5,0.5)
				src.icon = I
	Seat
		icon = 'Turf.dmi'
		icon_state = "Seat"
		var/OI = 'Turf.dmi'
		New()
			for(var/obj/Rain/R in view(src,0))
				del(R)
			for(var/obj/Wind/R in view(src,0))
				del(R)
			for(var/obj/Rain2/R in view(src,0))
				del(R)
			for(var/obj/Wind2/R in view(src,0))
				del(R)
			if(Power == 0)
				var/icon/I = new(src.OI)
				I.SetIntensity(0.5,0.5,0.5)
				src.icon = I

	Tile
		icon = 'Turf.dmi'
		icon_state = "Tile"
		var/OI = 'Turf.dmi'
		New()
			if(GameStart == 1)
				if(Power == 0)
					var/icon/I = new(src.OI)
					I.SetIntensity(0.5,0.5,0.5)
					src.icon = I
	Window
		icon = 'Turf.dmi'
		icon_state = "Window"
		density = 1
		var/OI = 'Turf.dmi'
		Enter(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					if(a:name == "Car"||a:name == "Tree")
						view(src)<<'Glass.wav'
						new /turf/Tile(src)
						del(a)
					else
						del(a)
						var/obj/O = new /obj/Deadly/Glass(src)
						O:loc = locate(src.x,src.y,src.z)
				else
					return 1
			else
				if(a:icon_state == "Dead")
					return 1
		New()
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
			if(Power == 0)
				var/icon/I = new(src.OI)
				I.SetIntensity(0.5,0.5,0.5)
				src.icon = I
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
									O:suffix = "Using, Fuel Left: [O:Fuel]"
							usr<<"<font color =blue><b>You begin melting the window!"
							sleep(100)
							if(usr.dismantling == 1)
								if(usr.DismantlingS == src)
									if(usr.icon_state == "Alive")
										usr.dismantling = 0
										usr.DismantlingS = null
										var/obj/O = new /obj/BYOS/Glass(src)
										O:loc = locate(src.x,src.y,src.z)
										usr<<"<font color =blue><b>You melted the window into glass!"
										new /turf/Tile(src)
