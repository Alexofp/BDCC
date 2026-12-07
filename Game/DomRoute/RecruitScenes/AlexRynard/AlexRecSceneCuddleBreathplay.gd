extends RecruitSceneBase

func _init():
	sceneID = "AlexRecSceneCuddleBreathplay"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You don't need anything to do what you wanna do.. so you just step inside the cell. It's quiet here. Alex Rynard stands near the far-away wall, his wrists cuffed behind his back. He doesn't look at you, choosing to just stare at the floor instead.")

		saynn("It's like he doesn't even want to acknowledge your presence. So rude of him.")

		saynn("Better teach him a lesson then.")

		addButton("Neck", "Grab his throat", "do_grab_neck")
	if(state == "do_grab_neck"):
		playAnimation(StageScene.Choking, "idle", {pc="pc", npc="alexrynard"})
		saynn("You walk up to him and reach your hand out, grabbing his throat.")

		saynn("Alex flinches when you do that, his eyes going wide.")

		saynn("[say=pc]"+str(ch1("Not saying hi is a bit rude, you know?", "You better start learning where your place is.", "You better start learning where your place is, you stupid worthless fox."))+"[/say]")

		saynn("[say=alexrynard]Hi.. there..[/say]")

		saynn("You tighten your grip a little more. Not enough to cut off air completely.. just enough to make him feel it. His breath hitches. He tries to pull back.. but there is nothing but concrete behind him.")

		saynn("[say=alexrynard]What do you.. want.. from me..[/say]")

		saynn("[say=pc]"+str(ch1("I would like our collars to be disabled. Simple.", "You know what I want. Collars.", "Don't play dumb, you know exactly what I want."))+"[/say]")

		saynn("He sighs.. as much as his constrained throat allows.")

		saynn("[say=alexrynard]It's impossible. I'm sorry.. gh..[/say]")

		saynn("You keep going, now actually choking him, stealing his only source of air. He feels it, his maw parted slightly, failing to grab any bits of air. He keeps eye contact with you.. but his gaze is twitching. His body is tensing up.")

		saynn("Suddenly, he pushes himself off the wall, shoving you back. Hard.")

		saynn("You lose grip of his throat, letting him breathe again.")

		saynn("[say=alexrynard]Torturing me won't change anything. Don't be stupid![/say]")

		saynn("You shove him right back. He hits the wall and collapses, something under his uniform making sparks.")

		addButton("Continue", "See what happens next", "do_straddle_choke")
	if(state == "do_straddle_choke"):
		playAnimation(StageScene.SexCowgirlChoke, "tease", {pc="alexrynard"})
		saynn("You sit on his chest, pinning him to the floor, your hands choking him more.")

		saynn("He tries to claw at your legs with his cuffed hands but he can't quite reach. He gasps.. silently.")

		saynn("[say=pc]"+str(ch1("I know you can't help me with that. But you can still be my cuddleslut. Just stop fighting me.", "I know you can't help me with that. But you can still be my cuddleslut. Just submit.", "I know that you're useless. Squirm all you want. I love watching you break. Submit and you might survive."))+"[/say]")

		saynn("You hold him there. His struggles gradually get weaker.. just like his body.")

		saynn("At some point he gives up.. just accepting his fate. That's when you let go of his neck.")

		saynn("He takes a deep ragged breath, coughing. He doesn't say anything.")

		saynn("Now you can use him as your cuddle toy!")

		addButton("Continue", "See what happens next", "do_cuddle_alex")
	if(state == "do_cuddle_alex"):
		playAnimation(StageScene.SexLotus, "tease", {pc="pc", npc="alexrynard"})
		saynn("And so you pull him closer, still sitting in his lap. He feels warm and soft.")

		saynn("You wrap your arms around him, holding one hand on his neck again.. just a reminder.")

		saynn("Alex is stiff for a moment. Then he just.. sags. He lets you hold him.")

		saynn("[say=pc]"+str(ch1("This is nice, isn't it?", "See? Much better when you just obey.", "Good little cuddle-slut."))+"[/say]")

		saynn("He doesn't answer. Silly fox. He is still busy recovering his breath.")

		saynn("You cuddle him more, nuzzling his cheek. Then you pet him on the head, making those pointy ears go flat with his head.")

		saynn("Despite all the kindness that you're showing him now, he still refuses to look at you. So rude.")

		saynn("[say=pc]"+str(ch1("Look at me, foxy.", "Look at me. That's an order.", "Look at me or I will do it again."))+"[/say]")

		saynn("He does so, his gaze slowly climbs until it meets yours. You smile and scritch him under the chin.")

		saynn("[say=pc]"+str(ch1("Good foxy.", "Do it faster next time.", "You look so dumb."))+"[/say]")

		saynn("No reaction for him. He just stares at you blankly.")

		saynn("Yeah.. he is not gonna be useful like this.")

		saynn("You could choke the life out of him.. but that will only satisfy your anger a bit.")

		saynn("Whatever. You let him be on the floor.")

		saynn("You stand up and leave the cell.")

		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	setState(_action)
