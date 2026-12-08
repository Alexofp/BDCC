extends RecruitSceneBase

func _init():
	sceneID = "AlexRecSceneCuddleBondage"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You will need a lot of toys for what you're about to do. Some of them you had already.. some of them you took from Alex's toolbelt.. and some were provided by your team. Perfect.")

		saynn("After gathering everything, you enter the cell. It's quiet here. Alex Rynard is standing by the far-away wall, his wrists still cuffed. He chooses not to look at you.")

		saynn("[say=pc]"+str(ch1("Scared? Don't be. This is gonna be fun, I promise.", "Scared? Don't be. This is gonna be fun. As long as you obey.", "Scared? Maybe you should be."))+"[/say]")

		saynn("You approach him, your hands go straight for his uniform, unbuttoning his jacket.. pulling down his pants.")

		saynn("[say=alexrynard]Gonna abuse me?[/say]")

		saynn("[say=pc]"+str(ch1("Just trust me a little bit, foxy.", "Do what I say and everything will be just fine.", "You already got abused by the life, fox. I can't make it worse."))+"[/say]")

		addButton("Continue", "See what happens next", "alex_naked")
	if(state == "alex_naked"):
		addCharacter("alexrynard", ["naked"])
		playAnimation(StageScene.Grope, "tease", {pc="alexrynard", bodyState={naked=true}})
		saynn("He is naked now. The guy looks.. very much like a fox. But with some quirks.. like his prosthetic spine, made out of metal. You can see sheath, the red tip of his member barely peeking out.")

		saynn("Now it's time to reveal what you brought. It's a bunch of toys and pieces of bondage gear, everything you could find.")

		saynn("You start with a collar. You don't have access to any good ones.. but whatever Avy gave you will do. When Alex sees it, his brows go high.")

		saynn("[say=alexrynard]Where did you get those?[/say]")

		saynn("[say=pc]"+str(ch1("That's what I found. I'm sorry I don't have fancy shock ones.", "You're not here to be asking questions, foxy. Stand still for me.", "Don't like it? I could make you wear my one once you help me with it."))+"[/say]")

		saynn("The collar comes with a key.. so Alex knows that this won't get him collared permanently.")

		saynn("You start securing it around his neck..")

		addButton("Continue", "See what happens next", "alex_collar")
	if(state == "alex_collar"):
		playAnimation(StageScene.Grope, "tease", {pc="alexrynard", bodyState={naked=true, leashedBy="pc"}})
		saynn("You close the old rusty collar around his neck with a satisfying click. Then you attach a leash to it.. because why not.")

		saynn("[say=pc]"+str(ch1("Look at you. The engineer has become an inmate.", "Look at you. The engineer has become an inmate.", "Look at you. The engineer has become an inmate. Fitting."))+"[/say]")

		saynn("[say=alexrynard]Mhh.[/say]")

		saynn("He is not very talkative, this inmate. If he doesn't use his words, might as well gag him then.")

		saynn("You hold up the red ball.")

		saynn("[say=pc]"+str(ch1("Open up please.", "Open your mouth for me.", "Open the mouth, worthless."))+"[/say]")

		saynn("Doesn't take much convincing. The foxy parts his maw, allowing you to push the ball in and then secure the harness around his head. He already drools a little.")

		saynn("Then you also secure ankle cuffs around his legs. There is no way for him to escape even if he wanted to.")

		saynn("A blindfold is next. You slip the black thick fabric over his eyes. Then you tie it behind his head. He is in the dark now. His ears twitch.")

		addButton("Continue", "See what happens next", "alex_all_the_things")
	if(state == "alex_all_the_things"):
		saynn("The foxy is quite restrained.. but you're not done still!")

		saynn("The nipple clamps. You use them to pinch one of his small pink nipples. He flinches as the clamp bites down. Then you do the same to the other. The foxy is breathing a bit deeper.")

		saynn("[say=pc]"+str(ch1("Gonna need you to be relaxed for this next one. Please try.", "You will have to try to relax for this next one. Or it's gonna hurt.", "Clench hard for this one, slut."))+"[/say]")

		saynn("He can't see it.. but you're holding a buttplug. It's a fancy one that has a vibration option. You slick it up with lube before approaching the foxy from behind and spreading his butt. Then you start to gradually push the plug in. Alex gasps through the gag as you work it in slowly. His body tenses.. until the toy pops in. The base sits firmly between his cheeks now.")

		saynn("[say=pc]"+str(ch1("Good boy. Almost done.", "You can still hear me. I think we can change that.", "Look at you. A helpless little fucktoy. Almost helpless."))+"[/say]")

		saynn("You're only holding the earplugs now. Gently, you push each one into his long perky ears. He shakes his head a little.. but the plugs hold in nicely. Now he can't see or hear anything.. pretty much total isolation.")

		saynn("[say=pc]"+str(ch1("And now we cuddle!", "And now you're gonna be my cuddleslut!", "And now you're gonna be my cuddleslut."))+"[/say]")

		addButton("Continue", "See what happens next", "do_cuddle")
	if(state == "do_cuddle"):
		playAnimation(StageScene.Cuddling, "squirm", {pc="pc", npc="alexrynard", npcBodyState={naked=true, hard=true}})
		saynn("You pull the heavily-restrained foxy into your arms. You sit on the floor and keep him in front of you. He is quite.. stiff. Hard to blame him, the guy can't see or hear, he can only feel your arms around him.. And the plug inside him.")

		saynn("Oh yeah. You turn it on. It starts buzzing quietly inside him. Right against his pleasurable area.")

		saynn("He jerks, his breath hitches. But you hold him close, nuzzling his neck. You pet his fur.. it's soft. He is warm. Fun to cuddle.")

		saynn("The plug keeps buzzing. You notice his sheath twitching.. the red tip beginning more pronounced. More and more of his shaft starts peeking out. Alex starts to squirm in your embrace.")

		saynn("[say=pc]"+str(ch1("Shh. Just relax. Feel it.", "That's it. Let it happen.", "Squirm all you want. You're not going anywhere."))+"[/say]")

		saynn("The nipple clamps jiggle as he sways his chest. They tug on his nips, adding to the sensations. He gets fully hard now. Quiet muffled noises try to leave his gagged maw.")

		saynn("He tries to close his legs. But that doesn't help. The plug is vibrating against his prostate, pushing him closer and closer. He literally can't focus on anything else.. No sounds to listen to, no spots to look at. He is forced to endure the vibrations.. as well as your soft touches. You keep snuggling him, your hands gently sliding across his body.")

		saynn("[say=pc]"+str(ch1("Feels good, doesn't it?", "Such a good cuddletoy.", "Maybe you're not completely useless."))+"[/say]")

		saynn("He is breathing fast. His whole body is still incredibly tense. His cock starts to throb..")

		addButton("Continue", "See what happens next", "alex_cums")
	if(state == "alex_cums"):
		playAnimation(StageScene.Cuddling, "squirm", {pc="pc", npc="alexrynard", npcCum=true, npcBodyState={naked=true, hard=true}})
		saynn("And then he cums! Suddenly. Thick white lines of seed start shooting out of his red pulsing cock. They land on his stomach and legs. He is squirming hard, his butt clenching around the plug. Muffled noises keep trying to slip past the rubber ball.")

		saynn("[say=pc]"+str(ch1("Yeah.. savour this moment, foxy.", "Yes, cum for me. Cum like a good pet.", "There you go. Maybe I should just lock your cock away."))+"[/say]")

		saynn("You hold him through it, supporting him as the vibrating toy is draining his balls.")

		saynn("When the strings of cum stop flying by, you finally turn off the plug. The foxy is breathing heavily. He needs some rest.")

		addButton("Continue", "See what happens next", "do_rest_together")
	if(state == "do_rest_together"):
		playAnimation(StageScene.Sleeping, "sleep", {pc="pc", npc="alexrynard", npcBodyState={naked=true, hard=true}})
		saynn("You take off the nipple clamps and let him go limp over you. His cock is still semi-hard.. but he himself is done.")

		saynn("And so you rest like this for some time. Your hands idly comb through his hair.")

		saynn("Time to remove the other pieces too..")

		addButton("Continue", "See what happens next", "alex_remove_stuff")
	if(state == "alex_remove_stuff"):
		saynn("You leave the wrists cuffed. But the rest you do remove. You even carefully pull the buttplug out, making him wince.")

		saynn("Alex blinks a few times.")

		saynn("[say=alexrynard]That was.. something..[/say]")

		saynn("[say=pc]"+str(ch1("Good something? I assume it was good.", "You liked it. I can see it.", "You liked it? Don't get used to it, fox."))+"[/say]")

		saynn("[say=alexrynard]..Yeah. Kinda fun. I thought you were gonna hurt me.[/say]")

		saynn("[say=pc]"+str(ch1("Nah, why would I hurt such a good cuddly foxy.", "You obeyed. I had no reason to hurt you.", "I humiliated you. That was worse than hurting you."))+"[/say]")

		saynn("You give the cuffed foxy a pat on the head.")

		saynn("Then you get from under him and gather up all the toys that you brought.")

		saynn("And with that, you leave the cell, leaving Alex be.")

		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "alex_collar"):
		putOn("alexrynard", "oldcollar")

	if(_action == "alex_all_the_things"):
		putOn("alexrynard", "blindfold")
		putOn("alexrynard", "ballgag")
		putOn("alexrynard", "inmateanklecuffs")

	if(_action == "do_rest_together"):
		GM.pc.addStamina(100)

	if(_action == "alex_remove_stuff"):
		putOff("alexrynard", "blindfold")
		putOff("alexrynard", "ballgag")
		putOff("alexrynard", "inmateanklecuffs")
		putOff("alexrynard", "oldcollar")

	setState(_action)
