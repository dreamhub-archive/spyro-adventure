mob/Login()
	for (var/mob/X in world)
		if (X.key)
			if (X == src)
				continue
			if (X.client.address == src.client.address)
				src << "<font color=red><b>Stay on one key.</b></font>"
				sleep(1)
				del (src)
	world << "<font color=green size=+1><b>[src] has joined in!</b></font>"
	src << "<font color=aqua>Welcome to Spyro Adventure, [src]!</font>"
	src.invisibility = 1
	if (fexists(src.key))
		Load()
		src << "<font color=aqua>Your savefile has been loaded.</font>"
	else
		See_Story()
	for (var/obj/Gem/X in world)
		if ("[X.x], [X.y], [X.z]" in src.gemlist)
			src << image('Objects.dmi', X, "Tick", X.layer + 1)
	spawn()
		Gem_Update()
	spawn()
		Sparx_Update()
	GM_Check()
	Host_Check()
	Change_Character(src.character)
	Title_Screen()
	src.overlays += image('Spyro Left.dmi', pixel_x = -32)
	src.overlays += image('Spyro Right.dmi', pixel_x = 32)
	src.overlays += image('Spyro Top.dmi', pixel_y = 32)
	src.overlays += image('Spyro Top Right.dmi', pixel_y = 32, pixel_x = 32)
	src.overlays += image('Spyro Top Left.dmi', pixel_y = 32, pixel_x = -32)
	src.client.screen -= src.client.screen
	src.client.screen += new /obj/Screen/Gem_Icon ()
	src.client.screen += new /obj/Screen/Fly_Bar ()
	src.client.screen += new /obj/Screen/Sparx ()
	src.client.screen += new /obj/Screen/Boss_Bar ()
	if (src.gamecompleted)
		var/obj/Screen/Gem_Detector/X = new ()
		X.owner = src
		src.client.screen += X
	var/num_position = 1
	while (num_position <= 4)
		new /obj/Screen/Numbers (src.client, num_position)
		num_position += 1

client
	authenticate = 0
	script = {"<style>body {background-color: black}</style>

macro
	Tab return "Quit"
	Space return "Flame"
	C return "Charge""}
	Topic(href,href_list[])
		switch (href_list["action"])
			if ("Download_Music")
				src << sound('Secret Music.ogg', channel = 1)
				src << "<font color=white><b>If the game plays any music while you are listen\
				ing to this music, this music will be overlapped.</b></font>"
			else
				return ..()

mob/Stat()
	Null_Check()
	statpanel("Status")
	stat("[src.key]")
	stat("Golden Gems:", src.levelsdone.len)
	stat("Rank:", src.rank)
	stat("Gems:", src.gems)
	stat("Character:", src.character)
	stat("Location:", src.location)
	stat("Lands Completed 100 Percent:", src.landscompleted.len)
	var/count = 1
	for (var/X in src.landscompleted)
		stat("   [count]. [X]")
		count += 1
	statpanel("Players")
	for (var/mob/Spyro/X in world)
		stat("")
		stat("[X.key]")
		stat("Golden Gems:", X.levelsdone.len)
		stat("Rank:", X.rank)
		stat("Gems:", X.gems)
		stat("Character:", X.character)
		stat("Location:", X.location)
		stat("Lands Completed 100 Percent:", X.landscompleted.len)
		count = 1
		for (var/Y in X.landscompleted)
			stat("   [count]. [Y]")
			count += 1

mob/Logout()
	world << "<font color=red size=+1><b>[src] has left the game.</b></font>"
	if (src.autosave == 1)
		Save()
	del (src)

world
	mob = /mob/Spyro
	view = 6
	loop_checks = 0
	hub = "LXShadow.SpyroAdventure"
	OpenPort(Port = 0)
		..()
		world.status = "<font color=¬[world.address]:[Port]£>Spyro: Adventure</font>"
	Topic(T)
		if (globalspam == 0)
			world << T
			globalspam = 1
			sleep(20)
			globalspam = 0

mob/Spyro
	icon = 'Spyro.dmi'

client
	command_text = ".alt "
	Move(dir)
		src.command_text = ".alt "
		src.mob.Portal_Update()
		if (src.mob.nomove == 1)
			return
		else
			..()
	Northeast()
		return
	Northwest()
		return
	Southeast()
		return
	Southwest()
		return
	South()
		if (src.mob.homeworld == 1)
			var/olddir = src.mob.dir
			..()
			src.mob.dir = olddir
			return
		if (src.mob.flying == 1 || src.mob.bosslevel == 1)
			if (src.mob.flying == 1)
				src.mob.icon_state = "Gliding"
			var/olddir = src.mob.dir
			..()
			src.mob.dir = olddir
		else if (src.mob.gliding == 1)
			src.mob.gliding = 0
		else
			return
	North()
		if (src.mob.nomove == 1)
			return
		if (src.mob.homeworld == 1)
			var/olddir = src.mob.dir
			..()
			src.mob.dir = olddir
			return
		if (src.mob.flying == 1 || src.mob.bosslevel == 1)
			if (src.mob.flying == 1)
				src.mob.icon_state = "Gliding"
			var/olddir = src.mob.dir
			..()
			src.mob.dir = olddir
			return
		if (src.mob.inair == 0)
			if (src.mob.jumping == 1)
				return
			src.mob.jumping = 1
			src.mob.inair = 1
			src.mob.icon_state = "Jumping"
			for (var/jump = src.mob.jumpheight, jump != 0, jump --)
				sleep(4 - src.mob.jumpspeed)
				if (src.mob.homeworld == 1)
					src.mob.inair = 0
					src.mob.jumping = 0
					return
				for (var/mob/X in get_step(src.mob, NORTH))
					step(X, NORTH)
					X.dir = src.mob.dir
					spawn(4 - src.mob.jumpspeed)
						Gravity(X)
				if (src.mob.nomove == 1)
					src.mob.jumping = 0
					Gravity(src.mob)
					return
				src.mob.icon_state = "Jumping"
				var/olddir = src.mob.dir
				step(src.mob, turn(src.mob.gravitydir, 180))
				src.mob.dir = olddir
			src.mob.jumping = 0
			Gravity(src.mob)
		else
			if (src.mob.gliding == 1)
				return
			src.mob.gliding = 1
			src.mob.Glide()
	East()
		if (src.mob.nomove)
			return
		if (src.mob.flying == 1 || src.mob.bosslevel == 1)
			..()
			if (src.mob.flying == 1)
				src.mob.icon_state = "Gliding"
			return
		if (src.mob.gliding)
			src.mob.dir = EAST
			return
		if (src.mob.homeworld == 1)
			..()
			return
		for (var/mob/X in get_step(src.mob, NORTH))
			step(X, EAST)
		for (var/mob/X in oview(2, src.mob))
			if (X.x == src.mob.x && X.y > src.mob.y)
				step(X, EAST)
		if (src.mob.dir != WEST || src.mob.dir == WEST && ! src.mob.inair)
			..()
		else
			src.mob.dir = EAST
		if (src.mob.jumping == 0)
			var/othercheck = src.mob.y - 1
			if (src.mob.gravitydir == NORTH)
				othercheck += 2
			var/turf/check = locate(src.mob.x, othercheck, src.mob.z)
			if (check)
				if (! check.density)
					src.mob.icon_state = "Falling"
					sleep(3 - src.mob.gravity)
			Gravity(src.mob)
	West()
		if (src.mob.nomove)
			return
		if (src.mob.flying == 1 || src.mob.bosslevel == 1)
			..()
			if (src.mob.flying == 1)
				src.mob.icon_state = "Gliding"
			if (src.mob.z == 7)
				src.mob.dir = EAST
			return
		if (src.mob.gliding)
			src.mob.dir = WEST
			return
		if (src.mob.homeworld == 1)
			..()
			return
		for (var/mob/X in get_step(src.mob, NORTH))
			step(X, WEST)
		for (var/mob/X in oview(2, src.mob))
			if (X.x == src.mob.x && X.y > src.mob.y)
				step(X, WEST)
		if (src.mob.dir != EAST || src.mob.dir == EAST && ! src.mob.inair)
			..()
		else
			src.mob.dir = WEST
		if (src.mob.jumping == 0)
			var/othercheck = src.mob.y - 1
			if (src.mob.gravitydir == NORTH)
				othercheck += 2
			var/turf/check = locate(src.mob.x, othercheck, src.mob.z)
			if (check)
				if (! check.density)
					src.mob.icon_state = "Falling"
					sleep(3 - src.mob.gravity)
			Gravity(src.mob)