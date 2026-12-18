obj
	Letters
		icon = 'Letters.dmi'
		New(location, client/X, iconstate, position)
			..()
			if (X && iconstate && position)
				src.icon_state = iconstate
				src.screen_loc = "6: [(position - 1) * 9], 1"
				X.screen += src