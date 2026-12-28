extends SceneBase

func _init():
	sceneID = "DomM7s1Intro"

func _run():
	if(state == ""):
		playAnimation(StageScene.Duo, "stand", {npc="kait"})
		addCharacter("kait")
		saynn("You're standing near the mission board. Kait is near, she is staring at all the arrows and names on it.")

		saynn("[say=kait]Okay.. okay. We have their main engi. This is going great.[/say]")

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

		saynn("[say=kait]So I was right to be skeptical.[/say]")

		saynn("[say=avy]Bitch. You're a fellow fox, you were supposed to cover for me. Can't rely on anyone here.[/say]")

		saynn("[say=kait]No honour among foxes.[/say]")

		saynn("[say=avy]You think cats are any better? You're all sluts![/say]")

		saynn("[say=pc]Let's just listen to the guy. Alex?[/say]")

		saynn("[say=alexrynard]Right. Gonna make things straight. I can't disable the collars. Can't unlock them. Can't break them. Can't cut through them. And can't hack them. I made them when I had the resources and tools that I no longer possess.[/say]")

		saynn("[say=avy]The fuck can you do then?[/say]")

		saynn("[say=alexrynard]All collars are communicating using Bluespace. It's hard to explain.. Think of it as.. radio waves.. but they actually travel through a different dimension. Instantly.[/say]")

		saynn("[say=kait]Holy fuck, I was right! Everything runs through Bluespace! I was just making a guess before. But holy shit, it actually does![/say]")

		saynn("Kait gets super excited.")

		saynn("[say=kait]Can we.. teleport?! We totally can, yeah?! You can transmit signals and energy through it.. But I also heard that you can transmit matter too! Can you turn our collars into little teleporters?! Do it, we can test it on Avy first! It's fine if we accidentally send her into deep outer space.[/say]")

		saynn("[say=avy]Really?[/say]")

		saynn("Alex looks at the snow leopard with his concerned eyes.")

		saynn("[say=pc]Don't mind her.[/say]")

		saynn("[say=avy]Okay, dude. What can we do with that Gluespace?[/say]")

		saynn("[say=alexrynard]Not much, the tech is too complicated. But there is something we can try. All collars talk with a single bluespace transmitter. I've made a device that can.. disable that transmitter.[/say]")

		saynn("[say=kait]And what will that do?[/say]")

		saynn("[say=alexrynard]It will cause chaos across the whole prison. Collars will stay locked. But they won't be able to shock you. Until they find the device and remove it.[/say]")

		saynn("[say=kait]EMP of sorts. I guess that's useful. How can we know if it's gonna work? If we enable it now, it will just make them aware of it. This will ruin any plans.[/say]")

		saynn("[say=alexrynard]Yeah, we're only gonna install it now. You will have to trust me that it will work. I need a single person to come along with me.[/say]")

		saynn("[say=avy]Wait the fuck up. You sound shady as fuck now.[/say]")

		saynn("[say=kait]Yeah, either all of us are going or none of us do.[/say]")

		saynn("[say=alexrynard]Can't draw too much attention. Again, you will HAVE to trust me. I can only realistically get a single inmate inside the engineering bay.[/say]")

		saynn("[say=kait]How do we know that this isn't a trap?[/say]")

		saynn("[say=alexrynard]You don't.[/say]")

		saynn("[say=kait]Ain't happening then.[/say]")

		saynn("[say=pc]Kait. I think we have to do it.[/say]")

		saynn("[say=kait]I don't trust a staffer.[/say]")

		saynn("[say=avy]Same.[/say]")

		saynn("[say=pc]I will do it myself then.[/say]")

		saynn("[say=kait]Really?[/say]")

		saynn("[say=pc]Risk is something we must be willing to take.[/say]")

		saynn("[say=kait]I thought the same way. And then I got put into a fucking straitjacket! I don't trust his sly face. He is clearly scheming something. Fucker is smart.[/say]")

		saynn("It gets silent for a while. Kait just exhales loudly from her nostrils. You don't say anything. There is not much to say, she might actually be right.")

		saynn("[say=kait]Fine. Me and Avy will be waiting by the exit then. Don't you dare pull anything on us, fox.[/say]")

		saynn("[say=pc]Why are you helping us anyway?[/say]")

		saynn("[say=alexrynard]You leave nothing but destruction behind you. Your little gang breaks everything that it touches.[/say]")

		saynn("[say=pc]A little rude.[/say]")

		saynn("[say=alexrynard]You capture and torture people.. You blew up multiple sections of the prison.[/say]")

		saynn("[say=pc]You and Eliza were asking for it.[/say]")

		saynn("[say=alexrynard]But perhaps.. sometimes that's what you need to do. Maybe sometimes you need to stop building upon a foundation that's deeply flawed.[/say]")

		saynn("[say=pc]We're not builders, Alex. We just wanna get away from here.[/say]")

		saynn("[say=alexrynard]I know. Just don't destroy the whole prison.[/say]")

		saynn("[say=pc]Can't promise you that. Didn't you say the foundations were flawed?[/say]")

		saynn("[say=alexrynard]Yeah. You understand me now.[/say]")


func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	setState(_action)
