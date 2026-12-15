extends RecruitSceneBase

func _init():
	sceneID = "AlexRecScenePainplayBondage"

func _reactInit():
	putOn("alexrynard", "inmatewristcuffs")

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		aimCameraAndSetLocName("hideout_breakroom")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard"})
		saynn("You were going through Alex's things.. looking for anything that's useful. You find some things that you could use. But then your gaze gets caught by his multimeter. The thing is clearly modified in some way.. it has some extra exposed wires, maybe a bigger battery. You turn it on and switch through the modes.. until you find one that spawns a little lightning between two of its prods. Huh. It's pretty much a make-shift stun-baton. You grab it.")

		saynn("You grab some other things too. Then you enter the cell. Alex is standing against one of the walls, his wrists still cuffed behind him. His eyes are fixed on the floor, ignoring your presence. It's like he is waiting for the abuse to start.")

		saynn("Ignoring you isn't a good idea. The guy is about to learn that.")

		addButton("Continue", "See what happens next", "do_shove")
	if(state == "do_shove"):
		playAnimation(StageScene.Duo, "shove", {npc="alexrynard", npcAction="defeat"})
		saynn("You approach the foxy and grab him by the uniform.")

		saynn("[say=pc]"+str(ch1("Look at me, foxy.", "Look at me. Now.", "Look at me, don't act stupid."))+"[/say]")

		saynn("Alex glances up. He sees your face.")

		saynn("[say=alexrynard]Gonna fuck me up?[/say]")

		saynn("[say=pc]"+str(ch1("I don't want to. But it's not up to me.", "You can just submit and help us. Then I won't have to do anything.", "I won't be able to do worse than what life did with you."))+"[/say]")

		saynn("He spits in your direction.")

		saynn("Alright.")

		saynn("You shove him against the wall behind him. Foxy cries out as his back makes sparks. He collapses onto the floor.")

		saynn("While he is stunned, you start undressing him and putting him up on display..")

		addButton("Continue", "See what happens next", "do_put_alex_up")
	if(state == "do_put_alex_up"):
		addCharacter("alexrynard", ["naked"])
		playAnimation(StageScene.HangingDuo, "idle", {pc="alexrynard", npc="pc", bodyState={naked=true}})
		saynn("He doesn't resist as you pull off his engineer's uniform, revealing his lean body.")

		saynn("[say=alexrynard]Ugh.. screw you.[/say]")

		saynn("You throw some chains over the pipe above him before attaching the ends to his cuffs. You use them to pull him up.. higher and higher.. until he is left standing on his tippy-toes.")

		saynn("Much better. You can see him fully now. There is a scar there and there, signs of old fights. But the main reveal is of course his prosthetic spine.. a heavy piece of metal attached straight to his back. His cock is soft, tucked in its sheath. You can see the small, red tip.")

		saynn("You take out a ball gag and a blindfold.")

		saynn("[say=pc]"+str(ch1("Open your mouth please.", "Open your mouth. Now.", "Open up or I'll make you."))+"[/say]")

		saynn("He keeps his mouth shut of course. You pinch his nose, making him hold his breath. Eventually he gasps for air. That's when you shove the rubber ball in.")

		addButton("Continue", "See what happens next", "after_tieup")
	if(state == "after_tieup"):
		saynn("You secure the whole head harness around his head, making it so he can't talk normally anymore. He can only make muffled sounds. Then you put a blindfold over his eyes. Everything goes dark for him.")

		saynn("[say=alexrynard]Mmmmph.. mmph..[/say]")

		saynn("[say=pc]"+str(ch1("Calm down. It's fine.", "Stop whining. It's not that bad.", "Cry all you want. No one cares."))+"[/say]")

		saynn("He is pretty much completely helpless now. His chest rises and falls, his cock is still soft.")

		saynn("You grab some nipple clamps. They're metal, perfect for what you wanna do. You take one and put it on his left nipple. He flinches, his sensitive skin gets pinched by it. Then you put the other one on his right nipple. They make him squirm a bit.")

		saynn("Now for the fun part..")

		saynn("You grab the multimeter and turn it on. Alex's fox ears perk as they pick up on the familiar hum.")

		saynn("[say=pc]"+str(ch1("Recognize it?", "I wonder if you recognize it. Soon you will.", "What? Recognize it?"))+"[/say]")

		saynn("You can see the uncertainty eating him from the inside. He is breathing faster, pulling away at the chains.")

		saynn("Then.. you just press the probes of the multimeter to the metal clamps.")

		saynn("The shock hits him instantly. His whole body jerks, his back arching, all his muscles receiving a fake signal to tense up. You can hear his muffled cry as his nipples get stung by the electricity. He only got shocked for a split second and he is already panting.")

		saynn("[say=alexrynard]MMPH-![/say]")

		saynn("[say=pc]"+str(ch1("Interesting.", "Like that? There's more.", "Look at you. Twitching like a little bitch."))+"[/say]")

		saynn("You do it again, sending another shock through his nips. His body jerks again, a muffled scream gets blocked by the ballgag. The foxy can't see it coming, only feel it.. when it's already too late to brace. The second poke has left his nipples a little red.")

		saynn("[say=pc]"+str(ch1("It's your multimeter that I'm using. Fancy tool.", "Should I stop? Or will I do it once more? You will never know.", "Yeah, it hurts, huh? That's what you get for messing with me, you worthless."))+"[/say]")

		saynn("You pace around him a little, really taking your time. Each time you get a little closer to him, he instantly flinches now, his muscles flexing without you even shocking him. Makes you chuckle to see how quickly he learns from pain.")

		saynn("You spare the guy and put the multimeter down for now.")

		saynn("Instead.. you pull out a little metal rod.. It has a radius of only a few millimeters.. but that's plenty for what are you about to do with it. You sprinkle some water-based lube on it. The thing needs to be as clean as possible")

		saynn("Then you put your free hand on his sheath. He jerks as soon as you do that.")

		saynn("[say=pc]"+str(ch1("Relax. Just feeling you out.", "Show me that pretty cock of yours.", "I need your pathetic dick for this."))+"[/say]")

		saynn("You pull back on the sheath a bit, revealing the soft red flesh. You poke it gently with the rod.")

		saynn("[say=pc]"+str(ch1("Feel that? I wanna see how well you respond to sounding.", "Feel that? It's a sounding rod. Yeah.", "Gonna shove this thing up your cock hole."))+"[/say]")

		saynn("He instantly closes his legs and wiggles himself, his sheath going all over the place. You can't work like this.")

		saynn("[say=pc]"+str(ch1("It's this.. or the multimeter.", "Stay still or I will attach a multimeter to it. Do you want that?", "Quit it. Or the multimeter will come back."))+"[/say]")

		saynn("He still wiggles.. so you just jab the tool into his chest, sending a shock through him. The guy yelps into the gag and jerks in all directions at once, his nerve endings all activating at once.")

		saynn("[say=alexrynard]MMhhphhhHH..[/say]")

		saynn("He decides to go still for you. So nice of him.")

		saynn("You get a hold on his sheath again. You find the pointy tip of his soft canine cock.. and line the sounding rod against the little hole.")

		saynn("You start to push it in.")

		saynn("His whole body tenses. The rod is cold.. but that's not the biggest concern. It starts stretching his cock's hole.. his urethra. You feel how tight it is. Very tight. You move it back and forth inside.. slowly.. inserting it further and further each time.")

		saynn("He throws his head back and starts to whine, his fists are clenched, his toes sprawled. It burns.. clearly. Each little motion that he does makes the rod push against the sensitive walls more, stinging them.")

		saynn("[say=alexrynard]..mhhhphh.. mhh.. mhhmh..[/say]")

		saynn("You keep pushing it in. Inch by inch. As you slide it back and forth, you notice blood flowing down to his crotch.. his cock actually getting harder from this. It's poking out from the sheath more, pushing your hands away a bit.. The rod is still inside it, keeping his shaft rigid.")

		saynn("[say=pc]"+str(ch1("Look at that. You're getting hard from this. You must be liking it then.", "Look at you. Getting aroused from having your cock sounded. Cute.", "I'm fucking your cock with a rod and you're enjoying it? Pathetic."))+"[/say]")

		saynn("He shakes his head, trembling. It still very much hurts for him. This pain seems to be different from the electric shocks.. this one is constant.. persistent. One that he can't just ignore.")

		saynn("But you keep sliding the rod deeper. The other end has probably reached his bladder by now. The lube helps a lot.")

		addButton("Continue", "See what happens next", "sounding_hard")
	if(state == "sounding_hard"):
		playAnimation(StageScene.HangingDuo, "idle", {pc="alexrynard", npc="pc", bodyState={naked=true, hard=true}})
		saynn("Finally, it's all the way in, only the stopper is visible now at the end of his hard red cock.")

		saynn("He is still whining, squirming, the foreign object is keeping his urethra stretched.")

		saynn("As much fun as it might be to put the multimeter against it.. it will probably do some real damage to him. And that you wanna avoid.")

		saynn("So instead, you just keep sliding the rod inside his member, making it brush against the tight sensitive tunnel. Somehow, it gives him pleasure. You even notice his knot inflating. Interesting. His muffled whines only get louder.")

		saynn("[say=pc]"+str(ch1("You're close, aren't you?", "Go on. Show me what a mess you can make.", "Cum for me, you pathetic little toy."))+"[/say]")

		saynn("He shakes his head.")

		addButton("Continue", "See what happens next", "alex_cum")
	if(state == "alex_cum"):
		saynn("But his body doesn't care..")

		saynn("You push the rod in one more time. Deep. All the way to the stopper. His whole body locks up. His back arches hard. His cock starts to pulse, throbbing around the rod.")

		saynn("Then it happens.")

		saynn("The pressure builds and builds.. until.. the rod shoots out! It flies across the cell and clatters against the floor. Cum follows right after, spurting out in thick ropes. It all lands on the floor too.")

		saynn("The nipple clamps get ripped off by the force of his orgasm, leaving his nips looking quite irritated.")

		saynn("[say=alexrynard]MMMPHHHH-![/say]")

		saynn("His legs give out. He hangs from the chains, his full weight rests on his cuffed wrists. His cock twitches, still leaking, his urethra looking slightly bigger than normal.")

		saynn("[say=pc]"+str(ch1("Good job. Wow. That's a lot.", "You came so much, wow. Maybe you are a sadistic bitch, you know?", "What a sadistic little bitch. Good thing I dodged it."))+"[/say]")

		saynn("He doesn't say anything back. He just hangs there, limb and trembling.")

		saynn("As much fun as you had, he can't really help you like this. Once he recovers, he will probably hate you.")

		saynn("Oh well.")

		saynn("You unlock most of the bondage gear.. and take it back with you, leaving the foxy to rest.")

		addButton("Continue", "See what happens next", "endscene_takebackstuff")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "after_tieup"):
		putOn("alexrynard", "ballgag")
		putOn("alexrynard", "blindfold")

	if(_action == "endscene_takebackstuff"):
		putOff("alexrynard", "ballgag")
		putOff("alexrynard", "blindfold")
		endScene()
		return

	setState(_action)
