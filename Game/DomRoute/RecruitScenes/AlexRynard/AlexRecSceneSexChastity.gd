extends RecruitSceneBase

var straponUsed = false

func _init():
	sceneID = "AlexRecSceneSexChastity"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		straponUsed = (extra("strapon", "") != "")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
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

		saynn("[say=pc]"+str(ch1("Remove the last word and yes. Just let me do something else first.", "You're close. Leave the last word out. Oh yeah, one more thing.", "Something much more fun. Gonna turn you into a dumb fucktoy. Just need this one thing."))+"[/say]")

		saynn("You show what you brought. A small chastity cage. Alex recognizes it.")

		saynn("[say=alexrynard]Do you really have to?[/say]")

		saynn("[say=pc]"+str(ch1("It will be fun, trust me.", "You don't really get a say. Hold still.", "Shut up. I don't need your useless cock, might as well lock it away."))+"[/say]")

		saynn("You grab his sheath and fit the cock ring around it, pushing his balls through it. He is still very much soft so it's not too hard to put the second part on top, the cage itself. You hold the two parts connected before inserting a key into the lock and turning it.")

		saynn("And now he is locked!")

		saynn("Alex looks down at the cage and lets out a shaky breath.")

		saynn("[say=alexrynard]This is not too bad.[/say]")

		saynn("[say=pc]"+str(ch1("If you like this, then you will like what will come next.", "Oh, this is just a start.", "Oh, it will get worse."))+"[/say]")

		saynn("You roll him over to his belly.")

		addButton("Continue", "See what happens next", "about_to_sex")
	if(state == "about_to_sex"):
		playAnimation(StageScene.SexLowDoggy, "tease", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true, caged=true}})
		saynn("You pull his ass up by his fluffy tail and then pull out a small bottle of lube. You squeeze some onto your fingers.")

		saynn("You press one finger against his tight fox asshole. He flinches.")

		saynn("[say=alexrynard]Hey..[/say]")

		saynn("You push your finger in.")

		saynn("[say=alexrynard]Agh..[/say]")

		saynn("He is tight. His inner walls squeeze your finger as you spread lube around, making sure his tailhole is nice and slick.")

		saynn("[say=pc]"+str(ch1("I'll go slow.", "I should make you beg for it. But I'll be nice.", "What? Do you want me to ravage you raw? I could do that too.."))+"[/say]")

		if (straponUsed):
			saynn("You lube him up good.. then you pull your finger away and secure a prepared strapon harness around your waist. You quickly lube it up too before pressing the tip against his hole.")

		else:
			saynn("You lube him up good.. then you pull your finger away.. and line up your cock instead. You press it against his hole.")

		saynn("He tenses..")

		addButton("Continue", "See what happens next", "do_sex")
	if(state == "do_sex"):
		playAnimation(StageScene.SexLowDoggy, "sex", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true, caged=true}})
		saynn("You push in!")

		saynn("He gasps, his whole body going rigid.")

		saynn("You go slowly, gradually fitting more of your"+str(" rubber" if straponUsed else "")+" shaft inside, making his inner walls stretch around "+str("you. He clenches.. hard.. and it feels good when he does it. You let him adapt." if !straponUsed else "your toy. He clenches.. hard.. adding to the friction. You let him adapt.")+"")

		saynn("[say=alexrynard]..fuck.[/say]")

		saynn("[say=pc]"+str(ch1("Breathe. You're doing good.", "That's it. Take it all.", "Shut up and take my cock, fox."))+"[/say]")

		saynn("You move your hips more, doing slow thrusts. In and out. His body rocks forward each time. His tail twitches, his cock is beginning to press against the metal of the cage. He is breathing heavily.")

		saynn("[say=alexrynard]It's.. tight..[/say]")

		saynn("[say=pc]"+str(ch1("I know. It feels good.", "Tight is right. Now spread your knees more.", "Tight little ass indeed. Gonna fucking wreck it."))+"[/say]")

		addButton("Continue", "See what happens next", "do_faster")
	if(state == "do_faster"):
		playAnimation(StageScene.SexLowDoggy, "fast", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true, caged=true}})
		saynn("You speed up, making it so your hips make a slapping noise against his butt each time you thrust in. Foxy's inner walls start to relax, allowing you to go deeper.. and harder. His gasps start turning into small moans. He can't help it.")

		saynn("[say=alexrynard]Ah.. mhh.. wait..[/say]")

		saynn("[say=pc]"+str(ch1("No waiting. Just take it.", "You're not in charge. I am. Now moan for me.", "Wait? You're just a hole. Holes don't wait."))+"[/say]")

		saynn("You pound his ass. Hard and deep. His whole body starts to shake, his cock is dripping pre onto the floor, stuck in that small cage. It's forcing him to stay soft as you fuck him.")

		saynn("[say=alexrynard]I.. I can't.. it's too much..[/say]")

		saynn("[say=pc]"+str(ch1("Almost there. Just hold on.", "Too much? Good. Take it anyway.", "Shut up. You're gonna take everything and like it."))+"[/say]")

		if (!straponUsed):
			saynn("You're very close..")

			addButton("Cum inside", "Breed his ass!", "do_cum")
		else:
			saynn("You have a desire to shove the whole dildo in..")

			addButton("Shove inside", "Stuff his ass!", "do_cum")
	if(state == "do_cum"):
		playAnimation(StageScene.SexLowDoggy, "inside", {pc="pc", pcCum=!straponUsed, npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true, caged=true}})
		if (!straponUsed):
			saynn("You slam into him one last time, forcing inside as much of your "+str("cock" if !straponUsed else "strapon")+" as you can. His tightness swiftly pushes you over the edge.")

			saynn("You cum hard! Hot seed starts flooding his tight ass. You groan as your balls are tensing up, your cock stuffing him full. He shivers, his caged cock twitching in its cage, leaking pre profusely. He doesn't cum though, that privilege was reserved only for you today.")

		else:
			saynn("You slam into him one last time, forcing inside as much of your "+str("cock" if !straponUsed else "strapon")+" as you can. His tight walls grip the toy firmly.")

			saynn("Alex shivers and squirms a lot, his caged cock twitching in its cage, leaking pre profusely. Your toy is pressing hard against his prostate, stimulating it. And yet, he doesn't cum, sadly. His locked away dick didn't get enough pleasure it seems.")

			saynn("Oh well, who cares. You had your share of fun pegging him.")

		addButton("Continue", "See what happens next", "after_cum")
	if(state == "after_cum"):
		playAnimation(StageScene.SexLowDoggy, "tease", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true, caged=true}})
		if (!straponUsed):
			saynn("After your orgasm fades, you pull out. {pc.Cum} drips from his used hole. He stays like this, on the floor, breathing heavily. He doesn't say anything.")

		else:
			saynn("After some time, you pull out, leaving Alex's tailhole to gape for a bit. He is breathing heavily on the floor, not saying much.")

		saynn("[say=pc]"+str(ch1("It looks like you had a lot of fun. Me too.", "Good boy. Taking me so well.", "This is what you deserve. To be a fucking sextoy for others. Why do you bother doing anything else."))+"[/say]")

		saynn("You unlock his cock.. and leave him be.")

		addButton("Continue", "See what happens next", "endstuff_returneverything")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "undress_alex"):
		putOff("alexrynard", "inmatewristcuffs")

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
