obj
	Title
		icon = 'Title.png'
		Click()
			usr.Level_Select(usr.levels)
	Opaque_Object
		opacity = 1
		icon = 'Fly Bar.dmi'
		invisibility = 1
	Arrow
		icon = 'Objects.dmi'
		icon_state = "Arrow"
		New()
			if (src.z == 1)
				if (src.dir == EAST)
					src.name = "Press Right For Next Level If Unlocked"
				else
					src.name = "Press Left For Previous Level If Not On Page One"
	Gem
		icon = 'Objects.dmi'
		icon_state = "Gem"
		density = 1
	Flame
		icon = 'Objects.dmi'
		density = 1
		layer = MOB_LAYER + 1
		var/owner
		New()
			flick("Flame", src)
			spawn(11)
				del (src)
			..()
	Superflame_Flame
		icon = 'Objects.dmi'
		icon_state = "Flame"
		density = 1
		var/owner
		var/list/walllist = new /list
		New()
			spawn()
				var/timeflying = 0
				while (src)
					sleep(2)
					step(src, src.dir)
					timeflying += 1
					if (timeflying == 13)
						flick("Flame", src)
						sleep(11)
						if (src.z == 7)
							del (src)
						src.icon_state = ""
						src.density = 0
		Bump(X)
			if (istype(X, /turf/Land_Two/Breakable_Wall))
				src.walllist += X
				X:density = 0
				X:icon = 'Objects.dmi'
				X:icon_state = "Sky"
				step(src, src.dir)
				sleep(300)
				src.walllist -= X
				X:density = 1
				X:icon = 'Under Ground 2.png'
				for (var/Y in src.walllist)
					return
				del (src)
			if (istype(X, /obj/Gem))
				X:density = 0
				step(src, src.dir)
				X:density = 1
				return
			if (ismob(X))
				var/mob/Y = X
				if (Y != src.owner)
					spawn()
						Y.Hurt()
				else
					Y.density = 0
					step(src, src.dir)
					Y.density = 1
				return
			if (X:density == 1)
				del (src)
	Whirl_Wind
		icon = 'Objects.dmi'
		icon_state = "Whirl Wind"
		New()
			while (src)
				sleep(rand(2, 5))
				for (var/mob/X in oview(0, src))
					var/olddir = X.dir
					step(X, NORTH)
					X.dir = olddir
					X.icon_state = "Gliding"
					X.gliding = 0
					X.inair = 0
	Blower
		icon = 'Objects.dmi'
		icon_state = "Blower"
		dir = EAST
		New()
			while (src)
				sleep(rand(1, 3))
				for (var/mob/X in oview(0, src))
					if (X.icon_state != "Jumping")
						var/olddir = X.dir
						step(X, src.dir)
						X.dir = olddir
						Gravity(X)
	Superfly
		icon = 'Objects.dmi'
		icon_state = "Wings Center"
		density = 1
		var/time = 15
		New()
			src.overlays += image('Objects.dmi', icon_state = "Wings Left", pixel_x = - 32)
			src.overlays += image('Objects.dmi', icon_state = "Wings Right", pixel_x = 32)
	Superflame
		icon = 'Objects.dmi'
		icon_state = "Superflame"
		density = 1
		var/time = 10
	Blower_Background
		icon = 'Objects.dmi'
		icon_state = "Blower"
		New()
			src.layer = pick(2, 10)
	Flashing_Wall
		icon = 'Land One.dmi'
		icon_state = "Under Ground"
		density = 1
		New()
			while (src)
				sleep(30)
				src.density = 0
				src.icon_state = ""
				sleep(30)
				src.density = 1
				src.icon_state = "Under Ground"
	Ring
		icon = 'Objects.dmi'
		icon_state = "Ring"
		density = 1
		New()
			..()
			spawn()
				while (src)
					sleep(3)
					step(src, WEST)
		Bump(obj/X)
			if (istype(X, /turf/Sky_Dense))
				if (X.x == 101)
					X.density = 0
					step(src, WEST)
					X.density = 1
				else
					X.density = 0
					step(src, WEST)
					X.density = 1
					sleep(30)
					del (src)
			if (ismob(X))
				var/mob/Y = X
				Y.flypoints += 1.5
				Y.rings += 1
				Y.Rings_Check()
				Y.Rings_Update()
				del (src)