extends RecruitSceneBase

func _init():
	sceneID = "AlexRecScenePainplayBreathplay"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You enter the cell. Alex is standing against one of the walls, his wrists still cuffed behind him. His eyes are fixed on the floor, ignoring your presence. It's like he is waiting for the abuse to start.")

		saynn("Ignoring you isn't a good idea. The guy is about to learn that.")

		addButton("Continue", "See what happens next", "do_shove")
	if(state == "do_shove"):
		playAnimation(StageScene.Choking, "choke", {pc="pc", npc="alexrynard"})
		saynn("You walk up to him without saying anything. You just reach out and wrap your hand around his throat. Alex flinches but he is too slow to avoid your action.")

		saynn("[say=pc]"+str(ch1("Look at me, foxy.", "Look at me. Now.", "Look at me, don't act stupid."))+"[/say]")

		saynn("Alex glances up. He sees your mean face.")

		saynn("[say=alexrynard]I know what you want.. but you're not getting it from me.. So piss off.[/say]")

		saynn("You tighten your grip. Not enough to cut off air completely.. not yet. He tries to pull back.. but the wall is right here behind him.")

		saynn("[say=pc]"+str(ch1("I'm sorry but I didn't like that answer.", "Okay. I hope you know how to breathe without having air then.", "So you're a completely useless bitch then. Okay."))+"[/say]")

		saynn("He shoves you with his shoulder. Hard. Enough to push you back a step. He bares his teeth.")

		saynn("You shove him back. Harder. Foxy cries out as his back makes sparks from the impact. He collapses onto the floor.")

		addButton("Continue", "See what happens next", "do_straddle")
	if(state == "do_straddle"):
		playAnimation(StageScene.SexCowgirlChoke, "tease", {pc="alexrynard"})
		saynn("Before he can recover, you're on him again. You straddle his chest and pin him to the floor, your hand goes back to his throat. This time you squeeze.")

		saynn("[say=pc]"+str(ch1("The more you resist, the worse it gets for you. Can you see that?", "Struggling down there? Just submit already.", "I can still have my fun with you."))+"[/say]")

		saynn("He kicks.. again and again.. trying to break free. You quickly get tired of it so you scratch away at his neck, leaving a few shallow cuts that start showing blood.")

		saynn("Even that doesn't seem to pacify him. So you slap his cheek and cover his mouth and noise, all his breathing holes.")

		saynn("You start counting down, starting from ten.")

		saynn("[say=pc]Ten.. nine.. eight..[/say]")

		saynn("He hears you and goes still, holding his breath and saving his energy. His glare still drills you though.")

		saynn("The more you count, the slower you do it.")

		saynn("[say=pc]Seven.. Six.. Hm..[/say]")

		saynn("You're only on six.. but it already took you ten seconds.")

		saynn("[say=pc]Fi-i-i-ive.. Fo-o-our..[/say]")

		saynn("Each second now takes five at least. Alex feels that and starts trying to shake your hands off of his mouth. He is running out of oxygen.")

		saynn("[say=pc]No-no-no. Don't make me start counting again.[/say]")

		saynn("But he is still struggling, now kicking you again, out of desperation. He just keeps thrashing under you.")

		saynn("You slap his cheek again and let go. He gasps for air. But not for long.. as you put your hands around his neck again, squeezing hard.")

		saynn("[say=pc]"+str(ch1("As soon as you agree to.. cooperate.. I will instantly stop.", "Enjoying this? No? You know how to make it stop.", "C'mon, struggle more, see if I care."))+"[/say]")

		saynn("You choke him for a bit longer until he starts to get weaker. That's when you release his neck.. and lean down to leave a bite mark on his shoulder.")

		saynn("[say=alexrynard]Arghh.. kh..[/say]")

		saynn("[say=pc]"+str(ch1("I gotta be firm, I'm sorry.", "Got you marked, fox.", "It hurts, huh? Want a few more?"))+"[/say]")

		saynn("He is panting heavily.")

		saynn("[say=alexrynard]Go fuck yourself..[/say]")

		saynn("That's not a nice thing to say. You slap him again and start choking, your digits squeezing his throat, leaving some bruises under his fur by now.")

		saynn("[say=pc]"+str(ch1("I guess you leave me no choice.", "I guess we go all the way then.", "You're asking me to go all the way. Sure."))+"[/say]")

		saynn("After about five seconds, his struggles start to get weaker again. The fight drains out of him. His eyes get that dull, distant look. He stops kicking, just lies there, letting you choke him.")

		saynn("You feel it. That's when you let go of his neck.")

		saynn("He takes a ragged breath. But he doesn't look at you.")

		saynn("Hm..")

		saynn("How is he gonna help you in this state? This fox is stubborn to submit.")

		saynn("Whatever.")

		saynn("You leave him to recover. You get off his chest and step out the cell.")

		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	setState(_action)
