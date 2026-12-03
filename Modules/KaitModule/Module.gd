extends Module

func getFlags():
	return {
		"bredByAviArena": flag(FlagType.Bool), # Did player watch Kait get bred by Avy in the arena intro scene
		"gotMetByKait": flag(FlagType.Bool), # We met Kait and got told to find her in the arena
		"talkedKaitArena": flag(FlagType.Bool), # We have talked with Kait near the arena
		"toldSaved": flag(FlagType.Bool), # The player has told Kait that they have saved her from getting bred by Avy
		"joinedTeam": flag(FlagType.Bool), # PC joined Kait's team, we have committed to the dom main route
		"needBallgag": flag(FlagType.Bool), # The next staff member that we fight will drop a ballgag
		"gotBallgag": flag(FlagType.Bool), # The staff member has dropped a ballgag for us
		"caughtRahi": flag(FlagType.Bool), # Did we catch Rahi and bring her for recruiting
		"introCompleted": flag(FlagType.Bool), # Did we recruit Rahi and got access to everything now
		"didAvyDomIntro": flag(FlagType.Bool), # Did we do the Light Domination option with Avy
		"didKaitDomIntro": flag(FlagType.Bool), # Did we do the Light Domination option with Kait
		
		"m1gotpills": flag(FlagType.Bool), # mission 1, did we receive painkillers from Avy? Not a mission flag because we only wanna receive them once
		
		"kaitApproach": flag(FlagType.Text), # What Kait will say when you approach her. Will reset after
		"avyApproach": flag(FlagType.Text), # What Avy will say when you approach her. Will reset after
		
		"gotKaitPregMaybe": flag(FlagType.Bool), # Did the player use a cum-loaded strapon while fucking Kait. Means that they could be responsible
		"kaitGaveBirths": flag(FlagType.Number), # How many times did Kait give birth
		"kaitGaveBirthsNearPC": flag(FlagType.Number), # How many times did pc help Kait
		"kaitDidCuddle": flag(FlagType.Bool), # Did we cuddle with Kait during this pregnancy. Resets when she gets prego again
		"ftphap": flag(FlagType.Bool), # First time pregnant scene happened
		"ftpembrace": flag(FlagType.Bool), # First time pregnant scene did pc embrace
	}

func _init():
	id = "KaitModule"
	author = "Rahi"
	
	scenes = [
		"res://Modules/KaitModule/Chapter0/DomCh0ArenaApproachFirst.gd",
		"res://Modules/KaitModule/Chapter0/DomCh0OfferGotApple.gd",
		"res://Modules/KaitModule/Chapter0/DomCh0OfferWonTavi.gd",
		"res://Modules/KaitModule/Chapter0/DomCh0ArenaApproach.gd",
		"res://Modules/KaitModule/Chapter0/DomCh0KaitTalkScene.gd",
	
		"res://Modules/KaitModule/Chapter1/DomCh1s1AgreeScene.gd",
		"res://Modules/KaitModule/Chapter1/DomCh1RahiRecScene.gd",
		"res://Modules/KaitModule/Chapter1/DomCh1RahiRecEnsScene.gd",
		"res://Modules/KaitModule/Hideout/KaitMissionSelectorScene.gd",
		"res://Modules/KaitModule/Hideout/MissionSimpleScene.gd",
		
		"res://Modules/KaitModule/Avy/AvyObedienceMenuScene.gd",
		"res://Modules/KaitModule/Avy/AvyObedienceLightDomScene.gd",
		"res://Modules/KaitModule/Avy/AvyObedienceOralScene.gd",
		"res://Modules/KaitModule/Avy/AvyLoveSexScene.gd",
		"res://Modules/KaitModule/Avy/AvyLoveMenuScene.gd",
		"res://Modules/KaitModule/Avy/AvyLoveOralSexScene.gd",
		"res://Modules/KaitModule/Avy/AvyDomRouteChatScene.gd",
		
		"res://Modules/KaitModule/Kait/KaitObedienceLightDomScene.gd",
		"res://Modules/KaitModule/Kait/KaitObedienceOralSexScene.gd",
		"res://Modules/KaitModule/Kait/KaitLove69Scene.gd",
		"res://Modules/KaitModule/Kait/KaitLoveFingerHerScene.gd",
		"res://Modules/KaitModule/Kait/KaitTalkScene.gd",
		
		"res://Modules/KaitModule/Announcer/AnsDomRouteChatScene.gd",
		
		"res://Modules/KaitModule/Avy/AvyObedienceProstateMilkingScene.gd",
		"res://Modules/KaitModule/Avy/AvyLovePenisPumpScene.gd",
		"res://Modules/KaitModule/Kait/KaitObedienceChokeScene.gd",
		"res://Modules/KaitModule/Kait/KaitLoveRideYouScene.gd",
		
		"res://Modules/KaitModule/Kait/Preg/KaitFirstTimePregnantScene.gd",
		"res://Modules/KaitModule/Kait/Preg/KaitPregCuddleScene.gd",
		"res://Modules/KaitModule/Kait/Preg/KaitHelpGiveBirthScene.gd",
		"res://Modules/KaitModule/Kait/Preg/KaitPregMilkPumpsScene.gd",
		"res://Modules/KaitModule/Kait/Preg/KaitPregBreastfeedOnScene.gd",
		"res://Modules/KaitModule/Kait/Preg/KaitPregMenuScene.gd",
	]
	characters = [
		"res://Modules/KaitModule/Characters/SentinelXFerri.gd",
		"res://Modules/KaitModule/Characters/SentinelXKait.gd",
		"res://Modules/KaitModule/Characters/SentinelXAvy.gd",
	]
	items = []
	events = [
		"res://Modules/KaitModule/Chapter0/KaitMeetOfferEvent.gd",
		"res://Modules/KaitModule/Hideout/EnterHideoutEvent.gd",
		"res://Modules/KaitModule/Chapter0/DomCh0KaitTalkEvent.gd",
		"res://Modules/KaitModule/Chapter1/DomCh1RahiRecEvent.gd",
		"res://Modules/KaitModule/Hideout/HideoutFunctionsEvent.gd",
		"res://Modules/KaitModule/Avy/AvyLoveObedienceEvent.gd",
		"res://Modules/KaitModule/Kait/Preg/KaitFirstTimePregnantEvent.gd",
	]
	quests = [
		"res://Modules/KaitModule/Chapter0/DomRouteIntroQuest.gd",
	]
	worldEdits = [
		"res://Modules/KaitModule/Chapter0/KaitWorldEdit.gd",
	]

func resetFlagsOnNewDay():
	pass

func hasHideoutAccess() -> bool:
	if(!getFlag("KaitModule.introCompleted")):
		return false
	return true

func resetMainRoute():
	resetAllFlagsWithExceptions({
		
	})
	GM.main.MS.resetMainRoute()
	GM.main.RCS.resetMainRoute()
