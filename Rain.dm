turf
	var
		Rcounter = 0
	Grass
		icon = 'Rain.dmi'
		icon_state = "Grass"
		var/OI = 'Rain.dmi'
		New()
			//src.overlays += new /obj/Dark/
			var/icon/I = new(src.OI)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I
			//src.Check()
		proc
			Rain()
				var/counter = 0
				for(var/obj/Rain/O in view(src,0))
					counter = 1
				if(counter == 0)
					new /obj/Rain(src.loc)
			Check()
				start
				sleep(10)
				if(src.Rcounter == 1)
					src.Rain()
				else
					goto start
obj
	Dark
		layer = 9
		icon = 'Rain.dmi'
		icon_state = "Dark"
	Snow2
		layer = MOB_LAYER+99
		icon = 'Rain.dmi'
		icon_state = "Snow2"
		name = "Snow"
	Wind2
		layer = MOB_LAYER+100
		New()
			start
			sleep(10)
			if(GameStart == 1 && SlowS == 0)
				for(var/turf/T in view(src,1))
					if(get_dir(src,T) == NORTHWEST)
						if(T:Wcounter == 0)
							if(T:name == "Wall"||T:name == "Window"||T:name == "Door")
								..()
							else
								T:Wcounter = 1
								var/obj/O = new /obj/Wind2(T)
								O:loc = locate(T:x,T:y,T:z)
				src.Activate()
			else
				goto start
		proc
			Activate()
				start
				sleep(7)
				for(var/turf/T in view(src,1))
					if(get_dir(src,T) == NORTHWEST)
						if(T:Wcounter == 0)
							if(T:name == "Wall"||T:name == "Window"||T:name == "Door")
								..()
							else
								T:Wcounter = 1
								var/obj/O = new /obj/Wind2(T)
								O:loc = locate(T:x,T:y,T:z)
				goto start
	Rain2
		layer = MOB_LAYER+100
		New()
			start
			var/counter2 = 0
			for(var/turf/T in view(src,0))
				if(T:name == "Grass"||T:name == "Road"||T:name == "Deletion"||T:name == "Launcher"||T:name == "NoMob"||T:name == "Power Lines"||T:name == "Tile")
					..()
				else
					counter2 = 1
			if(counter2 == 0 && GameStart == 1 && SlowS == 0)
				src.icon = 'Rain.dmi'
				src.icon_state = "Rain"
				var/counter = 0
				for(var/turf/T in view(src,1))
					if(T:name == "Grass"||T:name == "Road")
						counter = 1
				if(counter == 1)
					for(var/turf/T in view(src,1))
						if(get_dir(src,T) == NORTHWEST)
							if(T:Rcounter == 0)
								if(T:name == "Wall"||T:name == "Window"||T:name == "Door")
									..()
								else
									T:Rcounter = 1
									var/obj/O = new /obj/Rain2(T)
									O:loc = locate(T:x,T:y,T:z)
					src.Activate()
			else
				sleep(10)
				goto start
		proc
			Activate()
				start
				sleep(7)
				if(GameEnd == 0)
					var/counter = 0
					for(var/turf/T in view(src,1))
						if(T:name == "Grass"||T:name == "Road")
							counter = 1
					if(counter == 1)
						for(var/turf/T in view(src,1))
							if(get_dir(src,T) == NORTHWEST)
								if(T:Rcounter == 0)
									if(T:name == "Wall"||T:name == "Window"||T:name == "Door")
										..()
									else
										T:Rcounter = 1
										var/obj/O = new /obj/Rain2(T)
										O:loc = locate(T:x,T:y,T:z)
					else
						src.icon_state = ""
					goto start
				else
					src.icon_state = ""
	Wind
		layer = MOB_LAYER+100
		New()
			//start
			//sleep(10)
			//if(GameStart == 1 && SlowS == 0)
			for(var/turf/T in view(src,1))
				if(get_dir(src,T) == DIR)
					if(T:Wcounter == 0)
						if(T:name == "Wall"||T:name == "Window"||T:name == "Door")
							..()
						else
							T:Wcounter = 1
							var/obj/O = new /obj/Wind(T)
							O:loc = locate(T:x,T:y,T:z)
				/*src.Activate()
			else
				goto start*/
		proc
			Activate()
				//start
				//sleep(5)
				for(var/turf/T in view(src,1))
					if(get_dir(src,T) == DIR)
						if(T:Wcounter == 0)
							if(T:name == "Wall"||T:name == "Window"||T:name == "Door")
								..()
							else
								T:Wcounter = 1
								var/obj/O = new /obj/Wind(T)
								O:loc = locate(T:x,T:y,T:z)
				//goto start
	Rain
		layer = MOB_LAYER+100
		icon = 'Rain.dmi'
		icon_state = "Rain"
		New()
			//start
			//var/counter2 = 0
			/*for(var/turf/T in view(src,0))
				if(T:name == "Grass"||T:name == "Road"||T:name == "Deletion"||T:name == "Launcher"||T:name == "NoMob"||T:name == "Power Lines"||T:name == "Tile")
					..()
				else
					counter2 = 1
			if(counter2 == 0 && GameStart == 1 && SlowS == 0)*/
			/*if(DIR == NORTHEAST)
				icon=turn(icon,-90)
			else
				if(DIR == NORTHWEST)
					icon=turn(icon,-180)
				else
					if(DIR == SOUTHWEST)
						icon=turn(icon,90)
					else
						..()*/
			var/counter = 0
			for(var/turf/T in view(src,1))
				if(T:name == "Grass"||T:name == "Road")
					counter = 1
			if(counter == 1)
				for(var/turf/Tile/T in view(src,1))
					if(T:Rcounter == 0)
						T:Rcounter = 1
						var/obj/O = new /obj/Rain(T)
						O:loc = locate(T:x,T:y,T:z)
					//src.Activate()
			//else
				//sleep(10)
				//goto start
		proc
			Activate()
				/*start
				sleep(5)*/
				if(GameEnd == 0)
					var/counter = 0
					for(var/turf/T in view(src,1))
						if(T:name == "Grass"||T:name == "Road")
							counter = 1
					if(counter == 1)
						for(var/turf/T in view(src,1))
							if(get_dir(src,T) == SOUTHEAST)
								if(T:Rcounter == 0)
									if(T:name == "Wall"||T:name == "Window"||T:name == "Door")
										..()
									else
										T:Rcounter = 1
										var/obj/O = new /obj/Rain(T)
										O:loc = locate(T:x,T:y,T:z)
					/*goto start
				else
					src.icon_state = ""*/
	Snow
		layer = MOB_LAYER+100
		icon = 'Rain.dmi'
		icon_state = "Snow"
		New()
			var/counter = 0
			for(var/turf/T in view(src,1))
				if(T:name == "Grass"||T:name == "Road")
					counter = 1
			if(counter == 1)
				for(var/turf/Tile/T in view(src,1))
					if(T:Rcounter == 0)
						T:Rcounter = 1
						var/obj/O = new /obj/Snow(T)
						O:loc = locate(T:x,T:y,T:z)
