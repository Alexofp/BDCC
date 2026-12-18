extends RecruitTalkSceneBase

func _init():
	sceneID = "AlexRynardRecTalk"

func _reactInit():
	allTopics = [
	[0],
	[1],
	[2],
	[3, 4, 5, 6, 7, 8],
	[9],
	]

func _run():
	if(state == ""):
		addCharacter("alexrynard")
		playAnimation(StageScene.Duo, "stand", {npc="alexrynard", npcAction="sit"})
		saynn("You enter the cell. Alex is standing against one of the walls, his wrists still cuffed behind him. His eyes are fixed on the floor, ignoring your presence.")

		saynn("There is a chair in the corner. You take a seat.")

		saynn("[say=pc]Gonna ask you some random things.[/say]")

		saynn("Alex shrugs.")

		saynn("[say=alexrynard]Alright.[/say]")

		addButton("Continue", "See what happens next", "ask_next")
	if(state == "0"):
		saynn("You're a bit angry after what he did to your friends.")

		saynn("[say=pc]Why shouldn't I just grab you by the hair and smash you against the wall?[/say]")

		saynn("[say=alexrynard]I guess you can. Wouldn't accomplish much.[/say]")

		saynn("[say=pc]It'd hurt.[/say]")

		saynn("[say=alexrynard]Yeah. One extra pain wouldn't change much.[/say]")

		addRecButtons()
	if(state == "1"):
		saynn("[say=pc]You ran from us.[/say]")

		saynn("[say=alexrynard]You were running after me.[/say]")

		saynn("[say=pc]You hurt Rahi. The brown kitty. With your battery stunt.[/say]")

		saynn("[say=alexrynard]I didn't mean to. I'm sorry for that.[/say]")

		saynn("[say=pc]You're sorry? Are you also sorry for the trick that your latex guard bot did to us?[/say]")

		saynn("[say=alexrynard]That one you kinda deserve. In my opinion. For what you did to our break room.[/say]")

		saynn("[say=pc]Well, I won. Your bot is trash.[/say]")

		saynn("[say=alexrynard]Didn't get enough funding to finish it. In that state, it was as good as trash anyway. Still put up a fight though.[/say]")

		addRecButtons()
	if(state == "2"):
		saynn("[say=pc]You made the collars that we're wearing.[/say]")

		saynn("[say=alexrynard]I improved the existing ones. But sure.[/say]")

		saynn("[say=pc]I'm offering you a way out. If you disable them, we can just let you go.[/say]")

		saynn("[say=alexrynard]You won't let me go. Don't hold me for a stupid guy.[/say]")

		saynn("[say=pc]Maybe. But then you can avoid the bad things that are about to happen to you.[/say]")

		saynn("[say=alexrynard]You're being a good cop now, huh? But also threatening me at the same time. Cool.[/say]")

		saynn("[say=pc]I'm giving you options.[/say]")

		saynn("[say=alexrynard]You're trying to force me. Listen. I can help you. I can't disable the collars. But I can help you. I understand what you're trying to do. Maybe I even share some of your beliefs. But you will have to trust me.[/say]")

		saynn("[say=pc]Okay. Let's say I trust you.[/say]")

		saynn("[say=alexrynard]Unlock the cuffs and let me out then. That's how you show trust.[/say]")

		saynn("[say=pc]Hah. How about no? Remember what you did?[/say]")

		saynn("[say=alexrynard]We did things to each other. I can let go if you can. Trust has to work both ways. You trust me, I trust you.[/say]")

		saynn("[say=pc]You said you can't even disable the collars. Why would I trust you?[/say]")

		saynn("[say=alexrynard]You don't have to. But then I won't help you.[/say]")

		saynn("[say=pc]You're holding me for a stupid guy.[/say]")

		saynn("[say=alexrynard]I'm offering you a way out.[/say]")

		addRecButtons()
	if(state == "3"):
		saynn("[say=pc]All foxes are bottoms. And you're a fox.[/say]")

		saynn("[say=alexrynard]Really? You're really pulling out that stereotype on me? It's a stupid one.[/say]")

		saynn("[say=pc]Not confirming, not denying. Got it.[/say]")

		saynn("[say=alexrynard]Oh, screw you.[/say]")

		saynn("[say=pc]Yep.[/say]")

		saynn("[say=alexrynard]I'm just not eternally lusty like everyone else here.[/say]")

		saynn("[say=pc]Changing the subject.[/say]")

		saynn("[say=alexrynard]I'm very much a dominant.[/say]")

		saynn("[say=pc]Uncorrelated.[/say]")

		saynn("[say=alexrynard]I can't win, got it.[/say]")

		saynn("[say=pc]Fast learner.[/say]")

		addRecButtons()
	if(state == "4"):
		saynn("[say=pc]Are you into pleasure denial?[/say]")

		saynn("[say=alexrynard]What kind of question is that?[/say]")

		saynn("[say=pc]I'm curious about your kinks.[/say]")

		saynn("[say=alexrynard]So you can abuse them? I don't see a reason to answer.[/say]")

		saynn("[say=pc]If you don't give me a reason to abuse you, I won't.[/say]")

		saynn("[say=alexrynard]If it's consensual and discussed beforehand, most things can be hot. That's my answer.[/say]")

		saynn("[say=pc]So? Do you consent to pleasure denial?[/say]")

		saynn("[say=alexrynard]Must be a person I can trust. Must start off simple.[/say]")

		saynn("[say=pc]You have too many conditions, fox.[/say]")

		saynn("[say=alexrynard]That's why I don't fit here. Got too many brain wrinkles in the wrong spots.[/say]")

		addRecButtons()
	if(state == "5"):
		saynn("[say=pc]How do you feel about the cuffs?[/say]")

		saynn("[say=alexrynard]Wish they weren't there.[/say]")

		saynn("[say=pc]How would you feel if I'd add more bondage gear on you.[/say]")

		saynn("[say=alexrynard]I'd have more wishes then.[/say]")

		saynn("[say=pc]You hate bondage? I found a bunch of gear in your things.[/say]")

		saynn("[say=alexrynard]I don't hate it. I hate how it's used here. To force others to do what they don't want to do.[/say]")

		saynn("[say=pc]I'm not uncuffing you.[/say]")

		saynn("[say=alexrynard]That's not what I meant. Not exactly I guess.[/say]")

		saynn("[say=pc]Do you hate me?[/say]")

		saynn("[say=alexrynard]Don't think so.[/say]")

		saynn("[say=pc]Don't think so?[/say]")

		saynn("[say=alexrynard]I might dislike some of the actions that you did. But overall.. I hate myself more.[/say]")

		saynn("[say=pc]I'm not going there with you.[/say]")

		saynn("[say=alexrynard]I'm fine with going alone. Just open the door.[/say]")

		saynn("[say=pc]Good try. But no.[/say]")

		saynn("[say=alexrynard]I have another new wish then.[/say]")

		addRecButtons()
	if(state == "6"):
		saynn("[say=pc]Do you like breathing air?[/say]")

		saynn("[say=alexrynard]..what?[/say]")

		saynn("[say=pc]You heard me.[/say]")

		saynn("[say=alexrynard]Right. I hate it, of course. With a passion.[/say]")

		saynn("[say=pc]So you enjoy it more when you're not breathing?[/say]")

		saynn("[say=alexrynard]If you're gonna choke me, at least don't kill me. And no, I very much enjoy breathing.[/say]")

		saynn("[say=pc]Is your life really worth anything?[/say]")

		saynn("[say=alexrynard]I'd like to think that it is.[/say]")

		addRecButtons()
	if(state == "7"):
		saynn("[say=pc]You're nothing but our slave right now. How does that feel?[/say]")

		saynn("[say=alexrynard]I'm not a person that craves control over others. But I do like being able to just do what I wanna do.[/say]")

		saynn("[say=pc]And we came and screwed with that?[/say]")

		saynn("[say=alexrynard]Sure. I hate that. Even if you have a reason. All of you.[/say]")

		saynn("[say=pc]What do you think our reason is?[/say]")

		saynn("[say=alexrynard]Most people just give up. Learn to extract the most out of what they have. But you're not afraid of risking it. High risk usually leads to high reward. Not always.[/say]")

		saynn("[say=pc]You're one of the people who don't wanna risk it then. Did you give up?[/say]")

		saynn("[say=alexrynard]A long time ago. I tried a few times. Now I just wanna be left alone.[/say]")

		saynn("[say=pc]The world doesn't work like that. You're gonna be left alone only when you're dead.[/say]")

		saynn("[say=alexrynard]I know.[/say]")

		addRecButtons()
	if(state == "8"):
		saynn("[say=pc]If I ask you kindly, will you help us?[/say]")

		saynn("[say=alexrynard]Maybe. I might be able to help you. But it means the end for my comfort zone.[/say]")

		saynn("[say=pc]You're saying that this cell isn't comfortable enough for you?[/say]")

		saynn("[say=alexrynard]Get me my workbench. That would be enough for me.[/say]")

		saynn("[say=pc]You're asking for too much.[/say]")

		saynn("[say=alexrynard]Be kind to me and I will be kind to you. You've been asking a lot from me too.[/say]")

		addRecButtons()
	if(state == "9"):
		saynn("[say=pc]One last chance, fox. Disable the collars.[/say]")

		saynn("[say=alexrynard]Can't.[/say]")

		saynn("[say=pc]You made them. You're the only one who can.[/say]")

		saynn("[say=alexrynard]No.[/say]")

		saynn("[say=pc]What am I supposed to do then? You're leaving me no choice.[/say]")

		saynn("[say=alexrynard]Who is the slave here then?[/say]")

		saynn("A few seconds of total silence.")

		saynn("[say=pc]There is a high chance that I'm gonna hurt you.[/say]")

		saynn("[say=alexrynard]Just avoid the spine. It might short-circuit and kill you.[/say]")

		saynn("[say=pc]You're not in a position to threaten me.[/say]")

		saynn("[say=alexrynard]Why would I threaten you? You probably have your mind set already. Do whatever it is that you wanna do.[/say]")

		saynn("And with that, it was time to do something.")

		addRecButtons()

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return

	if(_action == "ask_next"):
		do_ask_next()
		return

	setState(_action)
