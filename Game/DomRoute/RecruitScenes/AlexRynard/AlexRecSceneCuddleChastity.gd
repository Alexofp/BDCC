extends RecruitSceneBase

func _init():
	sceneID = "AlexRecSceneCuddleChastity"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("Kait had Alex's toolbelt. But it looks like it has more than just tools. You search through it and find exactly what you need.")

		saynn("You enter the small cell. Alex is standing against one of the walls, his wrists still cuffed behind him. His eyes are fixed on the floor, ears flat with the head. It's like he is waiting for the abuse to start. It'd be fair after the things that he did with your friends.")

		saynn("Time to surprise him.")

		saynn("You approach him")

		saynn("[say=pc]"+str(ch1("I'm going to undress you now. Hope it's okay.", "Stay still, fox. I'm going to undress you.", "Don't move, you broken little fox. Taking your clothes off."))+"[/say]")

		saynn("Alex just nods.")

		saynn("Time to undress him.")

		addButton("Continue", "See what happens next", "undress_alex")
	if(state == "undress_alex"):
		addCharacter("alexrynard", ["naked"])
		playAnimation(StageScene.Grope, "tease", {pc="alexrynard", bodyState={naked=true}})
		saynn("He doesn't resist as you pull off his engineer's uniform, revealing his lean body. There is a scar there and there, signs of old fights. But the main reveal is of course his prosthetic spine.. a heavy piece of metal attached straight to his back.")

		saynn("His cock is soft, tucked in its sheath. You can see the small, red tip.")

		saynn("[say=alexrynard]Gonna fuck me up?[/say]")

		saynn("[say=pc]"+str(ch1("No, actually. I wanna spend some time with you.", "If you give me a reason. So far you seem to be obeying. So no. I have something else in mind.", "You already got fucked up by life, foxy. No need for me to humiliate you further."))+"[/say]")

		saynn("His ears perk up as you say that.")

		saynn("[say=alexrynard]You're not gonna get the collars unlocked, I hope you understand..[/say]")

		saynn("You cover his mouth.")

		saynn("[say=pc]"+str(ch1("Shh. I know.", "I gave you no such order yet.", "I know that you're useless, don't worry."))+"[/say]")

		saynn("Then, you sit down on the floor and pull Alex into your arms.")

		addButton("Continue", "See what happens next", "do_cuddle")
	if(state == "do_cuddle"):
		playAnimation(StageScene.Cuddling, "idle", {npc="alexrynard", npcBodyState={naked=true, caged=true}})
		saynn("His body stiffens for a moment. His metal spine is poking you.. but you just have to be careful about it. You keep your touches soft and slow, cuddling the guy.")

		saynn("[say=alexrynard]I'm not very cuddly, I'm afraid.[/say]")

		saynn("[say=pc]"+str(ch1("You are very cuddly.", "That's for me to decide.", "Shush, cuddle slut."))+"[/say]")

		saynn("Eventually, he starts to relax. The tension from his shoulder muscles gradually fades away. You brush your hand over his ponytail, fixing a loose strand.")

		saynn("[say=alexrynard]I'm still waiting for the part where you stab me or start torturing me mentally.[/say]")

		saynn("[say=pc]"+str(ch1("Stab you? Why would I stab you? I wanna do something else instead..", "You got me. Forgot the knife though so this will do.", "Don't worry. I have just the thing to make you feel even more worthless."))+"[/say]")

		saynn("You pull out the thing that you took from his belt.. a chastity cage!")

		saynn("[say=alexrynard]Right. Thanks for not picking the other one.[/say]")

		saynn("He is right, there was a much meaner-looking one.. but this one will do for now.")

		saynn("You start by putting his sheath through the cock-ring of the cage. The foxy doesn't spot a huge member so it wasn't too hard to do. His body tenses up again.")

		saynn("Then you put the second piece on, making sure they're snuggly connected before you insert the key and turn it, locking his sheath.")

		saynn("The foxy is now caged.")

		saynn("[say=pc]"+str(ch1("There you go. Feels tight?", "If you're gonna do what we tell you to do, you might as well get used to being a sub.", "Look at that cute cock, it's so useless now. Makes you look more like a femboy."))+"[/say]")

		saynn("[say=alexrynard]Feels.. fine.. actually.[/say]")

		saynn("He sighs and relaxes. His member is still hiding in his sheath, barely putting any pressure on the cage.")

		saynn("[say=alexrynard]Now, if you keep me like this for a few weeks, I will probably start singing a different song.[/say]")

		saynn("[say=pc]"+str(ch1("Nah, it's just for this time.", "Maybe I should~.", "Very tempting. But your cock is useless even without it already."))+"[/say]")

		saynn("And so you spend time like this, you embracing him. Even though you're resting on the cold floor, his warmth is enough to keep you warm too. It's nice.")

		saynn("Your digits comb through his orange fur, following the natural creases that his muscles form.")

		saynn("[say=alexrynard]Your touch feels nice. I don't know what I expected.[/say]")

		saynn("[say=pc]"+str(ch1("We don't always do bad things. I do good things to people who deserve it.", "What I expect is obedience.", "You're broken already, I didn't wanna make it worse."))+"[/say]")

		saynn("He breathes deeply.")

		saynn("Your hands run over his manly chest.. over his sides. For a bit, your digits jump on his face to caress his cheek, around his fancy black markings.")

		saynn("Despite your touches being quite.. sensual.. he didn't get hard still. The foxy is as soft as he was.")

		saynn("[say=alexrynard]I still don't know how much I can trust you. Thank you for not being cruel.. after what I did.[/say]")

		saynn("[say=pc]"+str(ch1("I understand why you did it.", "You tried. But I was stronger.", "Maybe I will be cruel in the future. You will have to live with that fear, foxy."))+"[/say]")

		saynn("You hold him for a long time. The cell is quiet.")

		saynn("You can hear his breathing, soft and even. It feels like he is falling asleep against you. He had an eventful day, hard to blame him.")

		saynn("After a while, you pull out the key and unlock his chastity cage.")

		saynn("[say=alexrynard]Already?[/say]")

		saynn("[say=pc]"+str(ch1("You've been good. The cuffs do go back on though.", "You're a good sub. Enjoy it. But I'm cuffing you for now.", "I'm taking the cage off. Be grateful. I'm cuffing you back."))+"[/say]")

		saynn("You lock his wrists behind his back again.")

		saynn("Then you get up.. and leave him be.")

		addButton("Continue", "See what happens next", "end_lock_cuffs")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "undress_alex"):
		putOff("alexrynard", "inmatewristcuffs")

	if(_action == "end_lock_cuffs"):
		putOn("alexrynard", "inmatewristcuffs")
		endScene()
		return

	setState(_action)
