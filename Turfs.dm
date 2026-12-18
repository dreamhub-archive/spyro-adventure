turf
	icon = 'Objects.dmi'
	icon_state = "Sky"
	layer = 1
	Black
		name = null
		icon = 'Objects.dmi'
		icon_state = "Black"
	Dark_Sky
		icon = 'Objects.dmi'
		icon_state = "Dark Sky"
		layer = 1
	Sky_Dense
		icon = 'Objects.dmi'
		icon_state = "Gem"
		density = 1
		layer = 2
		New()
			src.icon_state = "Sky"
	Dense_Object
		icon = 'Objects.dmi'
		icon_state = "Invisible"
		density = 1
		New()
			var/turf/check = src.loc
			if (check)
				src.name = check.name
	Grass
		icon = 'Objects.dmi'
		icon_state = "Grass"
	Land_One
		layer = 2
		Ground
			icon = 'Ground 1.png'
		Under_Ground
			icon = 'Land One.dmi'
			icon_state = "Under Ground Bottom"
		Under_Ground_Top
			icon = 'Land One.dmi'
			icon_state = "Under Ground"
		Secret_Area
			New()
				var/turf/check = src.loc
				if (check)
					src.name = check.name
					src.text = check.text
		Golden_Gem
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
		Golden_Gem_2
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
	Land_Two
		layer = 2
		Ground
			icon = 'Ground 2.png'
		Trap_Ground
			name = "Ground"
			icon = 'Ground 2.png'
			New()
				src.icon += rgb(200, 100, 10)
		Under_Ground
			icon = 'Under Ground 2.png'
		Breakable_Wall
			icon = 'Under Ground 2.png'
			density = 1
		Golden_Gem
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
		Golden_Gem_2
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
		Spyro_Blocker
			name = "Sky"
			icon = 'Objects.dmi'
			icon_state = "Sky"
			Enter(var/mob/X)
				if (ismob(X))
					return
				else
					return 1
	Land_Three
		layer = 2
		Ground
			icon = 'Ground 3.png'
		Under_Ground
			icon = 'Under Ground 3.png'
		No_Move_Start
			Entered(var/mob/X)
				if (ismob(X))
					X.nomove = 1
		No_Move_End
			Entered(var/mob/X)
				if (ismob(X))
					X.nomove = 0
		Golden_Gem
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
		Golden_Gem_2
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
	Land_Four
		layer = 2
		Ground
			icon = 'Ground 4.png'
		Under_Ground
			icon = 'Under Ground 4.png'
		Upside_Down_Ground
			icon = 'Ground 4 Upside-Down.png'
		Button
			icon = 'Land Four.dmi'
			icon_state = "Button"
			Entered(var/mob/X)
				if (ismob(X))
					X.gravitydir = src.dir
		Golden_Gem
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
	Land_Five
		layer = 2
		Ground
			icon = 'Ground 5.png'
		Under_Ground
			icon = 'Under Ground 3.png'
		Earthquake_Part
			icon = 'Objects.dmi'
			icon_state = "Invisible"
			Entered(mob/X)
				if (ismob(X))
					if (! X.client || ! X.key)
						return
					X.nomove = 1
					sleep(10)
					X.client.eye = locate(X.x, X.y + 1, X.z)
					sleep(3)
					X.client.eye = locate(X.x, X.y, X.z)
					sleep(3)
					X.client.eye = locate(X.x + 1, X.y, X.z)
					sleep(3)
					X.client.eye = X
					X.x += 1
					sleep(3)
					X.x -= 1
					sleep(3)
					X.x += 5
					sleep(3)
					X.x += 10
					X.nomove = 0
		Golden_Gem
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
		Final_Golden_Gem
			icon = 'Objects.dmi'
			icon_state = "Gem"
			density = 1
			New()
				src.icon += rgb(200, 10, 10)
	Normal_Secret_Area
		New()
			var/turf/check = src.loc
			if (check)
				src.name = check.name
				src.text = check.text
		Entered(mob/X)
			if (ismob(X))
				if (X.key)
					for (var/obj/Screen/Secret_Area/Y in X.client.screen)
						return
					X.client.screen += new /obj/Screen/Secret_Area
					X << "<font color=green><b>You have found a Secret Area!</b></font>"
	Secret_Area_End
		New()
			var/turf/check = src.loc
			if (check)
				src.name = check.name
				src.text = check.text
	Superfly_Stopper
		layer = - 1
		icon = null
		Entered(mob/X)
			if (ismob(X))
				if (X.flying == 1)
					X.flying = 0
					X.gliding = 0
					Gravity(X)