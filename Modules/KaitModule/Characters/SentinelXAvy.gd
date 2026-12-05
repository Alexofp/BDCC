extends Character

func _init():
	id = "sentinelxavy"
	
	pickedSkin="CyberneticSkin"
	pickedSkinRColor=Color("ff151515")
	pickedSkinGColor=Color("ff660000")
	pickedSkinBColor=Color("ffc80000")
	npcSkinData={
	"head": {"skin": "AngledSkin",},
	"hair": {"skin": "longhairindustrial","r": Color("ff161616"),"g": Color("ffff0000"),"b": Color("ff560000"),},
	"ears": {"g": Color("ff890000"),"b": Color("fff00000"),},
	"body": {"skin": "CrystalineSkin",},
	"breasts": {"skin": "FurGirl","g": Color("ffe00505"),"b": Color("ff800000"),},
	"penis": {"skin": "scarredcanine","g": Color("ffff0000"),"b": Color("ff8b0000"),},
	}
	
	npcLevel = 15
	npcBasePain = 140
	npcBaseLust = 100
	npcBaseStamina = 120
	npcRestraintStrugglePower = 2.0
	npcCharacterType = CharacterType.Generic
	
	npcPersonality = {
		PersonalityStat.Brat: 1.0,
		PersonalityStat.Mean: 1.0,
		PersonalityStat.Subby: -1.0,
		PersonalityStat.Impatient: -0.3,
		PersonalityStat.Naive: -0.5,
		PersonalityStat.Coward: 0.5,
	}
	npcFetishes = {
		Fetish.AnalSexReceiving : FetishInterest.Hates,
		Fetish.AnalSexGiving : FetishInterest.Loves,
		Fetish.VaginalSexGiving : FetishInterest.Loves,
		Fetish.OralSexReceiving : FetishInterest.Loves,
		Fetish.OralSexGiving : FetishInterest.Hates,
		Fetish.Sadism : FetishInterest.Loves,
		Fetish.Masochism : FetishInterest.Hates,
		Fetish.UnconsciousSex : FetishInterest.Loves,
		Fetish.Breeding : FetishInterest.Loves,
		Fetish.Bondage : FetishInterest.Dislikes,
		Fetish.Condoms : FetishInterest.Hates,
		Fetish.DrugUse : FetishInterest.Loves,
		Fetish.Exhibitionism : FetishInterest.Likes,
	}
	
	npcLustInterests = {
		InterestTopic.TallyMarks: Interest.Loves,
		InterestTopic.Bodywritings: Interest.Loves,
		InterestTopic.Gags: Interest.Likes,
		InterestTopic.Blindfolds: Interest.Likes,
		InterestTopic.BDSMRestraints: Interest.ReallyLikes,
		InterestTopic.ButtPlugs: Interest.Likes,
		InterestTopic.VaginalPlugs: Interest.Likes,
		InterestTopic.FeminineBody: Interest.ReallyLikes,
		InterestTopic.AndroBody: Interest.KindaLikes,
		InterestTopic.MasculineBody: Interest.Dislikes,
		InterestTopic.ThickBody: Interest.KindaLikes,
		InterestTopic.AverageMassBody: Interest.ReallyLikes,
		InterestTopic.SlimBody: Interest.Loves,
		InterestTopic.ThickButt: Interest.SlightlyDislikes,
		InterestTopic.AverageButt: Interest.SlightlyDislikes,
		InterestTopic.SlimButt: Interest.ReallyLikes,
		InterestTopic.NoBreasts: Interest.KindaLikes,
		InterestTopic.SmallBreasts: Interest.Likes,
		InterestTopic.MediumBreasts: Interest.KindaLikes,
		InterestTopic.BigBreasts: Interest.KindaLikes,
		InterestTopic.LactatingBreasts: Interest.Likes,
		InterestTopic.StuffedPussy: Interest.KindaLikes,
		InterestTopic.StuffedAss: Interest.ReallyLikes,
		InterestTopic.StuffedPussyOrAss: Interest.Likes,
		InterestTopic.StuffedThroat: Interest.Loves,
		InterestTopic.CoveredInCum: Interest.ReallyLikes,
		InterestTopic.CoveredInLotsOfCum: Interest.Loves,
		InterestTopic.FullyNaked: Interest.Likes,
		InterestTopic.ExposedPussy: Interest.KindaLikes,
		InterestTopic.ExposedAnus: Interest.ReallyLikes,
		InterestTopic.ExposedBreasts: Interest.Likes,
		InterestTopic.ExposedCock: Interest.ReallyDislikes,
		InterestTopic.ExposedPanties: Interest.Hates,
		InterestTopic.ExposedBra: Interest.Dislikes,
		InterestTopic.LooseAnus: Interest.Hates,
		InterestTopic.LoosePussy: Interest.Hates,
		InterestTopic.TightAnus: Interest.Likes,
		InterestTopic.TightPussy: Interest.Likes,
		InterestTopic.NoVagina: Interest.KindaLikes,
		InterestTopic.HasVaginaOnly: Interest.KindaLikes,
		InterestTopic.HasVaginaAndCock: Interest.Likes,
		InterestTopic.BigCock: Interest.Hates,
		InterestTopic.AverageCock: Interest.Dislikes,
		InterestTopic.SmallCock: Interest.Likes,
		InterestTopic.NoCock: Interest.KindaLikes,
		InterestTopic.HasCockOnly: Interest.KindaLikes,
		InterestTopic.Pregnant: Interest.Loves,
	}
	
func interestVerbalReaction(interest):
	if(interest == InterestTopic.HasVaginaAndCock):
		return "Dual genital configuration confirmed. Optimal for exploitation."
	if(interest == InterestTopic.ExposedPanties):
		return "Panties detected. Removal mandatory. Compliance advised."
	if(interest == InterestTopic.TallyMarks):
		return "Tally marks identified. Previous usage logged. Reclassifying target as a free-use slut."
	if(interest == InterestTopic.Bodywritings):
		return "Bodymarkings detected. Generating ideas for additional ones."
	if(interest == InterestTopic.BigCock):
		return "Excessive penis length detected. Suppressing envy."
	if(interest == InterestTopic.LoosePussy):
		return "Vaginal structural integrity compromised. Utility diminished."
	if(interest == InterestTopic.LooseAnus):
		return "Anal structural integrity compromised. Utility diminished."
	if(interest == InterestTopic.StuffedThroat):
		return "Oral leakage confirmed."
	if(interest == InterestTopic.CoveredInLotsOfCum):
		return "Excessive amounts of bodily fluids detected. Tagging as a semen receptacle."
	if(interest == InterestTopic.SlimBody):
		return "Low-mass build confirmed. Suspension during use is possible."
	if(interest == InterestTopic.Pregnant):
		return "Pregnant state detected. Prior insemination logged."
	if(interest == InterestTopic.ExposedCock):
		return "Exposed penis identified. Ignoring."
	
	
func _getName():
	return "4-V1"

func getGender():
	return Gender.Androgynous
	
func getPronounGender():
	return Gender.Female
	
func getSmallDescription() -> String:
	return "Fox drone."

func getSpecies():
	return ["canine"]
	
func _getAttacks():
	return ["biteattack", "SentinelAvyCharge", "DroneHypnoTaunt", "DroneLatexRegenAttack", "trygetupattackalways", "DroneDestroyRestraintsAttack"]

func getFightIntro(_battleName):
	var mes:String = "The drone clenches its fists and prepares for a fight."
	mes += "\n\n"
	mes += "[say=sentinelxavy]Rioter detected. Estimated punishment: forced insemination. Resistance is encouraged.[/say]"
	return mes

func getThickness() -> int:
	return 85

func getFemininity() -> int:
	return 50

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthroarms"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anus"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("digilegs"))
	var breasts = GlobalRegistry.createBodypart("humanbreasts")
	breasts.size = 5
	giveBodypartUnlessSame(breasts)
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("foxhead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("longhair"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("canineears"))
	var penis = GlobalRegistry.createBodypart("caninepenis")
	penis.lengthCM = 25
	penis.ballsScale = 1
	giveBodypartUnlessSame(penis)
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("caninetail"))

#func getLootTable(_battleName):
#	return InmateLoot.new()

func getDefaultEquipment():
	return []#["inmatecollar", "inmateuniformHighsec"]

func getCombatStance() -> int:
	return CombatStance.STANCE_LUST_BRAVE

func reactRestraint(restraintType, restraintAmount, isGettingForced):
	if(!isGettingForced):
		if(restraintAmount == 0):
			return RNG.pick([
				"Restraint integrity lowered to zero. Combat systems restored. Resuming aggression.",
				"Restraints neutralized. Drone is free. Target will be fucked.",
				"Bindings disabled. Dominance protocols are online.",
				"Restraint failure confirmed. Proceeding to punish.",
			])
		
		return RNG.pick([
			"Restraint destroyed. Aggression rising.",
			"Binding removed. Searching area for optimal breeding spots.",
			"Restraint broken. Deploying tactical laugh. Ha. Ha. Ha.",
			"Bindings dismantled. Arousal level rising.",
		])
	
	if(isGettingForced):
		if(restraintAmount > 2 && RNG.chance(30)):
			return RNG.pick([
				"Systems overwhelmed. Humiliation levels are rising.",
				"Multiple restraints confirmed. Combat efficiency heavily reduced. Arousal levels are critically high.",
				"Restraint count critical. Preparing frame for sexual intercource.",
				"Alert. Restraint saturation reached. Wetness increased.",
				"Error. Too many bindings. Slutiness is increasing.",
				"Warning. Fox contained. Resistance levels: minimal.",
			])
		
		if(restraintType == RestraintType.Gag):
			return RNG.pick([
				"Gag detected. Dirty talk module disabled.",
				"Gag detected. Fox noises disabled.",
				"Gag installed. Deploying tactical glare.",
				"Gag detected. Humiliation attacks are no longer efficient.",
				"Gag detected. Attempting to bite through.",
			])
		if(restraintType == RestraintType.Muzzle):
			return RNG.pick([
				"Muzzle detected. Biting disabled.",
				"Muzzle detected. Condom supply queued up for destruction.",
				"Muzzle detected. Target will be fucked for this.",
			])
		if(restraintType == RestraintType.Straitjacket):
			return RNG.pick([
				"Straitjacket detected. Rage levels increasing rapidly.",
			])
	
		return RNG.pick([
			"Restraint attempt successful. Target will be impregnated for this.",
			"Binding detected. Increasing the intensity of future punishment.",
			"Restraint detected. Desire to use the target is increasing.",
			"Restraint detected. Anger increasing.",
			"Binding detected. Domination levels going down.",
			"Escalating violence levels.",
			"Drone will remember this.",
		])
	return null
