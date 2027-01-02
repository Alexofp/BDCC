extends SceneBase

var didTryFight = false
var didSex = false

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
	if(state == "won_fight"):
		playAnimation(StageScene.Duo, "stand", {npc="tavi", npcAction="defeat"})
		saynn("You won! The tall feline hits the floor, unable to continue fighting. A grunt escapes her lips.")

		saynn("[say=tavi]Ugh..[/say]")

		saynn("She drops the thing that she was hiding away from you..")

		saynn("It's.. a dildo.")

		saynn("A big horsecock dildo. It's quite.. realistic.. complete with veins and a flared tip. Thick too.")

		saynn("She is panting.")

		addButton("Dildo", "Ask her about the dildo", "ask_dildo")
		addButton("Why here", "Ask why she is here", "ask_whyhere")
		addButton("Wires", "Ask if she was the one who cut the wires", "ask_wires")
		addButton("Let her go", "Time for her to go", "just_leave")
	if(state == "ask_dildo"):
		saynn("[say=pc]So that's the reward that you worked so hard for.[/say]")

		saynn("[say=tavi]I just wanted to use it as a tool. Or sell it if that doesn't work out.[/say]")

		saynn("She offers you a cute smile.")

		saynn("Tool, huh.")

		saynn("[say=pc]What do you mean by tool?[/say]")

		saynn("She shrugs.")

		saynn("[say=tavi]A gift. Or a torture device.[/say]")

		saynn("[say=pc]There is a huge difference between those two.[/say]")

		saynn("[say=tavi]You know how it is. Some love being stretched. Some would do anything to not be. Either way it has value. In the right hands.[/say]")

		saynn("Curious.")

		saynn("[say=tavi]Listen. I can pay you.. forty credits. If you let me keep it.[/say]")

		saynn("Now we're talking.")

		addButton("Take credits", "Ask something else", "take_credits")
		addButton("Take dildo", "Just take the dildo from her!", "take_dildo")
		addButton("Punish with dildo", "Take the dildo AND also use that dildo against her", "punish_dildo")
	if(state == "take_dildo"):
		saynn("You decide to just grab the dildo and store it for yourself.")

		saynn("[say=tavi]Hey. I had to hack a safe for it.[/say]")

		saynn("[say=pc]I had to beat up a cat for it.[/say]")

		saynn("She has nothing to say against that. But she sure doesn't look happy about it. Her tail does big flicks.")

		addButton("Continue", "Ask something else", "talk_menu")
	if(state == "talk_menu"):
		addCharacter("tavi")
		playAnimation(StageScene.SexStart, "start", {pc="tavi"})
		saynn("What else do you wanna do?")

		addButton("Dildo", "Ask her about the dildo", "ask_dildo")
		addButton("Why here", "Ask why she is here", "ask_whyhere")
		addButton("Wires", "Ask if she was the one who cut the wires", "ask_wires")
		addButton("Let her go", "Time for her to go", "just_leave")
	if(state == "ask_whyhere"):
		saynn("[say=pc]What the hell were you doing here?[/say]")

		if (!didSex):
			saynn("[say=tavi]I hacked the console.[/say]")

		else:
			saynn("[say=tavi]I.. mhh.. I hacked the console.[/say]")

		saynn("[say=pc]I saw that. Why?[/say]")

		if (!didSex):
			saynn("[say=tavi]Simple. I wanted to phone a friend.[/say]")

		else:
			saynn("[say=tavi]Hh.. simple.. Wanted to phone a friend.[/say]")

		saynn("It doesn't look like she succeeded.")

		saynn("[say=pc]Friend?[/say]")

		if (!didSex):
			saynn("[say=tavi]Yes.[/say]")

		else:
			saynn("[say=tavi]Yea-..[/say]")

		saynn("[say=pc]What friend?[/say]")

		if (!didSex):
			saynn("[say=tavi]I already told you more than you should know. Knowing the name won't change anything for you.[/say]")

		else:
			saynn("[say=tavi]I already told you.. hah.. more than you should know. Fuck, my butt.. Knowing the name won't change anything for you.[/say]")

		saynn("She keeps direct eye contact with you. Her eyes drill any extra questions out of you.")

		addButton("Continue", "Ask something else", "talk_menu")
	if(state == "ask_wires"):
		saynn("[say=pc]So it wasn't you who cut the wires?[/say]")

		if (!didSex):
			saynn("[say=tavi]Huh? I'm a hacker, cutie. I'm not into hardware.[/say]")

		else:
			saynn("[say=tavi]Wha.. I'm a hacker.. mhh.. I'm not into hardware.[/say]")

			saynn("!?")

			saynn("That doesn't answer anything.")

			saynn("[say=pc]Are you avoiding the question?[/say]")

			if (!didSex):
				saynn("[say=tavi]If you tell me what wires you are talking about specifically, maybe I can tell you more.[/say]")

			else:
				saynn("[say=tavi]I dunno.. ughh.. which wires..[/say]")

			saynn("Maybe you should drop a hint.")

			saynn("[say=pc]The door ones.[/say]")

			saynn("She shrugs.")

			if (!didSex):
				saynn("[say=tavi]There are many doors.[/say]")

			else:
				saynn("[say=tavi]There are many doors.. ah..[/say]")

			saynn("Is she fucking with you? She has to be, right? Either way, she would never admit to it.")

			saynn("[say=pc]Forget it.[/say]")

			addButton("Continue", "Ask something else", "talk_menu")
	if(state == "just_leave"):
		playAnimation(StageScene.Duo, "stand", {npc="tavi"})
		saynn("[say=pc]You can go away now cat.[/say]")

		saynn("[say=tavi]Mh.[/say]")

		saynn("The feline slowly gets up. She takes her time to do a big stretch, her whiskers, tail and ears all twitching as she does so.")

		saynn("[say=tavi]This could have gone better for me.[/say]")

		saynn("[say=pc]Could have gone a lot worse.[/say]")

		if (!didSex):
			saynn("[say=tavi]True.[/say]")

		else:
			saynn("[say=tavi]I'm not so sure.. sitting is gonna be hard for a while.[/say]")

		saynn("She walks past you, her shoulder brushing against yours a little.")

		saynn("And just like that, she lets you be.")

		addButton("Continue", "See what happens next", "beattaviup_after")
	if(state == "beattaviup_after"):
		removeCharacter("tavi")
		playAnimation(StageScene.Solo, "stand")
		saynn("You're alone now.")

		saynn("Right.")

		saynn("You look at the console. The uptime is indeed only a few minutes.")

		saynn("Time to go back to Alex now.")

		addButton("Continue", "See what happens next", "endthescene")
	if(state == "punish_dildo"):
		saynn("You pick up the big dildo and hold it.")

		saynn("[say=tavi]Hey. I had to hack a safe for it.[/say]")

		saynn("[say=pc]You're right. You deserve to have the first ride on it then.[/say]")

		saynn("[say=tavi]Huh?[/say]")

		saynn("[say=pc]Kitty worked hard. Kitty deserves a reward. Isn't that right?[/say]")

		saynn("You set it up on the ground, its suction cup glues the shaft to the floor.")

		saynn("Tavi looks at it.. and blinks many times.")

		saynn("[say=tavi]It will never fit inside me.[/say]")

		saynn("[say=pc]Don't care. Ride it.[/say]")

		saynn("You loom over the feline, your eyes turning mean.")

		saynn("[say=tavi]You should care. If it tears my pussy, I will start bleeding. My blood is highly toxic.[/say]")

		saynn("[say=pc]Ride it with your ass then. Hope you have lube.[/say]")

		saynn("[say=tavi]What if I..[/say]")

		saynn("You cut her off using a very strict voice.")

		saynn("[say=pc]Ride it. Or I'm gonna choke you unconscious. Take all your things. And do something much worse to your body.[/say]")

		saynn("She stays silent, her smile is gone. It looks like she is thinking over her options.")

		saynn("[say=tavi]Ngh. Fine.[/say]")

		addButton("Continue", "See what happens next", "ride_prepare")
	if(state == "ride_prepare"):
		addCharacter("tavi", ["naked"])
		playAnimation(StageScene.HorsecockDildoSex, "tease", {pc="tavi", bodyState={naked=true, hard=true}})
		saynn("She slowly gets up. Her legs are a little unsteady. She looks at the dildo. Then at you. Then back at the dildo.")

		saynn("[say=tavi]You're really gonna make me do this, huh.[/say]")

		saynn("[say=pc]I gave you a choice.[/say]")

		saynn("She lets out a short breath. Almost a laugh.")

		saynn("[say=tavi]Right. A choice. Do you know that it might backfire in the future?[/say]")

		saynn("[say=pc]I will take my chances.[/say]")

		saynn("She opens her shirt and takes it off, letting it slide over her chest.")

		saynn("Her breasts are perky. Bigger than average. Her nips share the color of her spots.. as well as their glow. They get stiffer as the cold air hits them.")

		saynn("Next.. the shorts. She pulls them down, revealing her fluffy thighs. Between them.. her pussy. Also green and glowy.")

		saynn("She steps out of the shorts and produces a small bottle of lube from her belongings. Her tail flicks.")

		saynn("She grabs the battle.. pops it open.. and pours some of that stuff onto her digits. She spreads it on the shaft, doing slow and unsure strokes. By the end, the dildo is all shiny now.")

		saynn("[say=tavi]You know.. This is pretty mean.. even for me.[/say]")

		saynn("[say=pc]You wanted a reward.[/say]")

		saynn("[say=tavi]I wanted to keep it.[/say]")

		saynn("[say=pc]You can keep the memories.[/say]")

		saynn("She squeezes more lube onto her clawed digits. Then she reaches behind herself, lifting her tail. Her digits find her tailhole. She rubs the lube around it with slow circles. Her ears twitch a bit.")

		saynn("[say=tavi]Mhh..[/say]")

		saynn("She pushes a finger in. Just a little. Her whole body tenses. After lubing herself inside, she retracts it.")

		saynn("Then, she positions herself over the dildo. Her butt is hovering just above the giant flared tip.")

		saynn("[say=tavi]You're insane if you think that this is gonna work.[/say]")

		saynn("[say=pc]Make it work.[/say]")

		saynn("She swallows. And then lowers herself a little. Until the big head of that dildo meets with the rear hole. The toy prods her butt.")

		saynn("She pushes down a bit harder. But her anal star clenches, resisting. The feline winces and grunts.")

		saynn("[say=tavi]Ngh.. fuck..[/say]")

		saynn("You watch her struggle, enjoying the view. It looks like she applied enough lube not to hurt herself. So that's good. Who knows if her blood is actually toxic.")

		addButton("Continue", "See what happens next", "ride_inside")
	if(state == "ride_inside"):
		playAnimation(StageScene.HorsecockDildoSex, "inside", {pc="tavi", bodyState={naked=true, hard=true}})
		saynn("After some more tries, her tailhole starts to give. Stretching barely enough to let the tip slide in. Her back arches instantly, claws digging into her own fur.")

		saynn("[say=tavi]Ah!..[/say]")

		saynn("She holds herself there, her body is trembling, her anal star looks incredibly stretched already, looking more yellow than green. Her thighs and her tail are all shaking.")

		saynn("[say=tavi]Is that enough?.. nhh..[/say]")

		saynn("[say=pc]I still see most of the shaft. What do you think?[/say]")

		saynn("[say=tavi]Mhhh-h..[/say]")

		saynn("She clenches her fists and pushes down again, forcing more of that flared tip to fit up her butt, stretching her anal walls. Slowly. She closes her eyes and grunts more, her teeth grinding. She certainly doesn't have much experience with this. To be fair, the dildo is huge.")

		saynn("[say=tavi]Ngh.. nghh..[/say]")

		saynn("Her neglected pussy slit looks squished because of how much her other hole is stretched open. If it's wet or not, you can't really tell.")

		addButton("Continue", "See what happens next", "ride_ride")
	if(state == "ride_ride"):
		playAnimation(StageScene.HorsecockDildoSex, "sex", {pc="tavi", bodyState={naked=true, hard=true}})
		saynn("You watch as she tries to ride it now, pulling herself up before bringing her body down. With each slide she tries to force the giant toy a bit deeper into her, stretching her out. Her breathing gets heavier.")

		saynn("[say=tavi]Ah.. mhh.. fuck..[/say]")

		saynn("She is almost doing it, moving her hips, the flared tip burying itself into her opened wide anus. Her belly quickly starts to bulge, the outline of the toy showing up as she goes down on it.")

		saynn("[say=tavi]Ngh.. it's.. so deep..[/say]")

		saynn("There is a bumpy ring in the middle of the dildo that has a wider radius.. and she manages to take that too. Just about.")

		saynn("[say=pc]You're one hungry girl.[/say]")

		saynn("[say=tavi]Mhh.. ghh..[/say]")

		saynn("She has too much on her mind to be able to answer you.")

		addButton("Continue", "See what happens next", "ride_fast")
	if(state == "ride_fast"):
		playAnimation(StageScene.HorsecockDildoSex, "fast", {pc="tavi", bodyState={naked=true, hard=true}})
		saynn("Somehow, she manages to take even more of that veiny dildo. By gradually working it in, she takes most of the shaft, now riding it deeply. Her belly bulges more as she does so, her tiny, squished glowing pussy now visibly dripping juices onto the floor.")

		saynn("[say=tavi]Ah.. ah.. mhh..[/say]")

		saynn("She is panting heavily, her eyes closed shut as she completely gives in. Her poor anal ring looks extremely stretched, taking that silicon horsecock almost to the balls.")

		saynn("[say=tavi]Hah.. mhhhph..[/say]")

		saynn("It's impressive really. But it looks like she is becoming exhausted. No wonder.")

		addButton("Continue", "See what happens next", "ride_end")
	if(state == "ride_end"):
		playAnimation(StageScene.Zonked, "cum", {pc="tavi", npc="pc", bodyState={naked=true, hard=true}})
		saynn("At some point she stops, unable to continue riding it. The toy is still buried deep in her ass. Her whole body is trembling, her breath coming in short gasps.")

		saynn("[say=tavi]I.. c-can't..[/say]")

		saynn("She pulls herself off using the last bits of her stamina.. before collapsing, her tailhole is left gaping wide open. Wet with lube, it's pulsing, struggling to close after such an onslaught.")

		saynn("[say=tavi]Mhh.. f-fuck.. ah..[/say]")

		saynn("Her legs are shivering. Her whole body does it really.")

		saynn("It doesn't look like she orgasmed.. she is just.. overwhelmed. Her pussy made the fur around her crotch quite wet.")

		saynn("She just stares at the ceiling, moaning and breathing heavily.")

		saynn("Maybe she deserves to keep the toy after all?")

		addButton("Grab toy", "Nah. You still wanna keep the toy for yourself", "ride_grabtoy")
		addButton("Leave toy", "Let Tavi have the toy", "ride_leavetoy")
	if(state == "ride_grabtoy"):
		playAnimation(StageScene.SexStart, "defeated", {pc="tavi", bodyState={naked=true}})
		saynn("You approach the dildo and pull it off the floor. The suction cup makes a soft pop as you do so.")

		saynn("Then you approach the feline.. and dry the slick shaft of the toy against her fur.")

		saynn("[say=tavi]..mean.[/say]")

		saynn("[say=pc]Mhm.[/say]")

		saynn("You then store it.")

		saynn("The tall kitty is still exhausted. You wait until her breathing calms down.")

		saynn("After that, she puts her uniform back on and sits down on the floor.. keeping her butt in the air.")

		addButton("Continue", "See what happens next", "talk_menu")
	if(state == "ride_leavetoy"):
		playAnimation(StageScene.SexStart, "start", {pc="tavi", bodyState={naked=true}})
		saynn("After this show.. how could you steal the dildo from her?")

		saynn("[say=pc]Now that's how you earn your reward.[/say]")

		saynn("[say=tavi]Mhh?..[/say]")

		saynn("She looks at you with her weak eyes.")

		saynn("[say=pc]Keep the toy. You deserve it.[/say]")

		saynn("She manages to let out an exhausted chuckle out of her..")

		saynn("[say=tavi]Might just toss it into deep space..[/say]")

		saynn("[say=pc]Up to you. I wouldn't recommend breathing in the void.[/say]")

		saynn("You wait until she calms her breathing. You help her dress up.")

		addButton("Continue", "See what happens next", "talk_menu")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "do_let_go"):
		addMessage("Task updated!")

	if(_action == "start_fight"):
		runScene("FightScene", ["tavi"], "taviFight")
		return

	if(_action == "lost_do_getup"):
		addMessage("Task updated!")

	if(_action == "take_credits"):
		GM.pc.addCredits(40)

	if(_action == "beattaviup_after"):
		addMessage("Task updated!")

	if(_action == "ride_ride"):
		processTime(5*60)

	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag == "taviFight"):
		processTime(10 * 60)
		var battlestate = _result[0]
		
		if(battlestate == "win"):
			setState("won_fight")
			addExperienceToPlayer(50)
		else:
			setState("lost_fight")
			addExperienceToPlayer(5)
			processTime(60*10)

func saveData():
	var data = .saveData()

	data["didTryFight"] = didTryFight
	data["didSex"] = didSex

	return data

func loadData(data):
	.loadData(data)

	didTryFight = SAVE.loadVar(data, "didTryFight", false)
	didSex = SAVE.loadVar(data, "didSex", false)
