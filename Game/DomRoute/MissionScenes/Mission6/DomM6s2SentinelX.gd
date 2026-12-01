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

		saynn("The noise of the conveyor belts is loud in your ears now. Feels like the room itself is watching. Like the walls are closing in on you. Like the darkness is about to touch you..")

		saynn("In moments like these, it's hard not to regret some things.")

		addButton("Bang on door", "Try to bang on the exit door", "do_bang")
		addButton("Stare into darkness", "Gaze into the darkness to try to see something", "do_stare")
	if(state == "do_bang"):
		saynn("You slam your fist against the door.")

		saynn("[say=pc]Hey! Open up![/say]")

		saynn("The door is like a huge wide barricade, simply absorbing your hits. It's so thick that it barely makes a sound. Just a thud really.")

		saynn("Still, you hit it again. Maybe something will happen if you do it enough times.")

		saynn("Eventually, you give up. You stare at it more. There is an access panel but it seems to be powered down. It's not like you have any badges anyway..")

		addButton("Yell", "Yell for your friends", "do_yell")
		addButton("Search", "Search for your friends", "do_search")
	if(state == "do_stare"):
		saynn("You stare into the darkness.")

		saynn("There is nothing that you can see.")

		saynn("Just vague shapes. Your mind is making them shiver.. but you're pretty sure that it's just your mind.")

		saynn("There is constantly some kind of motion at the edge of your vision. But each time you turn your head..")

		saynn("Nothing.")

		saynn("You're breathing as quietly as possible.")

		addButton("Yell", "Yell for your friends", "do_yell")
		addButton("Search", "Search for your friends", "do_search")
	if(state == "do_yell"):
		saynn("You stop and just yell.")

		saynn("[say=pc]Kait! Ferri! Where you are you?![/say]")

		saynn("But the room doesn't answer.")

		saynn("[say=pc]Alex Rynard! I know you can hear me! Show yourself![/say]")

		saynn("Nothing.")

		saynn("You only make your throat sore, your voice cracking.")

		saynn("Are you going insane?")

		addButton("Close eyes", "Might as well just close your eyes", "do_close_eyes")
		addButton("Climb belts", "Climb onto the running conveyor belt and see where it will bring you", "do_climb_belts")
	if(state == "do_search"):
		saynn("No point in staying near the closed door. So you start moving.. slowly and carefully.")

		saynn("You avoid the weird patches of spilled oil. Getting all dirty is the last thing that you want.")

		saynn("You pass by a few machines, looking behind each one. You run your fingers along one of them. They seem cold.. and covered in dust.")

		saynn("Machine after machine, you keep going. Even your breathing now sounds loud in your ears.")

		saynn("You felt something touching your shoulder.")

		saynn("You spin around, fists raised.")

		saynn("It was just a metal support sticking out of one of the machines. You exhale and keep walking.")

		saynn("The conveyor belts keep running.")

		addButton("Close eyes", "Might as well just close your eyes", "do_close_eyes")
		addButton("Climb belts", "Climb onto the running conveyor belt and see where it will bring you", "do_climb_belts")
	if(state == "do_close_eyes"):
		saynn("You feel like you're about ready to give up.")

		saynn("Ready to let the darkness consume you.")

		saynn("You close your eyes.")

		saynn("Doesn't help that much. The darkness behind your eyelids is the same as the darkness out there.")

		saynn("Still, it feels easier on the eyes.")

		saynn("You breathe. In and out.")

		saynn("Whatever comes next.. you're ready for it.")

		addButton("Continue", "See what happens next", "grabbed_by_something")
	if(state == "do_climb_belts"):
		saynn("Conveyor belts.. where do they go?")

		saynn("You don't know. But it's easy to figure it out.")

		saynn("You climb on.")

		saynn("Stay low, you just let the belt pull you forward.. deeper into the lab.")

		saynn("Occasionally it goes through a machine. You don't exactly want to find out what happens if you go through one so you jump off and jump on again on the other side each time.")

		saynn("And soon enough.. you reach the end.")

		saynn("To the surprise of no one.. there is nothing here.")

		saynn("The conveyor belt just ends.")

		saynn("There are some puddles of that old oil around you.. but that's about it.")

		addButton("Continue", "See what happens next", "grabbed_by_something")
	if(state == "grabbed_by_something"):
		playAnimation(StageScene.Solo, "struggle_legs")
		saynn("Something wraps around your ankle..")

		saynn("It's not a hand.. It's something different.")

		saynn("You look down.")

		saynn("The oil. Same shit that you've been seeing everywhere. It's crawling up your leg! Slowly.. but surely. Like it has a target.")

		saynn("[say=pc]What the..[/say]")

		saynn("You stomp the floor with that leg. Hard. But the stuff doesn't let go. It keeps spreading. Reaching higher. Over your knee now. It's cold.. and yet.. somehow it's alive.")

		saynn("It's slippery, causing you to collapse. Instinctively, you grab at it with your hands. It's slick.. sliding through your fingers when it wants to.. but then also clinging to your palms too. It starts crawling up your wrists now as well.")

		saynn("[say=pc]Get off me![/say]")

		saynn("You thrash, trying to pull it off again and again. But it keeps spreading, slowly binding your arms and legs, going up your neck now..")

		saynn("Somehow, you manage to rip your leg free. You use it to push yourself away from that spot. Then you manage to free your arm.. then the other arm.")

		saynn("The rest just lets go.. before flowing away.")

		saynn("[say=pc]Yeah, go fuck yourself.[/say]")

		saynn("And that's.. when the lights finally get turned on.")

		addButton("Continue", "See what happens next", "sentinel_reveal")
	if(state == "sentinel_reveal"):
		addCharacter("sentinelx")
		playAnimation(StageScene.Duo, "stand", {npc="sentinelx"})
		saynn("You can see again.. kinda. The sudden light makes you squint a lot, your eyes slowly adjusting.")

		saynn("And then you see him.. it.")

		saynn("A figure. Humanoid in shape.. with a wolf-shaped head.. Its body is smooth.. textureless. Just a dark, glossy surface that catches the light and reflects it.. like latex.")

		saynn("The face seems familiar.. but it lacks any features.")

		saynn("[say=pc]What are you?[/say]")

		saynn("The thing tilts its head.")

		saynn("That oil.. the living latex.. the puddle that grabbed you.. withdraws. It slithers back toward the figure, crawling up its legs, rejoining with the rest.")

		saynn("Suddenly, you hear a voice..")

		saynn("[say=alexrynard]This is a prototype of a next-generation guard. Got scrapped, unfortunately. I really liked the idea.[/say]")

		saynn("It's Alex.. It's his voice. It echoes around the whole assembly lab.")

		saynn("[say=pc]Why don't you show yourself.[/say]")

		saynn("[say=alexrynard]I don't think I wanna do that. You will have to get through my prototype first.[/say]")

		saynn("Makes sense. Was worth a try.")

		saynn("[say=pc]Your scrapped prototype? Did you scrap it because it sucks?[/say]")

		saynn("[say=alexrynard]Reasons unrelated to me.[/say]")

		saynn("Sometimes this is just how the world works.")

		saynn("[say=pc]Sure. Where is Kait and Ferri? What did you do to them?[/say]")

		saynn("[say=alexrynard]This system is designed to stop riots by using its unique self-replicating ability.[/say]")

		saynn("That doesn't exactly answer anything..")

		saynn("[say=pc]The fuck do you mean by that?[/say]")

		saynn("The thing steps aside.")

		addButton("Continue", "See what happens next", "reveal_other_sentinels")
	if(state == "reveal_other_sentinels"):
		addCharacter("sentinelxferri")
		addCharacter("sentinelxkait")
		playAnimation(StageScene.Duo, "stand", {pc="sentinelxferri", npc="sentinelxkait"})
		saynn("You see Kait and Ferri.. but not their normal selves..")

		saynn("You recognize their features.. but it's like their bodies got turned into latex.. or got completely encased by it.")

		saynn("[say=pc]What the fuck did you do to them?![/say]")

		saynn("[say=alexrynard]They're okay. Hypnotized. The system is keeping their vitals stable. In exchange, they provide a 'base' for my smart material to hold onto.[/say]")

		saynn("Smart material, huh.")

		saynn("[say=pc]I can see why it got scrapped. You're making drones![/say]")

		saynn("[say=alexrynard]You can call them that. But they probably won't be very happy about it.[/say]")

		addButton("Continue", "See what happens next", "ferri_intro")
	if(state == "ferri_intro"):
		playAnimation(StageScene.Duo, "stand", {npc="sentinelxferri"})
		saynn("Ferri.. or whatever she got turned into.. steps closer and assumes a combat stance.")

		saynn("[say=sentinelxferri]Unauthorized presence detected. Target acquired. Prepare for confrontation.[/say]")

		saynn("Well.. Time to authorize yourself.")

		addButton("Fight", "Start the first fight!", "start_ferri_fight")
	if(state == "lost_fight"):
		playAnimation(StageScene.GivingBirth, "idle")
		saynn("You lost the fight!")

		saynn("And with that, your attempt at capturing Alex Rynard comes to an end.")

		saynn("All three of you end up in solitary confinement.")

		saynn("At least the latex didn't consume your friends permanently.")

		saynn("You will have to try again later.")

		saynn("Mission failed!")

		addButton("Continue", "Stop the mission", "stopthemission")
		addButton("Restart", "Try the mission again", "trymissionagain")
	if(state == "ferri_won"):
		playAnimation(StageScene.GivingBirth, "idle", {pc="sentinelxferri"})
		saynn("You win! Or so it seems so.")

		saynn("The first drone.. Ferri.. hits the floor and doesn't seem to be fighting back anymore.")

		saynn("You get a short breather.")

		addButton("Continue", "See what happens next", "second_fight_intro")
	if(state == "second_fight_intro"):
		playAnimation(StageScene.Duo, "stand", {npc="sentinelxkait"})
		saynn("A few seconds later, the second drone.. Kait.. approaches you before assuming the same combat stance.")

		saynn("[say=sentinelxkait]Target is still resisting. Engaging.[/say]")

		saynn("Here we go.")

		addButton("Fight", "Start the first fight!", "start_second_fight")
	if(state == "second_won"):
		playAnimation(StageScene.GivingBirth, "idle", {pc="sentinelxkait"})
		saynn("You defeated the second drone! It doesn't seem to want to fight anymore.")

		saynn("Again, you get a short breather.")

		saynn("Only one more left..")

		addButton("Continue", "See what happens next", "last_fight_intro")
	if(state == "last_fight_intro"):
		addCharacter("sentinelx")
		playAnimation(StageScene.Duo, "stand", {npc="sentinelx"})
		saynn("The latex guard approaches you and prepares for a fight.")

		saynn("[say=sentinelx]Target acquired.[/say]")

		saynn("You managed to beat the other two.. this one is probably gonna be harder.")

		saynn("[say=pc]I hope you're scared, Alex.[/say]")

		saynn("[say=alexrynard]I'm fine. Thanks.[/say]")

		saynn("Time to fight.")

		addButton("Fight", "Start the first fight!", "start_last_fight")
	if(state == "last_won"):
		playAnimation(StageScene.GivingBirth, "idle", {pc="sentinelx"})
		saynn("You won!")

		saynn("The guard made out of a smart material got defeated! It hits the floor, unable to continue fighting.")

		saynn("When that happens, you notice that the two drones that it had under control begin to melt!")

		addButton("Continue", "See what happens next", "after_all_melt")
	if(state == "after_all_melt"):
		setCharacters(["ferri", "kait"])
		playAnimation(StageScene.GivingBirth, "idle", {pc="ferri"})
		saynn("The latex that is covering them has begun dripping. Slowly flowing off of their bodies.")

		saynn("Ferri blinks first. Her eyes are unfocused.")

		saynn("[say=ferri]..mow..[/say]")

		saynn("Kait is next, her pupils looking wide.")

		saynn("[say=kait]..bleh..[/say]")

		saynn("You grab Ferri's shoulder. She flinches.. then slowly turns her head towards you. Slowly, she recognizes you.")

		saynn("[say=pc]You okay?[/say]")

		saynn("[say=ferri]Think so..[/say]")

		saynn("[say=pc]You're safe.[/say]")

		saynn("You move to Kait and shake her a little. Her voice is changing pitch in a funny way as you do that.")

		saynn("[say=kait]Me-eeyeeie-ow..[/say]")

		saynn("You stop shaking her.")

		saynn("[say=kait]I.. I couldn't move.. I was forced to..[/say]")

		saynn("[say=pc]I know. It's over. You're okay.[/say]")

		saynn("She nods slowly.")

		saynn("[say=kait]Wait.. it's him..[/say]")

		saynn("You turn your head and look at the defeated guard.. what's left of him.")

		saynn("A puddle of shiny goo.. under a metal skeleton frame. Inside the frame.. Alex Rynard himself..")

		saynn("When he gets spotted, he is quick to get up and dash for the exit.")

		saynn("[say=pc]Wait, you fuck.[/say]")

		saynn("Alex reaches the door, slams his badge against the panel and runs through, deeper into the engineering bay.")

		saynn("Looks like this isn't done yet.")

		saynn("[say=kait]Go after him.. We will be okay.[/say]")

		saynn("[say=pc]You sure?[/say]")

		saynn("[say=ferri]It felt kinda nice actually..[/say]")

		saynn("You and Kait both sigh.")

		saynn("[say=pc]Alright. Stay here and rest.[/say]")

		saynn("Guy must be out of tricks by now. Here is hope.")

		GM.pc.setLocation("eng_assemblylab")
		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "start_ferri_fight"):
		runScene("FightScene", ["sentinelxferri"], "ferriFight")
		return

	if(_action == "stopthemission"):
		processTime(60*60*3)
		endScene()
		GM.pc.setLocation(GM.pc.getCellLocation())
		GM.main.MS.failCurrentMission()

	if(_action == "trymissionagain"):
		endScene()
		GM.main.MS.restartCurrentMission()
		return

	if(_action == "start_second_fight"):
		runScene("FightScene", ["sentinelxkait"], "secondFight")
		return

	if(_action == "start_last_fight"):
		runScene("FightScene", ["sentinelx"], "lastFight")
		return

	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag == "ferriFight"):
		processTime(10 * 60)
		var battlestate = _result[0]
		
		if(battlestate == "win"):
			setState("ferri_won")
			addExperienceToPlayer(50)
			GM.pc.addPain(-50)
			GM.pc.addStamina(50)
		else:
			setState("lost_fight")
			addExperienceToPlayer(5)
			processTime(60*10)

	if(_tag == "secondFight"):
		processTime(10 * 60)
		var battlestate = _result[0]
		
		if(battlestate == "win"):
			setState("second_won")
			addExperienceToPlayer(50)
			GM.pc.addPain(-50)
			GM.pc.addStamina(50)
		else:
			setState("lost_fight")
			addExperienceToPlayer(5)
			processTime(60*10)

	if(_tag == "lastFight"):
		processTime(10 * 60)
		var battlestate = _result[0]
		
		if(battlestate == "win"):
			setState("last_won")
			addExperienceToPlayer(50)
			GM.pc.addPain(-50)
			GM.pc.addStamina(50)
		else:
			setState("lost_fight")
			addExperienceToPlayer(5)
			processTime(60*10)

func saveData():
	var data = .saveData()

	data["kaitVersion"] = kaitVersion

	return data

func loadData(data):
	.loadData(data)

	kaitVersion = SAVE.loadVar(data, "kaitVersion", false)
