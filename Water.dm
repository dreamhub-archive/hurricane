turf
	var
		Water = 0
obj
	WaterS
	Water
		icon = 'Objects.dmi'
		icon_state = "Water"
		var/Tick = 0
		var/OI = 'Objects.dmi'
		New()
			//src.overlays += new /obj/Dark/
			var/icon/I = new(OI)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I
		/*New()
			sleep(10)
			for(var/turf/T in view(src,1))
				if(T:Fire == 0)
					if(T:name == "Deletion"||T:name == "Launcher"||T:name == "NoMob"||T:name == "Wall"||T:name == "Glass")
						..()
					else
						var/counter = 0
						if(T:name == "Door")
							if(T:icon_state == "Door Closed"||T:icon_state == "Door Closed2")
								counter = 1
						if(counter == 0)
							T:Fire = 1
							var/obj/O = new /obj/Fire(T)
							O:loc = locate(T:x,T:y,T:z)*/
			//src.Cont()
		proc
			Cont()
				if(src.Tick == 75)
					src.icon_state = "Dead"
				else
					src.Tick += 1
					for(var/mob/M in view(src,0))
						if(M.icon_state == "Alive")
							M.Stamina -= 3
							//M<<"<font color =red><b>You have been burnt!"
							if(M.Stamina <= 0)
								M.icon_state = "Dead"
								M<<"<font color =red><b>You have drowned!"
								world<<"<font color =red><b>[M] has died!"
								M<<"<font color =red><i>You have died..."
								M.density = 0
								M.invisibility = 100
								M.see_invisible = 100
								M.HP = 0
								M.Stamina = 100
								M.overlays = 0
					for(var/obj/Fire/T in view(src,1))
						T:Tick = 50
						T:icon_state = "Dead"
					for(var/turf/T in view(src,1))
						if(T:Water == 0)
							if(T:name == "Wall"||T:name == "Window")
								..()
							else
								var/counter = 0
								if(T:name == "Door")
									if(T:icon_state == "Door Closed"||T:icon_state == "Door Closed2")
										counter = 1
								if(counter == 0)
									T:Water = 1
									var/obj/O = new /obj/Water(T)
									O:loc = locate(T:x,T:y,T:z)