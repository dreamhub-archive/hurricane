obj
	Closets
		Closet
			var/oicon_state="Closet"
			density = 1
			var
				saved_x
				saved_y
				saved_z
			New()
				src.verbs += /obj/Closets/Closet/Verbs/verb/Open
			Verbs
				verb
					Open()
						set src in view(1)
						set category = "Closet"
						if(usr.icon_state == "Alive")
							src.icon_state = "Closet O"
							src.verbs += /obj/Closets/Closet/Verbs/verb/Close
							src.verbs += /obj/Closets/Closet/Verbs/verb/Get
							src.verbs -= /obj/Closets/Closet/Verbs/verb/Open
					Close()
						set src in view(1)
						set category = "Closet"
						if(usr.icon_state == "Alive")
							src.icon_state = "Closet"
							src.verbs += /obj/Closets/Closet/Verbs/verb/Open
							src.verbs -= /obj/Closets/Closet/Verbs/verb/Get
							src.verbs -= /obj/Closets/Closet/Verbs/verb/Close
					Get()
						set src in view(1)
						set category = "Closet"
						if(usr.icon_state == "Alive")
							var/counter = 0
							var/list/Inv = new()
							for(var/obj/O in src.contents)
								counter += 1
								Inv += O
							if(counter <= 0)
								Inv += "-Empty-"
							Inv += "Cancel"
							var/Get = input(usr,"What would you like to extract from the closet?",world.name)in Inv
							if(Get == "Cancel")
								return
							else
								if(Get == "-Empty-")
									return
								else
									src.contents.Remove(Get)
									usr.contents.Add(Get)
			/*DblClick()
				..()
				for(var/obj/O in usr.contents)
					..()
				if(src in oview(1)) ..()
				else return 0
				if(src.icon_state=="Closet O")
					src.icon_state=src.oicon_state
					for(var/obj/O in src.loc) src.contents+=O
					for(var/mob/M in src.loc) src.contents+=M
				else
					src.icon_state="Closet O"
					for(var/obj/O in src.contents) O.loc=src.loc
					for(var/mob/M in src.contents) M.loc=src.loc*/
			GrillCloset
				icon='Turf.dmi'
				icon_state="Closet"
				name="Closet"
				density=1
				contents=list(new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Usables/Grill_Parts, new /obj/Objects/Wire_Cutters, new /obj/Objects/Wire_Cutters)
obj
	Usables
		Grill_Parts
			icon = 'Objects.dmi'
			icon_state = "Grill Parts"
			DblClick()
				if(src in view(usr,1))
					if(usr.icon_state == "Alive")
						if(src in usr.contents)
							new /obj/Grill(usr.loc)
							del(src)
						else
							if(src in view(usr,1))
								usr.contents += src
			verb
				Drop()
					set category = "Objects"
					if(usr.icon_state == "Alive")
						usr.contents.Remove(src)
						src.loc = usr.loc
		Tile_Parts
			icon = 'Objects.dmi'
			icon_state = "Tile Parts"
			var/Num = 4
			suffix = "4"
			DblClick()
				if(src in view(usr,1))
					if(usr.icon_state == "Alive")
						if(src in usr.contents)
							var/counter = 0
							for(var/turf/T in view(usr,0))
								if(T:name == "Road")
									counter = 1
							if(counter == 0)
								if(src.Num >= 1)
									src.Num -= 1
									src.suffix = "[src.Num]"
									if(src.Num <= 0)
										usr.contents.Remove(src)
									new /turf/Tile(usr.loc)
								else
									..()
						else
							usr.contents += src
			verb
				Drop()
					set category = "Objects"
					if(usr.icon_state == "Alive")
						usr.contents.Remove(src)
						src.loc = usr.loc
	Grill
		var/HP = 5
		icon = 'Objects.dmi'
		icon_state = "Grill"
		density = 1
		layer = 9
		DblClick()
			if(usr.icon_state == "Alive")
				if(src in view(usr,1))
					var/counter = 0
					for(var/obj/Objects/Wire_Cutters/O in usr.contents)
						if(O:equiped == 1)
							counter = 1
					if(counter == 1)
						var/obj/O = new /obj/Usables/Grill_Parts(src)
						O:loc = locate(src.x,src.y,src.z)
						del(src)
