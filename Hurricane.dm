var/Wind = 1
var/Wind2 = 1
var/Power = 1
var/GameStart = 0
var/Host = null
var/Counter = 0
var/BYOS1 = 0
var/BYOS2 = 0
//var/DIR = SOUTHEAST
world
	hub = "FinalFantasyFreak.Hurricane"
	status = "Version 4-D"
	New()
		if(prob(25))
			DIR = SOUTHEAST
		else
			if(prob(25))
				DIR = SOUTHWEST
			else
				if(prob(25))
					DIR = NORTHEAST
				else
					DIR = NORTHWEST
		for(var/turf/Wall/W in world)
			if(DIR == NORTHEAST)
				W.dir = NORTHEAST
			else
				if(DIR == SOUTHEAST)
					W.dir = SOUTHEAST
				else
					if(DIR == SOUTHWEST)
						W.dir = SOUTHWEST
					else
						if(DIR == NORTHWEST)
							W.dir = NORTHWEST
		for(var/turf/Deletion/T in world)
			var/icon/I = new(T:icon)
			I.SetIntensity(0.5,0.5,0.5)
			T:icon = I
		for(var/turf/Grass/T in world)
			var/icon/I = new(T:OI)
			I.SetIntensity(0.5,0.5,0.5)
			T:icon = I
		for(var/turf/Road/T in world)
			var/icon/I = new(T:icon)
			I.SetIntensity(0.5,0.5,0.5)
			T:icon = I
		for(var/turf/Launcher/T in world)
			var/icon/I = new(T:icon)
			I.SetIntensity(0.5,0.5,0.5)
			T:icon = I
		for(var/turf/NoMob/T in world)
			var/icon/I = new(T:icon)
			I.SetIntensity(0.5,0.5,0.5)
			T:icon = I
		for(var/turf/Power_Lines/T in world)
			var/icon/I = new(T:icon)
			I.SetIntensity(0.5,0.5,0.5)
			T:icon = I
		start
		if(GameStart == 1)
			if(Wind == 5)
				Wind = 1
			else
				Wind += 1
			if(Wind == 1)
				world<<'Huricane.wav'
			if(GameEnd == 1)
				if(Wind2 == 6)
					Wind2 = 1
				else
					Wind2 += 1
				if(Wind2 == 1)
					world<<'Ambulance.wav'
			else
				if(GameStart == 1)
					if(DAT == 0)
						world<<'Rain.wav'
			for(var/obj/Fire/F in world)
				if(F:icon_state == "Fire")
					F:Cont()
			for(var/obj/Water/F in world)
				if(F:icon_state == "Water")
					F:Cont()
			/*for(var/obj/Wind/F in world)
				if(GameEnd == 0)
					if(GameStart == 1)
						F:Activate()*/
			if(SlowS == 0)
				if(GameEnd == 0)
					if(Cat5 == 1)
						if(GameStart == 1)
							for(var/turf/Launcher/F in world)
								F:Launch()
			/*
			for(var/obj/Wind/R in world)
				for(var/turf/T in world)
					if(get_dir(R,T) == SOUTHEAST)
						if(get_dist(R,T) == 1)
							if(T:Rcounter == 0)
								R:Activate()*/
			/*for(var/turf/Grass/G in world)
				if(G:Rcounter == 0)
					G:Rcounter = 1
					var/obj/O = new /obj/Rain(G)
					O:loc = locate(G:x,G:y,G:z)
				if(G:Wcounter == 0)
					G:Wcounter = 1
					var/obj/O = new /obj/Wind(G)
					O:loc = locate(G:x,G:y,G:z)
			for(var/turf/Tile/G in world)
				if(G:Rcounter == 0)
					//var/counter = 0
					for(var/turf/Grass/G1 in view(G,1))
						if(G:Rcounter == 0)
							G:Rcounter = 1
							var/obj/O1 = new /obj/Rain(G)
							O1:loc = locate(G:x,G:y,G:z)
						if(G:Wcounter == 0)
							G:Wcounter = 1
							var/obj/O = new /obj/Wind(G)
							O:loc = locate(G:x,G:y,G:z)*/
		sleep(12)
		/*if(Wind == 6)
			Wind = 1
		else
			Wind += 1
		if(Wind == 1)
			world<<'Huricane.wav'
		if(GameEnd == 0)
			if(GameStart == 1)
				if(Wind == 1)
					world<<'Wind.wav'
				world<<'Rain.wav'
				sleep(10)
		else
			if(Wind2 == 6)
				Wind2 = 1
			else
				Wind2 += 1
			if(Wind2 == 1)
				world<<'Ambulance.wav'
			sleep(10)*/
		goto start
mob
	var
		Owner = null
		LoggedIn = 0
		HP = 100
		NA = 0
		YA = 0
		Mute = 0
		Shirt = null
		Hair = null
		Shoes = null
		Rank = "Newbie"
		tmp
			DismantlingS = null
			Temp = 98
	Stat()
		if(usr.icon_state == "Alive")
			for(var/obj/Wind/R in view(usr,0))
				for(var/obj/Wind/T in view(usr,1))
					if(get_dir(usr,T) == DIR)
						for(var/turf/T1 in view(usr,1))
							if(get_dir(usr,T1) == DIR)
								if(T1:name == "NoMob"||T1:name == "Deletion"||T1:name == "Door"||T1:name == "Wall"||T1:name == "Window")
									..()
								else
									usr.loc = locate(T:x,T:y,T:z)
			var/counter = 0
			for(var/obj/Snow/O in view(usr,0))
				if(O.icon_state == "Snow")
					usr.Temp -= 0.1
					counter = 1
			if(counter == 0)
				usr.Temp += 0.1
				if(usr.Temp >= 98)
					usr.Temp = 98
			else
				if(usr.Temp <= 85)
					usr.icon_state = "Dead"
					world<<"<font color =red><b>[usr] has died!"
					usr<<"<font color =red><i>You have frozen to death..."
					usr.density = 0
					usr.invisibility = 100
					usr.see_invisible = 100
					usr.HP = 0
					usr.overlays = 0
			var/counter2 = 0
			for(var/obj/Water/O in view(usr,0))
				if(O.icon_state == "Water")
					usr.Temp -= 0.2
					counter2 = 1
			if(counter2 == 0)
				usr.Temp += 0.1
				if(usr.Temp >= 98)
					usr.Temp = 98
				usr.Hypo = 0
			else
				if(usr.Temp == 95)
					usr.Hypo = 1
					usr<<"<font color =red><i>You have gone into hypothermia. You can no longer move and being drowning."
				else
					if(usr.Temp == 90)
						usr.icon_state = "Dead"
						world<<"<font color =red><b>[usr] has died!"
						usr<<"<font color =red><i>You have drowned to death..."
						usr.density = 0
						usr.invisibility = 100
						usr.see_invisible = 100
						usr.HP = 0
						usr.overlays = 0
			/*for(var/obj/Wind2/R in view(usr,0))
				for(var/obj/Wind2/T in view(usr,1))
					if(get_dir(usr,T) == SOUTHEAST)
						for(var/turf/T1 in view(usr,1))
							if(get_dir(usr,T1) == SOUTHEAST)
								if(T1:name == "NoMob"||T1:name == "Deletion"||T1:name == "Door"||T1:name == "Wall"||T1:name == "Window")
									..()
								else
									usr.loc = locate(T:x,T:y,T:z)*/
			usr.Stamina += 1
			if(usr.Stamina > 100)
				usr.Stamina = 100
			for(var/turf/Seat/S in view(usr,0))
				usr.Stamina += 1
				if(usr.Stamina > 100)
					usr.Stamina = 100
		statpanel("Status")
		stat("Status:",usr.icon_state)
		stat("Health:","[usr.HP]%")
		stat("Stamina:","[usr.Stamina]%")
		stat("Temperature:","[usr.Temp] Fahrenheit")
		stat("")
		stat("Ranking:",usr.Rank)
		if(GameStart == 0)
			stat("Game Begins:","[Minutes]:[Tens][Ones]")
		else
			if(Ambulance == 1)
				stat("Ambulance Leaves:","[Minutes]:[Tens][Ones]")
			else
				stat("Hurricane Passes:","[Minutes]:[Tens][Ones]")
		statpanel("Inventory",usr.contents)
		statpanel("Who")
		stat("\[Name](\[Key]), \[Rank]:","\[Escapes]/\[Failures]")
		stat("")
		var/counter = 0
		for(var/mob/M in world)
			if(!M.key)
				..()
			else
				if(M.LoggedIn == 1)
					counter += 1
					stat("[M.name]([M.key]), [M.Rank]:","[M.YA]/[M.NA]")
		stat("")
		stat("Number of Players:",counter)

	Login()
		/*var/savefile/F1 = new("Save Files/World.sav")
		F1["Host"] >> Host*/
		usr.density = 0
		if(ban.Find(src.client.address))
			src << "<b>You are banned."
			del (src)
		if(Host == null)
			Host = usr.key
			usr.verbs += /mob/Hidden/verb/Select_Mode
			usr.verbs += /mob/Hidden/verb/Announce
			usr.verbs += /mob/Hidden/verb/Boot
			usr.verbs += /mob/Hidden/verb/Ban
			usr.verbs += /mob/Hidden/verb/UnBan
			usr.verbs += /mob/Hidden/verb/See_The_Dead
			usr.verbs += /mob/Hidden/verb/Reboot
			usr.verbs += /mob/Hidden/verb/Mute
			usr.verbs += /mob/Hidden/verb/Listen_To_The_Dead
		if(usr.key == "FinalFantasyFreak"||usr.key == "Pala"||usr.key == "GITS-Motoko"||usr.key == "Frankeh"||usr.key == "Sinoflife")
			usr.verbs += /mob/Hidden/verb/Select_Mode
			usr.verbs += /mob/Hidden/verb/Announce
			usr.verbs += /mob/Hidden/verb/Boot
			usr.verbs += /mob/Hidden/verb/Ban
			usr.verbs += /mob/Hidden/verb/UnBan
			usr.verbs += /mob/Hidden/verb/See_The_Dead
			usr.verbs += /mob/Hidden/verb/Reboot
			usr.verbs += /mob/Hidden/verb/Mute
			usr.verbs += /mob/Hidden/verb/Listen_To_The_Dead
			usr.verbs += /mob/Hidden/verb/Ghost_Mode
		/*if(usr.key == "FinalFantasyFreak")
			usr.verbs += /mob/Hidden/verb/Direction_of_the_Wind*/
		usr<<"<font color =blue>Visit our website <a href='http://byondhurricane.atspace.com/'>here.</a>"
		if(usr.key == "KeyMasterBlader"||usr.key == "Golden_Monk"||usr.key == "Trinity"||usr.key == "Angelic_Keyhold"||usr.key == "Soultream"||usr.key == "Keyhold"||usr.key == "Soulium"||usr.key == "SpikeNeedle")
			del(usr)
		else
			usr << browse(Hurricane1,"window=Hurricane")
			var/counter = 0
			for(var/mob/M in world)
				if(M.Owner == usr.key)
					counter = 1
					usr = M
					usr.density = 1
					usr.LoggedIn = 1
			if(counter == 0)
				usr.IA = 0
				var/savefile/F = new("SaveFiles/[usr.key].sav")
				F["YA"] >> usr.YA
				F["NA"] >> usr.NA
				F["Shirt"] >> usr.Shirt
				F["Hair"] >> usr.Hair
				F["Shoes"] >> usr.Shoes
				usr.overlays = 0
				if(usr.YA == null)
					usr.YA = 0
				if(usr.NA == null)
					usr.NA = 0
				if(usr.Shirt == null)
					usr.Shirt = /obj/Attire/Shirts/Black_Shirt
				if(usr.Shoes == null)
					usr.Shoes = /obj/Attire/Shoes/Black_Shoes
				if(usr.Hair == null)
					usr.Hair = /obj/Attire/Hair/Black_Hair
				usr.overlays += usr.Shirt
				usr.overlays += usr.Shoes
				usr.overlays += usr.Hair
				F["Shirt"] << usr.Shirt
				F["Hair"] << usr.Hair
				F["Shoes"] << usr.Shoes
				usr.name = input(usr,"Please create a name(Max : 15 Characters).",world.name,usr.key)as text
				if(usr.name == "")
					usr.name = "[usr.key]"
				var/name2 = "[html_encode(usr.name)]"
				var/name1 = "[copytext("[name2]",1,15)]"
				usr.name = name1
				if(usr.YA >= usr.NA+5)
					var/obj/O1 = new /obj/Objects/Welder
					usr.contents += O1
					var/obj/O = new /obj/Objects/Propane
					O:Fuel = 10
					O:suffix = "Fuel: [O:Fuel]"
					usr.contents += O
					var/obj/O11 = new /obj/Objects/Propane
					O11:Fuel = 10
					O11:suffix = "Fuel: [O:Fuel]"
					usr.contents += O1
					usr.Rank = "Novice"
				if(usr.YA >= usr.NA+10)
					var/obj/O1 = new /obj/Objects/Wire_Cutters
					usr.contents += O1
					usr.Rank = "Intermediate"
				if(usr.YA >= usr.NA+15)
					var/obj/O1 = new /obj/Usables/Grill_Parts
					usr.contents += O1
					var/obj/O11 = new /obj/Usables/Grill_Parts
					usr.contents += O11
					var/obj/O12 = new /obj/Usables/Grill_Parts
					usr.contents += O12
					var/obj/O13 = new /obj/Usables/Grill_Parts
					usr.contents += O13
					var/obj/O14 = new /obj/Usables/Grill_Parts
					usr.contents += O14
					usr.Rank = "Advanced"
				if(usr.YA >= usr.NA+20)
					var/obj/O1 = new /obj/BYOS/Metal
					O1:Num = 10
					O1:suffix = "10"
					usr.contents += O1
					usr.Rank = "Expert"
				if(usr.YA >= usr.NA+30)
					var/obj/O1 = new /obj/BYOS/Glass
					O1:Num = 10
					O1:suffix = "10"
					usr.contents += O1
					usr.Rank = "Legend"
				usr.loc = locate(34,61,1)
				usr.icon = 'Mob2.dmi'
				usr.icon_state = "Alive"
				usr.Owner = usr.key
				usr.density = 1
				if(BYOS == 1 && SlowS == 1||BYOS == 1 && GameStart == 1||BYOS == 1 && BYOS1 == 1)
					var/counter1 = 0
					var/counter2 = 0
					for(var/obj/BYOS/Metal/M1 in usr.contents)
						counter1 = 1
						M1:Num += 40
						M1:suffix = "[M1:Num]"
						M1:icon_state = "Metal"
					for(var/obj/BYOS/Glass/M1 in usr.contents)
						counter2 = 1
						M1:Num += 10
						M1:suffix = "[M1:Num]"
						M1:icon_state = "Glass"
					if(counter1 == 0)
						var/obj/O1 = new /obj/BYOS/Metal
						O1:Num = 40
						O1:suffix = "40"
						usr.contents += O1
					if(counter2 == 0)
						var/obj/O2 = new /obj/BYOS/Glass
						O2:Num = 10
						O2:suffix = "10"
						usr.contents += O2
					var/obj/O = new /obj/Objects/Propane
					O:Fuel = 10
					O:suffix = "Fuel: [O:Fuel]"
					usr.contents += O
					var/obj/O1 = new /obj/Objects/Propane
					O1:Fuel = 10
					O1:suffix = "Fuel: [O:Fuel]"
					usr.contents += O1
					usr.contents += new /obj/Objects/Wire_Cutters(usr)
					usr.contents += new /obj/Objects/Welder(usr)
				//usr.verbs += /mob/Hidden/verb/Start_Game
			//usr<<"<font color =red><b>[Host] is the host."
			world<<"<font color =blue>[usr] has logged in!"
			usr<<"<font color =red><b>You're ranked a(n) [usr.Rank] of [world.name]!"
			usr.LoggedIn = 1
			if(Counter == 0)
				Counter = 1
				BeginN()
	Logout()
		if(usr.LoggedIn == 1)
			usr.LoggedIn = 0
			world<<"<font color =blue>[usr] has logged out!"
		else
			del(usr)
	Bump(atom/a)
		if(ismob(a))
			usr.loc = a.loc
		else
			return