extends RecruitSceneBase

var isAnal = false

func _init():
	sceneID = "AlexRecSceneSexBreathplayRide"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		isAnal = (extra("anal", "anal") == "anal")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You enter the small cell. Alex is standing against one of the walls, his wrists still cuffed behind him. His eyes are fixed on the floor, ignoring your presence. It's like he is waiting for the abuse to start.")

		saynn("He is right. And so you waste no time.")

		addButton("Continue", "See what happens next", "do_grab_neck_undress")
	if(state == "do_grab_neck_undress"):
		addCharacter("alexrynard", ["naked"])
		playAnimation(StageScene.GropeBehind, "neck", {pc="alexrynard", npc="pc", bodyState={naked=true}})
		saynn("You quickly approach the guy and grab him by the neck, now standing behind him.")

		saynn("[say=pc]"+str(ch1("I don't wanna hurt you. But I might have to.", "You better obey if you don't wanna be broken.", "A worthless little bitch. You're gonna regret what you did."))+"[/say]")

		saynn("His eyes go wide. He tries to break free.. but he is still cuffed, unable to do much.")

		saynn("You put more pressure on his throat, squeezing.")

		saynn("[say=alexrynard]GHh.. this ain't.. gonna change anything.[/say]")

		saynn("[say=pc]"+str(ch1("It will make me feel better. Maybe it will make you feel better too.", "No one asked you.", "Shut up. No one asked you."))+"[/say]")

		saynn("You take off his uniform, revealing his lean body. There is a scar there and there, signs of old fights. But the main reveal is of course his prosthetic spine.. a heavy piece of metal attached straight to his back. You feel it poking you.")

		saynn("His cock is soft, tucked in its sheath.")

		saynn("Alex kicks you with his rear paw. So you give his face a loud smack before pulling him down to the floor.")

		addButton("Continue", "See what happens next", "about_to_sex")
	if(state == "about_to_sex"):
		playAnimation(StageScene.SexCowgirlChoke, "tease", {pc="alexrynard", npc="pc", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You climb on top of him, straddling his hips. One of your hands grabs his throat again while the other exposes your "+str("pussy" if !isAnal else "anus")+". Your "+str("folds are looking wet just from all the naughty, exciting thoughts that you have" if !isAnal else "anal star is twitching just from all the naughty, exciting thoughts that you have. You quickly make it slick with a prepared bottle of lube")+". You bite your lip while looking down at him.")

		saynn("[say=pc]"+str(ch1("I'm sorry. You didn't want to do it the kind way.. so I will have to do it the mean way.", "You have no power here, foxy.", "What? Gonna cry about it? Go ahead."))+"[/say]")

		saynn("He is soft so you slip your digits into his sheath. You find the red tip of his member and give it a few good strokes, coaxing his shaft to start growing. Despite his resistance, his body knows better.")

		saynn("You're not hovering your "+str("pussy slit" if !isAnal else "butt")+" above his member.. your "+str("slit" if !isAnal else "tailhole")+" is giving his red cock a few pleasurable rubs.")

		saynn("[say=alexrynard]..fuck.. you.[/say]")

		saynn("Indeed, that's what he is about to do.")

		addButton("Continue", "See what happens next", "do_ride")
	if(state == "do_ride"):
		playAnimation(StageScene.SexCowgirlChoke, "sex", {pc="alexrynard", npc="pc", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("Gradually, you sink down onto him, taking his cock, letting your "+str("slick folds" if !isAnal else "anus")+" spread open around it. You lick your lips.. while Alex is busy gasping for what little bits of air he can get.")

		saynn("[say=alexrynard]Ngh.. stop..[/say]")

		saynn("[say=pc]"+str(ch1("But your cock feels so good, why would I?", "Obey and I might stop choking you so hard, foxy.", "Shush, you're just a sextoy for me."))+"[/say]")

		saynn("You start to move, going up and down, his red cock sliding in and out of you, making you feel good.. Little moans escape you.")

		saynn("Alex is still trying to break free.. silly fox. You squeeze his throat more until he can't breathe anymore. A few seconds later, his resistance fades.")

		saynn("You move faster, rolling your hips. It brings you lots of pleasure, your "+str("pussy" if !isAnal else "ass")+" clenching around him. Alex is staring at you with mean eyes. He can't push you off even if he wanted to with those cuffs.")

		addButton("Continue", "See what happens next", "do_ride_faster")
	if(state == "do_ride_faster"):
		playAnimation(StageScene.SexCowgirlChoke, "fast", {pc="alexrynard", npc="pc", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You go harder, bouncing on him now! His cock hits deep"+str(", pushing against your cervix each time you go down" if !isAnal else ", very deep")+"."+str(" It stimulates your prostate so well.." if (isAnal && GM.pc.hasPenis()) else "")+" You moan loudly and passionately, making sure he can hear you while he is being choked. And yeah, he looks quite grumpy.. while his cock is leaking precum profusely inside you.")

		saynn("[say=alexrynard]You're.. gonna regret this..[/say]")

		saynn("[say=pc]"+str(ch1("Oh yeah? Mhh.. ah.. Don't think so.. hah..", "Oh yeah? Mhh.. ah.. Guess you don't need air after all.. hah..", "You're pathetic. Your threats mean nothing. Ah.. But this feels good."))+"[/say]")

		saynn("You lean closer, riding him hard and fast.")

		saynn("You're close..")

		saynn("You also feel his cock starting to swell.. the base in particular gets thicker. His knot is inflating with blood, now no longer fitting inside you.")

		saynn("[say=alexrynard]I'm.. Ghh..[/say]")

		saynn("[say=pc]"+str(ch1("Do it. I want it.", "You don't get to choose. Cum for me.", "Fill me up, you worthless fox. Now."))+"[/say]")

		addButton("Continue", "See what happens next", "do_make_him_cum")
	if(state == "do_make_him_cum"):
		playAnimation(StageScene.SexCowgirlChoke, "inside", {pc="alexrynard", npc="pc", pcCum=true, npcCum=true, bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You force yourself down onto that fat knot! It's tight, even hurts a little. But it feels so good! You cry out with his full length inside you.")

		saynn("The guy can only make silent gasps though, his cock starts to pulse!")

		if (!isAnal):
			saynn("He cums. Hard. His seed gets pumped into you, hot and thick. You feel it filling your pussy.. stuffing your womb. You cum with him! Your whole body tenses.. you moan and squirm, locked with him together, your pussy clenching around him, milking him to the last drop.")

		else:
			saynn("He cums. Hard. His seed gets pumped into you, hot and thick. You feel it filling your ass.. stuffing your nethers. You cum with him! Your whole body tenses.. you moan and squirm, locked with him together, your inner walls clenching around him, milking him to the last drop.")

		saynn("[say=pc]"+str(ch1("Yes~. So fucking good.. Ahh.. mhhh..", "Yes~. So fucking good.. Ahh.. mhhh..", "Yes~. So fucking good.. Your weak pathetic cock is filling me up.. ahh.. mhh.."))+"[/say]")

		if (GM.pc.hasReachablePenis()):
			saynn("Your own cock bursts with multiple strings of thick {pc.cum} landing on his chest! You're wasting your load.. but it feels so good.")

		elif (GM.pc.isWearingChastityCage()):
			saynn("Your own caged-up cock shoots weak strings of {pc.cum}, all landing on his belly! The cage is forcing you to stay soft.. and yet you're cumming!")

		saynn("You ride out your orgasm, enjoying each wave of pleasure that is washing over you. You can't do much while knotted.. but even slow gentle rolls of your hips feel amazing.")

		saynn("Alex is getting really weak.. so you let him breathe. He starts coughing and grabbing air, his cock still inside you, knot swollen.")

		saynn("[say=pc]"+str(ch1("Thanks for the ride, foxy.", "Good boy. You gave me exactly what I wanted.", "Nothing but a sextoy for me to use."))+"[/say]")

		saynn("You wait for his knot to shrink. Then you pull yourself off him. His cum leaks out of your "+str("pussy" if !isAnal else "tailhole")+", dripping onto the floor.")

		saynn("He doesn't say anything, just resting on the floor.")

		saynn("And so, with that, you leave him be.")

		addButton("Continue", "See what happens next", "endstuff_returneverything")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "do_make_him_cum"):
		if(isAnal):
			GM.pc.gotAnusFuckedBy("alexrynard")
			GM.pc.cummedInAnusBy("alexrynard")
		else:
			GM.pc.gotVaginaFuckedBy("alexrynard")
			GM.pc.cummedInVaginaBy("alexrynard")
		GM.pc.orgasmFrom("alexrynard")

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
