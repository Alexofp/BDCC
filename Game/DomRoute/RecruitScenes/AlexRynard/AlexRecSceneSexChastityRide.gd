extends RecruitSceneBase

var isAnal = false

func _init():
	sceneID = "AlexRecSceneSexChastityRide"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		isAnal = (extra("anal", "anal") == "anal")
		saynn("Kait had Alex's toolbelt. But it looks like it has more than just tools. You search through it and find exactly what you need.")

		saynn("You enter the small cell. Alex is standing against one of the walls, his wrists still cuffed behind him. His eyes are fixed on the floor, ears flat with the head. It's like he is waiting for the abuse to start. It'd be fair after the things that he did with your friends.")

		saynn("You don't exactly plan to abuse him.. just having some fun with the guy.")

		saynn("And so you approach him")

		saynn("[say=pc]"+str(ch1("I'm going to undress you now. Hope it's okay.", "Stay still, fox. I'm going to undress you.", "Don't move, you broken little fox. Taking your clothes off."))+"[/say]")

		saynn("Alex just nods.")

		addButton("Continue", "See what happens next", "undress_alex")
	if(state == "undress_alex"):
		addCharacter("alexrynard", ["naked"])
		playAnimation(StageScene.Sex69, "tease", {pc="alexrynard", bodyState={naked=true, caged=true}})
		saynn("He doesn't resist as you pull him down to the floor.. before proceeding to take off his engineer's uniform, revealing his lean body. There is a scar there and there, signs of old fights. But the main reveal is of course his prosthetic spine.. a heavy piece of metal attached straight to his back.")

		saynn("His cock is soft, tucked in its sheath. You can see the small, red tip.")

		saynn("[say=alexrynard]Gonna fuck me up?[/say]")

		saynn("[say=pc]"+str(ch1("Not quite. But it will be fun.", "You're close. But not quite.", "Something much more fun. Really gonna enjoy it. Just need this one thing."))+"[/say]")

		saynn("You show what you brought. A small chastity cage. Alex recognizes it.")

		saynn("[say=alexrynard]Do you really have to?[/say]")

		saynn("[say=pc]"+str(ch1("It will be fun, trust me.", "You don't really get a say. Hold still.", "Shut up. I don't need your useless cock, might as well lock it away."))+"[/say]")

		saynn("You grab his sheath and fit the cock ring around it, pushing his balls through it. He is still very much soft so it's not too hard to put the second part on top, the cage itself. You hold the two parts connected before inserting a key into the lock and turning it.")

		saynn("And now he is locked!")

		saynn("Alex looks down at the cage and lets out a shaky breath.")

		saynn("[say=alexrynard]This is not too bad.[/say]")

		saynn("[say=pc]"+str(ch1("If you like this, then you will like what will come next.", "Oh, this is just a start.", "Oh, it will get worse."))+"[/say]")

		saynn("You pull out a strapon harness.. and begin securing it around his waist! Above the cage.")

		addButton("Continue", "See what happens next", "alex_wear_strapon")
	if(state == "alex_wear_strapon"):
		playAnimation(StageScene.SexCowgirlAlt, "tease", {pc="alexrynard", npc="pc", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("Alex looks down at the silicone dildo that is now sticking out from his crotch.")

		saynn("[say=alexrynard]Really? This is weird.[/say]")

		saynn("[say=pc]"+str(ch1("You'll get used to it.", "It's not weird. It's hot. Now let me have my fun.", "Stop whining. It's the only cock you'll be using tonight."))+"[/say]")

		saynn("You climb on top of him, straddling his hips. Your "+str("pussy is out, slick from just the thought" if !isAnal else "anus is exposed, twitching from just the thought")+". You bite your lip while looking down at him. "+str("You take some of your juices and spread it along the rubber shaft." if !isAnal else "You pour some lube onto your digits and rub some into your backdoor.. before spreading the rest along the rubber shaft.")+"")

		addButton("Continue", "See what happens next", "alex_ride")
	if(state == "alex_ride"):
		playAnimation(StageScene.SexCowgirlAlt, "sex", {pc="alexrynard", npc="pc", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You lower yourself onto the strapon, letting its tip find your "+str("slit" if !isAnal else "tailhole")+". You take it slow, letting your "+str("folds" if !isAnal else "anal star")+" spread open around the thick silicone. You lick your lips.. while Alex just watches, his caged cock twitches slightly in its little prison.")

		saynn("[say=alexrynard]You're being pretty mean.[/say]")

		saynn("[say=pc]"+str(ch1("Mhm. My bad.", "You think so? Good.", "Shush. Just lie there and look pretty."))+"[/say]")

		saynn("You sink down until your hips meet his. The strapon is buried deep inside you. You take a breath and then you start to move!")

		saynn("You ride him. Slowly for now.. up and down. The slick shaft slides in and out of you, making you feel good.. Little moans escape you. Alex's breath turns shaky as he starts listening to your noises. His caged cock starts straining against the metal. Some precum leaks out.")

		saynn("[say=alexrynard]I have a real one, you know.[/say]")

		saynn("[say=pc]"+str(ch1("But denying you like this feels too good, sorry~.", "Obey and I will use that one too perhaps.", "Yeah? You wish it was your real cock inside me, don't you? Too bad."))+"[/say]")

		saynn("You move faster, rolling your hips. It brings you lots of pleasure, your "+str("pussy" if !isAnal else "ass")+" clenching around the toy. Alex is staring at you, his cheeks blushing slightly. He can't look away.")

		addButton("Continue", "See what happens next", "ride_faster")
	if(state == "ride_faster"):
		playAnimation(StageScene.SexCowgirlAlt, "fast", {pc="alexrynard", npc="pc", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You go harder, bouncing on him now! The dildo hits deep"+str(", pushing against your cervix each time you go down" if !isAnal else "")+""+str(", pushing against your prostate each time you go down" if (isAnal && GM.pc.hasPenis()) else "")+". You moan loudly and passionately, making sure Alex can see and hear what he is missing. And yeah, he is a bit grumpy.. but he is also blushing. His caged cock is leaking profusely.")

		saynn("[say=alexrynard]Do this more and I might just snap the cage in half, you know.[/say]")

		saynn("[say=pc]"+str(ch1("Oh yeah? Mhh.. ah.. You can certainly try.. hah..", "And you would be punished for this.. ah.. with a smaller cage.. hah..", "You're pathetic, your cock isn't strong enough for that. Ah.. But this one feels good."))+"[/say]")

		saynn("You lean back, riding him hard and fast..")

		saynn("You're close..")

		addButton("Continue", "See what happens next", "you_cum")
	if(state == "you_cum"):
		playAnimation(StageScene.SexCowgirlAlt, "inside", {pc="alexrynard", npc="pc", npcCum=true, bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("It doesn't take long before you cum! Your whole body tenses.. you gasp..")

		saynn("You bring yourself down onto that shaft.. your inner walls clench around it. You shiver and moan like a slut.")

		saynn("Alex winces, his caged cock is straining so hard against the bars it looks like it hurts.")

		saynn("[say=pc]"+str(ch1("Yes~. So fucking good.. Ahh.. mhhh..", "Yes~. So fucking good.. Ahh.. mhhh..", "Yes~. So fucking good.. Your weak pathetic cock would never be able to do this to me.. ahh.. mhh.."))+"[/say]")

		if (GM.pc.hasReachablePenis()):
			saynn("Your own cock bursts with multiple strings of thick {pc.cum} landing on his chest! You're wasting your load.. but it feels so good.")

		elif (GM.pc.isWearingChastityCage()):
			saynn("Your own caged-up cock shoots weak strings of {pc.cum}, all landing on his belly! The cage is forcing you to stay soft.. and yet you're cumming!")

		saynn("You ride out your orgasm, enjoying each wave of pleasure that is washing over you. Slow gentle rolls of your hips.. It felt so good..")

		saynn("When the ecstatic feeling starts to fade, you stop.")

		saynn("[say=alexrynard]Such a tease.[/say]")

		saynn("You're left panting.. and satisfied. Alex is left denied beneath you. Perfect.")

		addButton("Continue", "See what happens next", "do_remove_strap_after")
	if(state == "do_remove_strap_after"):
		playAnimation(StageScene.SexCowgirlAlt, "tease", {pc="alexrynard", npc="pc", bodyState={naked=true, caged=true}, npcBodyState={naked=true, hard=true}})
		saynn("You pull yourself off the strapon. It's slick..")

		saynn("[say=pc]"+str(ch1("That was nice. Thanks for the ride.", "Good boy. You did exactly what I wanted.", "Nothing but a sextoy for me to use."))+"[/say]")

		saynn("You check his cage. Extremely drippy.. as expected.")

		saynn("[say=alexrynard]Maybe you could.. I don't know.[/say]")

		saynn("You're waiting for him to start begging. But he doesn't. Oh well. You just smile and shake your head.")

		saynn("[say=alexrynard]Mean.[/say]")

		saynn("You cuff his wrists again.. and only then take off the cage. That way he can't do anything.")

		saynn("And so, you leave the cell.")

		addButton("Continue", "See what happens next", "endstuff_returneverything")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "undress_alex"):
		putOff("alexrynard", "inmatewristcuffs")

	if(_action == "alex_wear_strapon"):
		recWearStrapon("alexrynard")

	if(_action == "you_cum"):
		GM.pc.orgasmFrom("alexrynard")
		if(isAnal):
			GM.pc.gotAnusFuckedBy("alexrynard")
			GM.pc.cummedInAnusBy("alexrynard", FluidSource.Strapon)
		else:
			GM.pc.gotVaginaFuckedBy("alexrynard")
			GM.pc.cummedInVaginaBy("alexrynard", FluidSource.Strapon)

	if(_action == "do_remove_strap_after"):
		recRemoveStrapons()

	if(_action == "endstuff_returneverything"):
		putOn("alexrynard", "inmatewristcuffs")
		endScene()
		return

	setState(_action)

func saveData():
	var data = .saveData()

	data["isAnal"] = isAnal

	return data

func loadData(data):
	.loadData(data)

	isAnal = SAVE.loadVar(data, "isAnal", false)
