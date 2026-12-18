obj
	Cars
		icon = 'Cars.dmi'
		name = "Car"
		density = 1
		New()
			//src.overlays += new /obj/Dark/
			var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I
			//src.Check()
		Left
			dir = WEST
			Blue
				icon_state = "Blue"
				density = 1
			Green
				icon_state = "Green"
				density = 1
			Red
				icon_state = "Red"
				density = 1
		Right
			dir = EAST
			Blue
				icon_state = "Blue"
				density = 1
			Green
				icon_state = "Green"
				density = 1
			Red
				icon_state = "Red"
				density = 1