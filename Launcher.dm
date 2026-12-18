turf
	Deletion
		icon = 'Rain.dmi'
		icon_state = "Grass"
		name = "Deletion"
		New()
			//src.overlays += new /obj/Dark/
			/*var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I*/
		Enter(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					del(a)
		P1
			icon = 'Turf.dmi'
			icon_state = "Power1"
			Enter(atom/a)
				if(isobj(a))
					return 1
				else
					return 0
		o1
			icon = 'Road.dmi'
			icon_state = "l"
		o2
			icon = 'Road.dmi'
			icon_state = "ll"
		o3
			icon = 'Road.dmi'
			icon_state = "r"
		o4
			icon = 'Road.dmi'
			icon_state = "rr"
		o5
			icon = 'Road.dmi'
			icon_state = "1"
		o6
			icon = 'Road.dmi'
			icon_state = "2"
		o7
			icon = 'Road.dmi'
			icon_state = "3"
		o8
			icon = 'Road.dmi'
			icon_state = "4"
		o9
			icon = 'Road.dmi'
			icon_state = "5"
		Side
			icon = 'Road.dmi'
			icon_state = "s"
	Launcher
		icon = 'Rain.dmi'
		icon_state = "Grass"
		density = 1
		name = "Launcher"
		New()
			//src.overlays += new /obj/Dark/
			/*var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I*/
			//src.Launch()
		Enter(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					return 1
			else
				return 0
		proc
			Launch()
				//start
				//sleep(10)
				if(SlowS == 0)
					if(GameEnd == 0)
						if(Cat5 == 1)
							if(GameStart == 1)
								if(DAT == 1)
									if(prob(0.5))
										var/obj/O = new /obj/Deadly/Car(src)
										O:loc = locate(src.x,src.y,src.z)
									else
										if(prob(6))
											var/obj/O = new /obj/Deadly/Tree(src)
											O:loc = locate(src.x,src.y,src.z)
								else
									if(prob(2))
										var/obj/O = new /obj/Deadly/Car(src)
										O:loc = locate(src.x,src.y,src.z)
									else
										if(prob(12))
											var/obj/O = new /obj/Deadly/Tree(src)
											O:loc = locate(src.x,src.y,src.z)
									/*else
										if(prob(8))
											var/obj/O = new /obj/Deadly/Soda_Can(src)
											O:loc = locate(src.x,src.y,src.z)*/
				//goto start
		P2
			icon = 'Turf.dmi'
			icon_state = "Power2"
			Enter(atom/a)
				if(isobj(a))
					return 1
				else
					return 0
		P1
			icon = 'Turf.dmi'
			icon_state = "Power1"
			density = 1
		o1
			icon = 'Road.dmi'
			icon_state = "l"
		o2
			icon = 'Road.dmi'
			icon_state = "ll"
		o3
			icon = 'Road.dmi'
			icon_state = "r"
		o4
			icon = 'Road.dmi'
			icon_state = "rr"
		o5
			icon = 'Road.dmi'
			icon_state = "1"
		o6
			icon = 'Road.dmi'
			icon_state = "2"
		o7
			icon = 'Road.dmi'
			icon_state = "3"
		o8
			icon = 'Road.dmi'
			icon_state = "4"
		o9
			icon = 'Road.dmi'
			icon_state = "5"
		Side
			icon = 'Road.dmi'
			icon_state = "s"
obj
	var
		Deadly = 1
	Deadly
		icon = 'Objects.dmi'
		Deadly = 1
		density = 1
		Glass
			icon_state = "Glass1"
			New()
				walk(src,SOUTHEAST,0)
			Bump(atom/a)
				if(ismob(a))
					if(a:icon_state == "Alive")
						a:HP -= 50
						a<<"<font color =red><b>You were hit by a [src.name]!"
						if(a:HP <= 0)
							a:icon_state = "Dead"
							world<<"<font color =red><b>[a] has died!"
							a<<"<font color =red><i>You have died..."
							a:density = 0
							a:invisibility = 100
							a:see_invisible = 100
							a:HP = 0
						del(src)
					else
						return 1
				else
					if(isobj(a))
						if(a:density == 1)
							if(a:name == "Closet")
								view(a)<<'Bang.wav'
								del(src)
							if(a:name == "Car")
								view(a)<<'Bang.wav'
								del(src)
							if(a:name == "Grill")
								view(a)<<'Bang.wav'
								del(src)
							if(a:name == "Power Lines")
								src.loc = locate(a:x,a:y,a:z)
					else
						if(isturf(a))
							if(a:name == "Wall")
								del(src)
						else
							..()
		/*Soda_Can
			icon_state = "Soda Can"
			New()
				walk(src,SOUTHEAST,0)
			Bump(atom/a)
				if(ismob(a))
					if(a:icon_state == "Alive")
						a:HP -= 30
						a<<"<font color =red><b>You were hit by a [src.name]!"
						if(a:HP <= 0)
							a:icon_state = "Dead"
							world<<"<font color =red><b>[a] has died!"
							a<<"<font color =red><i>You have died..."
							a:density = 0
							a:invisibility = 100
							a:see_invisible = 100
							a:HP = 0
						del(src)
					else
						return 1
				else
					if(isobj(a))
						if(a:density == 1)
							if(a:name == "Closet")
								view(a)<<'Bang.wav'
								del(src)
							if(a:name == "Car")
								view(a)<<'Bang.wav'
								del(src)
							if(a:name == "Grill")
								view(a)<<'Bang.wav'
								del(src)
					else
						if(isturf(a))
							if(a:name == "Wall")
								del(src)
						else
							..()*/
		Car
			icon = 'Cars.dmi'
			New()
				src.icon_state = pick("Blue","Red","Green")
				//src.overlays += new /obj/Dark/
				var/icon/I = new(src.icon)
				I.SetIntensity(0.5,0.5,0.5)
				src.icon = I
				//src.Check()
				walk(src,DIR,0)
			Bump(atom/a)
				if(ismob(a))
					if(a:icon_state == "Alive")
						a<<"<font color =red><b>You were hit by a [src.name]!"
						a:icon_state = "Dead"
						world<<"<font color =red><b>[a] has died!"
						a<<"<font color =red><i>You have died..."
						a:density = 0
						a:invisibility = 100
						a:see_invisible = 100
						a:HP = 0
						a:overlays = 0
						return 1
					else
						src.loc = locate(a:x,a:y,a:z)
				else
					if(isobj(a))
						if(a:density == 1)
							if(a:name == "Closet")
								view(a)<<'Bang.wav'
								sleep(1)
								a:icon_state = ""
								a:density = 0
								//del(a)
							if(a:name == "Car")
								view(a)<<'Bang.wav'
								sleep(1)
								a:icon_state = ""
								a:density = 0
							if(a:name == "Grill")
								view(a)<<'Bang.wav'
								a:icon_state = ""
								a:density = 0
							if(a:name == "Stop Sign")
								view(a)<<'Bang.wav'
								sleep(1)
								a:icon_state = ""
								a:density = 0
								//del(a)
							if(a:name == "Power Lines")
								src.loc = locate(a:x,a:y,a:z)
					else
						if(isturf(a))
							if(a:name == "Wall")
								del(src)
						else
							..()
		Tree
			icon_state = "Tree"
			New()
				//src.overlays += new /obj/Dark/
				var/icon/I = new(src.icon)
				I.SetIntensity(0.5,0.5,0.5)
				src.icon = I
				//src.Check()
				walk(src,DIR,0)
			Bump(atom/a)
				if(ismob(a))
					if(a:icon_state == "Alive")
						a<<"<font color =red><b>You were hit by a [src.name]!"
						a:icon_state = "Dead"
						world<<"<font color =red><b>[a] has died!"
						a<<"<font color =red><i>You have died..."
						a:density = 0
						a:invisibility = 100
						a:see_invisible = 100
						a:HP = 0
						a:overlays = 0
						return 1
					else
						src.loc = locate(a:x,a:y,a:z)
				else
					if(isobj(a))
						if(a:density == 1)
							if(a:name == "Closet")
								view(a)<<'Bang.wav'
								sleep(1)
								a:icon_state = ""
								a:density = 0
								//del(a)
							if(a:name == "Car")
								view(a)<<'Bang.wav'
								sleep(1)
								a:icon_state = ""
								a:density = 0
							if(a:name == "Grill")
								view(a)<<'Bang.wav'
								a:HP -= 1
								if(a:HP <= 0)
									a:icon_state = ""
									a:density = 0
								else
									del(src)
							if(a:name == "Stop Sign")
								view(a)<<'Bang.wav'
								sleep(1)
								a:icon_state = ""
								a:density = 0
								//del(a)
							if(a:name == "Power Lines")
								src.loc = locate(a:x,a:y,a:z)
					else
						return

/*obj
	Bump(atom/a)
		if(src.Deadly == 1)
			if(isturf(a))
				if(a:name == "Window")
					del(a)
				if(a:name == "Wall")
					view(a)<<'Bang.wav'
					if(a:icon_state == "10")
						a:icon_state = "9"
						a:overlays += new /obj/Dark/
					else
						if(a:icon_state == "9")
							a:icon_state = "8"
						else
							if(a:icon_state == "8")
								a:icon_state = "7"
							else
								if(a:icon_state == "7")
									a:icon_state = "6"
								else
									if(a:icon_state == "6")
										a:icon_state = "5"
									else
										if(a:icon_state == "5")
											a:icon_state = "4"
										else
											if(a:icon_state == "4")
												a:icon_state = "3"
					if(a:icon_state == "3")
						a:icon = 'Turf.dmi'
						a:icon_state = "Tile"
						a:name = "Tile"
			del(src)*/