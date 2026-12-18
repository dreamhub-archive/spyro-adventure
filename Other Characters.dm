mob/proc
	Sparx_Flame()
		var/obj/Sparx_Fire/X = new (src.loc)
		X.dir = src.dir
		X.owner = src

obj
	Sparx_Fire
		icon = 'Objects.dmi'
		icon_state = "Homing Object"
		density = 1
		var/owner
		var/count = 20
		New()
			spawn while (src)
				sleep(1)
				step(src, src.dir)
				src.count -= 1
				if (src.count <= 0)
					del (src)
		Bump(mob/X)
			if (ismob(X))
				if (X.key && X != src.owner)
					X.Hurt()
					del (src)
			else if (isobj(X))
				var/obj/Y = X
				if (istype(Y, src.type))
					del (src)
				if (istype(Y, /obj/Gem))
					Y.density = 0
					step(src, src.dir)
					Y.density = 1