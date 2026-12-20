extends RecruitBase

func _init():
	id = "AlexRynard"
	charID = "alexrynard"
	difficulty = RecruitDifficulty.Medium
	talkScene = id+"RecTalk"
	nextStoryScene = "DomM6s3AfterRecruit"
	choices = [
		{
			id = "tone",
			name = "Tone",
			desc = "What tone do you want to use while speaking with Alex",
			options = [
				["kind", "Kind", "Be kind to Alex", RecruitChoiceResult.Green],
				["strict", "Strict", "Be strict and dominant with Alex", RecruitChoiceResult.Yellow],
				["degrade", "Degrading", "Degrade Alex", RecruitChoiceResult.Red],
			],
		},
		{
			id = "main",
			name = "Main action",
			desc = "What should the main action be",
			options = [
				["sex", "Sex", "Fuck Alex or ride him!", RecruitChoiceResult.Yellow],
				["cuddling", "Cuddling", "Just cuddle with Alex instead of doing anything else", RecruitChoiceResult.Green],
				["pain", "Pain-play", "Make it hurt!", RecruitChoiceResult.Red],
			],
		},
		{
			id = "special",
			name = "Special kink",
			desc = "What special kink do you wanna incorporate",
			options = [
				["choke", "Choking", "Choke Alex during it", RecruitChoiceResult.Red],
				["bondage", "Heavy Bondage", "Make Alex as helpless as possible", RecruitChoiceResult.Yellow],
				["chastity", "Chastity", "Make Alex wear a chastity cage during it", RecruitChoiceResult.Green],
			],
		},
	]

func getExtraChoices(_choices:Array, _extrasRaw:Dictionary) -> Array:
	var _isRideSex:bool = (int(_extrasRaw.get("sexType", -1)) == 1)
	
	var result:Array = []
	if(_choices[1] == "sex"):
		if((!_isRideSex && !GM.pc.hasReachablePenis()) || (_isRideSex && _choices[2]=="chastity")):
			result.append({
					id = "strapon",
					name = "Strapon",
					desc = "Pick which strapon you wanna use.",
					options = getStraponOptions(),
				})

	if(_choices[1] == "sex"):
		result.append({
				id = "sexType",
				name = "Sex type",
				desc = "Do you wanna fuck Alex or ride him",
				options = [
					["fuck", "Fuck Alex", "Fuck Alex's butt"],
					["ride", "Ride Alex", "Ride Alex's cock with your selected hole"],
				],
			})
		
		if(_isRideSex && GM.pc.hasReachableVagina()):
			result.append({
					id = "anal",
					name = "Hole",
					desc = "Which hole do you want to use when riding Alex's cock",
					options = [
						["anal", "Anal", "Ride him with your butt"],
						["vag", "Vaginal", "Ride him with your vagina"],
					],
				})

	return result

func isCombinationPossible(_choices:Array, _extras:Dictionary) -> Array:
#	if(_extras.get("condom", "") in ["worst", "best"]):
#		if(!GM.pc.hasCondoms()):
#			return [false, "You don't have any condoms to do this"]

	return [true, ""]

func getSceneToPlay(_choices:Array, _extras:Dictionary) -> String:
	if(_choices[1] == "sex"):
		if(_choices[2] == "choke"):
			if(_extras.get("sexType", "fuck") == "ride"):
				return "AlexRecSceneSexBreathplayRide"
			return "AlexRecSceneSexBreathplay"
		if(_choices[2] == "bondage"):
			if(_extras.get("sexType", "fuck") == "ride"):
				return "AlexRecSceneSexBondageRide"
			return "AlexRecSceneSexBondage"
		if(_choices[2] == "chastity"):
			if(_extras.get("sexType", "fuck") == "ride"):
				return "AlexRecSceneSexChastityRide"
			return "AlexRecSceneSexChastity"
	if(_choices[1] == "cuddling"):
		if(_choices[2] == "choke"):
			return "AlexRecSceneCuddleBreathplay"
		if(_choices[2] == "bondage"):
			return "AlexRecSceneCuddleBondage"
		if(_choices[2] == "chastity"):
			return "AlexRecSceneCuddleChastity"
	if(_choices[1] == "pain"):
		if(_choices[2] == "choke"):
			return "AlexRecScenePainplayBreathplay"
		if(_choices[2] == "bondage"):
			return "AlexRecScenePainplayBondage"
		if(_choices[2] == "chastity"):
			return "AlexRecScenePainplayChastity"
	return "PlaceholderRecruitScene"

#func getPresenterCharID() -> String:
#	return "avy"
#
#func getPresenterDialogue() -> String:
#	return "Should I break this nerd bitch?"
