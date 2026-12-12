extends RecruitSceneBase

var straponUsed = false

func _init():
	sceneID = "AlexRecSceneSexBreathplay"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		straponUsed = (extra("strapon", "") != "")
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
		playAnimation(StageScene.SexChoke, "tease", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true}})
		saynn("Alex is on the floor now, pinned down by you. He is still trying to struggle beneath you.. so you choke him more, stealing his air for some time. He parts his lips, letting out a silent gasp.")

		saynn("[say=pc]"+str(ch1("I'm sorry. You didn't want to do it the kind way.. so I will have to do it the mean way.", "You have no power here, foxy.", "What? Gonna cry about it? Go ahead."))+"[/say]")

		if (!straponUsed):
			saynn("You hold him with one hand.. while hastily applying some lube to his tailhole and your cock with the other. It's his problem if you ruin his hole a bit.")

		else:
			saynn("You hold him with one hand.. while hastily securing a strapon harness around your waist before applying some lube to his tailhole. It's his problem if you ruin his hole a bit.")

		saynn("Then.. you line yourself up..")

		saynn("[say=alexrynard]..fuck.. you.[/say]")

		saynn("You pull his back off the floor using his neck before slamming back down, making him grunt, his spine making sparks.")

		addButton("Continue", "See what happens next", "do_sex")
	if(state == "do_sex"):
		playAnimation(StageScene.SexChoke, "sex", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true}})
		saynn("You push in! Your"+str(" rubber" if straponUsed else "")+" cock prods against his clenched tailhole.. but with enough pressure, it gives in, enveloping the tip.. and then more.")

		saynn("He gasps, his whole body going rigid. You keep your hand on his throat, squeezing just enough to make his breath short and ragged.")

		saynn("[say=pc]"+str(ch1("You're one tight foxy. Good thing I used lube.", "That's it. Take it all. Except for the air.", "Take my cock, little slut. I will let you breathe when I'm done. Maybe."))+"[/say]")

		saynn("You pull back.. before throwing your hips forward again, doing slow thrusts. In and out. Your free hand yanks his leg up high, giving you better access to his ass, your slick "+str("member" if !straponUsed else "toy")+" stretching him out, making his inner walls adapt to you.")

		saynn("[say=alexrynard]It's.. tight.. stop..[/say]")

		saynn("[say=pc]"+str(ch1("I know. It feels good.", "No stopping now, foxy. I will make you into a real good boy.", "Tight little ass indeed. Gonna fucking wreck it."))+"[/say]")

		saynn("He tries to pull away.. but you keep him down, squeezing his throat more each time he gets a little too eager for your likings.")

		addButton("Continue", "See what happens next", "do_faster")
	if(state == "do_faster"):
		playAnimation(StageScene.SexChoke, "fast", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You speed up, now causing slapping noises to happen each time you thrust in. His inner walls are more relaxed by now, allowing you to go deeper and harder on his ass.")

		saynn("You keep choking him too at the same time, alternating between fully stealing his air and letting him breathe a bit. Each time you release, he gasps.")

		saynn("[say=alexrynard]Quit it.. gh..[/say]")

		saynn("[say=pc]"+str(ch1("Sorry can't do.", "I will quit when I'm done. You have such a nice ass.", "What? You're just a hole. Holes don't speak. They just take it."))+"[/say]")

		saynn("You pound his ass. Hard and deep. His whole body starts to shiver, his member sliding from his sheath, dripping pre onto his belly. He keeps trying to push back.. clenching.. so you clench his throat back, causing the resistance to fade soon after.")

		if (!straponUsed):
			saynn("You feel close now..")

			addButton("Cum inside", "Breed his ass!", "do_cum")
		else:
			saynn("You feel like shoving the whole length inside now..")

			addButton("Shove it in", "Stuff his ass!", "do_cum")
	if(state == "do_cum"):
		playAnimation(StageScene.SexChoke, "inside", {pc="pc", npc="alexrynard", pcCum=!straponUsed, bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true}})
		if (!straponUsed):
			saynn("You slam into him one last time, forcing inside as much of your cock as you can. You squeeze his throat hard as you cum hard, his tightness pushing you over the edge.")

			saynn("Hot seed starts flooding his tight ass, wave after wave of it. You groan as your balls are tensing up, your cock stuffing him full of your {pc.cum}. He shives, unable to breathe, his cock twitching, legs trying to kick you. He doesn't cum, he just gasps silently, quickly losing strength.")

		else:
			saynn("You slam into him one last time, forcing inside as much of your silicon dildo as you can. You squeeze his throat hard as you cum hard, his tight walls gripping the toy firmly.")

			saynn("Alex shivers and squirms a lot, his caged cock twitching in its cage, leaking pre profusely. Your toy is pressing hard against his prostate, stimulating it. And yet, he doesn't cum, sadly. He just gasps silently, quickly losing strength.")

			saynn("Oh well, who cares. You had your share of fun pegging him.")

		addButton("Continue", "See what happens next", "after_cum")
	if(state == "after_cum"):
		playAnimation(StageScene.SexChoke, "tease", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true}})
		if (!straponUsed):
			saynn("After your orgasm fades, you pull out. {pc.Cum} drips from his used hole. He stays like this, on the floor, coughing and gasping for air.")

		else:
			saynn("After some time, you pull out, leaving Alex's tailhole to gape for a bit. He stays like this, on the floor, coughing and gasping for air.")

		saynn("[say=pc]"+str(ch1("It looks like you had a lot of fun. Me too.", "Good boy. Taking me so well.", "This is what you deserve. To be a fucking sextoy for others. Why do you bother doing anything else."))+"[/say]")

		if (!straponUsed):
			saynn("You wipe your cock against his fur.. and leave him be.")

		else:
			saynn("You take off your strapon harness.. and leave him be.")

		addButton("Continue", "See what happens next", "endstuff_returneverything")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "about_to_sex"):
		pullShortsDown("pc")
		if(straponUsed):
			recWearStrapon()

	if(_action == "do_cum"):
		getCharacter("alexrynard").cummedInAnusBy("pc", FluidSource.Penis if !straponUsed else FluidSource.Strapon)
		GM.pc.orgasmFrom("alexrynard")

	if(_action == "endstuff_returneverything"):
		recRemoveStrapons()
		fixUniform("pc")
		putOn("alexrynard", "inmatewristcuffs")
		endScene()
		return

	setState(_action)

func saveData():
	var data = .saveData()

	data["straponUsed"] = straponUsed

	return data

func loadData(data):
	.loadData(data)

	straponUsed = SAVE.loadVar(data, "straponUsed", false)
