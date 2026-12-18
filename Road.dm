obj
	Road
		icon = 'Road.dmi'
		name = "Road"
		New()
			//src.overlays += new /obj/Dark/
			var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I
			//src.Check()
		Stop
			name = "Stop Sign"
			icon_state = "stop"
			density = 1
		Park1
			icon_state = "P1"
		Park2
			icon_state = "P2"
		Park3
			icon_state = "P3"
		Park4
			icon_state = "P4"
turf
	Road
		icon = 'Road.dmi'
		name = "Road"
		New()
			/*var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I*/
		o1
			icon_state = "l"
		o2
			icon_state = "ll"
		o3
			icon_state = "r"
		o4
			icon_state = "rr"
		o5
			icon_state = "1"
		o6
			icon_state = "2"
		o7
			icon_state = "3"
		o8
			icon_state = "4"
		o9
			icon_state = "5"
		Side
			icon_state = "s"
		Stop
			icon_state = "stop"
			density = 1
			Enter(atom/a)
				if(isobj(a))
					if(a:Deadly == 1)
						view(src)<<'Bang.wav'
						new /turf/Road/Side(src)
						del(a)
				else
					return 0
		Grass
			icon_state = "Grass"
		Park1
			icon_state = "P1"
		Park2
			icon_state = "P2"
		Park3
			icon_state = "P3"
		Park4
			icon_state = "P4"
		Closed1
			icon_state = "C1"
			density = 1
		Closed2
			icon_state = "C2"
			density = 1
		Closed3
			icon_state = "C3"
			density = 1
		Closed4
			icon_state = "C4"
			density = 1