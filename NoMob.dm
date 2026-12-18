turf
	NoMob
		icon = 'Rain.dmi'
		icon_state = "Grass"
		name = "NoMob"
		New()
			/*var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I*/
		Enter(atom/a)
			if(ismob(a))
				return 0
			else
				return 1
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