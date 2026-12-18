extends SceneBase

func _init():
	sceneID = "DomM6s3AfterRecruit"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("kait")
		aimCameraAndSetLocName("hideout_near_break_room")
		GM.pc.setLocation("hideout_near_break_room")
		playAnimation(StageScene.Duo, "stand", {npc="kait"})
		saynn("Kait approaches you, tail flicking behind her.")

		saynn("[say=kait]Did we break him?[/say]")

		saynn("[say=pc]Not quite. But I think he will agree to help us.[/say]")

		saynn("It didn't feel like the foxy needed much of a breaking anyway. He just needed a gentle touch.")

		saynn("[say=kait]But after everything that he did-!..[/say]")

		saynn("Her fur puffs up.. but you're quick to cut her off.")

		saynn("[say=pc]I know. How about you tell him that yourself?[/say]")

		saynn("You go back inside the cell to fetch Alex Rynard and bring him out.")

		addButton("Continue", "See what happens next", "alex_out")
	if(state == "alex_out"):
		addCharacter("alexrynard")
		playAnimation(StageScene.Duo, "stand", {pc="kait", npc="alexrynard"})
		saynn("His wrists are still cuffed. Just in case. You're holding him by the arm. He seems brave enough to not constantly stare at the floor, instead looking at you two. His eyes flick between you and Kait.")

		saynn("[say=kait]Hey.[/say]")

		saynn("Kait puts on her strict mean eyes and crosses her arms, looking all dominant. As dominant as a small snow leopard can be. She even pushes her chest out a little.")

		saynn("[say=alexrynard]Hey yourself.[/say]")

		saynn("She furrows her brows, her tail flicks again.")

		saynn("[say=kait]Question for you. Why did you do all that? Why run?[/say]")

		saynn("[say=alexrynard]Because I can't help you.[/say]")

		saynn("Kait blinks.")

		saynn("[say=kait]You can't or you don't want to?[/say]")

		saynn("[say=alexrynard]Both, I guess.[/say]")

		saynn("He shifts his weight to one of his legs, you hear his spine's motors quietly whirling as he does so.")

		saynn("[say=kait]You made the collars, we know that. So don't bullshit us, fox.[/say]")

		saynn("[say=alexrynard]I improved whatever collars they had here before me, yeah. But disabling them without the key is impossible, I made sure of that.[/say]")

		saynn("Kait throws her paws up.")

		saynn("[say=kait]Why did you do that? Could have left a backdoor or two![/say]")

		saynn("She pouts after.")

		saynn("[say=alexrynard]I guess I'm dumb. The captain promised to get rid of my criminal record if I work on them. He held his part of the deal. I held mine. Only seemed fair. At the time.[/say]")

		saynn("Kait raises a brow.")

		saynn("[say=kait]Huh? You were an inmate? What for?[/say]")

		saynn("[say=alexrynard]It's a.. long story.[/say]")

		saynn("He avoids her curious gaze for a second.")

		saynn("[say=kait]Sure. Well. The fuck do we need you for then?[/say]")

		saynn("Fair question.")

		saynn("[say=alexrynard]I can't disable the collars. But maybe there is still something we can do.[/say]")

		saynn("Kait chuckles and crosses her arms again.")

		saynn("[say=kait]We? Hah. You really think you're part of the team?[/say]")

		saynn("[say=alexrynard]Do you wanna escape this place or not?[/say]")

		saynn("Kait looks at you.")

		saynn("[say=kait]Hm. We might.[/say]")

		saynn("Alex shrugs.")

		saynn("[say=alexrynard]You can't do it without me.[/say]")

		saynn("He is bold, you can give him that.")

		saynn("[say=kait]Right. I guess.. Welcome to the team then! Keep this one thing in mind. If you betray us, we might just murder you~.[/say]")

		saynn("She puts on a cute innocent smile while saying it.")

		saynn("[say=alexrynard]If you betray me, I will make sure to create even better collars next time.[/say]")

		saynn("A few seconds of silence. Followed by another chuckle from Kait.")

		saynn("[say=kait]You know what? I already like you.[/say]")

		saynn("She smirks, her tail swishing.")

		saynn("[say=alexrynard]Uh huh.[/say]")

		saynn("[say=kait]Name is Kait.[/say]")

		saynn("[say=alexrynard]Sure, Kait.[/say]")

		saynn("Kait squints, her lips twitching. Something is building up inside her.. and then she spews it all out in one quick sentence.")

		saynn("[say=kait]Why are you foxes, all such assholes?[/say]")

		saynn("Alex shrugs.")

		saynn("[say=alexrynard]Something, something, genetics.[/say]")

		saynn("Kait rolls her eyes.")

		saynn("You produce the key to Alex's cuffs and unlock them.")

		saynn("[say=pc]Alright, you can rest for now. Think about how you can help us, Alex. We will find you when we need you.[/say]")

		saynn("[say=alexrynard]Sure. Works for me.[/say]")

		saynn("Alex rubs his wrists and looks around.")

		saynn("[say=alexrynard]Feels like home.[/say]")

		saynn("[say=pc]Kait, show him out.[/say]")

		saynn("[say=kait]Aye aye.[/say]")

		saynn("And with that, Kait leads him out. You watch them go.")

		saynn("On the way out, Alex spots all the exposed dangerous make-shift wiring that keeps your hideout at least a bit lit.")

		saynn("[say=alexrynard]Who wired this place?[/say]")

		saynn("[say=kait]I did! You think it's good? I actually wanted to be an engineer, I think I have the skills for it![/say]")

		saynn("[say=alexrynard]Right.. I will be quiet.[/say]")

		saynn("Mission completed!")

		addButton("Continue", "See what happens next", "endthescene_remcuffs")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "endthescene_remcuffs"):
		putOff("alexrynard", "inmatewristcuffs")
		endScene()
		return

	if(_action == "alex_out"):
		GM.main.MS.completeMission()

	setState(_action)
