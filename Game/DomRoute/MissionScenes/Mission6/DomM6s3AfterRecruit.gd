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
		saynn("[say=kait]Did we break him?[/say]")

		saynn("[say=pc]Not quite. But I think he will agree to help us.[/say]")

		saynn("It didn't feel like the foxy needed much of a breaking anyway.")

		saynn("[say=kait]But after everything that he did-!..[/say]")

		saynn("[say=pc]I know. You can tell him that yourself.[/say]")

		saynn("You go back inside the cell to fetch Alex Rynard and bring him out.")

		addButton("Continue", "See what happens next", "alex_out")
	if(state == "alex_out"):
		addCharacter("alexrynard")
		playAnimation(StageScene.Duo, "stand", {pc="kait", npc="alexrynard"})
		saynn("His wrists are still cuffed. Just in case. You're holding him by the arm.")

		saynn("[say=kait]Hey.[/say]")

		saynn("Kait puts on her strict mean eyes and crosses her arms, looking all dominant.")

		saynn("[say=alexrynard]Hey yourself.[/say]")

		saynn("[say=kait]Why did you do all that?[/say]")

		saynn("[say=alexrynard]Because I can't help you.[/say]")

		saynn("[say=kait]You can't or you don't want to?[/say]")

		saynn("[say=alexrynard]Both, I guess.[/say]")

		saynn("[say=kait]You made the collars, we know that.[/say]")

		saynn("[say=alexrynard]I improved whatever collars they had here before me, yeah. But disabling them without the key is impossible, I made sure of that.[/say]")

		saynn("[say=kait]Why did you do that? Could have left a backdoor or two![/say]")

		saynn("[say=alexrynard]I guess I'm dumb. The captain promised to get rid of my criminal record if I work on them. He held his part of the deal. I held mine. Only seemed fair. At the time.[/say]")

		saynn("[say=kait]Huh? You were an inmate? What did you do?[/say]")

		saynn("[say=alexrynard]It's a.. long story.[/say]")

		saynn("[say=kait]Sure. Well. The fuck do we need you for then?[/say]")

		saynn("[say=alexrynard]I can't disable the collars. But maybe there is still something we can do.[/say]")

		saynn("[say=kait]We? Hah. You think you're part of the team?[/say]")

		saynn("[say=alexrynard]Do you wanna escape this place or not?[/say]")

		saynn("[say=kait]Hm. We might.[/say]")

		saynn("[say=alexrynard]Then I'm your man.[/say]")

		saynn("[say=kait]Right. Welcome to the team then~. If you betray us, we might just murder you~.[/say]")

		saynn("[say=alexrynard]If you betray me, I will make sure to create even better collars next time.[/say]")

		saynn("[say=kait]You know what? I already like you.[/say]")


func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	setState(_action)
