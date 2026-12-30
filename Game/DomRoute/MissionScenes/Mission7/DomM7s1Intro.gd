extends SceneBase

var npcID = ""

func _init():
	sceneID = "DomM7s1Intro"

func resolveCustomCharacterName(_charID):
	if(_charID == "npc"):
		return npcID

func _run():
	if(state == ""):
		playAnimation(StageScene.Duo, "stand", {npc="kait"})
		addCharacter("kait")
		saynn("You're standing near the mission board. Kait is near, she is staring at all the arrows and names on it.")

		saynn("[say=kait]Okay.. okay. We have their main engi. This is going great actually. Go us![/say]")

		saynn("You'd like to share your excitement.. but there is one catch.")

		saynn("[say=pc]He still didn't disable our collars.[/say]")

		saynn("Kait rubs her chin.")

		saynn("[say=kait]Yeah, that's true. We gotta go grab him, see what he can do for us.[/say]")

		saynn("Suddenly, Avy's voice comes from behind you.")

		saynn("[say=avy]Way ahead of you on this one, cat.[/say]")

		addButton("Continue", "See what happens next", "alex_comes_in")
	if(state == "alex_comes_in"):
		addCharacter("avy")
		addCharacter("alexrynard")
		playAnimation(StageScene.Duo, "stand", {npc="avy", pc="alexrynard"})
		saynn("You turn around and see two figures. It's Avy and Alex.")

		saynn("[say=kait]Wow. Avy being useful for once.[/say]")

		saynn("[say=avy]I'm always useful.[/say]")

		saynn("[say=alexrynard]I came here myself actually.[/say]")

		saynn("Avy rolls her eyes.")

		saynn("[say=kait]So I was right to be skeptical.[/say]")

		saynn("[say=avy]Bitch. You're a fellow fox, you were supposed to cover for me. Can't rely on anyone here.[/say]")

		saynn("She crosses her arms and approaches one of the walls, leaning on it.")

		saynn("[say=kait]No honour among foxes.[/say]")

		saynn("[say=avy]Nope. Cats are thieves. Thieves and sluts.[/say]")

		saynn("[say=kait]Hey![/say]")

		saynn("Alex clears his throat.")

		saynn("[say=pc]Be quiet, you two. Alex?[/say]")

		saynn("The foxy makes sure he has everyone's attention, quickly glancing at the people around him.")

		saynn("[say=alexrynard]Right. Gonna make things straight. I can't disable the collars. Can't unlock them. Can't break them. Can't cut through them. And can't hack them. I made them when I had the resources and tools that I no longer possess. As far as I'm concerned, they're indestructible.[/say]")

		saynn("That's a lot of can't.")

		saynn("[say=avy]The fuck can you do then, soft boy?[/say]")

		saynn("[say=alexrynard]All collars are communicating using Bluespace. It's hard to explain.. Think of it as.. radio waves.. but they actually travel through a different dimension. Faster than light. Instantly, in fact.[/say]")

		saynn("[say=kait]Holy fuck, I was right! Everything runs through Bluespace! I was just making a guess before. But holy shit, it actually does![/say]")

		saynn("Kait gets super excited out of nowhere, bouncing eagerly, her eyes sparking.")

		saynn("[say=kait]Can we.. teleport?! We totally can, yeah?! You can send signals and energy through it.. But I also heard that you can transmit matter too! Can you turn our collars into little teleporters?! Do it, we can test it on Avy first! It's fine if we accidentally send her into deep outer space.[/say]")

		saynn("[say=avy]Should I gag the cat? I think I should.[/say]")

		saynn("Alex looks at the snow leopard with a concerned gaze.")

		saynn("[say=avy]Don't mind her. What can we do with that Gluespace?[/say]")

		saynn("[say=alexrynard]Not much, the tech is too complicated.[/say]")

		saynn("[say=kait]..aw..[/say]")

		saynn("It's not surprising, the more advanced the technology is, the less you can DIY it.")

		saynn("[say=alexrynard]But there is something we can try. All collars talk with a single bluespace transmitter. I've prepared a device that can.. disable it.[/say]")

		saynn("[say=pc]And what will that do?[/say]")

		saynn("You can take a guess.. but might as well hear his version.")

		saynn("[say=alexrynard]It will cause chaos across the whole prison. Collars will stay locked. But they won't be able to shock you. Until they find the device and remove it.[/say]")

		saynn("No shocks is all you need really.")

		saynn("[say=kait]EMP of sorts. I guess that's still useful. How can we know if it's gonna work? If we enable it now, it will just make them aware of it. This will ruin any plans.[/say]")

		saynn("[say=alexrynard]You will have to trust me that it will do its job when the time comes. I want a single person to come along with me, help me install it.[/say]")

		saynn("Avy tilts her head, her brows furrow.")

		saynn("[say=avy]Wait the fuck up. A single? You sound shady as fuck now.[/say]")

		saynn("[say=kait]Yeah, either all of us are going or none of us do.[/say]")

		saynn("[say=alexrynard]Can't draw too much attention. Again, you will HAVE to trust me. I can only realistically get a single inmate inside the engineering bay. Especially after what happened.[/say]")

		saynn("They probably increased the security. Another reason to feel skeptical.")

		saynn("[say=kait]How do we know that this isn't a trap?[/say]")

		saynn("Alex shrugs.")

		saynn("[say=alexrynard]You don't.[/say]")

		saynn("[say=kait]Ain't happening then.[/say]")

		saynn("Kait is so quick to discard this. But maybe you should give it a shot? You'd be wasting so much effort otherwise.")

		saynn("[say=pc]Kait. I think we have to do it.[/say]")

		saynn("[say=kait]I don't trust a staffer.[/say]")

		saynn("Avy's ears perk.")

		saynn("[say=avy]Same, actually.[/say]")

		saynn("Wow, the room has turned so quickly against you. But something still tells you that this is the right choice.")

		saynn("[say=pc]I will do it myself then.[/say]")

		saynn("Everyone's ears perk towards your voice.")

		saynn("[say=kait]Really?[/say]")

		saynn("[say=pc]Risk is something we must be willing to take.[/say]")

		saynn("Kait flails.")

		saynn("[say=kait]Yeah-yeah, I thought the same way. And then I got put into a fucking straitjacket! I don't trust his sly face. He is clearly scheming something. Fucker is smart.[/say]")

		saynn("It gets silent for a while. Kait just exhales loudly from her nostrils. You don't say anything. There is not much to say, she might actually be right. At the same time.. what other choice is there?")

		saynn("[say=kait]Fine. Me and Avy will be waiting by the exit then. We will cover you. Let's go.[/say]")

		saynn("Scheming or not.. maybe you can out-scheme him. Together.")

		saynn("[say=kait]I will let Ans know that we're leaving. Maybe he will find a way to pull us from solitary when this all comes crashing down.[/say]")

		saynn("Not the worst idea actually.")

		addButton("Continue", "See what happens next", "near_engineering")
	if(state == "near_engineering"):
		aimCameraAndSetLocName("eng_bay_corridor")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You arrive at a familiar place. The engineering bay. You're all standing not that far away from the staff-only door. The one that was bolted-shut last time you tried to go through it.")

		saynn("[say=alexrynard]One second.[/say]")

		saynn("Alex steps inside.. and soon comes back with a bulky crate in his hands. There are various stickers all over it, warning you not to open or touch or even look at it.")

		saynn("[say=alexrynard]This is the device. We're gonna install it and return. In and out.[/say]")

		saynn("Kait and Avy find their separate walls to lean against while you receive the crate from the foxy. It's heavy as fuck.")

		saynn("[say=pc]It's not a bomb, is it?[/say]")

		saynn("[say=alexrynard]Yeah. Nuclear.[/say]")

		saynn("Alex opens the staff-only doors.. and invites you in.")

		saynn("[say=kait]Funny. Don't you dare pull anything on us, fox.[/say]")

		saynn("[say=alexrynard]Сan pull on your tail when I'm back.[/say]")

		saynn("Kait just pouts as you step inside.")

		addButton("Continue", "See what happens next", "step_inside")
	if(state == "step_inside"):
		aimCameraAndSetLocName("eng_bay_nearbreakroom")
		removeCharacter("kait")
		removeCharacter("avy")
		saynn("You end up on the other side of the staff-only door. Everything here is either yellow or orange, the colors that you would expect to see. But there is also a healthy amount of gray and brown that come from all the scratched-up and rusty surfaces.")

		saynn("Alex walks past the open door that leads into the break room. You can see inside it. Things are still in quite a disarray there. Multiple engineers are working away, repairing the damage that you have caused.")

		saynn("Holding this crate.. makes you feel safer. No one is gonna question you if you just walk confidently enough.")

		saynn("[say=npc]Hey. You.[/say]")

		saynn("Except for maybe that person.")

		addButton("Continue", "See what happens next", "do_get_stopped")
	if(state == "do_get_stopped"):
		addCharacter(npcID)
		playAnimation(StageScene.Duo, "stand", {pc="alexrynard", npc=npcID})
		saynn("An engineer approaches you two. {npc.He} {npc.verb('look')} at you both.")

		saynn("[say=npc]What are you doing?[/say]")

		saynn("[say=alexrynard]Big repair. Needed extra hands. None of your concern.[/say]")

		saynn("Alex tries to walk past but the other engi blocks the path. Is this thing over before it even started?")

		saynn("[say=npc]Big repair, huh? When the fuck are you gonna get your ass over here and help us.[/say]")

		saynn("[say=alexrynard]I got the wall restored. I trust you can assemble the furniture without a step-by-step guide.[/say]")

		saynn("[say=npc]Do you realize how much shit you destroyed? It's not just shit too.. it's.. you know.. history.[/say]")

		saynn("Alex snorts.")

		saynn("[say=alexrynard]All that dented and ripped furniture, all those stains of coffee and whatever else on the fabric? You will get them back in no time, I'm sure.[/say]")

		saynn("[say=npc]Phff. Oh, screw you, man.[/say]")

		saynn("The engi just leaves you be. {npc.He} {npc.verb('give')} you a mean glance on the way out.")

		saynn("Luckily, {npc.he} only cared about the destroyed room.")

		saynn("You follow Alex deeper into the corridor.")

		addButton("Continue", "See what happens next", "at_crossroads")
	if(state == "at_crossroads"):
		aimCameraAndSetLocName("eng_firstjunction")
		removeCharacter(npcID)
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You step just behind Alex, still holding that crate. It's heavy.. but not heavy enough to not have a small chat.")

		saynn("[say=pc]You told everyone it was all your fault?[/say]")

		saynn("[say=alexrynard]It was easier to explain it that way.[/say]")

		saynn("[say=pc]Really? How did you describe it to them?[/say]")

		saynn("[say=alexrynard]Was working on a dangerous prototype.. made an oopsie.. and a hole in their favourite break room to go along with it.[/say]")

		saynn("All other engineers are probably not happy after this.")

		saynn("[say=alexrynard]It was my favourite room too unfortunately.[/say]")

		saynn("Makes you curious.")

		saynn("[say=pc]Why are you helping us anyway?[/say]")

		saynn("[say=alexrynard]You know.. I dunno if you noticed that yet. You leave nothing but destruction behind you. Your little gang breaks everything that it touches.[/say]")

		saynn("[say=pc]A little rude.[/say]")

		saynn("[say=alexrynard]You kidnap people. You torture them.. You caused explosions in multiple sections of the prison.[/say]")

		saynn("[say=pc]The doctor kidnapped one of us first. And you.. You know what you did.[/say]")

		saynn("[say=alexrynard]You're lucky no one has died.[/say]")

		saynn("[say=pc]Not yet, sure.[/say]")

		saynn("You reach a junction. Alex turns right and keeps walking.")

		saynn("[say=alexrynard]But perhaps.. sometimes that is something that needs to be done. Maybe sometimes you need to stop building upon a foundation that's.. deeply flawed.[/say]")

		saynn("[say=pc]We're not builders, Alex. We just wanna get away from here. As far as possible. Live a normal life. Away from corporations, mass surveillance and infinite debts.[/say]")

		saynn("[say=alexrynard]I know. Just don't destroy the whole prison.[/say]")

		saynn("[say=pc]Can't promise you that. Didn't you say the foundations were flawed?[/say]")

		saynn("He keeps his silence for a second. Only the sounds of his hind paws hitting the metal catwalk can be heard.")

		saynn("[say=alexrynard]Yeah. Maybe you understand me now.[/say]")

		saynn("Maybe you do, maybe you don't.")

		saynn("Some more time passes. You see a turn. You feel like you're close to your destination.")

		saynn("[say=pc]Prison will stay as is until the moment we escape. Whatever happens next is not our problem.[/say]")

		saynn("[say=alexrynard]I guess that's something.[/say]")

		addButton("Continue", "See what happens next", "wires_cut")
	if(state == "wires_cut"):
		aimCameraAndSetLocName("eng_neartransmitter")
		GM.pc.setLocation("eng_neartransmitter")
		saynn("You reach.. a big door. Kinda reminds you of the one that you saw in the assembly lab.. but this one is even bigger. Enough for five or six people to walk through it at the same time.. if it was open that is.")

		saynn("The door is locked. To be expected.")

		saynn("Alex approaches the control panel and taps on it. The dark screen doesn't respond. That's expected not as much.")

		saynn("[say=alexrynard]Hm..[/say]")

		saynn("A few more taps don't wake it up.")

		saynn("[say=alexrynard]Alright.[/say]")

		saynn("Alex pulls out a screwdriver and crouches so that he can reach for the maintenance panel. This will surely take some time so you place the crate on the floor and sit on it. About as comfy as the chairs they give you.")

		saynn("To your surprise, most of the screws were already loose or missing. Alex doesn't seem fazed by it.")

		saynn("[say=alexrynard]Damn assistants.[/say]")

		saynn("He removes the panel.. and gets stunlocked.")

		saynn("[say=alexrynard]What the..[/say]")

		saynn("You get off the crate and peek at what he is looking at. Can't really make out much.. but there are a lot of wires.")

		saynn("[say=pc]Did someone already try to repair it?[/say]")

		saynn("[say=alexrynard]No. Someone broke it. Hastily.[/say]")

		saynn("You're not sure how to feel about it. Is this a part of his plan?")

		saynn("[say=pc]What now then? We're fucked?[/say]")

		saynn("Alex rolls his belt down on the floor and puts on some shiny gloves.")

		saynn("[say=alexrynard]I will be repairing this. You go to the control room and restart the system. This old piece of junk needs a kick.[/say]")

		saynn("[say=pc]I'm not an engineer, you know.[/say]")

		saynn("[say=alexrynard]Just turn the console off and on. You will find it at the end of the block, can't miss it.[/say]")

		saynn("He grabs some wirecutters and starts working away, peeling rubber from some wire and then tying it to another.")

		saynn("[say=pc]What about other engineers?[/say]")

		saynn("[say=alexrynard]Do what you do best. I'm not the one to teach you.[/say]")

		saynn("Looks like it's time to go find that console.")

		saynn("[say=pc]If you're fucking with me, Alex..[/say]")

		saynn("[say=alexrynard]Not a huge fan. I prefer sex.[/say]")

		saynn("Of course.")

		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "near_engineering"):
		processTime(15*60)

	if(_action == "step_inside"):
		npcID = NpcFinder.grabNpcIDFromPoolOrGenerate(CharacterPool.Engineers, [], EngineerGenerator.new(), {})

	if(_action == "at_crossroads"):
		processTime(5*60)

	if(_action == "wires_cut"):
		processTime(5*60)
		addMessage("Task updated!")

	setState(_action)

func saveData():
	var data = .saveData()

	data["npcID"] = npcID

	return data

func loadData(data):
	.loadData(data)

	npcID = SAVE.loadVar(data, "npcID", "")
