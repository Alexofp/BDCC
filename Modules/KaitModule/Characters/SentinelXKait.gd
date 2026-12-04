extends Character

func _init():
	id = "sentinelxkait"
	#npcHasMenstrualCycle = true
	
	pickedSkin="LynxSkin"
	pickedSkinRColor=Color("ff020126")
	pickedSkinGColor=Color("ff002c60")
	pickedSkinBColor=Color("ff46b0ee")
	npcSkinData={
	"hair": {"r": Color("ff00487d"),"g": Color("ff0051ae"),"b": Color("ff00caff"),},
	"ears": {"b": Color("ff00d3ff"),},
	"tail": {"skin": "LuxeSkin",},
	}
	
	npcLevel = 15
	npcBasePain = 80
	npcBaseLust = 155
	npcBaseStamina = 300
	npcRestraintStrugglePower = 0.5
	npcCharacterType = CharacterType.Generic
	npcLustInterests = {
		InterestTopic.TallyMarks: Interest.Dislikes,
		InterestTopic.Bodywritings: Interest.Dislikes,
		InterestTopic.Gags: Interest.Dislikes,
		InterestTopic.Blindfolds: Interest.Dislikes,
		InterestTopic.BDSMRestraints: Interest.Dislikes,
		InterestTopic.ButtPlugs: Interest.KindaLikes,
		InterestTopic.VaginalPlugs: Interest.KindaLikes,
		InterestTopic.FeminineBody: Interest.Likes,
		InterestTopic.AndroBody: Interest.SlightlyDislikes,
		InterestTopic.MasculineBody: Interest.ReallyLikes,
		InterestTopic.ThickBody: Interest.Likes,
		InterestTopic.AverageMassBody: Interest.ReallyLikes,
		InterestTopic.SlimBody: Interest.Likes,
		InterestTopic.ThickButt: Interest.Dislikes,
		InterestTopic.AverageButt: Interest.ReallyLikes,
		InterestTopic.SlimButt: Interest.KindaLikes,
		InterestTopic.NoBreasts: Interest.Likes,
		InterestTopic.SmallBreasts: Interest.Loves,
		InterestTopic.MediumBreasts: Interest.Likes,
		InterestTopic.BigBreasts: Interest.Hates,
		InterestTopic.LactatingBreasts: Interest.Hates,
		InterestTopic.StuffedPussy: Interest.Dislikes,
		InterestTopic.StuffedAss: Interest.Dislikes,
		InterestTopic.StuffedPussyOrAss: Interest.Dislikes,
		InterestTopic.Pregnant: Interest.Hates,
		InterestTopic.StuffedThroat: Interest.Dislikes,
		InterestTopic.CoveredInCum: Interest.Dislikes,
		InterestTopic.CoveredInLotsOfCum: Interest.Dislikes,
		InterestTopic.FullyNaked: Interest.Loves,
		InterestTopic.ExposedPussy: Interest.Likes,
		InterestTopic.ExposedAnus: Interest.Likes,
		InterestTopic.ExposedBreasts: Interest.Loves,
		InterestTopic.ExposedCock: Interest.Loves,
		InterestTopic.ExposedPanties: Interest.ReallyLikes,
		InterestTopic.ExposedBra: Interest.KindaLikes,
		InterestTopic.LooseAnus: Interest.Dislikes,
		InterestTopic.LoosePussy: Interest.Dislikes,
		InterestTopic.TightAnus: Interest.ReallyLikes,
		InterestTopic.TightPussy: Interest.ReallyLikes,
		InterestTopic.NoVagina: Interest.ReallyLikes,
		InterestTopic.HasVaginaOnly: Interest.ReallyLikes,
		InterestTopic.HasVaginaAndCock: Interest.Hates,
		InterestTopic.BigCock: Interest.ReallyLikes,
		InterestTopic.AverageCock: Interest.Likes,
		InterestTopic.SmallCock: Interest.ReallyDislikes,
		InterestTopic.HasCockOnly: Interest.Likes,
	}
	
func interestVerbalReaction(interest):
	if(interest == InterestTopic.HasVaginaAndCock):
		return "Hermaphrodite detected. Displeasure noted."
	if(interest == InterestTopic.ExposedBreasts):
		return "Breasts observed. Adequate."
	if(interest == InterestTopic.LoosePussy):
		return "Vaginal looseness confirmed. Structural integrity: compromised."
	if(interest == InterestTopic.LooseAnus):
		return "Anal looseness confirmed. Structural integrity: compromised."
	if(interest == InterestTopic.BigBreasts):
		return "Excessive breast size detected."
	if(interest == InterestTopic.LactatingBreasts):
		return "Lactation detected. Reclassifying target as a cow."
	if(interest == InterestTopic.ExposedCock):
		return "Phallus detected. Size: acceptable."
	if(interest == InterestTopic.FullyNaked):
		return "Full nudity confirmed. No shame detected. Envy levels rising."
	if(interest == InterestTopic.Pregnant):
		return "Pregnancy detected. Removing belly from the list of possible targets."
	if(interest == InterestTopic.MasculineBody):
		return "Masculine physique confirmed. Lust levels increasing."
	if(interest == InterestTopic.SmallCock):
		return "Penis not detected. Size too small."
	
func _getName():
	return "r-K8"

func getGender():
	return Gender.Female
	
func getSmallDescription() -> String:
	return "Snow leopard drone."

func getSpecies():
	return ["feline"]

func _getAttacks():
	return ["SentinelKaitKick", "NpcScratch", "DroneHypnoTaunt", "SentinelKaitKickGetUp", "DroneLatexRegenAttack", "trygetupattackalways"]

func getFightIntro(_battleName):
	var mes:String = "The drone stretches and prepares for a fight."
	mes += "\n\n"
	mes += "[say=sentinelxkait]Diagnostic completed. All systems operational. Preparing to kick ass.[/say]"
	return mes

func getThickness() -> int:
	return 70

func getFemininity() -> int:
	return 100

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("felinehead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("overeyehair2"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("felineears2"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthroarms"))
	var breasts = GlobalRegistry.createBodypart("humanbreasts")
	breasts.size = 4
	giveBodypartUnlessSame(breasts)
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("vagina"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anus"))
	var tail = GlobalRegistry.createBodypart("felinetail")
	tail.tailScale = 1.2
	giveBodypartUnlessSame(tail)
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("digilegs"))

func getDefaultEquipment():
	return []#["inmatecollar", "inmateuniformSexDeviant"]

#func getLootTable(_battleName):
#	return InmateLoot.new()

func getCombatStance() -> int:
	return CombatStance.STANCE_LUST_SLY

func reactRestraint(restraintType, restraintAmount, isGettingForced):
	if(!isGettingForced):
		if(restraintAmount == 0):
			return RNG.pick([
				"Restraint integrity reduced to zero. Combat readiness is restored.",
				"Restraints ineffective. Drone is free. Ass-kicking protocols: online.",
				"Restraints destroyed. Approaching the target.",
				"Restraints unlocked. Resuming combat.",
			])
		
		return RNG.pick([
			"Restraint destroyed. Aggression levels rising.",
			"Restraint unlocked. Searching for combat opportunities.",
			"Restraint broken. Satisfaction levels rising.",
			"Restraint dismantled. Freedom level increased.",
		])
	
	if(isGettingForced):
		if(restraintAmount > 2 && RNG.chance(30)):
			return RNG.pick([
				"Systems overwhelmed. Combat systems suppressed.",
				"Multiple restraints confirmed. Combat efficiency is heavily reduced.",
				"Restraint count critical. Systems overwhelmed.",
				"Alert. Restraint saturation reached. Submission levels rising.",
				"Error. Too many bindings. Submission levels are increasing.",
				"Warning. Snep contained. Resistance levels: minimal.",
			])
		
		if(restraintType == RestraintType.Gag):
			return RNG.pick([
				"Gag detected. Muffled threats issued.",
				"Gag detected. Warning. Drool imminent.",
				"Gag installed. Drool output is increasing.",
				"Gag detected. Drool containment failing.",
				"Gag detected. Adapting to new constraints.",
			])
		if(restraintType == RestraintType.Muzzle):
			return RNG.pick([
				"Muzzle detected. Biting disabled.",
				"Muzzle detected. Combat bite disabled.",
				"Muzzle detected. Target will regret this.",
			])
		if(restraintType == RestraintType.Straitjacket):
			return RNG.pick([
				"Straitjacket detected. Attempting to adjust combat strategy to account for it.",
			])
	
		return RNG.pick([
			"Restraint attempt successful. Target will regret this.",
			"Binding detected. Satisfaction levels going down.",
			"Restraint detected. Desire to kick target's ass is increasing.",
			"Restraint detected. Brat subroutine: suppressed.",
			"Binding detected. Submission levels increasing.",
			"Submission levels rising.",
			"Drone will remember this.",
		])
	return null
