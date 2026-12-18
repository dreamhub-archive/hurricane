turf
	var
		Fire = 0
obj
	Fire
		icon = 'Objects.dmi'
		icon_state = "Fire"
		var/Tick = 0
		New()
			if(DAT == 1)
				src.Tick = 25
			/*sleep(10)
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
				if(src.Tick == 50)
					src.icon_state = "Dead"
				else
					src.Tick += 1
					for(var/mob/M in view(src,0))
						if(M.icon_state == "Alive")
							M.HP -= 10
							M<<"<font color =red><b>You have been burnt!"
							if(M.HP <= 0)
								M.icon_state = "Dead"
								world<<"<font color =red><b>[M] has died!"
								M<<"<font color =red><i>You have died..."
								M.density = 0
								M.invisibility = 100
								M.see_invisible = 100
								M.HP = 0
								M.overlays = 0
					for(var/turf/T in view(src,1))
						if(T:Fire == 0)
							if(T:name == "Wall"||T:name == "Window")
								..()
							else
								var/counter = 0
								if(T:name == "Door")
									if(T:icon_state == "Door Closed"||T:icon_state == "Door Closed2")
										counter = 1
								if(counter == 0)
									T:Fire = 1
									var/obj/O = new /obj/Fire(T)
									O:loc = locate(T:x,T:y,T:z)