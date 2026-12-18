obj/NPC
	density = 1
	Spyra
		icon = 'Spyro.dmi'
		icon_state = "Gliding"
		dir = EAST
		var/flying = 0
		New()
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
	Moneybags
		icon = 'Moneybags.dmi'
		dir = WEST
		New()
			src.overlays += image('Moneybags Top.dmi', pixel_y = 32)
			src.overlays += image('Moneybags Bottom.dmi', pixel_y = -32)
		verb
			Talk()
				set src in oview(1)
				set category = "Talk"
				if (usr.z == 13)
					if ("Level 9 Dead-end" in usr.paidmoneybags)
						goto After
					alert("Hello, [usr.character]. I see you have been exploring around the Drag\
					on Realms. What brings you here?", "Moneybags:", "Continue...")
					alert("Not sure exactly, I was just told it was an emergency. What are YOU d\
					oing here?", "You:", "Continue...")
					alert("Letting people get past this dead-end. I could do it for you, but I'\
					m low on Gems...", "Moneybags:", "Continue...")
					switch (alert("Pay Moneybags 200 Gems?", "Spend Gems?", "Sure", "No way!"))
						if ("Sure")
							if (usr.gems >= 200)
								alert("Thank you Spyro, you were always my best customer.", "Mon\
								eybags:")
								spawn()
									usr.Take_Gems(200)
								usr.paidmoneybags += "Level 9 Dead-end"
							else
								alert("If you want to come across, you must have at least 200 Ge\
								ms. They don't just lie around, do they?", "Moneybags:")
								alert("Actually...", "Spyro:")
								alert("Just get me some already!", "Moneybags:")
								return
						if ("No way!")
							alert("Well, I'm sure you and whoever needs help will be just fine. \
							I guess it wasn't that important after all.", "Moneybags:")
							return
					After
					usr.loc = locate(42, 56, 13)
				if (usr.z == 14)
					if ("Level 10 Thief-Chase" in usr.paidmoneybags)
						if ("End of Argument" in usr.paidmoneybags)
							alert("Hmph. I hate you.", "Moneybags:", "Right...")
							return
						if (! usr.gamecompleted)
							alert("Well, here's that Golden Gem... I just give up now.", "Moneyb\
							ags:", "Continue...")
							for (var/turf/Land_Five/Final_Golden_Gem/X in world)
								usr.Bump(X)
								usr.Complete_Game()
						return
					if (usr.levelsdone.len < 9)
						alert("You must complete Midnight Moon first.", "The Game:", "I hate you\
						", "I totally understand", "Oh fine, sheesh...", "... I love you")
						return
					alert("Uh, hello [usr.character]... Mind doing me a favour? My Gems have bee\
					n stolen by thieves, and I need you to chase them and get my Gems back! Wil\
					l you help me? I want my Gems!", "Moneybags:", "Continue...")
					alert("No way! All you want is Gems, you can't just expect someone to just g\
					ive you them without anything in return!", "Spyro:", "Continue...")
					alert("I have a Golden Gem you might like...", "Moneybags:", "Continue...")
					switch (alert("Hmm... Well...", "Spyro:", "Fine, I'll help...", "Nope, not m\
					e!"))
						if ("Fine, I'll help...")
							alert("Thank you, Spyro. I'll be waiting here with your Golden Gem."\
							, "Moneybags:")
							usr.loc = locate(1, 88, 14)
							usr.gliding = 0
							usr.flying = 0
							usr.icon_state = ""
							sleep(10)
							alert("Spyro, it looks like you'll have to Charge this Thief to get \
							those Gems back. To Charge, hold down the C button with macros on."\
							, "Sparx:")
						if ("Nope, not me!")
							alert("What? No?! Get me back those Gems NOW, or you're stuck...", "\
							Moneybags:", "No!")
	Thief
		icon = 'Thief.dmi'
		dir = EAST
		var/falling = 0
		var/jumping = 0
		New()
			src.Life()
		proc
			Life()
				while (src)
					sleep(rand(1, 2))
					for (var/mob/X in oview(5, src))
						if (! step(src, X.dir))
							var/dire = src.dir
							if (src.jumping || src.falling)
								continue
							for (var/jumping = 5, jumping >= 0, jumping --)
								src.jumping = 1
								src.y += 1
								step(src, turn(dire, 180))
								sleep(2)
								for (var/mob/Z in get_step(src, NORTH))
									src.jumping = 0
									spawn()
										src.Fall()
									continue
							src.jumping = 0
							spawn()
								src.Fall()
							continue
						spawn()
							src.Fall()
						for (var/mob/Y in oview(1, src))
							var/turf/check = locate(src.x, src.y - 1, src.z)
							if (check)
								if (! check.density)
									continue
							spawn()
								for (var/jumping = 5, jumping >= 0, jumping --)
									src.jumping = 1
									src.y += 1
									sleep(2)
									for (var/mob/Z in get_step(src, NORTH))
										src.jumping = 0
										spawn()
											src.Fall()
										continue
								src.jumping = 0
								spawn()
									src.Fall()
			Fall()
				if (src.falling)
					return
				if (src.jumping)
					return
				src.falling = 1
				sleep(2)
				var/turf/check = locate(src.x, src.y - 1, src.z)
				if (check)
					if (check.density)
						src.falling = 0
						return
				src.y -= 1
				src.falling = 0
				Fall()