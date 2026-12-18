obj
	Screen
		layer = MOB_LAYER + 50
		Numbers
			icon = 'Numbers.dmi'
			pixel_y = 16
			var/position = 0
			New(client/C, num_position)
				C.screen += src
				position = num_position
				screen_loc = "2: [(position - 1) * 8], 13"
		Rings_Numbers
			icon = 'Numbers.dmi'
			pixel_y = 16
			var/position = 0
			New(client/C, num_position)
				C.screen += src
				position = num_position
				screen_loc = "12: [(position - 1) * 8], 3"
		Slash_Fifty
			icon = 'Numbers.dmi'
			icon_state = "Slash Fifty"
			screen_loc = "13, 3"
			pixel_x = 20
		Gem_Icon
			icon = 'Objects.dmi'
			icon_state = "Gem Icon"
			screen_loc = "1, 13"
		Secret_Area
			icon = 'Secret Area.dmi'
			icon_state = "Center"
			screen_loc = "7, 2"
			New()
				src.overlays += image('Secret Area.dmi', icon_state = "Left", pixel_x = -32)
				src.overlays += image('Secret Area.dmi', icon_state = "Right", pixel_x = 32)
		Fly_Bar
			icon = 'Fly Bar.dmi'
			icon_state = ""
			screen_loc = "13, 2"
		Sparx
			icon = 'Sparx.dmi'
			icon_state = ""
			screen_loc = "13, 1"
		Gem_Detector
			icon = 'Gem Detector.dmi'
			icon_state = ""
			screen_loc = "1, 12"
			var/mob/owner
			New()
				..()
				spawn while (src)
					sleep(5)
					src.icon_state = ""
					var/check = 0
					for (var/obj/Gem/X in oview(200, src.owner))
						if ("[X.x], [X.y], [X.z]" in src.owner.gemlist)
							continue
						src.dir = get_dir(src.owner, X)
						check = 1
						break
					if (! check)
						src.icon_state = "Nothing Found"
		Boss_Bar
			icon = 'Boss Bar.dmi'
			icon_state = ""
			pixel_x = 16
			screen_loc = "7, 1"
		Levels
			Level_1
				icon = 'Land One.dmi'
				icon_state = "Select"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.gravity = 1
					usr.jumpheight = 6
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(1, 4, 2)
					usr.dir = EAST
					usr.location = "Level 1"
					usr << sound('Level 1 Music.mid', channel = 1, repeat = 1)
			Level_2
				icon = 'Land One.dmi'
				icon_state = "Select 2"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.gravity = 2
					usr.jumpheight = 7
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(1, 6, 3)
					usr.dir = EAST
					usr.location = "Level 2"
					usr << sound('Level 1 Music.mid', channel = 1, repeat = 1)
			Level_3
				icon = 'Land Two.dmi'
				icon_state = "Select"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.gravity = 1
					usr.jumpheight = 6
					usr.jumpspeed = 3
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(1, 4, 5)
					usr.dir = EAST
					usr.location = "Level 3"
					usr << sound('Level 2 Music.mid', channel = 1, repeat = 1)
			Level_4
				icon = 'Land Two.dmi'
				icon_state = "Select 2"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.gravity = 0
					usr.jumpheight = 6
					usr.jumpspeed = 3
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(1, 4, 6)
					usr.dir = EAST
					usr.location = "Level 4"
					usr << sound('Level 2 Music.mid', channel = 1, repeat = 1)
			Level_5
				icon = 'Land Three.dmi'
				icon_state = "Select"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.gravity = 2
					usr.jumpheight = 5
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(1, 4, 8)
					usr.dir = EAST
					usr.location = "Level 5"
					usr << sound('Level 3 Music.mid', channel = 1, repeat = 1)
			Level_6
				icon = 'Land Three.dmi'
				icon_state = "Select 2"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.gravity = 1
					usr.jumpheight = 6
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(1, 4, 9)
					usr.dir = EAST
					usr.location = "Level 6"
					usr << sound('Level 3 Music.mid', channel = 1, repeat = 1)
			Level_7
				icon = 'Land Four.dmi'
				icon_state = "Select"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.gravity = 2
					usr.jumpheight = 7
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(1, 48, 11)
					usr.dir = EAST
					usr.location = "Level 7"
					usr.gravitydir = NORTH
					usr << sound('Level 4 Music.mid', channel = 1, repeat = 1)
			Level_8
				icon = 'Land Four.dmi'
				icon_state = "Select 2"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(100, 21, 12)
					usr.dir = EAST
					usr.location = "Level 8"
					usr << sound('Level 4 Music.mid', channel = 1, repeat = 1)
					usr.Start_Chase()
					usr.client.screen += new /obj/Screen/Slash_Fifty
					var/num_position = 1
					while (num_position <= 4)
						new /obj/Screen/Rings_Numbers (usr.client, num_position)
						num_position += 1
					usr.Rings_Update()
					for (var/obj/Superfly/X in world)
						if (X.time == 15)
							usr.Bump(X)
							return
			Level_9
				icon = 'Land Five.dmi'
				icon_state = "Select"
				screen_loc = "7, 8"
				Click()
					usr.homeworld = 0
					usr.gravity = 1
					usr.jumpheight = 6
					usr.nomove = 0
					usr.invisibility = 0
					usr.loc = locate(1, 4, 13)
					usr.dir = EAST
					usr.location = "Level 9"
					usr << sound('Level 5 Music.mid', channel = 1, repeat = 1)