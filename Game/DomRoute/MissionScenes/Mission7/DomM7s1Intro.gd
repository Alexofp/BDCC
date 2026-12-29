extends SceneBase

var npcID = ""

func _init():
	sceneID = "DomM7s1Intro"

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

		saynn("[say=avy]You think cats are any better? You're all thiefs and sluts![/say]")

		saynn("[say=kait]Hey![/say]")

		saynn("Alex clears his throat.")

		saynn("[say=pc]Be quiet, you two. Alex?[/say]")

		saynn("The foxy makes sure he has everyone's attention, quickly glancing at the people around him.")

		saynn("[say=alexrynard]Right. Gonna make things straight. I can't disable the collars. Can't unlock them. Can't break them. Can't cut through them. And can't hack them. I made them when I had the resources and tools that I no longer possess.[/say]")

		saynn("That's a lot of can't.")

		saynn("[say=avy]The fuck can you do then, soft boy?[/say]")

		saynn("[say=alexrynard]All collars are communicating using Bluespace. It's hard to explain.. Think of it as.. radio waves.. but they actually travel through a different dimension. Faster than light. Instantly, in fact.[/say]")

		saynn("[say=kait]Holy fuck, I was right! Everything runs through Bluespace! I was just making a guess before. But holy shit, it actually does![/say]")

		saynn("Kait gets super excited out of nowhere, bouncing eagerly, her eyes sparking.")

		saynn("[say=kait]Can we.. teleport?! We totally can, yeah?! You can send signals and energy through it.. But I also heard that you can transmit matter too! Can you turn our collars into little teleporters?! Do it, we can test it on Avy first! It's fine if we accidentally send her into deep outer space.[/say]")

		saynn("[say=avy]Really? Should I gag the cat?[/say]")

		saynn("Alex looks at the snow leopard with a concerned gaze.")

		saynn("[say=avy]Don't mind her. What can we do with that Gluespace?[/say]")

		saynn("[say=alexrynard]Not much, the tech is too complicated.[/say]")

		saynn("[say=kait]..aw..[/say]")

		saynn("[say=alexrynard]But there is something we can try. All collars talk with a single bluespace transmitter. I've prepared a device that can.. disable it.[/say]")

		saynn("[say=pc]And what will that do?[/say]")

		saynn("[say=alexrynard]It will cause chaos across the whole prison. Collars will stay locked. But they won't be able to shock you. Until they find the device and remove it.[/say]")

		saynn("[say=kait]EMP of sorts. I guess that's still useful. How can we know if it's gonna work? If we enable it now, it will just make them aware of it. This will ruin any plans.[/say]")

		saynn("[say=alexrynard]Yeah, we're only gonna install it now. You will have to trust me that it will do its job when needed. I want a single person to come along with me.[/say]")

		saynn("[say=avy]Wait the fuck up. A single? You sound shady as fuck now.[/say]")

		saynn("[say=kait]Yeah, either all of us are going or none of us do.[/say]")

		saynn("[say=alexrynard]Can't draw too much attention. Again, you will HAVE to trust me. I can only realistically get a single inmate inside the engineering bay.[/say]")

		saynn("[say=kait]How do we know that this isn't a trap?[/say]")

		saynn("Alex shrugs.")

		saynn("[say=alexrynard]You don't.[/say]")

		saynn("[say=kait]Ain't happening then.[/say]")

		saynn("Kait is so quick to discard this. Why not give it a shot? You'd be wasting so much effort otherwise.")

		saynn("[say=pc]Kait. I think we have to do it.[/say]")

		saynn("[say=kait]I don't trust a staffer.[/say]")

		saynn("[say=avy]Same, actually.[/say]")

		saynn("Wow, the room has turned so quickly against you. But something still tells you that this is the right choice.")

		saynn("[say=pc]I will do it myself then.[/say]")

		saynn("Everyone's ears perk towards your voice.")

		saynn("[say=kait]Really?[/say]")

		saynn("[say=pc]Risk is something we must be willing to take.[/say]")

		saynn("Kait flails.")

		saynn("[say=kait]Yeah-yeah, I thought the same way. And then I got put into a fucking straitjacket! I don't trust his sly face. He is clearly scheming something. Fucker is smart.[/say]")

		saynn("It gets silent for a while. Kait just exhales loudly from her nostrils. You don't say anything. There is not much to say, she might actually be right. At the same time.. what other choice is there?")

		saynn("[say=kait]Fine. Me and Avy will be waiting by the exit then. Let's go.[/say]")

		saynn("Scheming or not.. maybe you can out-scheme him.")

		saynn("[say=kait]I will let Ans know that we're leaving. Maybe he will find a way to pull us from solitary when this all comes crashing down.[/say]")

		saynn("Not the worst idea.")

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

		saynn("[say=alexrynard]Big repair. None of your concerns.[/say]")

		saynn("[say=npc]Big repair, huh? When the fuck are you gonna get your ass over here and help us.[/say]")

		saynn("[say=alexrynard]I got the wall restored. I trust you can assemble the furniture without a step-by-step guide.[/say]")

		saynn("[say=npc]Do you realize how much shit you destroyed? It's not just shit too.. it's.. you know.. history.[/say]")

		saynn("[say=alexrynard]All that dented and ripped furniture, all those stains of coffee and whatever else on the fabric? You will get them back in no time, I'm sure.[/say]")

		saynn("[say=npc]Phff. Oh, screw you.[/say]")

		saynn("The engi just leaves you be.")

		saynn("Luckily, {npc.he} only cared about their room.")

		saynn("You follow Alex deeper into the corridor.")

		addButton("Continue", "See what happens next", "at_crossroads")
	if(state == "at_crossroads"):
		aimCameraAndSetLocName("eng_firstjunction")
		removeCharacter(npcID)
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You step just behind Alex, still holding that crate. It's heavy.. but not heavy enough to not have a small chat.")

		saynn("[say=pc]You told everyone it was all your fault?[/say]")

		saynn("[say=alexrynard]It was easier to explain it that way. I was working on a dangerous prototype.. and made a hole in their favourite break room by accident.[/say]")

		saynn("All other engineers are probably not happy after this.")

		saynn("[say=alexrynard]It was my favourite break room too unfortunately.[/say]")

		saynn("Makes you curious.")

		saynn("[say=pc]Why are you helping us anyway?[/say]")

		saynn("[say=alexrynard]You know.. I dunno if you noticed that yet. You leave nothing but destruction behind you. Your little gang breaks everything that it touches.[/say]")

		saynn("[say=pc]A little rude.[/say]")

		saynn("[say=alexrynard]You capture and torture people.. You caused explosions in multiple sections of the prison.[/say]")

		saynn("[say=pc]The doctor kidnapped one of us. You.. You know what you did.[/say]")

		saynn("[say=alexrynard]You're lucky no one has died.[/say]")

		saynn("[say=pc]Not yet, sure.[/say]")

		saynn("[say=alexrynard]But perhaps.. sometimes that is something that needs to be done. Maybe sometimes you need to stop building upon a foundation that's.. deeply flawed.[/say]")

		saynn("[say=pc]We're not builders, Alex. We just wanna get away from here. As far as possible. Live a normal life. Away from corporations, mass surveillance and infinite debts.[/say]")

		saynn("[say=alexrynard]I know. Just don't destroy the whole prison.[/say]")

		saynn("[say=pc]Can't promise you that. Didn't you say the foundations were flawed?[/say]")

		saynn("[say=alexrynard]Yeah. Maybe you understand me now.[/say]")


func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "near_engineering"):
		processTime(15*60)

	if(_action == "at_crossroads"):
		processTime(5*60)

	setState(_action)

func saveData():
	var data = .saveData()

	data["npcID"] = npcID

	return data

func loadData(data):
	.loadData(data)

	npcID = SAVE.loadVar(data, "npcID", "")
