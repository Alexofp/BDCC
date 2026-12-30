extends SceneBase

func _init():
	sceneID = "DomM7s2ControlRoom"

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You reach a glowing sign that says 'Control room'. Must be what you're looking for.")

		saynn("Something isn't quite right though.")

		saynn("You hear a noise coming out from inside it. It sounds.. rhythmic but also irregular. Like tapping.")

		saynn("Slowly, you start stepping inside, trying to make as little sound as possible.")

		saynn("It's pretty dim in there.. but your eyes do begin to pick up on a silhouette of a person. It is standing out from the background.. by giving out a subtle green glow.")

		saynn("You make another step.. and notice the sudden cut off of the tapping.")

		saynn("The figure snaps its gaze back at you.. and then is quick to dash to the side, hiding behind one of the big server racks.")

		saynn("Cat's out of the bag. Might as well reveal yourself.")

		saynn("[say=pc]I know you're there. Come out.[/say]")

		addButton("Continue", "See what happens next", "tavi_reveal")
	if(state == "tavi_reveal"):
		playAnimation(StageScene.Duo, "stand", {npc="tavi"})
		addCharacter("tavi")
		saynn("An inmate wearing red trims steps out. Her eyes are glowing different colors in the dark.")

		saynn("It's her. You recognize her.")

		saynn("She fixes her loose purple hair strand and assumes a relaxed stance.")

		saynn("[say=tavi]Oh, hey. Familiar face.[/say]")

		saynn("[say=pc]What are you doing here?[/say]")

		saynn("Your tone makes her tilt her head to the side a bit, her lips twitching once.")

		saynn("[say=tavi]What do you think I'm doing?[/say]")

		saynn("[say=pc]Breaking shit?[/say]")

		saynn("[say=tavi]No?[/say]")

		saynn("[say=pc]But you are?[/say]")

		saynn("[say=tavi]Show me a broken thing then?[/say]")

		saynn("Why is she saying that? Is she testing you? Trying to figure out how much you know? She does give out a very weird energy.")

		saynn("[say=pc]Are you following me?[/say]")

		saynn("[say=tavi]I wanted to ask the same question.[/say]")

		saynn("[say=pc]Why do our paths keep crossing then?[/say]")

		saynn("[say=tavi]You know.. I think the reason is quite simple actually.[/say]")

		saynn("[say=pc]What is it?[/say]")

		saynn("[say=tavi]Oh, wouldn't you like to know~? I will let you figure it out on your own.[/say]")

		saynn("[say=pc]What did you do to the console?[/say]")

		saynn("[say=tavi]Not much~. Just pressed a few buttons.[/say]")

		saynn("[say=pc]I'm gonna need to reset it.[/say]")

		saynn("[say=tavi]No need to, I already did. Whatever it is that you need to do, you can probably do it now. I'm nice like that.[/say]")

		saynn("You look to the side. Huh. You notice that there is a safe there. A big bulky safe that is usually used to keep certain items.. safe. But right now it's wide open. And empty.")

		saynn("[say=pc]You're hiding something. I can tell.[/say]")

		saynn("The feline looks to the same side.")

		saynn("[say=tavi]You don't need it, trust me. I'm not sure if I even need it.[/say]")

		saynn("She knows that you know.")

		saynn("[say=pc]Then hand it over.[/say]")

		saynn("She teases that item for a split second. Whatever it is.. it looked like it was made out of silicone. And it's also pretty big.")

		saynn("[say=tavi]Kitty worked hard for it.. Kitty deserves a reward.[/say]")

		saynn("She puts on big kitty eyes.")

		saynn("[say=pc]See if I care. Hand it.[/say]")

		saynn("[say=tavi]You know.. you have a choice right now. You can try and take it from me. But then I will be very upset. Or you can just let me have my reward. And then we can stay friends. You like having friends?[/say]")

		saynn("She said that she reset the system already. So if she is not lying.. then you can now just return to Alex.")


func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	setState(_action)
