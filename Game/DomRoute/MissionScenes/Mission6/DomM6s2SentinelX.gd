extends SceneBase

var kaitVersion = false

func _init():
	sceneID = "DomM6s2SentinelX"

func _run():
	if(state == ""):
		addCharacter("ferri")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You explore the engineering bay.. Ferri is still with you.")

		saynn("The corridor splits into two rooms here. Hard to tell if either of them are occupied. You will have to search them.")

		saynn("[say=ferri]He could be anywhere.. mow.[/say]")

		saynn("Suddenly, you see him.")

		saynn("He steps out of some kind of office, seemingly at ease. Noticing you makes him narrow his gaze again, his body tenses up.")

		saynn("[say=alexrynard]Shit.[/say]")

		saynn("You're blocking the only exit.. but not the other entrance. So he dashes into the other room.")

		saynn("[say=pc]You can't run forever.[/say]")

		saynn("You follow him. The nameplate calls the next room 'Assembly lab'. Makes you curious about what they're assembling here.")

		addButton("Continue", "See what happens next", "enter_lab")
	if(state == "enter_lab"):
		aimCameraAndSetLocName("eng_assemblylab")
		playAnimation(StageScene.Solo, "stand")
		saynn("You run into the lab.. and lose sight of him almost instantly.")

		saynn("It was really hard to track him.. this lab is [b]massive[/b]. It looks like a labyrinth made out of giant assembler machines, all connected by a network of conveyer belts and wires.")

		saynn("None of it seems to be powered.. only the pretty lighting that gives everything a cold blue tone.")

		saynn("[say=ferri]I will stay near the exit.. so he doesn't escape.[/say]")

		saynn("Smart. You nod and step deeper into the room.")

		saynn("[say=pc]Alex? Come out already. I'm not gonna hurt you. If you comply that is.[/say]")

		saynn("After his trick with the battery that hurt Rahi.. maybe you're not being fully honest anymore.")

		saynn("You make a few more steps. The floor is slick with something dark.. something that looks like old oil. You peek behind one of the machines.")

		saynn("Nothing.")

		saynn("But near the end of the conveyer belt.. there is something. A shape. You can't quite make it out.")

		saynn("A few seconds pass.")

		saynn("Then.. you hear a far-away click.")

		saynn("The lights go out. All of them.")

		saynn("You find yourself embraced by complete and total darkness.")

		saynn("[say=ferri]AH![/say]")

		saynn("You can't see anything. Your eyes slowly adapt.. but you still only see only a few meters ahead at most.")

		saynn("[say=pc]Ferri?[/say]")

		saynn("Best not to lose your only helper so early.")

		saynn("You turn around and start walking back.. where the exit should be.")

		addButton("Continue", "See what happens next", "find_friends_again")
	if(state == "find_friends_again"):
		kaitVersion = false # make me work
		playAnimation(StageScene.Duo, "stand", {pc="ferri", npc="kait"})
		addCharacter("kait")
		addCharacter("ferri")
		saynn("You weren't too far.. so you do manage to find Ferri fairly quickly. And then you also find Kait!")

		saynn("[say=kait]Hey, I came back! Wow.. why is it so dark here..[/say]")

		saynn("You exhale.")

		saynn("[say=pc]Alex is hiding here somewhere. I heard him.[/say]")

		saynn("[say=kait]I see.. I mean.. I don't see. Don't see shit.[/say]")

		saynn("[say=pc]Ferri, are you okay?[/say]")

		saynn("Her eyes are glowing in the dark so you can mostly see her.")

		saynn("[say=ferri]Yeah.. I'm fine.. just got scared a little.[/say]")

		saynn("This just got harder. But what other options do you have? You gotta find the guy. Otherwise he will go after you. Or tell the captain.")

		saynn("[say=pc]Alright. Same plan. Ferri, you stay here, guard the exit. Yell if you see the fox. Me and Kait will try to find him.[/say]")

		saynn("[say=ferri]Okay.. mow..[/say]")

		saynn("The idea of splitting up again makes Ferri's ear go flat. But if you stay together, Alex will just slip out.")

		saynn("You and Kait.. you proceed to search the room.")

		addButton("Continue", "See what happens next", "kait_pc_talk")
	if(state == "kait_pc_talk"):
		removeCharacter("ferri")
		playAnimation(StageScene.Duo, "stand", {npc="kait"})
		saynn("You stay close.. searching the place.. walking from one big machine to the other.")

		saynn("The darkness is harsh, forcing you to step slow. Your eyes adapt a little more.. but you still feel blind. There is nothing for your gaze to hook onto.. just vague shapes.")

		saynn("It's quiet.. mostly.. you try to step lightly. Kait walks by your side. She starts whispering to you.")

		saynn("[say=kait]So what happened while I was away? I saw Avy carry Rahi.[/say]")

		saynn("[say=pc]Alex ruptured a battery on us. It hurt Rahi.[/say]")

		saynn("[say=kait]Shit. What an asshole.[/say]")

		saynn("You make a few more steps. Kait keeps glancing over her shoulder.")

		saynn("Somewhere in the dark, Alex is watching. You can feel it. He might use his remote on either one of you any second. Hopefully the other person will be fast enough to catch him.")

		saynn("[say=pc]Ferri. All good?[/say]")

		saynn("Seconds pass. You hear her nervous voice.")

		saynn("[say=ferri]Yeah![/say]")

		saynn("It echoes around the tall walls.")

		saynn("You keep moving, passing by a few more machines. You feel yourself stepping into that dirty oil again.. it's really sticky.")

		saynn("[say=kait]You made a freaking hole in the wall.[/say]")

		saynn("[say=pc]We did.[/say]")

		saynn("[say=kait]That's cool as fuck.[/say]")

		saynn("[say=pc]Don't scream about it now.[/say]")

		saynn("Maybe you have reached the middle of the room by now. Hard to tell. You keep staring into the darkness.. trying to make sense of it. Your mind is playing tricks with you, showing fake figures. Maybe it's best that you don't try.")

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

		saynn("[say=kait]You think he is still here?[/say]")

		saynn("[say=pc]He is. Probably thinking about his next move.[/say]")

		saynn("Kait is breathing a bit faster. When you glance at her, she is staring at something.. one of the machines.")

		saynn("You hear something.")

		saynn("Click.")

		saynn("Click. Click.")

		saynn("They're coming behind you.")

		saynn("[say=ferri]Found something.. but it doesn't work. Mow![/say]")

		saynn("Right. Of course it doesn't. He probably cut some wires. Or maybe it never worked to begin with. When your hand touches one of the conveyer belts.. you feel how dusty its surface is. Old.")

		saynn("Then..")

		addButton("Continue", "See what happens next", "first_scare")
	if(state == "first_scare"):
		playAnimation(StageScene.Duo, "stand", {npc="kait", npcAction="dodge"})
		saynn("A loud screech!")

		saynn("The sound tears through the room like a sharp blade. Metal grinding on metal. The entire floor jerks beneath your feet. For a second you think the whole lab is breaking down.")

		saynn("[say=kait]What the fuck..[/say]")

		saynn("Kait jumps and then instinctively grabs onto your arm, her claws digging in.")

		saynn("The screech continues. Louder. Higher. It feels like it's coming from everywhere at once.")

		saynn("It's only then that you realize..")

		saynn("It's the conveyor belts.")

		saynn("They're moving.")

		saynn("Kait is beside you, breathing hard, her eyes wide and wild.")

		saynn("[say=pc]Try to calm down, Kait. It's just the conveyors.[/say]")

		saynn("She exhales. Her paws are still shaking.")

		saynn("[say=pc]Ferri? You okay?[/say]")

		saynn("No response.")

		saynn("The belts continue on.")

		saynn("[say=pc]Ferri?[/say]")

		saynn("Nothing still.")

		saynn("Kait swallows audibly.")

		saynn("[say=kait]She probably just.. got scared.. by the noise. Right? It was really loud.[/say]")

		saynn("She blinks a lot, looking around, still holding onto you.")

		saynn("[say=kait]She is fine.. I'm sure she is fine..[/say]")

		saynn("You both know it.")

		saynn("Something happened to her.")

		saynn("[say=pc]We're going back to her.[/say]")

		saynn("[say=kait]What? No.. no, we can't just..[/say]")

		saynn("[say=pc]We have to find her. Alex is probably near.[/say]")

		saynn("Kait doesn't argue. She nods softly.")

		saynn("You still don't know what these conveyer belts are for. They don't seem to be carrying anything. Maybe it was just a way to scare you. It certainly had some effect.")

		saynn("The machines loom around you. Every few steps you hear a new noise from somewhere in the dark, different each time. You don't stop to investigate. Kait stays close, walking just behind you.")

		saynn("Finally, you reach the entrance.")

		addButton("Continue", "See what happens next", "all_alone_now")
	if(state == "all_alone_now"):
		setCharacters([])
		playAnimation(StageScene.Solo, "stand")
		saynn("Ferri is nowhere to be found.")

		saynn("And the entrance.. you can see it, yes. But then you realize.. it's closed. Locked shut.")

		saynn("[say=pc]Huh.[/say]")

		saynn("You turn around to tell Kait that the door is locked..")

		saynn("She is not here.")

		saynn("Just darkness. All around you.")

		saynn("[say=pc]Kait?[/say]")

		saynn("No answer.")

		saynn("[say=pc]Kait![/say]")

		saynn("You're alone.")

		saynn("That's not good.")

		saynn("The noise of the conveyor belts fills your ears now. Feels like the room itself is breathing. Like the walls are closing in on you. Like the darkness is watching.. Or is it more than just the darkness?")

		saynn("In moments like these, it's hard not to regret some things.")

		addButton("Bang on door", "Try to bang on the exit door", "do_bang")
		addButton("Yell", "Yell for your friends", "do_yell")
		addButton("Stare into darkness", "Gaze into the darkness to try to see something", "do_stare")
		addButton("Search", "Search for your friends", "do_search")
		addButton("Close eyes", "Might as well just close your eyes", "do_close_eyes")
		addButton("Climb belts", "Climb onto the running conveyor belt and see where it will bring you", "do_climb_belts")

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
