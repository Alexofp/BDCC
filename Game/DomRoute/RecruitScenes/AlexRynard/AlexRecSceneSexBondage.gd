extends RecruitSceneBase

var straponUsed = false

func _init():
	sceneID = "AlexRecSceneSexBondage"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		straponUsed = (extra("strapon", "") != "")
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

		saynn("[say=pc]"+str(ch1("Just go with the flow, try to enjoy this, puppy.", "Turning you into my pet. My breeding bitch if you will.", "You're gonna make for such a good breeding bitch."))+"[/say]")

		saynn("You're not done yet, you have a ballgag and a blindfold prepared. You show them to Alex.")

		saynn("He doesn't seem very happy about it. But you're quick to click a leash to his collar, making him unable to crawl away.")

		saynn("[say=pc]"+str(ch1("Yes, this goes too. I won't hurt you.", "Don't resist, pup. Stupid idea.", "You will only see the wall anyway."))+"[/say]")

		saynn("[say=alexrynard]This is too much-..[/say]")

		saynn("You shove the rubber ball into his mouth when he speaks.")

		addButton("Continue", "See what happens next", "do_last_gear")
	if(state == "do_last_gear"):
		playAnimation(StageScene.PuppySexStart, "start", {pc="pc", npc="alexrynard", npcBodyState={naked=true, leashedBy="pc"}, bodyState={exposedCrotch=true,hard=true}})
		saynn("You secure the head harness around his head, gagging him tightly before adding a blindfold that covers his eyes.")

		saynn("And now it's complete. A helpless blind puppy, sitting on his paws.")

		if (!straponUsed):
			saynn("You expose your {pc.penis} and pull him closer by tugging on the leash. You get yourself hard by rubbing your member against his cheek, marking his fur with your precum.")

		else:
			saynn("You quickly secure a strapon harness around your waist and pull him closer by tugging on the leash. You make it slick with some lube.")

		saynn("[say=pc]"+str(ch1("I will be careful with your butt. I promise.", "Smell that? That's what you're gonna get.", "Gonna breed you with this, slut."))+"[/say]")

		saynn("He makes a muffled sigh, his ears going flat a bit. He knows there is nothing he can do now with all these restraints.")

		addButton("Continue", "See what happens next", "get_behind")
	if(state == "get_behind"):
		playAnimation(StageScene.PuppySexAllFours, "tease", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true}})
		saynn("You move behind him, still keeping the leash. You grab a prepared bottle of lube and put some onto your fingers before pressing them against his tailhole. He tenses.")

		saynn("[say=pc]"+str(ch1("Just relax. This will feel better if you don't fight.", "Tight little hole. Gonna loosen it up.", "You're just a hole. Holes don't get a say."))+"[/say]")

		saynn("You prod around the start a bit.. before pushing a finger in. He is tight. Very tight. You work the lube around in there while his tail twitches. You make sure he is nice and slick before pulling your digits away.")

		saynn("Then you start aligning yourself with his butt, the tip of your"+str(" rubber" if straponUsed else "")+" member pressing against his anal ring, making his whole body going rigid. You pull the leash back slightly.")

		saynn("His tailhole begins to give in..")

		addButton("Continue", "See what happens next", "do_sex")
	if(state == "do_sex"):
		playAnimation(StageScene.PuppySexAllFours, "sex", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You do a bigger push.. burying the tip of your "+str("cock" if !straponUsed else "strapon")+" past his tight ring! He gasps through the gag.")

		saynn("[say=pc]"+str(ch1("There we go. Nice and slow.", "Take it. All of it.", "Squeal for me, puppy."))+"[/say]")

		saynn("You push deeper, the lube helping with it, his anal ring giving way. You feel his every clench.. it feels great.")

		saynn("Slowly, you start to thrust, pulling back before throwing your hips forward again, using the leash to pull him back each time so he can't escape it.")

		saynn("He doesn't seem too happy.. but his body betrays his real feelings. His"+str(" own" if !straponUsed else "")+" cock starts to grow, peeking out from the sheath more and more. His chin is lowered, his butt slowly loosening to accommodate your girth, his gagged maw letting out muffled noises.")

		saynn("[say=alexrynard]Mmm.. mmm..[/say]")

		saynn("You keep fucking him, reaching deeper and deeper, your free hand grabbing his fluffy butt and smaking it, forcing a gasp out.")

		saynn("His cock is fully out now, dripping pre onto the floor. Maybe he likes it.")

		saynn("[say=pc]"+str(ch1("See? Feels good, doesn't it? Good..", "You're gonna be my little bitch. Just like this.", "Pathetic. Getting hard from being fucked like this."))+"[/say]")

		addButton("Continue", "See what happens next", "do_sex_faster")
	if(state == "do_sex_faster"):
		playAnimation(StageScene.PuppySexAllFours, "fast", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You speed up, fucking him raw, the slapping of your hips against his fluffy ass filling the cell. You pull the leash harder when he shifts forward too much, keeping him in place for you.")

		saynn("You can feel him squirming beneath you, his ass now taking your"+str(" cock" if !straponUsed else "toy")+" quite comfortably.. the slick inner walls closing around your"+str(" silicon" if straponUsed else "")+" shaft as you fuck him.")

		saynn("His member is dangling beneath him, dripping more and more pre. Looks like you're stimulating his pleasure area quite well. Muffled noises keep escaping him.")

		if (!straponUsed):
			saynn("You feel close.. Alex's knot grows fat.")

			saynn("[say=pc]"+str(ch1("Mh.. Gonna.. cum inside you.. Get ready.", "Get ready to be bred..", "Gonna breed your slutty ass.."))+"[/say]")

		else:
			saynn("Alex's knot grows fat. Makes you wanna shove the whole length of your toy inside him..")

		addButton("Continue", "See what happens next", "do_cum")
	if(state == "do_cum"):
		playAnimation(StageScene.PuppySexAllFours, "inside", {pc="pc", pcCum=!straponUsed, npcCum=true, npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true}})
		saynn("You yank the leash back hard, forcing Alex to yank his head up as you thrust inside as deep as his ass allows it.")

		if (!straponUsed):
			saynn("He clenches.. hard.. enough to make you cum. You grunt as your hot seed starts flooding his ass, wave after wave. Your cock is pulsing inside him, pushing against his walls.")

			saynn("Alex is squirming.. as much as the puppy restraints allow.. before cumming too! His load splatters onto the floor, his balls tensing up, the pressure on his prostate was enough to trigger him to unload.")

			saynn("You're still grunting.. while he makes a long, muffled whine. His whole body shakes, his tailhole clenches around you, milking every last drop.")

		else:
			saynn("Alex is clenching and squirming.. as much as the puppy restraints allow.. before cumming! His load splatters onto the floor, his balls tensing up, the pressure on his prostate was enough to trigger him to unload.")

			saynn("You're smiling.. while he makes a long, muffled whine. His whole body shakes, his tailhole pulses around you, trying to milk your strapon.")

		addButton("Continue", "See what happens next", "after_cum")
	if(state == "after_cum"):
		playAnimation(StageScene.PuppySexAllFours, "tease", {pc="pc", npc="alexrynard", bodyState={exposedCrotch=true, hard=true}, npcBodyState={naked=true, hard=true}})
		if (!straponUsed):
			saynn("You pull out slowly. Your {pc.cum} drips from his used hole, onto the floor. He stays on his elbows and knees, panting through his nose. His cock is still half-hard, dripping.")

			saynn("You wipe your cock on his fur and begin to remove all the restraints..")

		else:
			saynn("You pull out slowly. His used hole stays gaping for a bit. He is on his elbows and knees, panting through his nose. His cock is still half-hard, dripping.")

			saynn("You wipe your toy on his fur and begin to remove all the restraints..")

		addButton("Continue", "See what happens next", "remove_all_back")
	if(state == "remove_all_back"):
		playAnimation(StageScene.SexStart, "start", {pc="pc", npc="alexrynard", npcBodyState={naked=true}})
		saynn("You take off all the gear and cuff him again. He is still recovering his breath.")

		saynn("[say=pc]"+str(ch1("You did good. I'll leave you like this for a while.", "Good little bitch. Need to use you more like this.", "Pathetic little breeding bitch. I think you want more."))+"[/say]")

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
		pullShortsDown("pc")

	if(_action == "do_cum"):
		getCharacter("alexrynard").cummedInAnusBy("pc", FluidSource.Penis if !straponUsed else FluidSource.Strapon)
		GM.pc.orgasmFrom("alexrynard")

	if(_action == "remove_all_back"):
		putOff("alexrynard", "ballgag")
		putOff("alexrynard", "blindfold")
		putOff("alexrynard", "PuppyCorset")
		putOff("alexrynard", "oldcollar")
		putOn("alexrynard", "inmatewristcuffs")
		fixUniform("pc")
		recRemoveStrapons()

	setState(_action)

func saveData():
	var data = .saveData()

	data["straponUsed"] = straponUsed

	return data

func loadData(data):
	.loadData(data)

	straponUsed = SAVE.loadVar(data, "straponUsed", false)
