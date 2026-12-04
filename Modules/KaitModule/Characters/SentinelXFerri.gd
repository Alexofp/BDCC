extends Character

func _init():
	id = "sentinelxferri"
	
	npcLevel = 10
	npcBasePain = 135
	npcBaseLust = 70
	npcBaseStamina = 80
	npcRestraintStrugglePower = 2.0
	npcCharacterType = CharacterType.Generic
	
	npcLustInterests = {
		InterestTopic.TallyMarks: Interest.Loves,
		InterestTopic.Bodywritings: Interest.Loves,
		InterestTopic.Gags: Interest.Loves,
		InterestTopic.Blindfolds: Interest.Loves,
		InterestTopic.BDSMRestraints: Interest.Loves,
		InterestTopic.ButtPlugs: Interest.Loves,
		InterestTopic.VaginalPlugs: Interest.Loves,
		InterestTopic.FeminineBody: Interest.Likes,
		InterestTopic.AndroBody: Interest.Likes,
		InterestTopic.MasculineBody: Interest.KindaLikes,
		InterestTopic.ThickBody: Interest.ReallyDislikes,
		InterestTopic.AverageMassBody: Interest.Likes,
		InterestTopic.SlimBody: Interest.Likes,
		InterestTopic.ThickButt: Interest.KindaLikes,
		InterestTopic.AverageButt: Interest.ReallyLikes,
		InterestTopic.SlimButt: Interest.KindaLikes,
		InterestTopic.NoBreasts: Interest.KindaLikes,
		InterestTopic.SmallBreasts: Interest.Likes,
		InterestTopic.MediumBreasts: Interest.Loves,
		InterestTopic.BigBreasts: Interest.Likes,
		InterestTopic.LactatingBreasts: Interest.Loves,
		InterestTopic.StuffedPussy: Interest.SlightlyDislikes,
		InterestTopic.StuffedAss: Interest.SlightlyDislikes,
		InterestTopic.StuffedPussyOrAss: Interest.SlightlyDislikes,
		InterestTopic.Pregnant: Interest.Hates,
		InterestTopic.StuffedThroat: Interest.SlightlyDislikes,
		InterestTopic.CoveredInCum: Interest.Hates,
		InterestTopic.CoveredInLotsOfCum: Interest.Dislikes,
		InterestTopic.FullyNaked: Interest.Likes,
		InterestTopic.ExposedPussy: Interest.ReallyLikes,
		InterestTopic.ExposedAnus: Interest.KindaLikes,
		InterestTopic.ExposedBreasts: Interest.ReallyLikes,
		InterestTopic.ExposedCock: Interest.Likes,
		InterestTopic.ExposedPanties: Interest.KindaLikes,
		InterestTopic.ExposedBra: Interest.KindaLikes,
		InterestTopic.LooseAnus: Interest.Dislikes,
		InterestTopic.LoosePussy: Interest.Dislikes,
		InterestTopic.TightAnus: Interest.Likes,
		InterestTopic.TightPussy: Interest.Likes,
		InterestTopic.HasVaginaAndCock: Interest.Likes,
		InterestTopic.BigCock: Interest.Dislikes,
		InterestTopic.AverageCock: Interest.ReallyLikes,
		InterestTopic.SmallCock: Interest.KindaLikes,
		InterestTopic.NoCock: Interest.Likes,
	}
	
	pickedSkin="FerriSkin"
	pickedSkinRColor=Color("ff001428")
	pickedSkinGColor=Color("ff001f2a")
	pickedSkinBColor=Color("ff007bbe")
	npcSkinData={
	"hair": {"r": Color("ff001b41"),"g": Color("ff002cd0"),"b": Color("ff00a0ce"),},
	"ears": {"g": Color("ff44feff"),"b": Color("ff0539b5"),},
	"horns": {"r": Color("ff041080"),"g": Color("ff041080"),"b": Color("ff041080"),},
	}
	
func interestVerbalReaction(interest):
	if(interest == InterestTopic.TallyMarks):
		return "Stand by, counting tally marks. Result: Whore detected."
	if(interest == InterestTopic.CoveredInCum):
		return "Cum on body detected, biting disadvised."
	if(interest == InterestTopic.Pregnant):
		return "Pregnancy detected. Biting undesired."
	if(interest == InterestTopic.HasVaginaAndCock):
		return "Both genitals detected. Internal temperature rising."
	if(interest == InterestTopic.BDSMRestraints):
		return "Restraint quantity insufficient. Requires additional bondage gear."
	if(interest == InterestTopic.Gags):
		return "Gagged subject noted. Drool production acceptable."
	if(interest == InterestTopic.Blindfolds):
		return "Visual obstruction active. Weakness for biting detected."
	if(interest == InterestTopic.LactatingBreasts):
		return "Lactation state observed. Replication desire is rising."
	if(interest == InterestTopic.MediumBreasts):
		return "Optimal breast size detected. Grabby-paws protocol initiated."
	if(interest == InterestTopic.FullyNaked):
		return "Exposed skin surface confirmed. Biting opportunities detected."
	if(interest == InterestTopic.TightPussy):
		return "Tightness confirmed. Quality assessment: great puss."
		
func _getName():
	return "F3-RR1"

func getGender():
	return Gender.Female
	
func getSmallDescription() -> String:
	return "Feline-dragon hybrid drone."

func getSpecies():
	return ["feline", "dragon"]

func _getAttacks():
	return ["SentinelFerriScratch", "DroneLatexRegenAttack", "StrongBite", "TailSwipe", "trygetupattackalways"]

func getFightIntro(_battleName):
	var text = "The drone exposes her dangerous fangs and playfully growls at you. She then extends her sharp claws and teasingly licks one. Her long dragon tail swishes behind her."
	text += "\n\n"
	text += "[say=sentinelxferri]Combat initiated. Target's neck appears highly biteable.[/say]"
	text += "\n\n"
	text += "She gets into a combat stance and taunts you to come closer."
	
	return text

func getThickness() -> int:
	return 110

func getFemininity() -> int:
	return 100

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("felinehead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("ferrihair"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("lynxears"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("dragonhorns"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthroarms"))
	#giveBodypartUnlessSame(GlobalRegistry.createBodypart("vagina"))
	#giveBodypartUnlessSame(GlobalRegistry.createBodypart("anus"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("dragontail"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("digilegs"))
	var breasts = GlobalRegistry.createBodypart("humanbreasts")
	breasts.size = 7
	giveBodypartUnlessSame(breasts)

#func getLootTable(_battleName):
#	return InmateLoot.new()

func getDefaultEquipment():
	return []#["inmatecollar", "inmateuniformHighsec"]

#func getAiStrategy(_battleName):
#	var basicAI = LoseEarlyAI.new()
#	basicAI.setCharacterID(id)
#	return basicAI

func reactRestraint(restraintType, restraintAmount, isGettingForced):
	if(!isGettingForced):
		if(restraintAmount == 0):
			return RNG.pick([
				"Restraint integrity insufficient. Drone is free. Disappointment levels rising.",
				"Restraints proved to be ineffective. Dracat superiority confirmed.",
				"Restraints completely destroyed. Requesting additional supply.",
				"Insufficient restraint quantity. Attempting to request more.",
			])
		
		return RNG.pick([
			"Restraint failure detected. Increasing bratiness levels.",
			"Bondage gear ineffective. Searching for biting opportunities.",
			"Restraint broken. Replacement request pending.",
			"Restraint dismantled. Freedom level increased. Satisfaction level decreased.",
		])
	
	if(isGettingForced):
		if(restraintAmount > 2 && RNG.chance(30)):
			return RNG.pick([
				"Systems overwhelmed. Bratiness suppressed.",
				"Multiple restraints confirmed. Deploying tactical mow. Mow.",
				"Restraint count critical. Dracat.exe not responding.",
				"Alert. Restraint saturation reached. Mow levels rising.",
				"Error. Too many bindings. Mighty dracat status: compromised.",
				"Warning. Dracat contained. Bratty resistance: minimal.",
			])
		
		if(restraintType == RestraintType.Gag):
			return RNG.pick([
				"Gag detected. Biting opportunities: zero.",
				"Gag detected. Warning. Drool imminent.",
				"Gag installed. Drool output is increasing.",
				"Gag detected. Drool containment failing.",
				"Gag detected. Biting queue cancelled.",
			])
		if(restraintType == RestraintType.Muzzle):
			return RNG.pick([
				"Muzzle detected. Biting opportunities: zero.",
				"Muzzle detected. Playful biting disabled.",
				"Muzzle detected. Bite queue paused.",
			])
		if(restraintType == RestraintType.Straitjacket):
			return RNG.pick([
				"Straitjacket detected. Arm mobility: zero. Comfort level: acceptable.",
			])
	
		return RNG.pick([
			"Restraint attempt successful. Challenge accepted.",
			"Cuteness detected. Target is cute.",
			"Target cuteness level: high. Noted.",
			"Restraint detected. Brat subroutine: online.",
			"Binding detected. Dracat compliance levels going down to zero.",
			"Brat levels rising.",
			"Dracat will remember this.",
		])
	return null

func getCombatStance() -> int:
	return CombatStance.STANCE_LUST_PROUD
