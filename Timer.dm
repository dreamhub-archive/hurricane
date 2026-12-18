/*
proc
	Countdown()
		sleep(50)
		world<<"<b>One minute until the game starts!"
		Minutes = 1
		Tens = 0
		Ones = 0
		BeginN()*/
mob
	var
		tmp
			IA = 0

var
	Minutes = 0
	Tens = 0
	Ones = 0
	Cat5 = 0
	GameMode = "Hurricane"
	DIR = SOUTHEAST
	Countdown = 0
proc
	End()
		world<<"<b><font size =4>The game has ended!"
		world<<"<b>These people made it to the ambulance:"
		for(var/obj/Ambulance/A in world)
			for(var/mob/M in A:contents)
				world<<"<b>[M.name]([M.key])"
				M.IA = 1
		for(var/mob/M in world)
			if(M.IA == 0)
				M.NA += 1
			else
				M.YA += 1
		for(var/mob/M in world)
			if(!M.key)
				..()
			else
				var/savefile/F = new("SaveFiles/[M.key].sav")
				F["YA"] << M.YA
				F["NA"] << M.NA
		sleep(10)
		world<<"<b><font color =blue> The world will now reboot!"
		sleep(30)
		world.Reboot()
	/*CountDown()
		world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>Estimates say that the hurricane should be out of our area in 10 minutes."
		Minutes = 10
		BeginN()*/
	BeginN()
		Start
		var/counter = 0
		if(Countdown == 0)
			sleep(50)
			world<<"<b>One minute until the game starts!"
			Minutes = 1
			Tens = 0
			Ones = 0
			Countdown = 1
		else
			if(Minutes == 8&&Tens == 5&&Ones == 9)
				if(DAT == 0)
					world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>We now have word that the hurricane has become a category 5!"
				else
					world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>The ice hurricane is now at maximum power!"
				Cat5 = 1
			else
				if(Minutes == 4&&Tens == 3&&Ones == 0)
					if(DAT == 0)
						if(prob(50))
							world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>The hurricane has begun to flood the streets!"
							for(var/obj/WaterS/T in world)
								var/obj/O = new /obj/Water(T)
								O:loc = locate(T:x,T:y,T:z)
				else
					if(Minutes == 0&&Tens == 0&&Ones == 0)
						if(GameStart == 1)
							if(Ambulance == 0)
								world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>The hurricane has now past us. We've dialed 911, an ambulance should be arriving soon."
								GameEnd = 1
								for(var/obj/Rain/R in world)
									R:icon_state = ""
								for(var/obj/Rain2/R in world)
									R:icon_state = ""
								for(var/obj/Snow/R in world)
									R:icon_state = ""
								sleep(5)
								Ambulance = 1
								counter = 1
							else
								world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>The ambulance is now departing."
								counter = 1
								Trigger = 1
						else
							if(Countdown == 1)
								world<<"<b>The game is now starting. The mode is [GameMode]."
								/*for(var/mob/M in world)
									if(Host == M.key)
										M.verbs -= /mob/Hidden/verb/Select_Mode*/
								sleep(10)
								if(Random == 1)
									var/ran = rand(1,11)
									if(ran == 4||ran == 5||ran == 6||ran == 7)
										BYOS = 1
										SlowS = 1
									if(ran == 1||ran == 2||ran == 3)
										Hurricane = 1
									if(ran == 8||ran == 9||ran == 10||ran == 11)
										DAT = 1
								if(BYOS == 1 && SlowS == 1)
									BYOS2 = 1
									world<<"<b>You have 3 minute to build your own shelter!"
									for(var/turf/Wall/T in world)
										new /turf/Grass(T)
									for(var/turf/Table/T in world)
										new /turf/Grass(T)
									for(var/turf/Seat/T in world)
										new /turf/Grass(T)
									for(var/turf/Tile/T in world)
										new /turf/Grass(T)
									for(var/turf/Window/T in world)
										new /turf/Grass(T)
									for(var/turf/Door/T in world)
										new /turf/Grass(T)
									for(var/turf/Door2/T in world)
										new /turf/Grass(T)
									for(var/obj/Closets/Closet/GrillCloset/O1 in world)
										del(O1)
									for(var/obj/Cot/O1 in world)
										del(O1)
									for(var/obj/BYOS/Metal/O1 in world)
										O1:icon_state = ""
										//del(O1)
									for(var/obj/BYOS/Glass/O1 in world)
										O1:icon_state = ""
										//del(O1)
									for(var/obj/Grill/O1 in world)
										del(O1)
									for(var/obj/Objects/Welder/O1 in world)
										del(O1)
									for(var/obj/Objects/Newspaper/O1 in world)
										del(O1)
									Minutes = 3
									Tens = 0
									Ones = 0
									for(var/mob/M in world)
										if(M.LoggedIn == 1)
											var/counter1 = 0
											var/counter2 = 0
											for(var/obj/BYOS/Metal/M1 in M.contents)
												counter1 = 1
												M1:Num += 40
												M1:suffix = "[M1:Num]"
												M1:icon_state = "Metal"
											for(var/obj/BYOS/Glass/M1 in M.contents)
												counter2 = 1
												M1:Num += 10
												M1:suffix = "[M1:Num]"
												M1:icon_state = "Glass"
											if(counter1 == 0)
												var/obj/O1 = new /obj/BYOS/Metal
												O1:Num = 40
												O1:suffix = "40"
												M.contents += O1
											if(counter2 == 0)
												var/obj/O2 = new /obj/BYOS/Glass
												O2:Num = 10
												O2:suffix = "10"
												M.contents += O2
											var/obj/O = new /obj/Objects/Propane
											O:Fuel = 10
											O:suffix = "Fuel: [O:Fuel]"
											M.contents += O
											var/obj/O1 = new /obj/Objects/Propane
											O1:Fuel = 10
											O1:suffix = "Fuel: [O:Fuel]"
											M.contents += O1
											M.contents += new /obj/Objects/Wire_Cutters(M)
											M.contents += new /obj/Objects/Welder(M)
									SlowS = 0
									BYOS1 = 1
								else
									BYOS2 = 1
									BYOS1 = 0
									counter = 1
									world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>Attention everyone, the Hurricane is heading our way. Please brace yourselves."
									GameStart = 1
									SlowS = 0
									for(var/turf/G in world)
										if(G:name == "Grass"||G:name == "Road"||G:name == "Power Lines"||G:name == "Deletion"||G:name == "Launcher"||G:name == "NoMob")
											if(G:Rcounter == 0)
												G:Rcounter = 1
												if(DAT == 0)
													var/obj/O1 = new /obj/Rain(G)
													O1:loc = locate(G:x,G:y,G:z)
												else
													var/obj/O1 = new /obj/Snow(G)
													O1:loc = locate(G:x,G:y,G:z)
											if(G:Wcounter == 0)
												G:Wcounter = 1
												var/obj/O = new /obj/Wind(G)
												O:loc = locate(G:x,G:y,G:z)
									if(DAT == 1)
										for(var/turf/Wall/T in world)
											T.icon_state = "10-2"
										for(var/turf/T in world)
											if(T.icon_state == "NoMob"||T.icon_state == "Deletion"||T.icon_state == "Launcher"||T.icon_state == "Grass"||T.name == "Power Lines")
												T.overlays += new /obj/Snow2/
										for(var/turf/Road/T in world)
											T.overlays += new /obj/Snow2/
									world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>Estimates say that the hurricane should be out of our area in 10 minutes."
									Minutes = 10
									Countdown = 2
									goto Start
		if(counter == 0)
			Ones -= 1
			if(Ones < 0)
				Ones = 9
				Tens -= 1
			if(Tens < 0)
				Tens = 5
				Minutes -= 1
			sleep(10)
			goto Start
