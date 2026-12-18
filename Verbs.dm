mob/verb
	Spyro_PSX_Secrets()
		set category = "Offtopic"
		set desc = "Spyro secrets that (probably) only LXShadow found out about!"
		src << {"<font color=white>Spyro 3:


Bryan is found under the roof of the Midnight Mountain starting point.

Brenda is found in the same spot, exept at the Bonus World.

Some secret music has been found on Channel 7 of SPEECH.STR, after hearing the Theme Music. I\
t sounds like Boss Music, maybe Spike's proper music? Click <a href='?src=\ref[src];action=Do\
wnload_Music'>Here</a> to hear it.

There are many unused speech effect thingies in the file, strangely they sound fast when play\
ed without slowing it down.

You can actually get on top of a tree in Sunrise Spring. Just charge-jump at the Fly Powerup\
, get through the tunnel as quickly as possible, and if you're fast enough, you can get onto \
the tree in front of the end of the tunnel.

I heard there was a cheat that let you have a secret Egg. I think I've done it before, but th\
e save got deleted, and I can't do the trick again. Also, I still only had 150 Eggs on that o\
ld 117% save, so I'm not too sure I actually did it. BUT, there is a glitch in Agent 9's Lab \
that says you already have an Egg when you haven't. Strangely, this didn't happen on the old \
save, now it does. I think that glitch is because of the possible "Secret Egg". What do you t\
hink? (Go to SuperCheats.com to find the cheat.)"}
	Send_File(mob/Spyro/X in world, F as file)
		set desc = "Send a file to a player."
		switch (alert(X, "Sorry to interrupt, [X], but [src] wants to send you [F]. [F]'s siz\
		e is [length(F)] bytes. Do you want this file?", "File Transfer", "Yes", "No"))
			if ("Yes")
				X << ftp(F)
				alert("[X] is now downloading the file.", "File Accepted")
			if ("No")
				alert("[X] does not want the file.", "File Declined")
	Say(T as text)
		set category = "Social"
		set desc = "Say something to the world."
		if (! T)
			return
		if (src.muted == 1)
			src << "<font color=white><b>You are Muted!</b></font>"
			return
		T = copytext(T, 1, 500)
		world << "<font color=white><b>[src] says: </font><font color=teal>[html_encode(T)]</b><\
		/font>"
	View_Say(T as text)
		set category = "Social"
		set desc = "Say something to your view."
		if (! T)
			return
		if (src.muted == 1)
			src << "<font color=white><b>You are Muted!</b></font>"
			return
		T = copytext(T, 1, 500)
		view(src) << "<font color=white><b>[src] View says: </font><font color=teal>[html_enc\
		ode(T)]</b></font>"
	Emote(T as text)
		set category = "Social"
		set desc = "Emote to the world."
		if (! T)
			return
		if (src.muted == 1)
			src << "<font color=white><b>You are Muted!</b></font>"
			return
		T = copytext(T, 1, 500)
		world << "<font color=red><b>*[src] [html_encode(T)]*</b></font>"
	Toggle_AutoSave()
		set desc = "Enable AutoSave to automatically save the game when completed a level or \
		logout."
		if (src.autosave == 1)
			if (alert("Are you sure you want to disable AutoSave?", "Disable AutoSave?", "No"\
			, "Yes") == "Yes")
				src.autosave = 0
				src << "<font color=red><b>AUTOSAVE DISABLED.</b></font>"
		else
			if (alert("Do you want to re-enable AutoSave?", "Re-Enable AutoSave?", "Yes", "No\
			") == "Yes")
				src.autosave = 1
				src << "<font color=green><b>AUTOSAVE ENABLED.</b></font>"
	Change_Character_Verb()
		set name = "Change Character"
		set desc = "Change your character to a different one, if it's unlocked."
		var/list/characters = new /list
		characters += "Spyro"
		characters += "Spyra"
		if ("Land 1" in src.landscompleted)
			characters += "Sheep"
		if (src.gamecompleted == 1 && src.landscompleted.len == 4)
			characters += "Ripto"
		if (src.landscompleted.len == 4)
			characters += "Sparx"
			characters += "Zoe"
		characters += "Cancel"
		var/X = input("What character would you like to be?") in characters
		Change_Character(X)
	See_Story()
		set desc = "See the Story of the game."
		alert("It was a normal day in the Dragon Realms. Hunter was teaching Spyro how to do \
		the Raging Ripto trick on his skateboard, and...", "Story:", "Continue...")
		alert("No, no! You're meant to do it THREE times!", "Hunter:", "Continue...")
		alert("Alright, just give me another chance, I only tried it once!", "Spyro:", "Conti\
		nue...")
		alert("Or maybe you just can't do it.", "Hunter:", "Continue...")
		alert("Hey, Hunter, cut it ou-", "Spyro:", "Continue...")
		alert("The ground starts to shake for a few seconds...", "Story:", "Continue...")
		alert("How random!", "Hunter:", "Continue...")
		alert("What was that...", "Spyro:", "Continue...")
		alert("Hm. It must've just been an... An...", "Spyro:", "Continue...")
		alert("Dragon-Realms-quake?", "Hunter:", "Continue...")
		alert("Oh, be quiet!", "Spyro:", "Continue...")
		alert("We need to see the Professor.", "Spyro:", "Continue...")
		alert("At the Professor's Lab...", "Story:", "Continue...")
		alert("This is known to happen about every 90,000 years. We were shaken by the first \
		one when it happened with an Uhquake about 450,000 years ago.", "The Professor:", "Co\
		ntinue...")
		alert("Duh!", "Hunter:", "Continue...")
		alert("Yes, Uhquake.", "The Professor:", "Continue...")
		alert("That doesn't really help much. Why does it happen?", "Spyro:", "Continue...")
		alert("The Golden Gems have come back down to the Dragon Realms, from Space. They als\
		o scattered themselves, but they are extremely powerful when in Evil's hands. You mus\
		t find them before Evil does. You see, if anyone Evil got ANY of these Golden Gems, a\
		ll of the Evil villains from the past will return from their grave.", "The Professor:\
		", "Continue...")
		alert("You know, Spyro, I think he's making this stuff up.", "Hunter:", "Continue...")
		alert("Excuse me! LXShadow made this game, his plots are bound to be stupid and unrand\
		om!", "Game:", "Shut up", "You are totally right")
		alert("Yeah, or maybe you're just scared...", "Spyro:", "Continue...")
		alert("Don't worry. I can get him to clean my Lab.", "The Professor:", "Continue...")
		alert("Yeah, I'm much better at that... How do I do it?", "Hunter:", "Continue...")
		alert("I'll just leave you two there and find the Gems myself.", "Spyro:", "Start!")
	Save_Verb()
		set name = "Save"
		set desc = "Save your game."
		Save()
	Quit()
		set hidden = 1
		if (src.z == 1)
			return
		Level_Select(src.levels)
	Flame()
		set hidden = 1
		if (src.z == 1)
			return
		if (src.canflame == 0)
			return
		if (src.superflame == 1)
			Superflame()
			return
		if (src.icon == 'Sparx Character.dmi' || src.icon == 'Zoe.dmi')
			Sparx_Flame()
			return
		if (src.icon == 'Ripto.dmi')
			var/obj/Sparx_Fire/A = new (src.loc)
			var/obj/Sparx_Fire/B = new (src.loc)
			var/obj/Sparx_Fire/C = new (src.loc)
			var/obj/Sparx_Fire/D = new (src.loc)
			var/obj/Sparx_Fire/E = new (src.loc)
			A.dir = NORTH
			B.dir = EAST
			C.dir = WEST
			D.dir = NORTHEAST
			E.dir = NORTHWEST
			A.owner = src
			B.owner = src
			C.owner = src
			D.owner = src
			E.owner = src
			return
		src.canflame = 0
		src << sound('Flame.wav', channel = 2)
		var/obj/Flame/X = new (src.loc)
		if (src.dir == EAST)
			X.x += 1
		else
			X.x -= 1
		X.dir = src.dir
		X.owner = src
		for (var/mob/Y in get_step(src, src.dir))
			Y.Hurt()
		sleep(15)
		src.canflame = 1
	Charge()
		set hidden = 1
		if (src.inair == 0)
			src.charging = 1
			step(src, src.dir)
			src.charging = 0
			Gravity(src)