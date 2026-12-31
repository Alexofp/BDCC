extends SceneBase

var didTryFight = false

func _init():
	sceneID = "DomM7s2ControlRoom"

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You reach a glowing sign that says 'Control room'. Must be what you're looking for.")

		saynn("Something isn't quite right though.")

		saynn("You hear a noise coming out from inside it. It sounds.. rhythmic but also irregular. Like tapping.")

		saynn("Slowly, you step inside, trying to make as little sound as possible.")

		saynn("It's pretty dim in there.. but your eyes do begin to pick up on a silhouette of a person. It is standing out from the background.. by giving out a subtle green glow.")

		saynn("You make another step.. and notice the sudden disappearance of the tapping.")

		saynn("The figure snaps its gaze back at you.. and then is quick to dash to the side, hiding behind one of the big server racks.")

		saynn("Cat's out of the bag. Might as well reveal yourself.")

		saynn("[say=pc]I know you're there. Come out.[/say]")

		addButton("Continue", "See what happens next", "tavi_reveal")
	if(state == "tavi_reveal"):
		playAnimation(StageScene.Duo, "stand", {npc="tavi"})
		addCharacter("tavi")
		didTryFight = (GM.main.MS.getSpecificFlag("Mission4", "tavi", "") == "tryfight")
		saynn("A few seconds of silence.")

		saynn("Then an inmate wearing red trims steps out. Her eyes are glowing different colors in the dark. Red and green. Both fixed on you.")

		saynn("It's her. You recognize her. It looks like she recognizes you too.")

		if (didTryFight):
			saynn("She fixes her loose purple hair strand and assumes a somewhat ready stance. Her fur stands on ends. Her voice is still soft though.")

			saynn("[say=tavi]Oh, hey. Familiar face. If you don't act mean, then I won't either.[/say]")

		else:
			saynn("She fixes her loose purple hair strand and assumes a relaxed stance. She is tall.")

			saynn("[say=tavi]Oh, hey. Familiar face. It's my saviour.[/say]")

		saynn("What a coincidence.")

		saynn("[say=pc]What are you doing here?[/say]")

		saynn("Your tone makes her tilt her head to the side a bit, her whiskers twitching once.")

		saynn("[say=tavi]What do you think I'm doing?[/say]")

		saynn("[say=pc]Breaking shit?[/say]")

		saynn("Her gaze turns curious.")

		saynn("[say=tavi]No?[/say]")

		saynn("[say=pc]But you are though?[/say]")

		saynn("She raises her paws a bit, casting her gaze around the room.")

		saynn("[say=tavi]Show me a broken thing then?[/say]")

		saynn("Why is she saying that? Is she testing you? Trying to figure out how much you know? Hard to tell if she is responsible for the cut wires. She does give off a very weird energy though.")

		saynn("[say=pc]Are you following me?[/say]")

		saynn("[say=tavi]I wanted to ask the same question.[/say]")

		saynn("She leans against one of the server racks behind her, acting all casual.")

		saynn("[say=pc]Why do our paths keep crossing then?[/say]")

		saynn("[say=tavi]You know.. the reason is quite simple actually.[/say]")

		saynn("She smiles and looks at the ceiling.")

		saynn("[say=pc]Yeah?[/say]")

		saynn("[say=tavi]Oh, wouldn't you like to know~? I will let you figure it out on your own.[/say]")

		saynn("Her voice is almost a purr. Maybe she is just stalking you.")

		saynn("[say=pc]What did you do to the console?[/say]")

		saynn("[say=tavi]Not much~. Just pressed a few buttons.[/say]")

		saynn("She waves her clawed paw dismissively.")

		saynn("[say=pc]I'm gonna need to reset it. Make space.[/say]")

		saynn("[say=tavi]No need to, I already did that. Whatever it is that you need to do, you can probably do it now. I'm nice like that.[/say]")

		saynn("You look to the side. Huh. You notice that there is a safe there. A big bulky safe that is usually used to keep certain items.. safe. But right now it's wide open. And empty.")

		saynn("[say=pc]You're hiding something. I can tell.[/say]")

		saynn("The feline looks to the same side. Her ears flatten for just a second before perking back up.")

		saynn("[say=tavi]You don't need it, trust me. I'm not sure if I need it myself.[/say]")

		saynn("She knows that you know.")

		saynn("[say=pc]Then hand it over.[/say]")

		saynn("She teases that item for a split second. Whatever it is.. it looked like it was made out of silicone. And it's also pretty big. The console's glow shines on it, giving it a nice backlight.")

		saynn("[say=tavi]It's my consolation prize for getting here. Kitty worked hard for it.. Kitty deserves a reward. Don't you think?[/say]")

		saynn("She puts on big kitty eyes. Ain't gonna work on you. She is a red.")

		saynn("[say=pc]See if I care. Hand it.[/say]")

		saynn("Your eyes catch more glimpses of that thing that she is holding. For some reason it kinda looks.. phallic.. in shape.")

		saynn("[say=tavi]You know.. you have a choice right now. You can try and take it from me. But then I will be very upset. Or you can just let me have my reward. And then we can stay friends. You like having friends?[/say]")

		saynn("She said that she reset the system already. So if she is not lying.. then you can now just return to Alex.")

		addButton("Let her go", "You got what you wanted anyway", "do_let_go")
		addButton("Attack", "This purple cat is acting too strange", "do_attack")
	if(state == "do_let_go"):
		saynn("[say=pc]Okay. Fine. You're off the hook.[/say]")

		saynn("[say=tavi]So generous, wow~.[/say]")

		saynn("She stops leaning on the server rack and takes a step towards the exit.")

		saynn("[say=pc]But can you at least show what it is that you found here?[/say]")

		saynn("[say=tavi]You know what.. sure. You got one second.[/say]")

		saynn("She shows it for not even half of one. The lighting is dim here.. but the console's glow does illuminate the object from the behind.")

		saynn("It's a dildo. A horse-dildo to be precise. Why would anyone hide it here in a safe? Who knows. The thing is massive. Veined. Flared. No wonder she had trouble hiding it.")

		saynn("[say=tavi]There you go~.[/say]")

		saynn("[say=pc]That's a reward alright. Enjoy.[/say]")

		saynn("[say=tavi]Haha. I see it more as a tool, you know?[/say]")

		saynn("[say=pc]I don't think I know. I don't think I wanna know.[/say]")

		saynn("She smiles and starts approaching you, swaying her hips subtly, putting grace into each step. She walks past you.. stopping to let her clawed digits land under your chin, giving a light scritch.. and then she is gone.")

		saynn("Right.")

		saynn("You look at the console. The uptime is indeed only a few minutes.")

		saynn("Time to go back to Alex now.")

		addButton("Continue", "See what happens next", "endthescene")
	if(state == "do_attack"):
		saynn("[say=pc]You're acting awfully strange for a friend. I would like to hear more answers. Why are you here and what the fuck you're holding.[/say]")

		saynn("You're blocking the only exit for her. She can't escape.")

		saynn("She checks her options.. and then puts on a cunning smile.")

		saynn("[say=tavi]Alright. Come get your answers, cutie.[/say]")

		saynn("Looks like it's a fight!")

		addButton("Continue", "See what happens next", "start_fight")
	if(state == "lost_fight"):
		playAnimation(StageScene.GivingBirth, "idle")
		saynn("You lost! You're on the floor, unable to continue fighting.")

		saynn("Tavi looms over you, her colorful eyes glowing in the dark.")

		saynn("[say=tavi]No answers for you, I'm afraid.[/say]")

		saynn("She reaches out to give you a pat. You smack that hand away. She squints.")

		saynn("[say=tavi]I'm okay with you not helping me. I'm okay with you not being my friend.[/say]")

		saynn("[say=pc]Not gonna be your slave if that's what you mean by 'friend'.[/say]")

		saynn("She smiles. But it's not a nice smile.")

		saynn("[say=tavi]That's a very close-sighted way of looking at things. Cutie.[/say]")

		saynn("[say=pc]Go fuck yourself. Cutie.[/say]")

		saynn("She straightens her posture.. and then just steps over you.. heading for the exit.. slowly.. like she has all the time in the world.")

		addButton("Get up", "Time to go", "lost_do_getup")
	if(state == "lost_do_getup"):
		removeCharacter("tavi")
		playAnimation(StageScene.Solo, "stand")
		saynn("You get up. The weird cat is gone.")

		saynn("Looks like that's the only punishment that you got from her.. some humiliation.")

		saynn("Right.")

		saynn("You look at the console. The uptime is indeed only a few minutes.")

		saynn("Time to go back to Alex now.")

		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "do_let_go"):
		addMessage("Task updated!")

	if(_action == "lost_do_getup"):
		addMessage("Task updated!")

	setState(_action)

func saveData():
	var data = .saveData()

	data["didTryFight"] = didTryFight

	return data

func loadData(data):
	.loadData(data)

	didTryFight = SAVE.loadVar(data, "didTryFight", false)
