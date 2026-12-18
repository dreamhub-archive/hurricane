turf
	Door
		icon = 'Turf.dmi'
		icon_state = "Door Closed"
		density = 1
		opacity = 1
		var/OI = 'Turf.dmi'
		var/Owner = null
		var/Locked = 0
		Hidden
			verb
				Lock()
					set src in view(1)
					set category = "Door"
					if(usr.icon_state == "Alive")
						if(src.Owner == usr)
							src.Locked = 1
							usr<<"<font color =red>You locked the door!"
							src.verbs += /turf/Door/Hidden/verb/UnLock
							src.verbs -= /turf/Door/Hidden/verb/Lock
				UnLock()
					set src in view(1)
					set category = "Door"
					if(usr.icon_state == "Alive")
						if(src.Owner == usr)
							src.Locked = 0
							usr<<"<font color =red>You unlocked the door!"
							src.verbs += /turf/Door/Hidden/verb/Lock
							src.verbs -= /turf/Door/Hidden/verb/UnLock
		DblClick()
			if(usr.icon_state == "Alive")
				if(src in view(usr,1))
					if(GameStart == 1)
						if(src.Locked == 0)
							if(src.icon_state == "Door Closed")
								src.icon_state = "Door Opened"
								src.density = 0
								src.opacity = 0
							else
								src.icon_state = "Door Closed"
								src.density = 1
								src.opacity = 1
						else
							usr<<"<font color =red>The door is locked!"
		Enter(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					view(src)<<'Bang.wav'
					new /turf/Tile(src)
					del(a)
				else
					return 1
			else
				if(a:icon_state == "Alive")
					if(src.icon_state == "Door Opened")
						if(a:dir == NORTH)
							return 0
						else
							return 1
					else
						if(a:dir == WEST)
							return 0
						else
							return 1
				else
					return 1
		Exit(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					del(a)
				else
					return 1
			else
				if(a:icon_state == "Alive")
					if(src.icon_state == "Door Opened")
						if(a:dir == SOUTH)
							return 0
						else
							return 1
					else
						if(a:dir == EAST)
							return 0
						else
							return 1
				else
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
			src.verbs += /turf/Door/Hidden/verb/Lock
			if(Power == 0)
				var/icon/I = new(src.OI)
				I.SetIntensity(0.5,0.5,0.5)
				src.icon = I
	Door2
		icon = 'Turf.dmi'
		icon_state = "Door Closed2"
		name = "Door"
		density = 1
		opacity = 1
		var/OI = 'Turf.dmi'
		var/Owner = null
		var/Locked = 0
		Hidden
			verb
				Lock()
					set src in view(1)
					set category = "Door"
					if(usr.icon_state == "Alive")
						if(src.Owner == usr)
							src.Locked = 1
							usr<<"<font color =red>You locked the door!"
							src.verbs += /turf/Door2/Hidden/verb/UnLock
							src.verbs -= /turf/Door2/Hidden/verb/Lock
				UnLock()
					set src in view(1)
					set category = "Door"
					if(usr.icon_state == "Alive")
						if(src.Owner == usr)
							src.Locked = 0
							usr<<"<font color =red>You unlocked the door!"
							src.verbs += /turf/Door2/Hidden/verb/Lock
							src.verbs -= /turf/Door2/Hidden/verb/UnLock
		DblClick()
			if(usr.icon_state == "Alive")
				if(src in view(usr,1))
					if(GameStart == 1)
						if(src.Locked == 0)
							if(src.icon_state == "Door Closed2")
								src.icon_state = "Door Opened2"
								src.density = 0
								src.opacity = 0
							else
								src.icon_state = "Door Closed2"
								src.density = 1
								src.opacity = 1
						else
							usr<<"<font color =red>The door is locked!"
		Enter(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					view(src)<<'Bang.wav'
					new /turf/Tile(src)
					del(a)
				else
					return 1
			else
				if(a:icon_state == "Alive")
					if(src.icon_state == "Door Opened2")
						if(a:dir == WEST)
							return 0
						else
							return 1
					else
						if(a:dir == NORTH)
							return 0
						else
							return 1
				else
					return 1
		Exit(atom/a)
			if(isobj(a))
				if(a:Deadly == 1)
					del(a)
				else
					return 1
			else
				if(a:icon_state == "Alive")
					if(src.icon_state == "Door Opened2")
						if(a:dir == EAST)
							return 0
						else
							return 1
					else
						if(a:dir == SOUTH)
							return 0
						else
							return 1
				else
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
			src.verbs += /turf/Door2/Hidden/verb/Lock
			if(Power == 0)
				var/icon/I = new(src.OI)
				I.SetIntensity(0.5,0.5,0.5)
				src.icon = I
