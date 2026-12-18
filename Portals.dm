obj
	Gates
		var/needed
		icon = 'Objects.dmi'
		icon_state = "Gate"
		density = 1
		Gate_1
			needed = 2
		Gate_2
			needed = 4
		Gate_3
			needed = 6
		Gate_4
			needed = 8
	Portals
		layer = 3
		icon = 'Objects.dmi'
		icon_state = "Portal"
		density = 1
		var/xx
		var/yy
		var/zz
		var/gravity
		var/jumpheight
		var/jumpspeed
		var/music
		proc/Runtime()
		Practise_Level
			music = "Level 1 Music.mid"
			gravity = 1
			jumpheight = 6
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 4
			zz = 2
		Jungle_Run
			music = "Level 1 Music.mid"
			gravity = 2
			jumpheight = 7
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 6
			zz = 3
		Sunny_Hills
			music = "Level 2 Music.mid"
			gravity = 1
			jumpheight = 6
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 4
			zz = 5
		Hot_Rock
			music = "Level 2 Music.mid"
			gravity = 1
			jumpheight = 6
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 4
			zz = 6
		Electric_Highway
			music = "Level 3 Music.mid"
			gravity = 2
			jumpheight = 5
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 4
			zz = 8
		Windy_Glide
			music = "Level 3 Music.mid"
			gravity = 1
			jumpheight = 6
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 4
			zz = 9
		Gravity_Madness
			music = "Level 4 Music.mid"
			gravity = 2
			jumpheight = 7
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 48
			zz = 11
			Runtime(mob/X)
				X.gravitydir = NORTH
		Blue_Flight
			music = "Level 4 Music.mid"
			gravity = 1
			jumpheight = 6
			jumpspeed = 3
			dir = EAST
			xx = 100
			yy = 25
			zz = 12
			Runtime(mob/X)
				X.Start_Chase()
				X.client.screen += new /obj/Screen/Slash_Fifty
				var/num_position = 1
				while (num_position <= 4)
					new /obj/Screen/Rings_Numbers (X.client, num_position)
					num_position += 1
				X.Rings_Update()
				for (var/obj/Superfly/Y in world)
					if (Y.time == 15)
						X.Bump(Y)
						return
		Midnight_Moon
			music = "Level 1 Music.mid"
			gravity = 1
			jumpheight = 6
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 4
			zz = 13
		Night_Climb
			music = "Level 1 Music.mid"
			gravity = 1
			jumpheight = 6
			jumpspeed = 3
			dir = EAST
			xx = 1
			yy = 10
			zz = 14

mob/Bump(X)
	if (ismob(X) && src.charging == 1)
		if (! X:key || ! X:client)
			return
		X:density = 0
		step(src, src.dir)
		X:density = 1
		X:Charge_Hurt()
	if (istype(X, /obj/Gem))
		var/obj/Gem/Y = X
		if ("[Y.x], [Y.y], [Y.z]" in src.gemlist)
			if (src.icon_state == "Falling")
				Y.density = 0
				var/olddir = src.dir
				step(src, src.gravitydir)
				src.dir = olddir
				Y.density = 1
			else
				Y.density = 0
				step(src, src.dir)
				Y.density = 1
		else
			src.gems += 1
			src.gemlist += "[Y.x], [Y.y], [Y.z]"
			step(src, src.dir)
			src << image('Objects.dmi', X, "Tick", X:layer + 1)
			Gem_Update()
			All_Gems_Check()
	if (istype(X, /turf/Land_One/Golden_Gem))
		src.Add_If_Not_In("Level 1")
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished Level 1!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /turf/Land_One/Golden_Gem_2))
		src.Add_If_Not_In("Level 2")
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished Level 2!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /turf/Land_Two/Golden_Gem))
		src.Add_If_Not_In("Level 3")
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished Level 3!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /turf/Land_Two/Golden_Gem_2))
		src.Add_If_Not_In("Level 4")
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished Level 4!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /turf/Land_Three/Golden_Gem))
		src.Add_If_Not_In("Level 5")
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished Level 5!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /turf/Land_Three/Golden_Gem_2))
		src.Add_If_Not_In("Level 6")
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished Level 6!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /turf/Land_Four/Golden_Gem))
		src.Add_If_Not_In("Level 7")
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished Level 7!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /turf/Land_Five/Golden_Gem))
		src.Add_If_Not_In("Level 9")
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished Level 9!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /turf/Land_Five/Final_Golden_Gem))
		src.Add_If_Not_In("Level 10")
		src.paidmoneybags += "End of Argument"
		Level_Select(src.levels)
		src << "<font color=green><b>You have finished the Final Level, Level 10!</b></font>"
		if (src.autosave == 1)
			Save()
	if (istype(X, /obj/Superfly))
		if (src.flying == 1 || src.bosslevel == 1)
			return
		var/obj/Superfly/Y = X
		src.flying = 1
		var/time = Y.time
		src.gliding = 1
		Y.density = 0
		step(src, src.dir)
		Y.density = 1
		spawn()
			Glide()
		while (time)
			if (src.flying == 0)
				if (src.homeworld == 1)
					for (var/obj/Screen/Fly_Bar/Z in src.client.screen)
						Z.icon_state = ""
					return
				src.icon_state = "Falling"
				for (var/obj/Screen/Fly_Bar/Z in src.client.screen)
					Z.icon_state = ""
				Gravity(src)
				return
			sleep(10)
			time -= 1
			if (src.flypoints)
				time += src.flypoints
				src.flypoints = 0
				if (time > Y.time)
					time = Y.time
			src.Fly_Update(time, Y.time)
		src.flying = 0
		src.doinggravity = 0
		Gravity(src)
	if (istype(X, /obj/Superflame))
		if (src.superflame == 1)
			X:density = 0
			step(src, src.dir)
			X:density = 1
			return
		src.superflame = 1
		var/time = X:time
		X:density = 0
		step(src, src.dir)
		X:density = 1
		while (time)
			sleep(10)
			time -= 1
			src.Fly_Update(time, X:time)
		src.superflame = 0
	if (istype(X, /obj/Flame))
		X:density = 0
		step(src, src.dir)
		X:density = 1
		if (src != X:owner)
			Hurt()
			del (X)
	if (istype(X, /obj/Superflame_Flame))
		X:density = 0
		step(src, src.dir)
		X:density = 1
	if (istype(X, /obj/NPC/Thief))
		if (src.charging)
			var/nogems
			for (var/Y in paidmoneybags)
				if (Y == "Level 10 Thief-Chase")
					nogems = 1
			if (! nogems)
				src.gems += 50
				src.All_Gems_Check()
				src.Gem_Update()
			src.loc = locate(35, 42, 14)
			src.paidmoneybags += "Level 10 Thief-Chase"
			if (src.autosave)
				src.Save()
			src.nomove = 1
			alert(src, "Thank you Spyro, for finding those Gems. The good thing for me is that I\
			'm keeping that Golden Gem all to myself so I can use it to get some more Gems, tha\
			t weren't even stolen from me! It's too easy!", "Moneybags:", "Continue...")
			alert(src, "Oh, well, there's no way I'm giving you these Gems then, you trickster!\
			", "Spyro:", "Continue...")
			alert(src, "Come on Spyro, let's charge this thief too!", "Sparx:", "Continue...")
			alert(src, "Oh boy... Retreat!", "Moneybags:", "Continue...")
			var/obj/bags = null
			Start
			for (var/obj/NPC/Moneybags/Y in get_step(src, EAST))
				bags = Y
			if (! bags)
				src.loc = locate(35, 42, 14)
				goto Start
			step(bags, NORTHEAST)
			step(src, NORTHEAST)
			bags.dir = EAST
			src.dir = EAST
			src.icon_state = "Jumping"
			sleep(1)
			if (src.z != 14)
				goto End
			step(bags, NORTHEAST)
			step(src, NORTHEAST)
			bags.dir = EAST
			src.dir = EAST
			sleep(1)
			if (src.z != 14)
				goto End
			step(bags, NORTHEAST)
			step(src, NORTHEAST)
			bags.dir = EAST
			src.dir = EAST
			sleep(1)
			if (src.z != 14)
				goto End
			step(bags, NORTHEAST)
			step(src, NORTHEAST)
			bags.dir = EAST
			src.dir = EAST
			sleep(10)
			if (src.z != 14)
				goto End
			src << "<font color=blue><b>Moneybags: Eh... Uh oh...</b></font>"
			sleep(10)
			if (src.z != 14)
				goto End
			step(bags, SOUTHEAST)
			step(src, SOUTHEAST)
			bags.dir = EAST
			src.dir = EAST
			src.icon_state = "Falling"
			sleep(1)
			if (src.z != 14)
				goto End
			sleep(1)
			step(bags, SOUTHEAST)
			step(src, SOUTHEAST)
			bags.dir = EAST
			src.dir = EAST
			while (! istype(locate(bags.x, bags.y - 1, bags.z), /turf/Dense_Object))
				sleep(1)
				step(bags, SOUTH)
				step(src, SOUTH)
				bags.dir = EAST
				src.dir = EAST
				if (src.z != 14)
					goto End
			src.icon_state = ""
			while (istype(locate(bags.x + 1, bags.y - 1, bags.z), /turf/Dense_Object))
				sleep(1)
				step(bags, EAST)
				step(src, EAST)
				if (src.z != 14)
					goto End
			sleep(10)
			bags.dir = WEST
			if (src.z != 14)
				goto End
			sleep(2)
			bags.dir = EAST
			if (src.z != 14)
				goto End
			sleep(2)
			bags.dir = WEST
			if (src.z != 14)
				goto End
			sleep(2)
			bags.dir = EAST
			if (src.z != 14)
				goto End
			sleep(2)
			bags.dir = WEST
			if (src.z != 14)
				goto End
			sleep(4)
			src << "<font color=blue><b>Um, hi there...</b></font>"
			if (src.z != 14)
				goto End
			sleep(20)
			step(bags, EAST)
			step(src, EAST)
			if (src.z != 14)
				goto End
			sleep(3)
			step(bags, SOUTHEAST)
			if (src.z != 14)
				goto End
			sleep(2)
			step(bags, SOUTH)
			sleep(4)
			End
			bags.loc = locate(36, 42, 14)
			if (src.z != 14)
				return
			alert("Well, he dropped a shiny gold Gem. This could help!", "Sparx:", "Continue...")
			for (var/turf/Land_Five/Final_Golden_Gem/Y in world)
				src.Bump(Y)
			sleep(10)
			src.nomove = 0
			src.Complete_Game()
	if (istype(X, /obj/NPC/Spyra))
		if (X:flying == 1)
			return
		X:flying = 1
		var/oldloc = X:loc
		src.loc = X:loc
		src.y = X:y + 1
		src.gliding = 0
		src.icon_state = "Falling"
		src.nomove = 1
		walk(X, EAST, 1)
		walk(src, EAST, 1)
		sleep(50)
		src.nomove = 0
		walk(src, 0)
		walk(X, 0)
		X:loc = oldloc
		X:flying = 0
		Gravity(src)
	if (istype(X, /obj/Portals))
		var/obj/Portals/Y = X
		src.loc = locate(Y.xx, Y.yy, Y.zz)
		src.homeworld = 0
		src << sound(file("[Y.music]"), channel = 1, repeat = 1)
		src.jumpheight = Y.jumpheight
		src.jumpspeed = Y.jumpspeed
		src.gravity = Y.gravity
		src.dir = Y.dir
		src.homeworld = 0
		src.location = Y.name
		Y.Runtime(src)
	if (istype(X, /obj/Gates))
		var/obj/Gates/Y = X
		var/count = 0
		for (var/Z in src.levelsdone)
			count += 1
		if (count >= Y.needed)
			Y.density = 0
			step(src, src.dir)
			Y.density = 1
		else
			src << "<font color=red><b>You must have completed at least [Y.needed] levels bef\
			ore you can go to the next part of the Home World.</b></font>"