mob
	var
		ListenDead = 0
	verb
		/*
		Observe()
			if(usr.icon_state == "Dead")
				usr.Observe1()
			else
				usr<<"<font color =red><i>You must be dead to use this!"
		*/
		Say(t as text)
			if(usr.Mute == 0)
				if(usr.icon_state == "Dead")
					for(var/mob/M in world)
						if(M:icon_state == "Dead")
							var/T = "[html_encode(t)]"
							M<<"<font color =red><b>*Dead*[usr] : <i><font color =blue>[copytext("[T]",1,255)]"
						else
							if(M.ListenDead == 1)
								var/T = "[html_encode(t)]"
								M<<"<font color =red><b>*Dead*[usr] : <i><font color =blue>[copytext("[T]",1,255)]"
				else
					var/T = "[html_encode(t)]"
					view()<<"*Say*<font color =red><b>[usr] : </b><font color =blue>[copytext("[T]",1,255)]"
		World_Say(t as text)
			if(usr.icon_state == "Dead")
				return
			else
				if(usr.Mute == 0)
					var/T = "[html_encode(t)]"
					view()<<"*World-Say*<font color =red><b>[usr] : <font color =blue>[copytext("[T]",1,255)]"
		/*Who()
			usr<<"<hr>"
			for(var/mob/M in world)
				if(M.LoggedIn == 1)
					usr<<"<font color =green>[M.name]([M.key])"
			usr<<"<hr>"*/
		Change_Shoe_Color()
			if(usr.icon_state == "Alive")
				var/list/Hair1 = new()
				Hair1 += "Black Shoes"
				Hair1 += "Brown Shoes"
				Hair1 += "Cancel"
				var/Sel = input(usr,"Select a shoe color you want to have.",world.name)in Hair1
				if(usr.icon_state == "Alive")
					if(Sel == "Cancel")
						return
					else
						switch(Sel)
							if("Black Shoes")
								usr.Shoes = /obj/Attire/Shoes/Black_Shoes
							if("Brown Shoes")
								usr.Shoes = /obj/Attire/Shoes/Brown_Shoes
						var/savefile/F = new("SaveFiles/[usr.key].sav")
						usr.overlays = 0
						usr.overlays += usr.Shirt
						usr.overlays += usr.Shoes
						usr.overlays += usr.Hair
						F["Shirt"] << usr.Shirt
						F["Hair"] << usr.Hair
						F["Shoes"] << usr.Shoes
		Change_Shirt_Color()
			if(usr.icon_state == "Alive")
				var/list/Hair1 = new()
				Hair1 += "Black Shirt"
				Hair1 += "Blue Shirt"
				Hair1 += "Green Shirt"
				Hair1 += "Grey Shirt"
				Hair1 += "Orange Shirt"
				Hair1 += "Red Shirt"
				Hair1 += "Yellow Shirt"
				Hair1 += "Cancel"
				var/Sel = input(usr,"Select a shirt color you want to have.",world.name)in Hair1
				if(usr.icon_state == "Alive")
					if(Sel == "Cancel")
						return
					else
						switch(Sel)
							if("Black Shirt")
								usr.Shirt = /obj/Attire/Shirts/Black_Shirt
							if("Yellow Shirt")
								usr.Shirt = /obj/Attire/Shirts/Yellow_Shirt
							if("Blue Shirt")
								usr.Shirt = /obj/Attire/Shirts/Blue_Shirt
							if("Green Shirt")
								usr.Shirt = /obj/Attire/Shirts/Green_Shirt
							if("Grey Shirt")
								usr.Shirt = /obj/Attire/Shirts/Grey_Shirt
							if("Orange Shirt")
								usr.Shirt = /obj/Attire/Shirts/Orange_Shirt
							if("Red Shirt")
								usr.Shirt = /obj/Attire/Shirts/Red_Shirt
						var/savefile/F = new("SaveFiles/[usr.key].sav")
						usr.overlays = 0
						usr.overlays += usr.Shirt
						usr.overlays += usr.Shoes
						usr.overlays += usr.Hair
						F["Shirt"] << usr.Shirt
						F["Hair"] << usr.Hair
						F["Shoes"] << usr.Shoes
		Change_Hair_Color()
			if(usr.icon_state == "Alive")
				var/list/Hair1 = new()
				Hair1 += "Black Hair"
				Hair1 += "Blond Hair"
				Hair1 += "Brown Hair"
				Hair1 += "Grey Hair"
				Hair1 += "Orange Hair"
				Hair1 += "Red Hair"
				Hair1 += "Cancel"
				var/Sel = input(usr,"Select a hair color you want to have.",world.name)in Hair1
				if(usr.icon_state == "Alive")
					if(Sel == "Cancel")
						return
					else
						switch(Sel)
							if("Black Hair")
								usr.Hair = /obj/Attire/Hair/Black_Hair
							if("Blond Hair")
								usr.Hair = /obj/Attire/Hair/Blond_Hair
							if("Brown Hair")
								usr.Hair = /obj/Attire/Hair/Brown_Hair
							if("Grey Hair")
								usr.Hair = /obj/Attire/Hair/Grey_Hair
							if("Orange Hair")
								usr.Hair = /obj/Attire/Hair/Orange_Hair
							if("Red Hair")
								usr.Hair = /obj/Attire/Hair/Red_Hair
						var/savefile/F = new("SaveFiles/[usr.key].sav")
						usr.overlays = 0
						usr.overlays += usr.Shirt
						usr.overlays += usr.Shoes
						usr.overlays += usr.Hair
						F["Shirt"] << usr.Shirt
						F["Hair"] << usr.Hair
						F["Shoes"] << usr.Shoes
	proc
		Observe1()
			var/list/Cam = new()
			for(var/mob/M in world)
				Cam += M
			Cam += "Cancel"
			var/cam = input(usr,"Who would you like to observe?",world.name)in Cam
			if(cam == "Cancel")
				usr.client.eye = usr
			else
				usr.client.eye = cam
				usr.sight |= (SEE_MOBS|SEE_OBJS|SEE_TURFS)
client
	command_text = "> "
	verb/command(t as command_text)
		set name = ">"
		set hidden = 1
		if(usr.Mute == 0)
			var/T = "[html_encode(t)]"
			world<<"<b>*OOC*[usr.key] : [copytext("[T]",1,255)]"

