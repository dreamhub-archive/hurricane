var
	tmp
		BYOS = 0
		Hurricane = 0
		SlowS = 0
		Random = 1
		DAT = 0
mob
	Hidden
		verb
			/*Start_Game()
				set category = "Administrative"
				usr.verbs -= /mob/Hidden/verb/Start_Game
				world<<"<b><font color =blue>*Loud Speaker* Woman : <font color =black>Attention everyone, the Hurricane is heading our way. Please brace yourselves."
				GameStart = 1
				CountDown()*/
			Select_Mode()
				set category = "Administrative"
				var/Sel = input(usr,"Select a game mode.",world.name)in list("Random","Hurricane","BYOS","Day After Tomorrow")
				if(GameStart == 0)
					switch(Sel)
						if("Random")
							BYOS = 0
							Hurricane = 0
							SlowS = 0
							Random = 1
							DAT = 0
							GameMode = "Random"
						if("Hurricane")
							BYOS = 0
							Hurricane = 1
							SlowS = 0
							Random = 0
							DAT = 0
							GameMode = "Hurricane"
						if("BYOS")
							if(BYOS2 == 0)
								BYOS = 1
								Hurricane = 0
								SlowS = 1
								Random = 0
								DAT = 0
								GameMode = "Build Your Own Shelter"
						if("Day After Tomorrow")
							DAT = 1
							BYOS = 0
							Hurricane = 0
							SlowS = 0
							Random = 0
							GameMode = "The Day After Tomorrow"
				world<<"<b><font color =blue>The current selected mode is [GameMode] Mode!"
			Announce(t as message)
				set category = "Administrative"
				world<<"<font color = blue><b>*Announce* [usr.key] : [t]"
			Boot(var/mob/M in world)
				set category = "Administrative"
				if(!M:key)
					return
				else
					if(M:key == "FinalFantasyFreak")
						usr<<"<font color =red>-=Error=- You cannot boot the creator of [world.name]."
					else
						if(M:key == Host)
							usr<<"<font color =red>-=Error=- You cannot boot the Host."
						else
							var/mob/M2 = new /mob/
							M2 = M
							M2.Owner = usr.key
							M2.loc = M.loc
							world<<"<font color =red><b>[usr] has booted [M]!"
							del(M)
			UnBan()
				set category = "Administrative"
				var/check_letter=1
				banlist+="Cancel"
				var/T=input("Which address would you like to unban?")in banlist
				if(T=="Cancel"){return}
				world<<"<b>[usr] has unbanned [T]!"
				var/banip
				start:
				if(copytext(T,check_letter,check_letter+1)=="-")
					goto unban
				else
					banip+=copytext(T,check_letter,check_letter+1)
					check_letter+=1
					goto start
				unban:
				ban.Remove(banip)
			Ban(mob/M in world)
				set category = "Administrative"
				var/list/peoples
				if(M:key == "FinalFantasyFreak")
					return
				else
					if(M:key == Host)
						return
					else
						if(M.client)
							peoples+=M
						ban+=M.client.address
						M<<"<b>You have been banned."
						world<<"<b>[usr] has banned [M]!"
						banlist+="[M.client.address]-[M.key]"
						var/mob/M2 = new/mob/
						M2 = M
						M2.Owner = usr.key
						M2.loc = M.loc
						del(M)
			Mute(var/mob/M in world)
				set category = "Administrative"
				if(M.Mute == 0)
					world<<"<font color =blue><i>[usr] has muted [M]!"
					M.Mute = 1
				else
					world<<"<font color =blue><i>[usr] has un-muted [M]!"
					M.Mute = 0
			See_The_Dead()
				set category = "Administrative"
				usr.see_invisible = 100
			Reboot()
				set category = "Administrative"
				world<<"<font color =green><b>The world is now rebooting!"
				sleep(10)
				world.Reboot()
			Listen_To_The_Dead()
				set category = "Administrative"
			Direction_of_the_Wind()
				set category = "Administrative"
				usr<<"<font color =blue>The direction of the wind : [DIR]."
			Ghost_Mode()
				set category = "Administrative"
				if(usr.icon_state == "Alive")
					usr.icon_state = "Dead"
					usr.density = 0
					usr.invisibility = 100
					usr.see_invisible = 100
					usr.overlays = 0
				else
					usr.icon_state = "Alive"
					usr.density = 1
					usr.invisibility = 0
					usr.overlays += usr.Shirt
					usr.overlays += usr.Shoes
					usr.overlays += usr.Hair
var/list{ban=list();banlist=list()}
