mob/GM/verb
	GM_Edit(obj/O as obj|mob|turf|area in view())
		set category = "GM"
		set desc = "Edit an object's variables using LXShadow's Advanced GM Edit (LAGME)."
		var/list/variables = new /list()
		for (var/X in O.vars)
			variables += X
		if (ismob(O))
			if (O:key)
				variables -= "key"
				variables -= "ckey"
		variables -= "going"
		variables -= "ovly"
		variables -= "parent_type"
		variables -= "visibility"
		variables -= "mouse_over_pointer"
		variables -= "contents"
		variables -= "pixel_step_size"
		variables -= "vars"
		variables -= "overlays"
		variables -= "underlays"
		variables -= "mouse_drag_pointer"
		variables -= "mouse_drop_pointer"
		variables -= "mouse_drop_zone"
		variables -= "group"
		variables -= "gender"
		variables -= "luminosity"
		variables -= "infra_luminosity"
		variables -= "sight"
		variables -= "see_in_dark"
		variables -= "see_infrared"
		variables -= "tag"
		variables -= "suffix"
		variables -= "desc"
		variables -= "type"
		variables -= "pixel_x"
		variables -= "pixel_y"
		var/default
		var/variable = input("Which variable do you want to edit?", "What Variable?") in variabl\
		es
		if (istext(O.vars[variable]))
			default = "Text"
		if (isnum(O.vars[variable]))
			default = "Number"
		if (ispath(O.vars[variable]))
			default = "Path"
		if (isfile(O.vars[variable]))
			default = "File"
		if (isicon(O.vars[variable]))
			default = "Icon"
		if (isloc(O.vars[variable]))
			default = "Location"
		if (istype(O.vars[variable], /list))
			default = "List"
		if (istype(O.vars[variable], /atom))
			default = "Cancel"
		if (variable == "client")
			goto Client
		switch (input("What kind of variable?", "Variable Type", default) in list("Text", "Numbe\
		r", "Path", "Icon", "File", "List", "Location", "Value Of Another Variable", "Set To Th\
		e Atom", "Set To Another Player", "Cancel"))
			if ("Cancel")
				return
			if ("Text")
				O.vars[variable] = input("Enter new text:", "Text", O.vars[variable]) as text
			if ("Number")
				O.vars[variable] = input("Enter new number:", "Num", O.vars[variable]) as num
			if ("Path")
				O.vars[variable] = input("Enter type:", "Type", O.vars[variable]) in typesof(/\
				obj,/mob,/area,/turf)
			if ("File")
				O.vars[variable] = input("Pick file:", "File", O.vars[variable]) as file
			if ("Icon")
				O.vars[variable] = input("Pick icon:", "Icon", O.vars[variable]) as icon
			if ("List")
				Do_Switch
				switch (input("Do you want to add a list item or remove one?", "Remove or Add") \
				in list("Add", "Remove", "View List", "Empty", "Cancel"))
					if ("Cancel")
						return
					if ("View List")
						input("Click on anything to exit.", "List Items") in O.vars[variable]
						goto Do_Switch
					if ("Empty")
						O.vars[variable] -= O.vars[variable]
						goto Do_Switch
					if ("Remove")
						switch (alert("What type is the list item you want to remove?", "Type", \
						"Text", "Number", "Path", "File"))
							if ("Text")
								O.vars[variable] -= input("Type in what you want to remove and p\
								ress OK.") as text
							if ("Number")
								O.vars[variable] -= input("Type in what you want to remove and p\
								ress OK.") as num
							if ("Path")
								O.vars[variable] -= text2path(input("Choose an object type.") i\
								n typesof(/obj, /mob, /turf))
							if ("File")
								O.vars[variable] -= input("Choose a file to remove from the list\
								.") as file
						goto Do_Switch
					if ("Add")
						switch (alert("What type is the list item you want to add?", "Type", "Te\
						xt", "Number", "Path", "File"))
							if ("Text")
								O.vars[variable] += input("Type in what you want to add and pr\
								ess OK.") as text
							if ("Number")
								O.vars[variable] += input("Type in what you want to add and pr\
								ess OK.") as num
							if ("Path")
								O.vars[variable] += text2path(input("Type a Path to convert."))
							if ("File")
								O.vars[variable] += input("Choose a file to add to the list.") a\
								s file
						goto Do_Switch
			if ("Location")
				var/newx = input("What do you want to set the X to?", "Set X") as num
				var/newy = input("What do you want to set the Y to?", "Set Y") as num
				var/newz = input("What do you want to set the Z to?", "Set Z") as num
				O.vars[variable] = locate(newx, newy, newz)
			if ("Value Of Another Variable")
				var/list/variables2 = new /list
				for (var/X in variables)
					variables2 += X
				var/variable2 = input("Set it to the value of what variable?") in variables2
				O.vars[variable] = O.vars[variable2]
			if ("Set To The Atom")
				O.vars[variable] = O
			if ("Set To Another Player")
				O.vars[variable] = input("Set it to who?") as mob in world
		return
		Client
		var/variable2 = input("Select a variable to edit:") in O:client:vars
		switch (input("What is this variable's type?", "Variable Type") in list("Text", "Number"\
		, "Object", "List", "Location", "Set To The Player", "Cancel"))
			if ("Cancel")
				return
			if ("Text")
				O:client:vars[variable2] = input("What do you want to set this value to?", "Text\
				", O:client:vars[variable2]) as text
			if ("Number")
				O:client:vars[variable2] = input("What do you want to set this value to?", "Numb\
				er", O:client:vars[variable2]) as num
			if ("Object")
				O:client:vars[variable2] = input("What do you want to set this value to?", "Obje\
				ct", O:client:vars[variable2]) in typesof(/obj,/turf,/mob)
			if ("List")
				switch (input("Do you want to add a list item or remove one?", "Remove or Add") \
				in list("Add","Remove"))
					if ("Remove")
						O:client:vars[variable2] -= input("What is the list item's path?", "Wha\
						t Path?") as text
					if ("Add")
						O:client:vars[variable2] += text2path(input("What is the list item's pat\
						h?", "What Path?") as text)
			if ("Location")
				var/newx = input("What do you want to set the X to?", "Set X") as num
				var/newy = input("What do you want to set the Y to?", "Set Y") as num
				var/newz = input("What do you want to set the Z to?", "Set Z") as num
				O:client:vars[variable2] = locate(newx, newy, newz)
			if ("Set To The Player")
				O:client:vars[variable2] = O
	Fly()
		set category = "GM"
		set desc = "Start Flying in the air."
		if (src.bosslevel == 1)
			src.bosslevel = 0
			src << "<font color=red><b>You Land.</b></font>"
			view() << "<font color=green><b>[src] Lands.</b></font>"
			src.gliding = 0
			Gravity(src)
			return
		if (src.bosslevel == 0)
			src.bosslevel = 1
			src << "<font color=green><b>You begin Flying!</b></font>"
			view() << "<font color=red><b>[src] starts Flying!</b></font>"
			src.icon_state = "Gliding"
			src.gliding = 0
	Execute_Proc(mob/X in world)
		set category = "GM"
		set desc = "Execute a proc for a player, you need to know the proc's name."
		var/Y = input("What is the proc's name? (No need for paths.)")
		var/Z
		switch (alert("What type of arguments does it have?", "What Argument Type?", "Text", "\
		Number", "File"))
			if ("Text")
				Z = input("What value?", "What Value?") as text
			if ("Number")
				Z = input("What value?", "What Value?") as num
			if ("File")
				Z = input("What file?", "What File?") as file
		call(X, text2path("/mob/proc/[Y]"))(Z)
	Create()
		set category = "GM"
		set desc = "Create an object/mob/turf under you."
		var/atom/X = input("Create what?") in typesof(/mob, /obj, /turf)
		var/atom/Y = new X (src.loc)
		view(src) << "<font color=green size=-2><b>At the wave of the wand, a [Y] appears!</b><\
		/font>"
	Ban(mob/X in world)
		set category = "GM"
		set desc = "Ban someone to never come back!"
	Boot(mob/X in world)
		set category = "GM"
		set desc = "Kick someone out of the server. Ouch!"
		if (X == src)
			src << "<font color=red><b>Why boot yourself?</b></font>"
			return
		world << "<font color=red size=+1><b>[X] has been booted by [src].</b></font>"
		X.Logout()
	Mute(mob/X in world)
		set category = "GM"
		set desc = "Stop someone using verbs that send messages of the user's choice to someth\
		ing."
		if (X == src)
			src << "<font color=red><b>Why mute yourself?</b></font>"
			return
		world << "<font color=red size=+1><b>[! X.muted ? "[X] has been muted by [src]!" : "[X\
		] has been unmuted by [src]!"]</b></font>"
		X.muted = ! X.muted
	All_Server_Speak(T as text)
		set category = "GM"
		set desc = "Shout something to all servers."
		var/thehub[] = world.Export("http://games.byond.com/hub/LXShadow/SpyroAdventure")
		thehub = html_encode(file2text(thehub["CONTENT"]))
		if (thehub)
			var/X = 1
			while (X)
				X = findtext(thehub, "¬")
				world.Export("[copytext(thehub, X + 1, findtext(thehub, "£"))]?<font color=whi\
				te>[src] shouts from [world.address]:[world.port]: [T]</font>")
				thehub = copytext(thehub, findtext(thehub, "£") + 1)
				X = findtext(thehub, "¬")

mob/Host/verb
	World_Name(T as text)
		set category = "Host"
		set desc = "Change the World Name and Status"
		T = copytext(T, 1, 400)
		world.status = "<font color=¬[world.address]:[world.port]£>[T]</font>"
		world.name = "Spyro: Adventure ([T])"