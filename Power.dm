obj
	Power_Lines
		name = "Power Lines"
		icon = 'Turf.dmi'
		New()
			//src.overlays += new /obj/Dark/
			var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I
			//src.Check(
		P1
			icon_state = "Power1"
			density = 1
		P3
			icon_state = "Power3"
			layer = 9
		P4
			icon_state = "Power4"
turf
	Power_Lines
		name = "Power Lines"
		icon = 'Turf.dmi'
		New()
			//src.overlays += new /obj/Dark/
			/*var/icon/I = new(src.icon)
			I.SetIntensity(0.5,0.5,0.5)
			src.icon = I*/
			//src.Check(
		P1
			icon_state = "Power1"
			Enter(atom/a)
				if(isobj(a))
					return 1
				else
					return 0
		P2
			icon_state = "Power2"
			layer = MOB_LAYER+99
			Enter(atom/a)
				if(ismob(a))
					return 1
				else
					if(Power == 1)
						var/ran = rand(1,100)
						if(ran <= 10)
							Power = 0
							for(var/turf/Seat/T in world)
								var/icon/I = new(T:OI)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							for(var/turf/Table/T in world)
								var/icon/I = new(T:OI)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							for(var/turf/Tile/T in world)
								var/icon/I = new(T:OI)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							for(var/turf/Wall/T in world)
								var/icon/I = new(T:OI)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							for(var/turf/Window/T in world)
								var/icon/I = new(T:OI)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							for(var/turf/Door/T in world)
								var/icon/I = new(T:OI)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							for(var/turf/Door2/T in world)
								var/icon/I = new(T:OI)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							for(var/obj/Cot/T in world)
								var/icon/I = new(T:icon)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							for(var/obj/Objects/Newspaper/T in world)
								var/icon/I = new(T:icon)
								I.SetIntensity(0.5,0.5,0.5)
								T:icon = I
							sleep(30)
							world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>We have just lost power. Luckely our loud speaker runs off a generator. We will keep you informed of what is happening. Please stay calm."
							sleep(10)
							if(prob(50))
								var/obj/O = new /obj/Fire(src)
								O:loc = locate(src.x,src.y,src.z)
								world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>The debris that struck the power line also caused an electrical fire! Close all doors and hope that it will die down soon!"
							return 0
							del(a)
						else
							return 1
					else
						return 1
		P3
			icon_state = "Power3"
			layer = 9
		P4
			icon_state = "Power4"
			layer = 8