proc
	Gravity(mob/usrc)
		set background = 1
		if (usrc.doinggravity == 1)
			return
		if (usrc.flying == 1)
			return
		if (usrc.bosslevel == 1)
			return
		if (usrc.z == 1)
			return
		for (var/obj/Whirl_Wind/X in oview(0, usrc))
			usrc.icon_state = "Gliding"
			return
		usrc.doinggravity = 1
		var/checky = usrc.y - 1
		if (usrc.gravitydir == NORTH)
			checky = usrc.y + 1
		for (var/mob/X in get_step(usrc, SOUTH))
			if (X.density == 1)
				usrc.inair = 0
				usrc.icon_state = ""
				usrc.doinggravity = 0
				usrc.gliding = 0
				return
		var/turf/check = locate(usrc.x, checky, usrc.z)
		if (check)
			if (istype(check, /turf/Secret_Area_End))
				spawn()
					for (var/obj/Screen/Secret_Area/X in usrc.client.screen)
						usrc.client.screen -= X
			if (istype(check, /turf/Land_One/Secret_Area))
				usrc.loc = locate(20, 30, 2)
				usrc << "<font color=green><b>You found a Secret Area!</b></font>"
				usrc.client.screen += new /obj/Screen/Secret_Area
				usrc.inair = 0
				usrc.jumping = 0
				usrc.icon_state = ""
				usrc.doinggravity = 0
				usrc.gliding = 0
				return
			if (istype(check, /turf/Normal_Secret_Area))
				usrc.doinggravity = 0
				var/olddir = usrc.dir
				step(usrc, usrc.gravitydir)
				usrc.dir = olddir
				Gravity(usrc)
				return
			if (istype(check, /turf/Sky_Dense))
				usrc.Level_Select(usrc.levels)
				return
			if (check.density == 1)
				usrc.inair = 0
				usrc.icon_state = ""
				usrc.doinggravity = 0
				usrc.gliding = 0
				usrc.Bump(check)
				return
		else
			usrc.icon_state = ""
			usrc.Level_Select(usrc.levels)
			return
		usrc.inair = 1
		var/olddir = usrc.dir
		step(usrc, usrc.gravitydir)
		usrc.dir = olddir
		sleep(3 - usrc.gravity)
		usrc.doinggravity = 0
		if (usrc.gliding == 0 && usrc.homeworld == 0)
			usrc.icon_state = "Falling"
		Gravity(usrc)