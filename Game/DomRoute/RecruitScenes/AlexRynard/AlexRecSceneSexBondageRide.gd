extends RecruitSceneBase

var isAnal = false

func _init():
	sceneID = "AlexRecSceneSexBondageRide"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		isAnal = (extra("anal", "anal") == "anal")
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You will need a lot of toys for what you're about to do. Some of them you had already.. some of them you took from Alex's toolbelt.. and some were provided by your team. Perfect.")

		saynn("After gathering everything, you enter the cell. Alex is standing against one of the walls, his wrists still cuffed behind him. His eyes are fixed on the floor, ignoring your presence. It's like he is waiting for the abuse to start.")

		saynn("You don't plan to abuse him. Just gonna humiliate him a bit.")

		addButton("Continue", "See what happens next", "do_grab_neck_undress")
	if(state == "do_grab_neck_undress"):
		addCharacter("alexrynard", ["naked"])
		playAnimation(StageScene.GropeBehind, "grope", {pc="alexrynard", npc="pc", bodyState={naked=true}})
		saynn("You approach him from behind and grab him!")

		saynn("[say=pc]"+str(ch1("Come here, foxy. Not gonna hurt you.", "Stand still for me, be a good boy.", "Hey there, worthless. Don't ignore me, not a good idea."))+"[/say]")

		saynn("He tries to struggle but the cuffs make it easy for you to handle him. You start stripping his uniform off, revealing his lean body. There is a scar there and there, signs of old fights. But the main reveal is of course his prosthetic spine.. a heavy piece of metal attached straight to his back. You feel it poking you.")

		saynn("His cock is soft, tucked in its sheath.")

		saynn("[say=alexrynard]Ngh.. Whatever you do, it won't change anything.[/say]")

		saynn("[say=pc]"+str(ch1("Yeah, okay. But I'm just having some fun.", "Keep talking, foxy. Gives me more time to do this.", "Blah-blah-blah."))+"[/say]")

		saynn("You pull out the first thing.. an old rusty collar! No one is gonna give you an inmate one but this one will do. You close it around Alex's neck before locking it with a key.")

		saynn("[say=alexrynard]Hey.. Where did you get this?[/say]")

		saynn("[say=pc]"+str(ch1("That's what I found. I'm sorry I don't have fancy shock ones.", "You're not here to be asking questions, foxy. Stand still for me.", "Don't like it? I could make you wear my one once you help me with it."))+"[/say]")

		saynn("Next thing is the most important one.. the bitchsuit! You start forcing it on, replacing the cuffs.")

		addButton("Continue", "See what happens next", "do_put_bitchsuit_on")
	if(state == "do_put_bitchsuit_on"):
		playAnimation(StageScene.PuppySexStart, "start", {pc="pc", npc="alexrynard", npcBodyState={naked=true, leashedBy="pc"}})
		saynn("The bitchsuit that you have looks like a bunch of black straps, limb cups and a corset. You start with Alex's arms, putting the cups on his elbows that force him to keep his arms bent. Then you push him down to the floor and force the bigger limb cups onto his knees, making it so his rear paws are now pressed against his butt. The corset is last, you tighten it around his waist until he can barely breathe.")

		saynn("[say=alexrynard]The hell.. ugh..[/say]")

		saynn("[say=pc]"+str(ch1("Just go with the flow, try to enjoy this, puppy.", "Turning you into my pet. My bitch if you will.", "You're gonna make for such a good sextoy pet."))+"[/say]")

		saynn("You're not done yet, you have a ballgag and a blindfold prepared. You show them to Alex.")

		saynn("He doesn't seem very happy about it. But you're quick to click a leash to his collar, making him unable to crawl away.")

		saynn("[say=pc]"+str(ch1("Yes, this goes too. I won't hurt you.", "Don't resist, pup. Stupid idea.", "You won't see much anyway."))+"[/say]")

		saynn("[say=alexrynard]This is too much-..[/say]")

		saynn("You shove the rubber ball into his mouth when he speaks.")

		addButton("Continue", "See what happens next", "do_last_gear")
	if(state == "do_last_gear"):
		playAnimation(StageScene.PuppySexStart, "start", {pc="pc", npc="alexrynard", npcBodyState={naked=true, leashedBy="pc"}, bodyState={exposedCrotch=true,hard=true}})
		saynn("You secure the head harness around his head, gagging him tightly before adding a blindfold that covers his eyes.")

		saynn("And now it's complete. A helpless blind puppy, sitting on his paws.")

		saynn("You expose your "+str("pussy" if !isAnal else "butt")+" and pull him closer by tugging on the leash. Feeling his warm breath makes you quite horny.."+str(" You let him smell the scent of your slick folds." if !isAnal else " You grab some lube and make yourself slick down there real quick.")+"")

		saynn("[say=pc]"+str(ch1("I just wanna use that cock of yours for some fun.", "Smell that? You're gonna breed me.", "Gonna milk you try with this, slut."))+"[/say]")

		saynn("He makes a muffled sigh, his ears going flat a bit. He knows there is nothing he can do now with all these restraints.")

		addButton("Continue", "See what happens next", "do_straddle")
	if(state == "do_straddle"):
		playAnimation(StageScene.PuppySexCowgirl, "tease", {pc="pc", npc="alexrynard", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true, leashedBy="pc"}})
		saynn("You push him onto his back and straddle his hips, your "+str("wet pussy" if !isAnal else "needy tailhole")+" hovering over his groin.")

		saynn("He is still mostly soft.. so you slip some of your fingers into his sheath and tease his member, coaxing it to come out and start getting harder. You guide the red tip to your entrance..")

		saynn("[say=pc]"+str(ch1("Just relax. This will feel better if you don't fight.", "Nice little cock. Gonna ride it.", "You're just a toy. Toys don't get a say."))+"[/say]")

		addButton("Continue", "See what happens next", "do_ride")
	if(state == "do_ride"):
		playAnimation(StageScene.PuppySexCowgirl, "sex", {pc="pc", npc="alexrynard", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true, leashedBy="pc"}})
		saynn("You slowly lower yourself onto him, his cock sliding into your "+str("pussy" if !isAnal else "ass")+" with ease. You bite your lip while he lets out a muffled grunt through the gag, his hips twitching.")

		saynn("You take a few seconds to get used to his size.. before proceeding to move, slowly rolling your hips, enjoying the feeling of his member. You can feel every inch.")

		saynn("[say=alexrynard]Mmm.. mmm..[/say]")

		saynn("His own body betrays him. He's getting harder inside you, his dick leaking pre, coating your walls.")

		saynn("[say=pc]"+str(ch1("See? Feels good, doesn't it? Good.. mh..", "You're gonna be my little toy. Just like this.", "Worthless little bitch. You love this, don't you?"))+"[/say]")

		saynn("You ride him more, little moans escaping you. Sometimes you slow down and clench your "+str("sex" if !isAnal else "anal star")+" around him, making him squirm from the sudden tightness.")

		addButton("Continue", "See what happens next", "do_ride_faster")
	if(state == "do_ride_faster"):
		playAnimation(StageScene.PuppySexCowgirl, "fast", {pc="pc", npc="alexrynard", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true, leashedBy="pc"}})
		saynn("You speed up, bouncing on his cock now, the slapping of your bodies filling the cell. The pleasure makes you moan more, your hand still holding the leash to his collar, tugging occasionally, making him produce another muffled noise.")

		if (!isAnal):
			saynn("Each time you bring yourself down onto his shaft, you feel it smashing into your cervix, creating a little bump on your belly. Makes you eager to keep going..")

		if (isAnal && GM.pc.hasPenis()):
			saynn("Each time you bring yourself down onto his shaft, you feel it smashing against your prostate and creating a little bump on your belly. Makes you eager to keep going..")

		saynn("His member is twitching inside you, his knot inflating fast, no longer fitting inside you. He is close.. and so are you.")

		saynn("[say=pc]"+str(ch1("Mh.. Gonna.. make you cum inside me.. Get ready.", "Get ready to breed me.. puppy..", "Gonna drain your balls dry.. gonna make you breed me.."))+"[/say]")

		addButton("Continue", "See what happens next", "do_cum")
	if(state == "do_cum"):
		playAnimation(StageScene.PuppySexCowgirl, "inside", {pc="pc", pcCum=true, npcCum=true, npc="alexrynard", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true, leashedBy="pc"}})
		saynn("You force yourself down. Hard. The knot stretches your "+str("pussy" if !isAnal else "tailhole")+".. almost too much.. before popping inside! You cry out as you cum, your inner walls clamping down on his cock.")

		saynn("Alex makes a long, muffled whine, his whole body shivering. He can't hold back anymore as well, cumming almost at the same time, his hot seed suddenly flooding your "+str("pussy" if !isAnal else "rear")+", pumping deep into you. You feel it filling you up, wave after wave.")

		saynn("You pant and moan a lot, your orgasmic waves still crashing into you, making you squirm around him.. unable to move an inch because of the knot.")

		if (GM.pc.hasReachablePenis()):
			saynn("Your own cock bursts with multiple strings of thick {pc.cum} landing on his chest! You're wasting your load.. but it feels so good.")

		elif (GM.pc.isWearingChastityCage()):
			saynn("Your own caged-up cock shoots weak strings of {pc.cum}, all landing on his belly! The cage is forcing you to stay soft.. and yet you're cumming!")

		saynn("[say=pc]Yes.. ahh-.. f-fuck.. so tight.. Pump all of it into me..[/say]")

		saynn("When the orgasmic feelings start to fade, you stay there, locked on him. Pleasure noises keep escaping from you and him.")

		addButton("Continue", "See what happens next", "after_cum")
	if(state == "after_cum"):
		playAnimation(StageScene.PuppySexCowgirl, "tease", {pc="pc", npc="alexrynard", bodyState={naked=true, hard=true}, npcBodyState={naked=true, hard=true, leashedBy="pc"}})
		saynn("He is spent.. and so are you. You wait until his knot deflates enough and then pull yourself off him slowly. Your "+str("pussy" if !isAnal else "stuffed asshole")+" drips cum onto his fur..")

		saynn("Alex is still on his back, panting through his nose. His cock is still half-hard, dripping.")

		saynn("You wipe yourself on his fur and begin to remove all the restraints..")

		addButton("Continue", "See what happens next", "remove_all_back")
	if(state == "remove_all_back"):
		playAnimation(StageScene.SexStart, "start", {pc="pc", npc="alexrynard", npcBodyState={naked=true}})
		saynn("You take off all the gear and cuff him again. He is still recovering his breath.")

		saynn("[say=pc]"+str(ch1("You did good. I'll leave you like this for a while.", "Good little bitch. Need to use you more like this.", "Pathetic little bitch. I think you want more."))+"[/say]")

		saynn("[say=alexrynard]Ugh.. hah.. hh..[/say]")

		saynn("He doesn't look.. too mean. Who knows.")

		saynn("You give him a pat on the head.. and leave him be.")

		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "do_grab_neck_undress"):
		putOn("alexrynard", "oldcollar")

	if(_action == "do_put_bitchsuit_on"):
		putOff("alexrynard", "inmatewristcuffs")
		putOn("alexrynard", "PuppyCorset")

	if(_action == "do_last_gear"):
		putOn("alexrynard", "ballgag")
		putOn("alexrynard", "blindfold")

	if(_action == "do_cum"):
		if(isAnal):
			GM.pc.gotAnusFuckedBy("alexrynard")
			GM.pc.cummedInAnusBy("alexrynard")
		else:
			GM.pc.gotVaginaFuckedBy("alexrynard")
			GM.pc.cummedInVaginaBy("alexrynard")
		GM.pc.orgasmFrom("alexrynard")

	if(_action == "remove_all_back"):
		putOff("alexrynard", "ballgag")
		putOff("alexrynard", "blindfold")
		putOff("alexrynard", "PuppyCorset")
		putOff("alexrynard", "oldcollar")
		putOn("alexrynard", "inmatewristcuffs")
		fixUniform("pc")

	setState(_action)

func saveData():
	var data = .saveData()

	data["isAnal"] = isAnal

	return data

func loadData(data):
	.loadData(data)

	isAnal = SAVE.loadVar(data, "isAnal", false)
