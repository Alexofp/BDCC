extends RecruitSceneBase

func _init():
	sceneID = "AlexRecScenePainplayChastity"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("Amongst all the things that Alex was keeping on him.. you notice a particular interesting one. It's a chastity cage, clearly.. but the cage part itself is a lot more bulky. On the inner side of it, there are small metal prods. Little points. They're clearly positioned to press against the cock. There is also some kind of pressure detector in there too.. It must all be connected. Curious.")

		saynn("You grab it and enter the cell. Alex is standing against one of the walls, his wrists still cuffed behind him. His eyes are fixed on the floor, ignoring your presence. It's like he is waiting for the abuse to start.")

		saynn("Ignoring you isn't a good idea. The guy is about to learn that.")

		addButton("Continue", "See what happens next", "do_shove")
	if(state == "do_shove"):
		playAnimation(StageScene.Duo, "shove", {npc="alexrynard", npcAction="defeat"})
		saynn("You approach the foxy and grab him by the uniform.")

		saynn("[say=pc]"+str(ch1("Look at me, foxy.", "Look at me. Now.", "Look at me, don't act stupid."))+"[/say]")

		saynn("Alex glances up. He sees your face.")

		saynn("[say=alexrynard]Gonna fuck me up?[/say]")

		saynn("[say=pc]"+str(ch1("Something better. It's from you.", "Something better. Your belt had some fun toys. Gonna try one of them on you.", "Shut up, worthless bitch. Gonna use your own crap against you."))+"[/say]")

		saynn("You shove him against the wall behind him. Foxy cries out as his back makes sparks. He collapses onto the floor.")

		saynn("While he is stunned, you start undressing him and putting him up on display..")

		addButton("Continue", "See what happens next", "do_put_alex_up")
	if(state == "do_put_alex_up"):
		addCharacter("alexrynard", ["naked"])
		playAnimation(StageScene.HangingDuo, "idle", {pc="alexrynard", npc="pc", bodyState={naked=true}})
		saynn("He doesn't resist as you pull off his engineer's uniform, revealing his lean body.")

		saynn("[say=alexrynard]Ugh.. screw you.[/say]")

		saynn("You throw some chains over the pipe above him before attaching the ends to his cuffs. You use them to pull him up.. higher and higher.. until he is left standing on his tippy-toes.")

		saynn("Much better. You can see him fully now. There is a scar there and there, signs of old fights. But the main reveal is of course his prosthetic spine.. a heavy piece of metal attached straight to his back. His cock is soft, tucked in its sheath. You can see the small, red tip.")

		saynn("You show him the cage that you brought. When he sees it, his eyes open wide.")

		saynn("[say=alexrynard]Hey.. That's not finished. It's not tested either. Put it back where you found it.[/say]")

		saynn("[say=pc]"+str(ch1("I would do that.. but I gotta punish you, I'm sorry. For what you did.", "Good. We will test it on you. Iron out the kinks.", "You don't have any say in this. You're just a slave."))+"[/say]")

		saynn("And so you begin putting it on him. You start by sliding the cockring part over his sheath, pushing his balls through it. Snug fit. He must have measured himself while making this.")

		saynn("Then you line up the cage with it.")

		saynn("[say=alexrynard]You don't have to do this.[/say]")

		saynn("[say=pc]"+str(ch1("I know. But I want to.", "Too late.", "Stop whining."))+"[/say]")

		saynn("You attach it carefully, the prods press gently against his soft flesh. The two parts click together nicely. The cage lights up as you do that.. you notice a spot that accepts fingerprints. Keyless cage. Smart. You scan your finger.. and the cage locks!")

		addButton("Continue", "See what happens next", "do_put_cage_on")
	if(state == "do_put_cage_on"):
		playAnimation(StageScene.HangingDuo, "idle", {pc="alexrynard", npc="pc", bodyState={naked=true}, npcBodyState={naked=true,hard=true}})
		saynn("The cage beeps as you pull your hands away from it. The game is on.")

		saynn("Alex sighs.")

		saynn("[say=alexrynard]I can't do whatever it is that you want me to do. It's impossible.[/say]")

		saynn("If he refuses to disable the shock collars.. you might as well shock him until he does then.")

		saynn("You start simple. You step back and present yourself naked in front of him. Your {pc.masc} body is on full display.")

		saynn("Alex knows what you're trying to do so he looks away instantly.")

		saynn("[say=pc]"+str(ch1("Look at me.", "Eyes on me. Don't look away.", "Look at this. You know you want it."))+"[/say]")

		if (GM.pc.hasReachablePenis()):
			saynn("You grab his chin and force his head back. You make him look down at your {pc.breasts}.. at your sexy {pc.masc} body.. at your {pc.penis}..")

		elif (GM.pc.hasReachableVagina()):
			saynn("You grab his chin and force his head back. You make him look down at your {pc.breasts}.. at your sexy {pc.masc} body.. at your {pc.pussyStretch} pussy..")

		else:
			saynn("You grab his chin and force his head back. You make him look down at your {pc.breasts}.. at your sexy {pc.masc} body..")

		saynn("It doesn't take long before his cock twitches in the cage. It beeps a warning sound.. Followed by a zap!")

		saynn("Little blue arcs of electricity jump from the prods to his sheath. Alex yelps instantly, his whole body jerks. His toes curl, his back arches. The zap lasts about two seconds.. then it stops. Enough to send a huge impulse through his whole body.")

		saynn("[say=alexrynard]Fuck!..[/say]")

		saynn("[say=pc]"+str(ch1("It works. Wow.", "It works. Good. But that's just a taste.", "It works. Great. Scream for me, fox."))+"[/say]")

		saynn("Alex is breathing hard, yanking on the chains.. but only ending up clanking with them. He shakes his head and closes his eyes, avoiding looking at you. Smart.")

		saynn("[say=pc]"+str(ch1("Fine. Close your eyes. I have other ways.", "Stubborn. I like that.", "Think you're safe?"))+"[/say]")

		addButton("Continue", "See what happens next", "get_behind_talk")
	if(state == "get_behind_talk"):
		playAnimation(StageScene.HangingSex, "tease", {pc="alexrynard", npc="pc", bodyState={naked=true, hard=true}})
		saynn("You dress up and get behind him, leaning close to his pointy ear. You start to whisper.")

		saynn("[say=pc]You're such a breedable little thing. Makes me wanna take you right here. Stretch you out. Leave your asshole gaping.[/say]")

		saynn("No reaction from him, the guy is still recovering his breath.")

		saynn("[say=pc]Gonna turn you into my personal slave. Keep you locked up here forever. Whether you like it or not. You will learn to enjoy it by the end, slaves always do.[/say]")

		saynn("Alex furrows his brows, his cock doesn't react. He is not into it. Time to change tactics.")

		saynn("[say=pc]Right. I think you'd prefer something different. A consensual dom and sub relationship. One where the sub willingly submits themselves. Out of love. Or passion. To the other person. Slavery is so much more hot when the sub craves for it, right?[/say]")

		saynn("Alex growls and shakes his head, trying to push you away.. but the chains keep him still for you. You're hitting something..")

		saynn("[say=pc]Total power exchange. When the sub kneels in front of you and begs for you to receive their freedom. Because they have their full trust in you. They know that you would never hurt them. Unless they wanted it.[/say]")

		saynn("[say=alexrynard]SHUT UP![/say]")

		saynn("Alex clenches his fists, thrashing, desperate to break free.")

		saynn("[say=pc]The sub knows that they're safe with you. That you will take care of them after the scene. Hug them. Kiss them. Call them beautiful. Dicking them down is just an expression of your shared raw passion for each other. You leave bite marks because you love them loving you. You care for each other. You trust each other completely.[/say]")

		saynn("His cock twitches, getting hard again. You have a big grin on your face as the cage beeps.. followed by a zap!")

		saynn("Alex cries out, his body convulsing as the cage sends more blue electricity straight through his cock, making all his muscles suddenly tense up uncontrollably.")

		saynn("[say=alexrynard]AGHHh.. GHHh..[/say]")

		saynn("Two seconds of pure torture for him.. followed by a blissful nothing. Alex is left panting, his fur looks all messy now. His face is twitching in random spots a lot. He slumps against the chains, letting them hold him, staring down at the floor.")

		saynn("[say=pc]"+str(ch1("I'm sorry, foxy. But I really need you to disable our collars.", "You look rough, foxy. If only you'd just submit.", "Wow, you look like shit now. Submit already, don't be so fucking stupid."))+"[/say]")

		saynn("He doesn't react, his gaze spaced out. It's like he is trying to avoid focusing on your words now at all. Clever fucker. Ain't gonna help him.")

		addButton("Continue", "See what happens next", "do_touch_him")
	if(state == "do_touch_him"):
		saynn("You start touching him. He can't ignore that.")

		saynn("You start with his nipples, giving them some rubs with your thumbs. They're small and sensitive. The foxy huffs as you tug on them.")

		saynn("Then you move your hands down his sides, caressing his fur, following its direction. You do it slowly and gently. Alex is squirming a bit as you do that.")

		saynn("[say=pc]"+str(ch1("Just relax. Let it happen.", "Fight it. I want to see you lose.", "Come on. Be a good little toy. Get hard for me."))+"[/say]")

		saynn("You put your digits on his cage and play with it, trying to stimulate his cock in any way you can without touching it.")

		saynn("None of it seems to be working.")

		saynn("[say=pc]"+str(ch1("You leave me no choice then.", "Well.. You still lost.", "You can't? Let me help you then."))+"[/say]")

		saynn("Since he doesn't get hard.. you just grab his cage.. and push on it yourself! The thing beeps.")

		saynn("Alex doesn't say anything.. he just braces for it.")

		saynn("And yeah, the zap comes soon after. This one seems to be the worst. Alex throws his head back and screams, his voice turning raspy. His whole body is shaking.. weaker than before.. but that's only because there is not much strength left in him. His muscles are all sore it seems, out of oxygen.")

		saynn("[say=alexrynard]AHHHHHhhhHGHHgg..hh.. gGhh.h..[/say]")

		saynn("Alex goes rigid for seconds.. cries out in pain.. and then goes limp. Steam starts escaping his fur.. the lonely drops of his sweat getting evaporated.")

		saynn("You admire the result.")

		saynn("Alex is hanging from the chains. Breathing.. or so it seems at least. His head is down. Zero reaction to any stimuli.")

		saynn("Looks like you broke the foxy. How is he gonna help you now?")

		saynn("Aw.")

		saynn("Whatever. You take off the cage.. and leave him be.")

		addButton("Continue", "See what happens next", "endscene_take_cage")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "do_put_cage_on"):
		putOn("alexrynard", "ChastityCageAdvanced")

	if(_action == "endscene_take_cage"):
		putOff("alexrynard", "ChastityCageAdvanced")
		endScene()
		return

	setState(_action)
