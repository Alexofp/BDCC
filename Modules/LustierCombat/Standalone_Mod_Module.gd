extends Module

var debug = true # Debug - save modified code to user folder
var hooksHolder = [] # Hold them in memory, our changes don't exist on disk at res://

var hooks = [
	#allow Player to save lust interest data (note: the property for lust interest is inherited from BaseCharacter)
	["res://Player/Player.gd",
		[ #start of file1 replacements
			["", """data["intoxicationTolerance"] = intoxicationTolerance""", "\n\t" + """data["lustInterests"] = lustInterests.saveDataDynamicNpc() # saveData = save what player knows about this character; saveDataDynamicNpc = save the data about this character""" + "\n"],
			["", """intoxicationTolerance = SAVE.loadVar(data, "intoxicationTolerance", 0.0)""", "\n\t" + """lustInterests.loadDataDynamicNpc(SAVE.loadVar(data, "lustInterests", {}))""" + "\n"],
		],
	],
	["res://Game/Combat/AIStrategyBase.gd",
		[ #start of file2 replacements
			["", """class_name AIStrategyBase""", "\n\n" + """const lust_attack_chance_base = 25.0
const lust_attack_chance_penalty_bad_at_deal_damage = -20.0
const lust_attack_chance_penalty_self_close_to_cumming = -200.0
const lust_attack_chance_bonus_for_being_horny = 30.0
const lust_attack_chance_bonus_for_having_high_lust_threshold = 15
"""],
			["", 'var battleName: String = ""', "\n" + "var tempLustCombatState = LustCombatState.new()" + "\n"],
			["", "func onBattleStart(_enemy):", "\n" + """	tempLustCombatState.setCharacter(self.getCharacter())
	tempLustCombatState.setEnemyID(_enemy.getID())
	tempLustCombatState.enteredBattle()""" + "\n"],
			["", "var possibleActions:Array = getNextAttacksWeighted(_enemy)", "\n" + """	if(shouldLustCombat(_enemy)): # replace attacks with lust attack equivalents
		var keepActions = []
		for Action in possibleActions:
			var attack:Attack = GlobalRegistry.getAttack(Action[0][1])
			if(not attack.aiCategory == 1 || not attack.category == 0):
				keepActions.append(Action) # remove all offensive attacks, we're in horny mode
		possibleActions = keepActions
		possibleActions.append_array(getLustAttacks(_enemy)""" + "\n"],
		["", """		if(selectedAction[0] == "attack"):
			return {
				action = "attack",
				attackID = selectedAction[1]
			}""", "\n" + """		if(selectedAction[0] == "lust"):
			return {
				action = "lust",
				attackID = selectedAction[1]
			}""" + "\n"],
		["", '#"charID": charID,', "\n" + """		"tempLustCombatState": tempLustCombatState,""" + "\n"],
		["", '#charID = SAVE.loadVar(data, "charID", "")', "\n" + """	tempLustCombatState = SAVE.loadVar(_data, "tempLustCombatState", "")""" + "\n"],
		["""func shouldLustCombat(_enemy):
	var lustiness = lust_attack_chance_base # initial % chance of going horny
	var user = getCharacter()
	var enemyLustFraction = clamp(_enemy.getLustLevel(), 0.0, 1.0)
	var enemyPainFraction = clamp(_enemy.getPainLevel(), 0.0, 1.0)
	var lustFraction = clamp(user.getLustLevel(), 0.0, 1.0)
	var enemyLustThres = _enemy.lustThreshold()
	var lustThres = user.lustThreshold()

	if(user.getDamageMultiplier(DamageType.Lust) < 0):
		lustiness += lust_attack_chance_penalty_bad_at_deal_damage # if user has a negative multiplier to lust damage, decrease odds of using lust combat
	if(lustFraction >= 0.6): # horny mode activate
		lustiness += lust_attack_chance_bonus_for_being_horny
	if(lustThres >= enemyLustThres): # if user can withstand more total lust than enemy, increase odds
		lustiness += lust_attack_chance_bonus_for_having_high_lust_threshold
	if(lustThres - user.getLust() <= 8): # if user is close to cumming, avoid lust combat due to self-damage
		lustiness += lust_attack_chance_penalty_self_close_to_cumming
	
	var _vulnerable = _enemy.getRecieveDamageMultiplier(DamageType.Lust)*100 # debug
	lustiness += clamp(_vulnerable, -50, 50) # the more the enemy is weak to lust damage, the higher the odds of using lust combat
	
	var diff = (enemyLustFraction - lustFraction)*100
	lustiness += clamp(diff, -50, 50)*0.5 # add the difference in lust level to the odds; if enemy lust level is lower than user, it subracts instead
	var _lockIn = 100*(pow(enemyLustFraction, 3) * 3.0) # debug
	lustiness += clamp(_lockIn, 0, 30) # as enemy lust increases, increase the odds of lust combat
	var _fixation = -100*(pow(enemyPainFraction, 3) * 2.3) # debug
	lustiness += clamp(_fixation, -30, 0) # as enemy pain increases, lower the odds of lust combat

	var avgPainAttack = 20*(user.getDamageMultiplier(DamageType.Physical)+1) # see if user is one average attack away from winning
	if(enemyPainFraction >= 0.9 || (_enemy.painThreshold() - _enemy.getPain() <= avgPainAttack) ): # if user is very close to winning by pain, don't suddenly switch to lust
		lustiness = 0
	
	lustiness = clamp(lustiness, 0.0, 100.0)
	var LustOrPunch = [["attack", 100.0-lustiness], ["lust", lustiness]]
	Log.print("[LustierCombat] Chance for lust action is "+String(lustiness)+"%") # debug
	# RNG.pickWeightedPairs([["a", 10.0], ["b", 100.0], ["c", 10.0]]) # 'b' will show up 10 times more
	if(RNG.pickWeightedPairs(LustOrPunch) == "lust"):
		return true
	else:
		return false # CHANGE THIS BACK TO FALSE AFTER TESTING"""],
		["""func getLustAttacks(_enemy):
	var result = []
	var total = 0
	var list = tempLustCombatState.getActions()
	
	for actionData in list:
		var theId = "Npc"+actionData["id"]
		if(GlobalRegistry.getLustAction(theId)): # will evaluate false if the NPC version of the lust action does not exist
			var _action = GlobalRegistry.getLustAction(theId)
			if(_action.canDo(tempLustCombatState, actionData) && _action.shouldShow(tempLustCombatState, actionData)):
				# something something calculate action damage and apply weights, normal weight is 1.0
				var thedmg = calcTeaseDamageLikePlayer(theId, _enemy)
				total += thedmg
				result.append([["lust", theId], thedmg]) # handle attack weights later
	var mean = (total / result.size()) + max((getCharacter().getLustLevel()*10), _enemy.getLustLevel()*10) # think of the mean as the 'target' damage value, it should increase as things get lustier
	for each in result:
		# math happening - highest weighted actions are those that deal close to the average lust damage (roughly 15 before modifiers), however this will increase as stated above
		var _sig = 1 # how strongly it is weighted towards the average, default is 1, smaller is more weighted (more likely to entirely ignore powerful and weak moves)
		var _dist = abs(each[1]-mean)/mean
		var _normal = 1/sqrt(2*PI*pow(_sig, 2))*exp((pow(_dist, 2))/(-2*pow(_sig, 2))) # the gaussian probability distribution function
		each[1] = 1.0+_normal # thus the 'best' move is the average, but with a small chance to get either a powerful move or a weak move
		each[1] = each[1] + GlobalRegistry.getLustAction(each[0][1]).getPriority() 
	return result
	

# use this to estimate damage output of a lust action
func calcTeaseDamageLikePlayer(_theId, _enemy):
	var theDamage = 0
	var actionLustInterests = GlobalRegistry.getLustAction(_theId).getLustTopics()
	var lustInterests:LustInterests = _enemy.getLustInterests()

	var teaseData = lustInterests.reactLustAction(getCharacter(), actionLustInterests)
	#var damageMult = teaseData["value"]
	var positiveDamage = teaseData["positiveValue"]
	var negativeDamage = teaseData["negativeValue"]

	var DamageMult = getCharacter().getDamageMultiplier(DamageType.Lust) + 1.0
	var damageBalanceMod = negativeDamage/DamageMult + positiveDamage*DamageMult
	if(damageBalanceMod > 0.0):
		damageBalanceMod = pow(damageBalanceMod, 0.7)
	if(damageBalanceMod < 0.0):
		damageBalanceMod = -pow(abs(damageBalanceMod), 0.7)
	theDamage = damageBalanceMod*10.0 # remove random, want this to be deterministic

	theDamage *= 2.0 # adjust for tuning damage
		
	return theDamage"""],
		],
	],
]

func _init():
	id = "LustierCombat"
	author = "bringulbangul"
	events = [
		"res://Modules/LustierCombat/populate_pc_topics.gd",
	]
	lustActions = [
		"res://Modules/LustierCombat/NpcLustActions/NpcAnalSpreadOpen.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcBraPullUp.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcBraShakeOff.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcBreastsRubNipples.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcButtRub.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcMiscLickLips.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcMiscSwayHips.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcPantiesMoveAside.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcPantiesPullDown.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcPantiesShakeOff.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcStartSpreadPussy.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcStartStrokeCock.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcTeaseBreasts.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcTeaseCock.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcTeasePussy.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcUniformExposeChest.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcUniformExposeCrotch.gd",
		"res://Modules/LustierCombat/NpcLustActions/NpcUniformShakeShortsOff.gd",
	]
	
func getFlags():
	return {}


func preInit():
	initMindsFileHandleing()


# credit Mindstormsman for code injection
func exportModifiedFile(fileName, fileContent):
	var file = File.new()
	var path = "user://Mind's_Hooks_Debug_Exports/"
	var fullPath = path + fileName
	print("Exporting to "+ fullPath)
	var error = file.open(fullPath, File.WRITE)
	if(!error):
		file.store_line(fileContent)
		file.close()
	else: print("Error "+str(error)+" opening path: "+fullPath)

func initMindsFileHandleing():
	if OS.has_feature("editor"):
		debug = true

	if(debug):
		var dir = Directory.new()
		var error = dir.make_dir("user://Mind's_Hooks_Debug_Exports")
		if(error and (error != 32)):
			print("Error "+str(error)+" creating directory user://Mind's_Hooks_Debug_Exports")
			debug = false

	for target in hooks:
		var codeBase = load(target[0])
		var originalCode = codeBase.source_code
		var modifiedCode = originalCode
		for hook in target[1]:
			if(hook.size()==1):
				modifiedCode = modifiedCode + hook[0]
			elif(hook.size()==4):
				modifiedCode = modifiedCode.replace(hook[1], hook[3])
			else:
				modifiedCode = modifiedCode.replace(hook[1], hook[0] + hook[1] + hook[2])
		codeBase.source_code = modifiedCode
		var error = codeBase.reload()
		if( error != 0):
			print("Error code "+str(error)+" reloading target at path: "+target[0])
		hooksHolder.append(codeBase)
		if(debug): exportModifiedFile(target[0].get_file(), modifiedCode)

	Log.print("[LustierCombat] Added save/load lust topics to res://Player/Player.gd")
	Log.print("[LustierCombat] Replaced res://Game/Combat/AIStrategyBase.gd")
	return

# Module files:
# populate_pc_topics will simply populate the lust interest topics list (because the player's list starts as null)
# NpcLustActions: copied and pasted from the player's lust actions, with some notable changes:
#	Changed the id so it's a seperate lust action
#	Removed explicit references to GM.pc, and just use a BaseCharacter instead
#	Hid the action if the character is the player
#	Changed the priority into a factor for action-picking weights
#	Removed skill requirement and exp, along with action visibility
#	Re-wrote all the flavor text describing the actions from a third-person perspective

# note: I limited the number of lust actions for simplicity
#	all strip actions, one clothed-tease action per body part, and one exposed-tease action per body part


var file1 = "res://Scenes/EncountersMenuScene.gd"
# changes: really just editing the button order so the 'change interests' button is next to 'change fetishes'
# if this button were to be added dynamically it would go at the end of the list
# the menu for changing interests is really just the menu for changing fetishes, copied and pasted

var file2 = "res://Player/Player.gd"
# while Player inherits LustInterests from BaseCharacter, it does not explicitly save that data, so I fixed that
	
var file3 = "res://Game/Combat/AIStrategyBase.gd"
# massive changes
# attach a temporary LustCombatState instance to the AIStrategy (it is only needed during fights)
# initialize the LustCombatState in func OnBattleStart()
# Added some complex logic (maybe too complex) to decide if the npc will use physical attacks or lust attacks, see func shouldLustCombat()
# Added function to get the list of possible lust actions, then apply weights based on expected damage and overall lust levels, see func getLustAttacks()
# Added function to calc expected lust damage, based on the formula used in FightScene.gd but with randomness removed, see func calcTeaseDamageLikePlayer()
# Edited func getNextAction(), so it makes use of the previous new functions when picking the next move


var file4 = "res://Scenes/FightScene.gd"
# the npc turn only handles attack and struggle options, so I copied the code from the player's turn that handles lust actions
# see func aiTurn()
# restructured player turn order for the 'dodge' state, so the player has an option to defocus even when the lust actions are marked as "can't be dodged"

