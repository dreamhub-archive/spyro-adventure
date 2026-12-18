mob/proc
	Title_Screen()
		src.loc = locate(7, 94, 1)
		var/oldloc = src.loc
		src.superflame = 0
		src.flying = 0
		src.gliding = 0
		src.icon_state = ""
		src.invisibility = 1
		src.inair = 0
		src.bosslevel = 0
		src << sound(null)
		spawn(20)
			if (src.loc == oldloc)
				src << sound('Title Music.mid', channel = 1, repeat = 1)
		src.location = "Start Screen"
		for (var/obj/Screen/Secret_Area/X in src.client.screen)
			del (X)
	Level_Select(level)
		Change_Character(src.character)
		src.loc = locate(1, 1, 1)
		if (src.location)
			for (var/obj/Portals/X in world)
				if (X.name == src.location)
					src.loc = X.loc
		src << sound('Home World Music.ogg', channel = 1, repeat = 1)
		world.Repop()
		src.gravitydir = SOUTH
		src.homeworld = 1
		src.bosslevel = 0
		src.icon_state = ""
		src.sparx = 3
		src.nomove = 0
		src.gliding = 0
		src.invisibility = 0
		src.doinggravity = 0
		src.dir = EAST
		src.flying = 0
		src.location = "Home World"
		src.superflame = 0
		src.jumpspeed = 3
		src.jumpheight = null
		src.icon_state = ""
		spawn()
			Sparx_Update()
		sleep(1)
		for (var/obj/Screen/Levels/X in src.client.screen)
			del (X)
		for (var/obj/Screen/Secret_Area/X in src.client.screen)
			del (X)
		for (var/obj/Screen/Rings_Numbers/X in src.client.screen)
			del (X)
		for (var/obj/Screen/Slash_Fifty/X in src.client.screen)
			del (X)
		for (var/obj/Screen/Boss_Bar/X in src.client.screen)
			X.icon_state = ""
		src.levelonscreen = level
		src.rings = 0
	Save()
		var/savefile/X = new (src.key)
		X["Levels"] << src.levels
		X["Gems"] << src.gems
		X["AutoSave"] << src.autosave
		X["Gem List"] << src.gemlist
		X["Lands Completed"] << src.landscompleted
		X["Levels Done"] << src.levelsdone
		X["Rank"] << src.rank
		X["Game Completed"] << src.gamecompleted
		X["Character"] << src.character
		X["Paid Moneybags"] << src.paidmoneybags
		src << "<font color=green><b>Saved!</b></font>"
	Load()
		var/savefile/X = new (src.key)
		X["Levels"] >> src.levels
		X["Gems"] >> src.gems
		X["AutoSave"] >> src.autosave
		X["Gem List"] >> src.gemlist
		X["Lands Completed"] >> src.landscompleted
		X["Levels Done"] >> src.levelsdone
		X["Rank"] >> src.rank
		X["Game Completed"] >> src.gamecompleted
		X["Character"] >> src.character
		X["Paid Moneybags"] >> src.paidmoneybags
		if (! src.character)
			src.character = "Spyro"
			src.See_Story()
		if (! src.paidmoneybags)
			src.paidmoneybags = new /list
		if (! src.levelsdone)
			src.levelsdone = new /list
		if (src.gamecompleted == 1 && src.levels == 11)
			src.levels += 1
			src.gamecompleted = 0
			src.gems -= 100
			src.Gem_Update()
		if (src.levels > 1)
			var/list/templist = new /list
			src.levelsdone = templist
			src.levelsdone += "Level 1"
			src.levelsdone += "Level 2"
			src.levelsdone += "Boss 1"
			src.levelsdone += "Level 3"
			src.levelsdone += "Level 4"
			src.levelsdone += "Boss 2"
			src.levelsdone += "Level 5"
			src.levelsdone += "Level 6"
			src.levelsdone += "Boss 3"
			src.levelsdone += "Level 7"
			src.levelsdone += "Level 8"
			src.levelsdone.len = src.levels
			src.levels = null
	Gem_Update(takegems)
		var/endvalue = src.gems
		if (takegems)
			endvalue = takegems
		var/text_gems = num2text(endvalue)
		if (lentext(text_gems) == 1) text_gems = "   [text_gems]"
		if (lentext(text_gems) == 2) text_gems = "  [text_gems]"
		if (lentext(text_gems) == 3) text_gems = " [text_gems]"
		for (var/obj/Screen/Numbers/X in src.client.screen)
			var/new_icon_state = copytext(text_gems, X.position, X.position + 1)
			X.icon_state = new_icon_state
	Check_LevelOnScreen()
		if (src.levelonscreen == 1)
			src.client.screen += new /obj/Screen/Levels/Level_1
		if (src.levelonscreen == 2)
			src.client.screen += new /obj/Screen/Levels/Level_2
		if (src.levelonscreen == 4)
			src.client.screen += new /obj/Screen/Levels/Level_3
		if (src.levelonscreen == 5)
			src.client.screen += new /obj/Screen/Levels/Level_4
		if (src.levelonscreen == 7)
			src.client.screen += new /obj/Screen/Levels/Level_5
		if (src.levelonscreen == 8)
			src.client.screen += new /obj/Screen/Levels/Level_6
		if (src.levelonscreen == 10)
			src.client.screen += new /obj/Screen/Levels/Level_7
		if (src.levelonscreen == 11)
			src.client.screen += new /obj/Screen/Levels/Level_8
		if (src.levelonscreen == 12)
			src.client.screen += new /obj/Screen/Levels/Level_9
	Glide()
		var/oldgravity = src.gravity
		Glide
		if (src.homeworld == 1)
			src.inair = 0
			src.jumping = 0
			src.gliding = 0
			return
		if (src.gliding == 1)
			src.gravity = 0
			src.icon_state = "Gliding"
			step(src, src.dir)
			sleep(2)
			goto Glide
		else
			src.gravity = oldgravity
			return
	Fly_Update(min, max)
		for (var/obj/Screen/Fly_Bar/X in src.client.screen)
			X.icon_state = "[round(min / max * 8)]"
	Sparx_Update()
		for (var/obj/Screen/Sparx/X in src.client.screen)
			X.icon_state = "[src.sparx]"
	Hurt()
		if (! src.key || ! src.client)
			return
		if (src.flashing == 1)
			return
		src.sparx -= 1
		spawn()
			src.Sparx_Update()
		if (src.sparx < 0)
			src << "<font color=red><b>You have died!</b></font>"
			src.Level_Select(src.levels)
			return
		src.flashing = 1
		var/count = 1
		spawn()
			while (count != 7)
				if (src.z == 1)
					src.invisibility = 1
					src.flashing = 0
					return
				sleep(5)
				src.invisibility = ! src.invisibility
				count += 1
			src.flashing = 0
	Superflame()
		if (src.canflame == 0)
			return
		src.canflame = 0
		var/obj/Superflame_Flame/X = new (src.loc)
		src << sound('Flame.wav', channel = 2)
		X.owner = src
		X.dir = src.dir
		spawn(15)
			src.canflame = 1
	All_Gems_Check()
		var/count = 0
		for (var/obj/Gem/X in world)
			if (X.z == 2 || X.z == 3)
				if ("[X.x], [X.y], [X.z]" in src.gemlist)
					count += 1
		if (count == 100)
			if ("Land 1" in src.landscompleted)
				goto Land_2
			src << "<font color=green><b>Congratulations for completing the first Land!</font\
			></b>"
			src.landscompleted += "Land 1"
		Land_2
		count = 0
		for (var/obj/Gem/X in world)
			if (X.z == 5 || X.z == 6)
				if ("[X.x], [X.y], [X.z]" in src.gemlist)
					count += 1
		if (count == 300)
			if ("Land 2" in src.landscompleted)
				goto Land_3
			src << "<font color=green><b>Congratulations for completing the second Land!</fon\
			t></b>"
			src.landscompleted += "Land 2"
		Land_3
		count = 0
		for (var/obj/Gem/X in world)
			if (X.z == 8 || X.z == 9)
				if ("[X.x], [X.y], [X.z]" in src.gemlist)
					count += 1
		if (count == 300)
			if ("Land 3" in src.landscompleted)
				goto Land_4
			src << "<font color=green><b>Congratulations for completing the third Land!</font\
			></b>"
			src.landscompleted += "Land 3"
		Land_4
		count = 0
		for (var/obj/Gem/X in world)
			if (X.z == 11)
				if ("[X.x], [X.y], [X.z]" in src.gemlist)
					count += 1
		if (count == 200)
			if ("Land 4" in src.landscompleted)
				goto Land_5
			src << "<font color=green><b>Congratulations for completing the fourth Land!</fon\
			t></b>"
			src.landscompleted += "Land 4"
		Land_5
		count = 0
		for (var/obj/Gem/X in world)
			if (X.z == 13 || X.z == 14)
				if ("[X.x], [X.y], [X.z]" in src.gemlist)
					count += 1
		if (count == 200)
			if ("Land 5" in src.landscompleted)
				goto Completed
			src << "<font color=green><b>Congratulations for completing the fifth Land!</font\
			></b>"
			src.landscompleted += "Land 5"
		if (src.gems == 1100)
			src.Complete_Game()
		Completed
	GM_Check()
		if (src.key == "LXShadow")
			src.verbs += typesof(/mob/GM/verb)
		if (src.key == "Spyro the Dragon")
			src.verbs += typesof(/mob/GM/verb)
	Host_Check()
		if (src.client.address == null || src.client.address == world.address)
			src.verbs += /mob/GM/verb/Mute
			src.verbs += /mob/GM/verb/Boot
			src.verbs += typesof(/mob/Host/verb)
			for (var/turf/Grass/X in world)
				X.dir = pick(NORTH, SOUTH, EAST, WEST)
	Start_Chase()
		spawn()
			while (src.z == 12)
				sleep(15)
				new /obj/Ring (locate(112, rand(21, 28), 12))
	Rings_Update()
		spawn()
			var/text_rings = num2text(src.rings)
			if (lentext(text_rings) == 1) text_rings = "   [text_rings]"
			if (lentext(text_rings) == 2) text_rings = "  [text_rings]"
			if (lentext(text_rings) == 3) text_rings = " [text_rings]"
			for (var/obj/Screen/Rings_Numbers/X in src.client.screen)
				var/new_icon_state = copytext(text_rings, X.position, X.position + 1)
				X.icon_state = new_icon_state
	Rings_Check()
		if (src.rings == 50)
			src.Add_If_Not_In("Level 8")
			src.Level_Select(src.levels)
			src << "<font color=green><b>You have finished Level 8!</b></font>"
			if (src.autosave == 1)
				Save()
	Null_Check()
		if (! src.name || isnum(src.name))
			src.name = src.key
	Change_Character(X)
		if (X == "Cancel")
			return
		if (X == "Spyro")
			src.overlays -= src.overlays
			src.icon = 'Spyro.dmi'
			src.overlays += image('Spyro Left.dmi', pixel_x = -32)
			src.overlays += image('Spyro Right.dmi', pixel_x = 32)
			src.overlays += image('Spyro Top.dmi', pixel_y = 32)
			src.overlays += image('Spyro Top Right.dmi', pixel_y = 32, pixel_x = 32)
			src.overlays += image('Spyro Top Left.dmi', pixel_y = 32, pixel_x = -32)
		if (X == "Spyra")
			src.overlays -= src.overlays
			src.icon = 'Spyro.dmi'
			var/icon/A = 'Spyro Left.dmi'
			var/icon/B = 'Spyro Right.dmi'
			var/icon/C = 'Spyro Top.dmi'
			var/icon/D = 'Spyro Top Right.dmi'
			var/icon/E = 'Spyro Top Left.dmi'
			A += rgb(100, 50, 50)
			B += rgb(100, 50, 50)
			C += rgb(100, 50, 50)
			D += rgb(100, 50, 50)
			E += rgb(100, 50, 50)
			src.overlays += image(A, pixel_x = -32)
			src.overlays += image(B, pixel_x = 32)
			src.overlays += image(C, pixel_y = 32)
			src.overlays += image(D, pixel_y = 32, pixel_x = 32)
			src.overlays += image(E, pixel_y = 32, pixel_x = -32)
			src.icon += rgb(150, 50, 50)
		if (X == "Sparx")
			src.overlays -= src.overlays
			src.icon = 'Sparx Character.dmi'
		if (X == "Zoe")
			src.overlays -= src.overlays
			src.icon = 'Zoe.dmi'
		if (X == "Ripto")
			src.overlays -= src.overlays
			src.icon = 'Ripto.dmi'
			src.overlays += image('Ripto Top.dmi', pixel_y = 32)
			src.overlays += image('Ripto Right.dmi', pixel_x = 32)
			src.overlays += image('Ripto Left.dmi', pixel_x = -32)
			src.overlays += image('Ripto Top Left.dmi', pixel_x = -32, pixel_y = 32)
			src.overlays += image('Ripto Top Right.dmi', pixel_x = 32, pixel_y = 32)
		if (X == "Sheep")
			src.overlays -= src.overlays
			src.icon = 'Sheep.dmi'
		src.character = X
	Charge_Hurt()
		if (src.flashing == 1)
			return
		src.doinggravity = 1
		src.nomove = 1
		var/oldgravity = src.gravity
		src.gravity = 2
		for (var/count = 1, count != 6, count ++)
			sleep(1)
			if (src.homeworld)
				src.doinggravity = 0
				Gravity(src)
				return
			var/olddir = src.dir
			step(src, turn(src.gravitydir, 180))
			src.dir = olddir
			src.icon_state = "Falling"
		var/oldicon = src.icon
		for (var/count = 1, count != 5, count ++)
			sleep(1)
			src.icon += rgb(20, 20, 20)
		for (var/count = 1, count != 5, count ++)
			sleep(1)
			src.icon -= rgb(20, 20, 20)
		src.icon = oldicon
		src.doinggravity = 0
		Hurt()
		Gravity(src)
		src.gravity = oldgravity
		src.nomove = 0
	Take_Gems(takegems)
		src.gems -= takegems
		while (takegems)
			sleep(1)
			takegems -= 1
			Gem_Update(takegems + src.gems)
	Portal_Update()
		for (var/obj/Letters/X in src.client.screen)
			del (X)
		for (var/obj/Portals/X in oview(3, src))
			Write_Text(X.name)
	Write_Text(texttowrite)
		for (var/obj/Letters/X in src.client.screen)
			return
		texttowrite = uppertext(texttowrite)
		var/position = 1
		for (var/count = 1, count != length(texttowrite) + 2, count ++)
			var/X = copytext(texttowrite, count, count + 1)
			new /obj/Letters (null, src.client, X, position)
			position += 1
	Add_If_Not_In(item)
		if (item in levelsdone)
			return 0
		else
			levelsdone += item
	Complete_Game()
		if (! src.gamecompleted)
			src.gamecompleted = 1
			var/obj/Screen/Gem_Detector/X = new ()
			X.owner = src
			src.client.screen += X
			alert(src, "This is the last Golden Gem, Spyro! Let's take them to the Professor!", \
			"Sparx:", "Continue...")
		src.z = 0
		alert(src, "At the Professor's Lab...", "Story:", "Continue...")
		alert(src, "Ah, great work Spyro, you found all of the Golden Gems!", "The Professor\
		:", "Continue...")
		alert(src, "Wow! Sparx, we did it!", "Spyro:", "Continue...")
		if (src.gems == 1100)
			alert(src, "You most certainly did, Spyro! The other Gems you've found have managed \
			to teleport the Golden Gems to another dimension with my new machine! It's likely th\
			ey will return, but I doubt people will have a problem with them at that time, not w\
			ith this machine! I'm still working on it, but no doubt it'll be finished by the nex\
			t 90,000 years!", "The Professor:", "Continue...")
			alert(src, "Just what is that machine anyway? A dimensioner?", "Sparx:", "Continue..\
			.")
			alert(src, "Well, simply it teleports unwanted things to another dimension, so mainl\
			y, yes.", "The Professor:", "Continue...")
			alert(src, "Wow! With this, we could easily stop any evil, if we had enough Gems!", \
			"Spyro:", "Continue...")
			alert(src, "We could indeed, and-- Hey, I missed a Golden Gem, whoops!", "The Profes\
			sor:", "Continue...")
			alert(src, "Yeah, um... Need any help with that? I mean, Golden Gems are pretty heav\
			y...", "Spyro:", "Continue...")
			alert(src, "Don't worry, I'm fine, let's press this button...", "The Professor:", "C\
			ontinue...")
			alert(src, "Beep!", "Story:", "Continue...")
			alert(src, "It'll teleport the Gem in a few seconds. Now, let's put this in there...\
			", "The Professor:", "Continue...")
			alert(src, "Dong!", "Story:", "Continue...")
			alert(src, "There we go, and... Help! I'm stuck!", "The Professor:", "Continue...")
			alert(src, "Sparx, we have to get him out of th--", "Spyro:", "Continue...")
			alert(src, "Poof!", "Story:", "Continue...")
			alert(src, "Oh... Well... Now what do we do? That machine has sucked the Professor i\
			nto another dimension!", "Spyro:", "Continue...")
			alert(src, "What should you do? Play Spyro Adventure 2: The Search for Two Thousand \
			Gems (likely to be released before March, 2007), and maybe you will find out!", "Th\
			e Story:", "End-Game!")
			src.Level_Select()
			return
		alert(src, "Yes, but there is one problem: We must get rid of the Golden Gems for as lon\
		g as possible, and I know just how to do that.", "The Professor:", "Continue...")
		alert(src, "How?", "Spyro:", "Continue...")
		alert(src, "By collecting 1100 Gems. Come back here when you've got them all, and we'll \
		send the Golden Gems to another dimension!", "The Professor:", "Continue...")
		alert(src, "For now, we'll use a bit of the Gems' power to create a Gem Detector, so you\
		r Gem-finding job will be as easy as, well, finding Gems with a Gem Detector!", "The Pro\
		fessor", "Let's find 'em!")
		src.Level_Select()
		return
	Replace_Text(text, search_string, replacement_string)
		var/list/textList = Text_2_List(text, search_string)
		return List_2_Text(textList, replacement_string)
	Text_2_List(text, separator)
		var/textlength = lentext(text)
		var/separatorlength = lentext(separator)
		var/list/textList = new /list()
		var/searchPosition = 1
		var/findPosition = 1
		var/buggyText
		while (1)
			findPosition = findtext(text, separator, searchPosition, 0)
			buggyText = copytext(text, searchPosition, findPosition)
			textList += "[buggyText]"
			searchPosition = findPosition + separatorlength
			if (findPosition == 0)
				return textList
			else
				if (searchPosition > textlength)
					textList += ""
					return textList
	List_2_Text(list/the_list, separator)
		var/total = the_list.len
		if (total == 0)
			return
		var/newText = "[the_list[1]]"
		var/count
		for (count = 2, count <= total, count ++)
			if (separator) newText += separator
			newText += "[the_list[count]]"
		return newText