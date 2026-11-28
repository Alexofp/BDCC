extends SceneBase

var kaitVersion = false

func _init():
	sceneID = "DomM6s2SentinelX"

func _run():
	if(state == ""):
		addCharacter("ferri")
		saynn("You explore the engineering bay.. Ferri is still with you.")

		saynn("[say=ferri]He could be anywhere.. mow.[/say]")

		saynn("Suddenly, you see him.")

		saynn("He steps out of some kind of office, seemingly at ease. But seeing you makes him narrow his gaze again.")

		saynn("[say=alexrynard]Shit.[/say]")

		saynn("You're blocking the only exit.. but not the other entrance. So he dashes into the other room.")

		saynn("[say=pc]You can't run forever.[/say]")

		saynn("You follow him. The nameplate calls the next room 'Assembly lab'. Makes you curious about what they're assembling here.")

		addButton("Continue", "See what happens next", "enter_lab")
	if(state == "enter_lab"):
		aimCameraAndSetLocName("eng_assemblylab")
		playAnimation(StageScene.Solo, "stand")
		saynn("This lab is actually massive. It looks like a labyrinth made out of giant assembler machines, all connected by wide conveyer belts. None of it seems to be powered.. only the pretty lighting that gives everything a cold blue tone.")

		saynn("[say=ferri]I will stay near the exit.. so he doesn't escape.[/say]")

		saynn("Smart. You nod and step deeper into the room.")

		saynn("[say=pc]Alex? Come out already. I'm not gonna hurt you. If you comply that is.[/say]")

		saynn("After his trick with the battery that hurt Rahi.. maybe you're not being fully honest anymore.")

		saynn("You make a few more steps, peeking behind one of the machines. Nothing here. You do see something near the end of the conveyer belt.. but you're not quite sure what it is.")

		saynn("A few seconds later.. you hear a click from the other end of the lab.. and then all lights go dark..")

		saynn("[say=ferri]AH![/say]")

		saynn("You can't see shit anymore. Your eyes slowly adapt.. but you still only see only a few meters ahead at most.")

		saynn("[say=pc]Ferri?[/say]")

		saynn("Best not to lose your only helper so early.")

		saynn("You turn around and start walking towards the exit.")

		addButton("Continue", "See what happens next", "find_friends_again")
	if(state == "find_friends_again"):
		kaitVersion = false # make me work
		playAnimation(StageScene.Duo, "stand", {pc="ferri", npc="kait"})
		addCharacter("kait")
		addCharacter("ferri")
		saynn("You weren't too far.. so you do manage to find Ferri fairly quickly. And then you also find Kait!")

		saynn("[say=kait]Hey, I came back! Wow.. why is it so dark here..[/say]")

		saynn("[say=pc]Alex is hiding here somewhere. I heard him.[/say]")

		saynn("[say=kait]I see.. I mean.. I don't see.[/say]")

		saynn("[say=pc]Ferri, are you okay?[/say]")

		saynn("Her eyes are glowing in the dark so you can mostly see her.")

		saynn("[say=ferri]Yeah.. I'm fine.. just got scared a little.[/say]")

		saynn("Well.. this just got harder. But what can you do? You gotta find the guy.")

		saynn("[say=pc]Alright. Same plan. Ferri, you stay here, guard the exit. Yell if you see the fox. Me and Kait will try to find him.[/say]")

		saynn("[say=ferri]Okay.. mow..[/say]")

		saynn("She clearly doesn't wanna split up.. but if you all stay together, he will just slip out.")

		saynn("You and Kait.. you proceed to search the room.")

		addButton("Continue", "See what happens next", "kait_pc_talk")
	if(state == "kait_pc_talk"):
		removeCharacter("ferri")
		playAnimation(StageScene.Duo, "stand", {npc="kait"})
		saynn("You stay close.. searching the place.. walking from one big machine to the other.")

		saynn("Your eyes adapt a little more.. but you still feel blind.")

		saynn("It's quiet.. mostly.. you try to step lightly. Kait walks by your side. She starts whispering to you.")

		saynn("[say=kait]So what happened while I was away? I saw Avy carry Rahi.[/say]")

		saynn("[say=pc]Alex ruptured a battery on us. It hurt Rahi.[/say]")

		saynn("[say=kait]Shit. What an asshole.[/say]")

		saynn("You make a few more steps. Alex might use his remote on either one of you. Hopefully the other person will be fast enough to catch him.")

		saynn("After some time.. it was time to check on the dracat.")

		saynn("[say=pc]Ferri. All good?[/say]")

		saynn("Seconds later, you hear her nervous voice.")

		saynn("[say=ferri]Yeah![/say]")

		saynn("It echoes around the tall walls.")

		saynn("Good. You can still communicate.")

		saynn("[say=kait]You made a freaking hole in the wall.[/say]")

		saynn("[say=pc]We did.[/say]")

		saynn("[say=kait]That's cool as fuck.[/say]")

		saynn("[say=pc]Don't scream about it now.[/say]")

		saynn("Maybe you have reached the middle of the room by now. You keep staring into the darkness.. trying to make sense of it.")

		saynn("[say=pc]You're good with electricity, right?[/say]")

		saynn("[say=kait]Well, I wanted to be an engineer..[/say]")

		saynn("[say=pc]What are we looking for here?[/say]")

		saynn("[say=kait]Uhh.. A lightswitch.. duh..[/say]")

		saynn("[say=pc]Wouldn't there be one near the entrance?[/say]")

		saynn("[say=kait]Probably.[/say]")

		saynn("You sigh and switch to a loud voice again.")

		saynn("[say=pc]Ferri? Try to find a lightswitch if you can.[/say]")

		saynn("[say=ferri]Okay![/say]")

		saynn("She can still hear you. That's good. Makes you feel better. Probably makes her feel safer too.")

		saynn("[say=kait]Guy is probably laughing at us..[/say]")

		saynn("[say=pc]I'd love him to laugh. Then I'd actually hear him.[/say]")

		saynn("[say=kait]You think he is not here?[/say]")

		saynn("[say=pc]He is. Probably thinking about his next move.[/say]")

		saynn("You hear a click.. then another one. They're coming from behind you.")

		saynn("[say=pc]Ferri?[/say]")

		saynn("[say=ferri]Found something.. but it doesn't work. Mow![/say]")

		saynn("[say=pc]Right.[/say]")

		saynn("Of course it doesn't. He probably cut some wires.")


func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	setState(_action)

func saveData():
	var data = .saveData()

	data["kaitVersion"] = kaitVersion

	return data

func loadData(data):
	.loadData(data)

	kaitVersion = SAVE.loadVar(data, "kaitVersion", false)
