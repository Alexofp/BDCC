extends Control
class_name MainScene

var gameUI:GameUI
#onready var agameUI = $GameUI
onready var charactersNode = $Characters
onready var dynamicCharactersNode = $DynamicCharacters
var sceneStack: Array = []
var messages: Array = []
var logMessages: Array = []
var currentDay:int = 0
var timeOfDay:int = 6*60*60 # seconds since 00:00
var flags:Dictionary = {}
var flagsCache = null
var moduleFlags:Dictionary = {}
var datapackFlags:Dictionary = {}
var playerScene = preload("res://Player/Player.gd")
var overriddenPlayerScene = preload("res://Player/OverriddenPlayer.gd")
var overridenPC
var originalPC
var roomMemories:Dictionary = {}
var lootedRooms:Dictionary = {}
var rollbacker:Rollbacker
var encounterSettings:EncounterSettings
var currentlyTestingScene = false
var allowExecuteOnce:bool = false
var isDebuggingIS:bool = false
var pcUpdateSlaveIndex:int = 0

var IS:InteractionSystem = InteractionSystem.new()
var RS:RelationshipSystem = RelationshipSystem.new()
var WHS:WorldHistory = WorldHistory.new()
var SAB:SlaveAuctionBidders = SlaveAuctionBidders.new()
var SCI:Science = Science.new()
var DrugDenRun:DrugDen
var PS:PlayerSlaveryBase
var PSH:PlayerSlaveryHolder = PlayerSlaveryHolder.new()
var RCS:RecruitSystem = RecruitSystem.new()
var MS:MissionSystem = MissionSystem.new()
var MRH:MainRouteHistory = MainRouteHistory.new()

var staticCharacters:Dictionary = {}
var charactersToUpdate:Array = []
var dynamicCharacters:Dictionary = {}
var dynamicCharactersPools:Dictionary = {}

var loadedDatapacks:Dictionary = {}
var datapackCharacters:Dictionary = {}

signal time_passed(_secondsPassed)
signal saveLoadingFinished

func _init():
	rollbacker = Rollbacker.new()
	flagsCache = Flag.getFlags()
	encounterSettings = EncounterSettings.new()

func overridePC():
	if(overridenPC != null):
		assert(false, "Trying to override player twice!")
		return
	
	Util.remove_all_signals(originalPC)
			
	var newpc = overriddenPlayerScene.new()
	overridenPC = newpc
	GM.pc = newpc
	connectSignalsToPC(newpc)
	add_child(newpc)
	
func clearOverridePC():
	if(overridenPC == null):
		assert(false, "Player wasn't overridden when we are trying to clear it")
		return
	overridenPC.queue_free()
	overridenPC = null
	GM.pc = originalPC
	connectSignalsToPC(originalPC)
	
func getCurrentPC():
	if(overridenPC != null):
		return overridenPC
	return originalPC

func getOriginalPC():
	return originalPC
	
func getOverriddenPC():
	return overridenPC

func connectSignalsToPC(who):
	var _s = who.connect("levelChanged", self, "_on_Player_levelChanged")
	_s = who.connect("orificeBecomeMoreLoose", self, "_on_Player_orificeBecomeMoreLoose")
	_s = who.connect("exchangedCumDuringRubbing", self, "_on_Player_exchangedCumDuringRubbing")
	_s = who.connect("skillLevelChanged", self, "_on_Player_skillLevelChanged")
	_s = who.connect("stat_changed", gameUI, "_on_Player_stat_changed")
	_s = who.connect("holePainfullyStretched", self, "_on_Player_holePinafullyStretched")
	_s = who.connect("gotWoundedBy", self, "_on_Player_gotWoundedBy")

func _exit_tree():
	rollbacker.onDestroy()
	GM.main = null
	
func createStaticCharacters():
	Util.delete_children(charactersNode)
	staticCharacters.clear()
	
	#var characterClasses = GlobalRegistry.getCharacterClasses()
	for charID in GlobalRegistry.getCharacterClasses():
		#var character = characterClasses[charID]
		var characterObject = GlobalRegistry.createStaticCharacter(charID)
		staticCharacters[characterObject.id] = characterObject
		charactersNode.add_child(characterObject)
	
func updateStaticCharacters():
	for charID in staticCharacters:
		staticCharacters[charID].updateBodyparts()
	
func getCharacter(charID):
	if(charID == "pc"):
		return GM.pc
	if(staticCharacters.has(charID)):
		return staticCharacters[charID]
	if(dynamicCharacters.has(charID)):
		return dynamicCharacters[charID]
	return null

func getCharacters():
	return staticCharacters

func getDynamicCharacters():
	return dynamicCharacters

func addDynamicCharacter(character, printDebug = false):
	if(!(character.isDynamicCharacter())):
		assert(false, "addDynamicCharacter() Received a non-dynamic character")
		
	var newCharID = character.getID()
	if(newCharID == null || newCharID == "" || newCharID == "errorerror"):
		character.id = generateCharacterID()
	
	if(dynamicCharacters.has(newCharID)):
		removeDynamicCharacter(newCharID)
	
	dynamicCharacters[newCharID] = character
	dynamicCharactersNode.add_child(character)
	if(printDebug):
		Log.print("addDynamicCharacter(): Adding "+str(newCharID)+" character "+Util.getStackFunction())
		
func removeDynamicCharacter(characterID, printDebug = false):
	if(!(characterID is String)):
		characterID = characterID.getID()
	
	if(dynamicCharacters.has(characterID)):
		if(printDebug):
			Log.print("removeDynamicCharacter(): Removing "+str(characterID)+" character")
		removeDynamicCharacterFromAllPools(characterID)
		RS.onCharDelete(characterID)
		IS.deletePawn(characterID)
		
		dynamicCharacters[characterID].queue_free()
		dynamicCharacters.erase(characterID)
	else:
		Log.print("removeDynamicCharacter(): Tried to remove "+str(characterID)+" character but it doesn't exist")

func addDynamicCharacterToPool(characterID, poolID:String):
	if(!(characterID is String)):
		characterID = characterID.getID()
	
	if(!dynamicCharacters.has(characterID)):
		return false
	
	if(!dynamicCharactersPools.has(poolID)):
		dynamicCharactersPools[poolID] = {}
	
	dynamicCharactersPools[poolID][characterID] = true
	return true

func removeDynamicCharacterFromPool(characterID, poolID:String):
	if(!(characterID is String)):
		characterID = characterID.getID()
	
	if(!dynamicCharactersPools.has(poolID)):
		return false
	if(!dynamicCharactersPools[poolID].has(characterID)):
		return false

	dynamicCharactersPools[poolID].erase(characterID)
	return true

func removeDynamicCharacterFromAllPools(characterID):
	if(!(characterID is String)):
		characterID = characterID.getID()
	
	for poolID in dynamicCharactersPools:
		if(dynamicCharactersPools[poolID].has(characterID)):
			dynamicCharactersPools[poolID].erase(characterID)

func getDynamicCharacterIDsFromPool(poolID:String):
	if(!dynamicCharactersPools.has(poolID)):
		return []
	
	return dynamicCharactersPools[poolID].keys()

func getPCSlavesIDs():
	return getDynamicCharacterIDsFromPool(CharacterPool.Slaves)

func getPCSlaveAmount() -> int:
	return getDynamicCharacterIDsFromPool(CharacterPool.Slaves).size()

func getDynamicCharactersPoolSize(poolID:String):
	if(!dynamicCharactersPools.has(poolID)):
		return 0
	
	return dynamicCharactersPools[poolID].size()

func getDynamicCharactersPools():
	return dynamicCharactersPools.keys()

# Called when the node enters the scene tree for the first time.
func _ready():
	if(OPTIONS.getUILayoutFinal() == OPTIONS.LAYOUT_TOUCH_VERTICAL):
		gameUI = load("res://Game/UI/GameUITouchVertical.tscn").instance()
	elif(OPTIONS.getUILayoutFinal() == OPTIONS.LAYOUT_TOUCH_HORIZONTAL):
		gameUI = load("res://Game/UI/GameUITouchHorizontal.tscn").instance()
	else:
		gameUI = load("res://Game/UI/GameUI.tscn").instance()
	#gameUI = load("res://Game/UI/GameUITouchVertical.tscn").instance()
	add_child(gameUI)
	gameUI.connect("onDevComButton", self, "_on_GameUI_onDevComButton")
	gameUI.connect("on_option_button", self, "_on_GameUI_on_option_button")
	gameUI.connect("on_rollback_button", self, "_on_GameUI_on_rollback_button")
	
	GM.main = self
	createStaticCharacters()
	call_deferred("updateStaticCharacters")
	
	var pc = playerScene.new()
	originalPC = pc
	GM.pc = pc
	connectSignalsToPC(pc)
	add_child(pc)
	
	randomize()
	
	WHS.clearHistory()
	startNewGame()
	
	runCurrentScene()
	GM.ui.onTimePassed(0)
	
	Console.addCommand("setflag", self, "consoleSetFlagBool", ["flagID", "trueOrFalse"], "Changes the game flag, be very careful")
	Console.addCommand("clearflag", self, "consoleClearFlag", ["flagID"], "Resets the game flag, be very careful")
	Console.addCommand("setmoduleflag", self, "consoleSetModuleFlagBool", ["moduleID", "flagID", "trueOrFalse"], "Changes the game flag, be very careful")
	Console.addCommand("clearmoduleflag", self, "consoleClearModuleFlag", ["moduleID", "flagID"], "Resets the game flag, be very careful")
	Console.addCommand("become", self, "consoleBecome", ["charID"], "Become another character")
	#Console.addCommand("ae", self, "consoleAnimationEditor", [], "Animation editor")
	
func startNewGame():
	GlobalRegistry.currentSave = 1
	GM.ES.registerDatapackEvents(loadedDatapacks.keys())
	for scene in sceneStack:
		scene.queue_free()
	sceneStack = []
	
	GM.GES.recreateExtendersOnLoad()
	
	applyAllWorldEdits()
	GM.world.addTransitions()
	
	runScene("IntroScene")
	#runScene("FightScene", ["testchar"])
	#runScene("FightScene", ["tavi"])

func getNewUniqueSceneID(blockedIDS=[]) -> int:
	var takenIDs = {}
	for someID in blockedIDS:
		if(someID >= 0):
			takenIDs[someID] = true
	
	for scene in sceneStack:
		if(scene.uniqueSceneID >= 0):
			takenIDs[scene.uniqueSceneID] = true
		if(scene.parentSceneUniqueID >= 0):
			takenIDs[scene.parentSceneUniqueID] = true
	
	var result:int = 0
	while(true):
		if(!takenIDs.has(result)):
			return result
		result += 1
	return result

func runScene(id, _args = [], parentSceneUniqueID = -1,tag:String=""):
	var scene = GlobalRegistry.createScene(id)
	assert(scene != null, "SCENE WITH ID "+str(id)+" IS NOT FOUND. MAKE SURE IT WAS REGISTERED INSIDE THE MODULE.")
	scene.uniqueSceneID = getNewUniqueSceneID([parentSceneUniqueID])
	scene.sceneTag = tag
	if(parentSceneUniqueID >= 0):
		scene.parentSceneUniqueID = parentSceneUniqueID
	add_child(scene)
	sceneStack.append(scene)
	Log.print("Starting scene id="+str(id)+" Args="+str(_args))
	
	allowExecuteOnce = true
	scene.initScene(_args)
	#scene.run()
	return scene

func removeScene(scene, args = []):
	if(sceneStack.has(scene)):
		if(true):#scene == sceneStack.back() || true):
			var isCurrentScene = (scene == sceneStack.back())
			#var previousSceneIndex = sceneStack.find(scene) - 1
			var savedParentSceneID = scene.parentSceneUniqueID
			var savedTag = scene.sceneTag
			
			sceneStack.erase(scene)
			
			var parentScene = getSceneByUniqueID(savedParentSceneID)
			if(parentScene != null):
				parentScene.react_scene_end(savedTag, args)
			#else:
				## This is not ideal but it's required to refresh stuff like portraits (not anymore)
				#if(previousSceneIndex < sceneStack.size() && previousSceneIndex >= 0):
				#	sceneStack[previousSceneIndex].react_scene_end(savedTag, args)
			
			if(isCurrentScene && sceneStack.back() != null):
				sceneStack.back().updateCharacter()
				runCurrentScene()
		else:
			sceneStack.erase(scene)
	
	if(sceneStack.size() == 0):
		Log.print("Error: no more scenes in the scenestack")
		gameUI.clearText()
		gameUI.clearButtons()
		gameUI.say("Error: no more scenes in the scenestack. Please let the developer know")
		return

func getSceneByUniqueID(uID):
	if(uID < 0):
		return null
	for scene in sceneStack:
		if(scene.uniqueSceneID == uID):
			return scene
	return null

func getCurrentScene():
	if(sceneStack.size() > 0):
		return sceneStack.back()
	return null

func endCurrentScene(keepWorld:bool=true):
	if(sceneStack.size() == 1 && keepWorld):
		IS.stopInteractionsForPawnID("pc")
		return
	var currentScene = getCurrentScene()
	if(currentScene != null):
		currentScene.endScene()

func clearSceneStack():
	for scene in sceneStack:
		scene.queue_free()
	sceneStack = []

func _on_GameUI_on_option_button(method, args):
	pickOption(method, args)
	
func pickOption(method, args):
	GM.PROFILE.start("pickOption")
	Log.print("- Picked '"+str(method)+"' Args="+str(args))
	rollbacker.notifyMadeChoice()
	
	IS.resetExtraText()
	GM.main.clearMessages()
	GlobalTooltip.resetTooltips()
	
	GM.PROFILE.start("react")
	if(GM.ES.checkButtonInput(method, args)):
		pass
		
	elif(sceneStack.size() > 0):
		sceneStack.back().react(method, args)
		#if(sceneStack.back().react(method, args)):
		#	return
	GM.PROFILE.finish("react")

	allowExecuteOnce = true # For 'run code once' code block
	runCurrentScene()
	
	rollbacker.pushRollbackState()
	GM.PROFILE.finish("pickOption")
	
func runCurrentScene():
	GM.PROFILE.start("runCurrentScene")
	if(sceneStack.size() > 0):
		sceneStack.back().run()
		
		if(IS.hasExtraText()):
			GM.ui.say(IS.getExtraText())
		
		if(messages.size() > 0):
			GM.ui.trimLineEndings()
			GM.ui.say("\n\n[center][i]"+Util.join(messages, "\n")+"[/i][/center]\n")
		GM.ui.translateText()
	updateStuff()
	allowExecuteOnce = false
	GM.PROFILE.finish("runCurrentScene")

func reRun():
	runCurrentScene()

func loadingSavefileFinished():
	charactersToUpdate.clear()
	for charID in getCharacters():
		var character = getCharacter(charID)
		character.checkOldWayOfUpdating(currentDay, timeOfDay)
		if(character.shouldBeUpdated()):
			startUpdatingCharacter(charID)
	for charID in dynamicCharacters:
		var character = getCharacter(charID)
		character.checkOldWayOfUpdating(currentDay, timeOfDay)
		if(character.shouldBeUpdated()):
			startUpdatingCharacter(charID)
	
	GM.ES.registerDatapackEvents(loadedDatapacks.keys())
	
	emit_signal("saveLoadingFinished")
	#if(GM.ui != null):
	#	GM.ui.getStage3d().resetToNothing()
	reRun()
	
	if(!rollbacker.rollbacking):
		WHS.clearHistory()
	IS.updatePCLocation()
	GM.world.updatePawns(IS)
	GM.world.setPawnsShowed(canShowPawns())
	
func applyAllWorldEdits():
	var worldEdits = GlobalRegistry.getWorldEdits()
	for worldEditID in worldEdits:
		var worldEdit = worldEdits[worldEditID]
		worldEdit.apply(GM.world)

func applyWorldEdit(id):
	var worldEdits = GlobalRegistry.getWorldEdits()
	if(worldEdits.has(id)):
		worldEdits[id].apply(GM.world)

func canSave():
	if(isInDungeon() && !OPTIONS.canSaveInDungeons()):
		return false
	return true

func canRollback():
	if(isInDungeon() && !OPTIONS.canSaveInDungeons()):
		return false
	return true

func supportsBattleTurns():
	for scene in sceneStack:
		if(scene.supportsBattleTurns()):
			return true
	
	return false

# Yeah, very hacky. Fight me
func getCurrentFightScene():
	for scene in sceneStack:
		if(scene.sceneID == "FightScene"):
			return scene
	return null

func isCharIDFighting(_charID:String) -> bool:
	for scene in sceneStack:
		if(scene.sceneID == "FightScene"):
			if(_charID == "pc"): # Might have to be changed if I add npc vs npc fights
				return true
			if(scene.enemyID == _charID):
				return true
	return false

func supportsSexEngine() -> bool:
	for scene in sceneStack:
		if(scene.supportsSexEngine()):
			return true
	
	return false

func saveData():
	var data = {}
	data["messages"] = messages
	data["timeOfDay"] = timeOfDay
	data["currentDay"] = currentDay
	data["flags"] = flags
	data["moduleFlags"] = moduleFlags
	data["datapackFlags"] = datapackFlags
	data["EventSystem"] = GM.ES.saveData()
	data["ChildSystem"] = GM.CS.saveData()
	data["logMessages"] = logMessages
	data["roomMemories"] = roomMemories
	data["lootedRooms"] = lootedRooms
	data["world"] = GM.world.saveData()
	data["dynamicCharactersPools"] = dynamicCharactersPools
	data["encounterSettings"] = encounterSettings.saveData()
	data["gameExtenders"] = GM.GES.saveData()
	data["loadedDatapacks"] = loadedDatapacks
	data["datapackCharacters"] = datapackCharacters
	data["interactionSystem"] = IS.saveData()
	data["relationshipSystem"] = RS.saveData()
	data["auctionBidders"] = SAB.saveData()
	data["science"] = SCI.saveData()
	data["playerSlaveryHolder"] = PSH.saveData()
	data["recruitSystem"] = RCS.saveData()
	data["drugDen"] = DrugDenRun.saveData() if DrugDenRun != null else null
	if(PS):
		data["playerSlavery"] = {
			id = PS.id,
			data = PS.saveData(),
		}
	else:
		data["playerSlavery"] = null
	data["missionSystem"] = MS.saveData()
	data["mainRouteHistory"] = MRH.saveData()
	
	data["scenes"] = []
	for scene in sceneStack:
		var sceneData = {}
		sceneData["id"] = scene.sceneID
		sceneData["sceneData"] = scene.saveData()
		data["scenes"].append(sceneData)
	
	return data

func loadData(data):
	if(SAVE.isUpdatingFromSaveVersion(1)):
		SaveConversion.fixFlagsFromVersion1(self, data)
	
	messages = SAVE.loadVar(data, "messages", [])
	timeOfDay = SAVE.loadVar(data, "timeOfDay", 6*60*60)
	currentDay = SAVE.loadVar(data, "currentDay", 0)
	GM.ui.onTimePassed(0)
	flags = SAVE.loadVar(data, "flags", {})
	moduleFlags = SAVE.loadVar(data, "moduleFlags", {})
	datapackFlags = SAVE.loadVar(data, "datapackFlags", {})
	GM.ES.loadData(SAVE.loadVar(data, "EventSystem", {}))
	GM.CS.loadData(SAVE.loadVar(data, "ChildSystem", {}))
	logMessages = SAVE.loadVar(data, "logMessages", [])
	roomMemories = SAVE.loadVar(data, "roomMemories", {})
	lootedRooms = SAVE.loadVar(data, "lootedRooms", {})
	dynamicCharactersPools = SAVE.loadVar(data, "dynamicCharactersPools", {})
	encounterSettings.loadData(SAVE.loadVar(data, "encounterSettings", {}))
	GM.GES.loadData(SAVE.loadVar(data, "gameExtenders", {}))
	loadedDatapacks = SAVE.loadVar(data, "loadedDatapacks", {})
	var newDatapackCharacters:Dictionary = SAVE.loadVar(data, "datapackCharacters", {})
	datapackCharacters.clear()
	for datapackID in newDatapackCharacters:
		var fixedDatapackID:String = Util.stripBadCharactersFromID(datapackID)
		datapackCharacters[fixedDatapackID] = newDatapackCharacters[datapackID]
	IS.loadData(SAVE.loadVar(data, "interactionSystem", {}))
	RS.loadData(SAVE.loadVar(data, "relationshipSystem", {}))
	SAB.loadData(SAVE.loadVar(data, "auctionBidders", {}))
	SCI.loadData(SAVE.loadVar(data, "science", {}))
	PSH.loadData(SAVE.loadVar(data, "playerSlaveryHolder", {}))
	RCS = RecruitSystem.new() # To reset all the state
	RCS.loadData(SAVE.loadVar(data, "recruitSystem", {}))
	MS.loadData(SAVE.loadVar(data, "missionSystem", {}))
	MRH.loadData(SAVE.loadVar(data, "mainRouteHistory", {}))
	
	var scenes = SAVE.loadVar(data, "scenes", [])
	
	for scene in sceneStack:
		scene.queue_free()
	sceneStack = []
	
	GM.ui.clearCharactersPanel()
	for sceneData in scenes:
		var id = SAVE.loadVar(sceneData, "id", "error")
		
		var scene = GlobalRegistry.createScene(id)
		add_child(scene)
		sceneStack.append(scene)
		#print("Starting scene "+id)
		
		#scene.initScene(_args)
		scene.loadData(SAVE.loadVar(sceneData, "sceneData", {}))
		if(scene.uniqueSceneID < 0):
			scene.uniqueSceneID = getNewUniqueSceneID()
			scene.parentSceneUniqueID = scene.uniqueSceneID - 1 # Preserves compatability with old saves
	
	IS.resetExtraText()
	GM.ui.recreateWorld()
	
	if(data.has("drugDen") && data["drugDen"] is Dictionary):
		DrugDenRun = DrugDen.new()
		DrugDenRun.loadData(SAVE.loadVar(data, "drugDen", {}))
	else:
		DrugDenRun = null
	
	if(data.has("playerSlavery") && data["playerSlavery"] is Dictionary):
		var theSlaveryID:String = SAVE.loadVar(data["playerSlavery"], "id", "")
		var theSlaveryDef = GlobalRegistry.getPlayerSlaveryDef(theSlaveryID)
		if(!theSlaveryDef):
			PS = null
		else:
			var theSlavery = theSlaveryDef.createSlavery()
			if(!theSlavery):
				PS = null
			else:
				PS = theSlavery
				PS.loadData(SAVE.loadVar(data["playerSlavery"], "data", {}))
	else:
		PS = null
	
	GM.world.loadData(SAVE.loadVar(data, "world", {}))
	#GM.world.updatePawns(IS)
	#GM.world.setPawnsShowed(canShowPawns())

	applyAllWorldEdits()
	GM.world.addTransitions()
	GM.pc.checkLocation()
	if(!GM.world.aimCamera(GM.world.lastAimedRoomID, true)):
		GM.world.aimCamera(GM.pc.getLocation(), true) # backup
	

func saveCharactersData():
	var data = {}
	for characterID in staticCharacters:
		var character = staticCharacters[characterID]
		if(character.disableSerialization):
			continue
		data[characterID] = character.saveData()
	return data
	
func loadCharactersData(data):
	for characterID in staticCharacters:
		var character = staticCharacters[characterID]
		if(character.disableSerialization):
			continue
		if(!data.has(characterID)):
			continue # Avoid the useless spam
		character.loadData(SAVE.loadVar(data, characterID, {}))
	
func saveDynamicCharactersData():
	var data = {}
	for characterID in dynamicCharacters:
		var charData = {}
		charData["type"] = "dynamic"
		charData["data"] = dynamicCharacters[characterID].saveData()
		data[characterID] = charData
	return data

func loadDynamicCharactersData(data):
	Util.delete_children(dynamicCharactersNode)
	dynamicCharacters.clear()
	
	for characterID in data:
		var charData = SAVE.loadVar(data, characterID, {})
		var charType = SAVE.loadVar(charData, "type", "error")
		if(charType == "dynamic"):
			var newDynamicChar = DynamicCharacter.new()
			newDynamicChar.id = characterID
			addDynamicCharacter(newDynamicChar, false)
			newDynamicChar.loadData(SAVE.loadVar(charData, "data", {}))
		else:
			Log.printerr("loadDynamicCharactersData() Trying to load a non-dynamic character with id "+str(characterID))
	
func addMessage(text: String):
	messages.append(text)

func getMessages():
	return messages

func clearMessages():
	messages = []

func getTimeCap() -> int:
	return 23 * 60 * 60

func isVeryLate() -> bool:
	return timeOfDay >= getTimeCap()

const MAX_STOP_PROCESS_CHAR_CHECK = 10

var internal_stopProcShift:int = 0

func stopProcessingUnusedCharacters():
	# Process this in batches?
	
	GM.PROFILE.start("stopProcessingUnusedCharacters")
	var charAm:int = charactersToUpdate.size()
	
	var batchesAmount:int = int(ceil(float(charAm) / float(MAX_STOP_PROCESS_CHAR_CHECK)))
	if(internal_stopProcShift >= batchesAmount):
		internal_stopProcShift = 0
	
	#Log.print("internal_stopProcShift: "+str(internal_stopProcShift))
	for _i in range(MAX_STOP_PROCESS_CHAR_CHECK):
		var _ii:int = _i * batchesAmount + internal_stopProcShift
		var _indx:int = charAm - _ii - 1
		if(_indx < 0 || _indx >= charAm):
			continue
		var charID:String = charactersToUpdate[_indx]
		
		var character:BaseCharacter = getCharacter(charID)
		if(character):
			character.updateNonBattleEffects()
		if(!character || !character.shouldBeUpdated()):
			print("STOPPED PROCESSING: "+str(charID))
			charactersToUpdate.remove(_indx)
			if(character):
				character.onStoppedProcessing()
		#elif(character && !characterIsVisible(charID)):
		#	character.updateNonBattleEffects()
	
	internal_stopProcShift += 1
	GM.PROFILE.finish("stopProcessingUnusedCharacters")
#	for charID in charactersToUpdate.keys():
#		var character = getCharacter(charID)
#		if(character != null):
#			character.updateNonBattleEffects()
#		if(character == null || !character.shouldBeUpdated()):
#			print("STOPPED PROCESSING: "+str(charID))
#			charactersToUpdate.erase(charID)
#			if(character != null):
#				character.onStoppedProcessing()
#		elif(character != null && !characterIsVisible(charID)):
#			character.updateNonBattleEffects()

func processTime(_seconds):
	_seconds = int(round(_seconds))
	
	timeOfDay += _seconds
	
	doTimeProcess(_seconds)
	stopProcessingUnusedCharacters()

func doTimeProcess(_seconds:int):
	if(_seconds < 0):
		Log.printerr("doTimeProcess() called with a negative amount of seconds! _seconds="+str(_seconds))
		return
	
	GM.PROFILE.start("doTimeProcess")
	if(!PS):
		IS.processTime(_seconds)
		#GM.PROFILE.start("SCI.processTime")
		SCI.processTime(_seconds)
		#GM.PROFILE.finish("SCI.processTime")
	
	GM.PROFILE.start("CHARACTERS.processTime")
	# This splits long sleeping times into 1 hour chunks
	var copySeconds:int = _seconds
	while(copySeconds > 0):
		var clippedSeconds:int = Util.mini(60*60, copySeconds)
		#GM.PROFILE.start("GM.pc.processTime")
		GM.pc.processTime(clippedSeconds)
		#GM.PROFILE.finish("GM.pc.processTime")
		
		for characterID in charactersToUpdate:
			var character = getCharacter(characterID)
			if(character != null):
				#GM.PROFILE.start(characterID+".processTime")
				character.processTime(clippedSeconds)
				character.lastUpdatedSecond = timeOfDay # This makes sure the npc update time is correct
				character.lastUpdatedDay = currentDay
				#GM.PROFILE.finish(characterID+".processTime")
		
		copySeconds -= clippedSeconds
	GM.PROFILE.finish("CHARACTERS.processTime")
	
	GM.ui.onTimePassed(_seconds)
	
	var tenMinutesPassed:int = calcXPassed(timeOfDay, _seconds, 60*10)
	if(tenMinutesPassed > 0):
		tenMinutesPassed(tenMinutesPassed*10)
	
	var hoursPassed:int = calcXPassed(timeOfDay, _seconds, 60*60)
	if(hoursPassed > 0):
		hoursPassed(hoursPassed)
	
	emit_signal("time_passed", _seconds)
	GM.PROFILE.finish("doTimeProcess")

func calcXPassed(_timeOfDay:int, _seconds:int, _x:int) -> int:
	var oldX:int = int((_timeOfDay - _seconds) / _x)
	var newX:int = int(_timeOfDay / _x)
	var _xPassed:int = newX - oldX
	return _xPassed

# Gets called every 10 minutes roughly
func tenMinutesPassed(_minutes:int):
	# Player's slaves have jobs that should be updated sometimes. This updates only a few of them to help perf
	updatePCSlavesSometimes(2)

func updatePCSlavesSometimes(_amount:int):
	var theSlaves:Array = getPCSlavesIDs()
	if(theSlaves.empty()):
		return
	var amTotal:int = theSlaves.size()
	if(_amount > amTotal):
		_amount = amTotal
	while(_amount > 0):
		if(pcUpdateSlaveIndex < 0 || pcUpdateSlaveIndex >= amTotal):
			pcUpdateSlaveIndex = 0
		
		var theSlaveID:String = theSlaves[pcUpdateSlaveIndex]
		var theSlave:BaseCharacter = getCharacter(theSlaveID)
		if(theSlave):
			var theNpcSlavery = theSlave.getNpcSlavery()
			if(theNpcSlavery):
				theNpcSlavery.processSometimes()
		
		_amount -= 1
		pcUpdateSlaveIndex += 1

func hoursPassed(howMuch:int):
	GM.pc.hoursPassed(howMuch)
	
	for characterID in charactersToUpdate:
		var character = getCharacter(characterID)
		if(character != null):
			character.hoursPassed(howMuch)
	
	if(dynamicCharactersPools.has(CharacterPool.Slaves)):
		for characterID in dynamicCharactersPools[CharacterPool.Slaves]:
			var character = getCharacter(characterID)
			if(character != null && character.isSlaveToPlayer()):
				character.getNpcSlavery().hoursPassed(howMuch)
	
	RS.hoursPassed(howMuch)

func processTimeUntil(newseconds:int):
	if(timeOfDay >= newseconds):
		return
	
	var timeDiff := newseconds - timeOfDay
	
	timeOfDay = newseconds
	doTimeProcess(timeDiff)
	return timeDiff
	
func startNewDay():
	IS.beforeNewDay()
	GM.CS.optimize()
	
	# We assume that you always go to sleep at 23:00
	if(timeOfDay > getTimeCap()):
		timeOfDay = getTimeCap()
	
	var newtime = 6 * 60 * 60
	var timediff = 24 * 60 * 60 - timeOfDay + newtime
	
	currentDay += 1
	timeOfDay = newtime
	
	Flag.resetFlagsOnNewDay()
	roomMemoriesProcessDay()
	npcSlaveryOnNewDay()
	
	doTimeProcess(timediff)
	
	WHS.onNewDay()
	IS.afterNewDay()
	SCI.onNewDay()
	RS.onNewDay()
	
	SAVE.triggerAutosave()
	
	return timediff

func npcSlaveryOnNewDay():
	for slaveID in getDynamicCharacterIDsFromPool(CharacterPool.Slaves):
		var character = getCharacter(slaveID)
		if(character == null):
			continue
		if(character.isSlaveToPlayer()):
			var npcSlave = character.getNpcSlavery()
			npcSlave.onNewDay()

func getVisibleTime():
	var text = ""
	if(isVeryLate()):
		text = "Night time"
	else:
		text = Util.getTimeStringHHMM(timeOfDay)
	
	text += ", day " + str(currentDay)
	return text

func getFormattedTimeFromSeconds(howManySeconds:int):
	return Util.getTimeStringHHMM(howManySeconds)

func getTime() -> int:
	return timeOfDay

func getDays() -> int:
	return currentDay

func getTimeInGlobalSeconds() -> int:
	return currentDay*24*60*60 + timeOfDay

func setFlag(flagID, value):
	# Handling "ModuleID.FlagID" here
	var splitData = Util.splitOnFirst(flagID, ".")
	if(splitData.size() > 1):
		setModuleFlag(splitData[0], splitData[1], value)
		return
	
	# Handling "DatapackID:FlagID" here
	var splitData2 = Util.splitOnFirst(flagID, ":")
	if(splitData2.size() > 1):
		setDatapackFlag(splitData2[0], splitData2[1], value)
		return
	
	if(!flagsCache.has(flagID)):
		Log.printerr("setFlag(): Detected the usage of an unknown flag: "+str(flagID)+" "+Util.getStackFunction())
		return
	
	if("type" in flagsCache[flagID]):
		var flagType = flagsCache[flagID]["type"]
		if(!FlagType.isCorrectType(flagType, value)):
			Log.printerr("setFlag(): Wrong type for flag "+str(flagID)+". Value: "+str(value)+" "+Util.getStackFunction())
			return
			
	flags[flagID] = value

func hasDatapackFlag(datapackID, flagID):
	if(!loadedDatapacks.has(datapackID)):
		Log.printerr("hasDatapackFlag(): Trying to check a flag "+str(flagID)+" of a datapack that wasn't loaded: "+str(datapackID))
		return
	var datapack:Datapack = GlobalRegistry.getDatapack(datapackID)
	if(datapack == null):
		Log.printerr("hasDatapackFlag(): Datapack "+str(datapackID)+" isn't found "+Util.getStackFunction())
		return
		
	if(!datapack.flags.has(flagID)):
		return false
	return true

func setDatapackFlag(datapackID, flagID, value):
	if(!loadedDatapacks.has(datapackID)):
		Log.printerr("setDatapackFlag(): Trying to set a flag "+str(flagID)+" of a datapack that wasn't loaded: "+str(datapackID))
		return
	
	# Check if value is the right type
	var datapack:Datapack = GlobalRegistry.getDatapack(datapackID)
	if(datapack == null):
		Log.printerr("setDatapackFlag(): Datapack "+str(datapackID)+" isn't found "+Util.getStackFunction())
		return
		
	if(!datapack.flags.has(flagID)):
		Log.printerr("setDatapackFlag(): Datapack is "+str(datapackID)+". Detected the usage of an unknown flag: "+str(flagID)+" "+Util.getStackFunction())
		return
	
	var flagType = datapack.flags[flagID]["type"]
	if(flagType == DatapackSceneVarType.BOOL && !(value is bool)):
		Log.printerr("setDatapackFlag(): Trying to assign a '"+str(value)+"' value to a BOOLEAN flag "+str(flagID))
		return
	if(flagType == DatapackSceneVarType.STRING && !(value is String)):
		Log.printerr("setDatapackFlag(): Trying to assign a '"+str(value)+"' value to a STRING flag "+str(flagID))
		return
	if(flagType == DatapackSceneVarType.NUMBER && !(value is int) && !(value is float)):
		Log.printerr("setDatapackFlag(): Trying to assign a '"+str(value)+"' value to a NUMBER flag "+str(flagID))
		return
		
	if(!datapackFlags.has(datapackID)):
		datapackFlags[datapackID] = {}
	datapackFlags[datapackID][flagID] = value

func clearDatapackFlag(datapackID, flagID):
	if(!datapackFlags.has(datapackID) || !datapackFlags[datapackID].has(flagID)):
		return
	datapackFlags[datapackID].erase(flagID)

func getDatapackFlag(datapackID, flagID, defaultValue = null):
	if(!loadedDatapacks.has(datapackID)):
		Log.printerr("getDatapackFlag(): Datapack "+str(datapackID)+" wasn't loaded "+Util.getStackFunction())
		return defaultValue
	
	var datapack:Datapack = GlobalRegistry.getDatapack(datapackID)
	if(datapack == null):
		Log.printerr("getDatapackFlag(): Datapack "+str(datapackID)+" isn't found "+Util.getStackFunction())
		return defaultValue
	
	if(!datapack.flags.has(flagID)):
		Log.printerr("getDatapackFlag(): Datapack is "+str(datapackID)+". Detected the usage of an unknown flag: "+str(flagID)+" "+Util.getStackFunction())
		return defaultValue
	
	if(!datapackFlags.has(datapackID) || !datapackFlags[datapackID].has(flagID)):
		return datapack.flags[flagID]["default"]
		#return defaultValue
	
	return datapackFlags[datapackID][flagID]

func clearFlag(flagID):
	var splitData = Util.splitOnFirst(flagID, ".")
	if(splitData.size() > 1):
		clearModuleFlag(splitData[0], splitData[1])
		return
	
	var splitData2 = Util.splitOnFirst(flagID, ":")
	if(splitData2.size() > 1):
		clearDatapackFlag(splitData2[0], splitData2[1])
		return
	
	flags.erase(flagID)

func increaseFlag(flagID, addvalue = 1):
	setFlag(flagID, getFlag(flagID, 0) + addvalue)

func hasFlag(flagID:String) -> bool:
	var splitData = Util.splitOnFirst(flagID, ".")
	if(splitData.size() > 1):
		var modules = GlobalRegistry.getModules()
		var moduleID:String = splitData[0]
		if(!modules.has(moduleID)):
			return false
		var module:Module = modules[moduleID]
		var moduleFlagsCache:Dictionary = module.getFlagsCache()
		if(moduleFlagsCache.has(splitData[1])):
			return true
		return false
	
	var splitData2 = Util.splitOnFirst(flagID, ":")
	if(splitData2.size() > 1):
		#return getDatapackFlag(splitData2[0], splitData2[1], defaultValue)
		var datapackID:String = splitData2[0]
		if(!loadedDatapacks.has(datapackID)):
			return false
		
		var datapack:Datapack = GlobalRegistry.getDatapack(datapackID)
		if(datapack == null):
			return false
		if(!datapack.flags.has(splitData2[1])):
			return false
		return true
	
	if(flagsCache.has(flagID)):
		return true
	return false

func getFlag(flagID, defaultValue = null):
	var splitData = Util.splitOnFirst(flagID, ".")
	if(splitData.size() > 1):
		return getModuleFlag(splitData[0], splitData[1], defaultValue)
	
	var splitData2 = Util.splitOnFirst(flagID, ":")
	if(splitData2.size() > 1):
		return getDatapackFlag(splitData2[0], splitData2[1], defaultValue)
	
	if(!flagsCache.has(flagID)):
		Log.printerr("getFlag(): Detected the usage of an unknown flag: "+str(flagID)+" "+Util.getStackFunction())
		return defaultValue
	
	if(!flags.has(flagID)):
		return defaultValue
	
	return flags[flagID]

func setModuleFlag(moduleID, flagID, value):
	var modules = GlobalRegistry.getModules()
	if(!modules.has(moduleID)):
		Log.printerr("getModuleFlag(): Module "+str(moduleID)+" doesn't exist "+Util.getStackFunction())
		return
	
	var module:Module = modules[moduleID]
	var moduleFlagsCache = module.getFlagsCache()
	
	if(!moduleFlagsCache.has(flagID)):
		Log.printerr("setModuleFlag(): Module is "+str(moduleID)+". Detected the usage of an unknown flag: "+str(flagID)+" "+Util.getStackFunction())
		return
	
	if("type" in moduleFlagsCache[flagID]):
		var flagType = moduleFlagsCache[flagID]["type"]
		if(!FlagType.isCorrectType(flagType, value)):
			Log.printerr("setModuleFlag(): Module is "+str(moduleID)+". Wrong type for flag "+str(flagID)+". Value: "+str(value)+" "+Util.getStackFunction())
			return
	
	if(!moduleFlags.has(moduleID)):
		moduleFlags[moduleID] = {}
	moduleFlags[moduleID][flagID] = value
	

func increaseModuleFlag(moduleID, flagID, addvalue = 1):
	setModuleFlag(moduleID, flagID, getModuleFlag(moduleID, flagID, 0) + addvalue)

func getModuleFlag(moduleID, flagID, defaultValue = null):
	var modules = GlobalRegistry.getModules()
	if(!modules.has(moduleID)):
		Log.printerr("getModuleFlag(): Module "+str(moduleID)+" doesn't exist "+Util.getStackFunction())
		return defaultValue
	
	var module:Module = modules[moduleID]
	var moduleFlagsCache = module.getFlagsCache()
	
	if(!moduleFlagsCache.has(flagID)):
		Log.printerr("getModuleFlag(): Module is "+str(moduleID)+". Detected the usage of an unknown flag: "+str(flagID)+" "+Util.getStackFunction())
		return defaultValue
	
	if(!moduleFlags.has(moduleID) || !moduleFlags[moduleID].has(flagID)):
		return defaultValue
	
	return moduleFlags[moduleID][flagID]

func clearModuleFlag(moduleID, flagID):
	if(!moduleFlags.has(moduleID) || !moduleFlags[moduleID].has(flagID)):
		return
	moduleFlags[moduleID].erase(flagID)

func resolveCustomCharacterName(charID):
	if(sceneStack.size() > 0):
		return sceneStack.back().resolveCustomCharacterName(charID)
	return null

func updateStuff():
	if(GM.pc == null):
		return
	
	var isDrugDen:bool = isOnDrugDenRun()
	var playerIsBlindfolded = GM.pc.isBlindfolded()
	
	var shouldDarknessBeVisible:bool = playerIsBlindfolded || isDrugDen
	var thePSDarkness:float = -1.0
	if(PS):
		thePSDarkness = PS.getPCViewDistance()
		if(thePSDarkness > 0.0):
			shouldDarknessBeVisible = true
	
	GM.world.setDarknessVisible(shouldDarknessBeVisible)
	if(shouldDarknessBeVisible):
		var theDist:float = 9999
		if(isDrugDen):
			theDist = min(64, theDist)
		if(thePSDarkness > 0.0):
			theDist = min(thePSDarkness, theDist)
		if(playerIsBlindfolded):
			if(GM.pc.canHandleBlindness()):
				theDist = min(64, theDist)
			else:
				theDist = min(16, theDist)
		GM.world.setDarknessSize(theDist)
			
	for worldEdit in GlobalRegistry.getRegularWorldEdits():
		worldEdit.apply(GM.world)
	
	GM.world.updatePawns(IS)
	GM.world.setPawnsShowed(canShowPawns())


func _on_Player_levelChanged():
	if(GM.ui):
		GM.ui.makeSkillsButtonFlash()
		addMessage("You reached a new level!")


func _on_Player_skillLevelChanged(_skillID):
	if(GM.ui):
		if(GM.pc.getSkillsHolder().canUnlockAnyPerkInSkill(_skillID)):
			GM.ui.makeSkillsButtonFlash()
		
		var skill: SkillBase = GM.pc.getSkillsHolder().getSkill(_skillID)
		
		addMessage("Your '"+skill.getVisibleName()+"' skill has increased to level "+str(skill.getLevel())+"!")
		

func _on_Player_orificeBecomeMoreLoose(orificeName, _newvalue, _oldvalue):
	addMessage("Your "+orificeName+" is stretched and is now more used to the insertions")

func _on_Player_exchangedCumDuringRubbing(senderName, receiverName):
	addMessage(receiverName + " stole some cum from "+senderName+" during tribbing")

func _on_Player_holePinafullyStretched(bodypart, _who):
	if(bodypart == BodypartSlot.Vagina):
		addMessage("OW! Your pussy [b]hurts[/b]..")
	if(bodypart == BodypartSlot.Anus):
		addMessage("OW! Your anus [b]hurts[/b]..")

func _on_Player_gotWoundedBy(_who):
	addMessage("OW! That [b]really[/b] hurt..")

func getRandomSceneFor(sceneType):
	var resultScenes = []
	
	var modules = GlobalRegistry.getModules()
	for moduleID in modules:
		var module : Module = modules[moduleID]
		
		var moduleScenes = module.getRandomSceneFor(sceneType)
		if(moduleScenes == null || !(moduleScenes is Array)):
			continue
		if(moduleScenes.size() > 0 && !(moduleScenes[0] is Array)):
			Log.printerr("Module "+str(moduleID)+" returns bad getRandomSceneFor() data")
			continue
		resultScenes.append_array(moduleScenes)
	
	return RNG.pickWeightedPairs(resultScenes)

func addLogMessage(title: String, message: String):
	logMessages.append({
		"title": title,
		"message": message,
	})

func showLog():
	if(logMessages.size() > 0):
		var scene = runScene("MessagesLogScene", [])
		scene.sceneTag = "messageslog"
		return true
	return false

func checkTFs() -> bool:
	var tfHolder = GM.pc.getTFHolder()
	if(tfHolder != null && tfHolder.hasPendingTransformations()):
		runScene("PlayerTFScene")
		return true
	return false

func checkLayEggs() -> bool:
	if(GM.pc.isReadyToLayEggs()):
		runScene("PlayerWantsToLayEggsScene")
		return true
	return false

func checkExtraScenes(_checkTFs:bool = true, _checkLayEggs:bool = true) -> bool:
	if(_checkTFs):
		if(checkTFs()):
			return true
	if(_checkLayEggs):
		if(checkLayEggs()):
			return true
	return false

func getLogMessages():
	return logMessages

func clearLog():
	logMessages.clear()

func playAnimation(sceneID, actionID, args = {}):
	if(GM.ui != null):
		GM.ui.getStage3d().play(sceneID, actionID, args)

func playAnimationForceReset(sceneID, actionID, args = {}):
	if(GM.ui != null):
		GM.ui.getStage3d().play(sceneID, actionID, args, false, true)

func updateSubAnims():
	if(GM.ui != null):
		GM.ui.getStage3d().updateSubAnims()

func addRoomMemory(roomID, text, days):
	roomMemories[roomID] = {
		"text": text,
		"days": days,
	}
	
func addRoomMemoryCurrentLoc(text, days):
	if(GM.pc == null):
		return
	addRoomMemory(GM.pc.getLocation(), text, days)

func getRoomMemory(roomID):
	if(!roomMemories.has(roomID)):
		return null
	return roomMemories[roomID]["text"]

func roomMemoriesProcessDay():
	for roomID in roomMemories.keys():
		var data = roomMemories[roomID]
		data["days"] -= 1
		
		if(data["days"] <= 0):
			roomMemories.erase(roomID)

func getDebugActions():
	return [
		{
			"id": "giveItem",
			"name": "Give player item",
			"args": [
				{
					"id": "itemID",
					"name": "Item id",
					"type": "smartlist",
					"item": true,
				},
				{
					"id": "amount",
					"name": "Amount",
					"type": "number",
					"value": 1,
					"onlyPositive": true,
				},
			]
		},
		{
			"id": "addPain",
			"name": "Add pain PC",
			"args": [
				{
					"id": "amount",
					"name": "Amount",
					"type": "number",
					"value": 10,
				},
			]
		},
		{
			"id": "addLust",
			"name": "Add lust PC",
			"args": [
				{
					"id": "amount",
					"name": "Amount",
					"type": "number",
					"value": 10,
				},
			]
		},
		{
			"id": "addStamina",
			"name": "Add stamina PC",
			"args": [
				{
					"id": "amount",
					"name": "Amount",
					"type": "number",
					"value": 100,
				},
			]
		},
		{
			"id": "addCredits",
			"name": "Add Credits PC",
			"args": [
				{
					"id": "amount",
					"name": "Amount",
					"type": "number",
					"value": 10,
				},
			]
		},
		{
			"id": "healPC",
			"name": "Heal PC",
			"args": [
			]
		},
		{
			"id": "addExp",
			"name": "Add experience PC",
			"args": [
				{
					"id": "amount",
					"name": "Amount",
					"type": "number",
					"value": 100,
				},
			]
		},
		{
			"id": "addSkillExp",
			"name": "Add skill exp. PC",
			"args": [
				{
					"id": "skillID",
					"name": "Skill",
					"type": "list",
					"skill": true,
				},
				{
					"id": "amount",
					"name": "Amount",
					"type": "number",
					"value": 100,
				},
			]
		},
		{
			"id": "lactatePC",
			"name": "Make PC lactate",
			"args": [
			]
		},
		{
			"id": "resetPCPerks",
			"name": "Reset picked perks",
		},	
		{
			"id": "resetPCStats",
			"name": "Reset picked stats",
		},
		{
			"id": "characterCreator",
			"name": "Open character creator",
		},
		{
			"id": "runScene",
			"name": "Run scene",
			"args": [
				{
					"id": "sceneID",
					"name": "Scene ID",
					"type": "string",
					"value": "",
				},
				{
					"id": "sceneTag",
					"name": "Scene tag",
					"value": "",
					"type": "string",
				},
				{
					"id": "sceneArgs",
					"name": "Scene arguments\n(must start and end\nwith brackets)",
					"value": "",
					"type": "string",
				},
			]
		},
		{
			"id": "removePCRestraints",
			"name": "Remove all restraints",
		},
		{
			"id": "openConsole",
			"name": "Open console",
		},
		{
			"id": "animBrowser",
			"name": "Animation browser",
		},
		{
			"id": "skinEditor",
			"name": "Skin editor",
			"args": [
				{
					"id": "npcID",
					"name": "NPC ID",
					"value": "pc",
					"type": "smartlist",
					"npc": true,
				},
				{
					"id": "cnpcID",
					"name": "Custom ID",
					"value": "",
					"type": "string",
				},
			]
		},
		{
			"id": "enslaveRandom",
			"name": "Enslave random npc",
		},
		{
			"id": "duplicateAndEnslave",
			"name": "Duplicate and enslave static npc",
			"args": [
				{
					"id": "npcID",
					"name": "NPC ID",
					"value": "pc",
					"type": "smartlist",
					"npc": true,
				},
#				{
#					"id": "cnpcID",
#					"name": "Custom ID",
#					"value": "",
#					"type": "string",
#				},
				{
					"id": "pooltype",
					"name": "Character pool",
					"type": "list",
					"value": "inmate",
					"values": [
						["inmate", "Inmate (gen)"],
						["inmatehigh", "Inmate (highsec)"],
						["inmatesex", "Inmate (sexdeviant)"],
						["guard", "Guard"],
						["engineer", "Engineer"],
						["nurse", "Nurse"],
					],
				},
				{
					"id": "resequip",
					"name": "Reset equipment",
					"value": true,
					"type": "checkbox",
				},
				{
					"id": "pcpers",
					"name": "Copy player's personality",
					"value": true,
					"type": "checkbox",
				},
				{
					"id": "pcfetish",
					"name": "Copy player's fetishes",
					"value": true,
					"type": "checkbox",
				},
			]
		},
		{
			"id": "damageClothes",
			"name": "Damage pc clothes",
		},
		{
			"id": "repairClothes",
			"name": "Repair pc clothes",
		},
		{
			"id": "forceSmartlock",
			"name": "Force smart lock",
		},
		{
			"id": "spyRandom",
			"name": "Spy on pawn",
		},
		{
			"id": "addRep",
			"name": "Add reputation",
			"args": [
				{
					"id": "rep",
					"name": "Rep",
					"type": "list",
					"value": RepStat.Whore,
					"values": RepStat.getAllWithNames(),
				},
				{
					"id": "amount",
					"name": "How much (rep score)",
					"type": "number",
					"value": 1.0,
					"float": true,
				},
			],
		},
		{
			"id": "setRep",
			"name": "Set reputation",
			"args": [
				{
					"id": "rep",
					"name": "Rep",
					"type": "list",
					"value": RepStat.Whore,
					"values": RepStat.getAllWithNames(),
				},
				{
					"id": "level",
					"name": "Level",
					"type": "number",
					"value": 0,
				},
			],
		},
		{
			"id": "toggleISDebug",
			"name": "Toggle IS debug",
		},
		{
			"id": "undoTFs",
			"name": "Undo All TFs",
		},
		{
			"id": "applyTFs",
			"name": "Make TFs permanent",
		},
		{
			"id": "forceProgressTFs",
			"name": "Force-progress TFs",
		},
		{
			"id": "accelerateTFs",
			"name": "Accelerate TFs",
		},
		{
			"id": "startTF",
			"name": "Start TF",
			"args": [
				{
					"id": "tfid",
					"name": "TF id",
					"type": "list",
					"value": "Feminization",
					"values": TFUtil.getTFListCanStart(),
				},
			],
		},
		{
			"id": "startSlavery",
			"name": "Start Player Slavery",
			"args": [
#				{
#					"id": "slaveryID",
#					"name": "Slavery id",
#					"type": "list",
#					"value": GlobalRegistry.getPlayerSlaveryDefs().keys().front(),
#					"values": TFUtil.getPlayerSlaveryStartList(),
#				},
			],
		},
		{
			"id": "startSlaveryFast",
			"name": "Start Player Slavery FAST",
			"args": [
				{
					"id": "slaveryID",
					"name": "Slavery id",
					"type": "list",
					"value": GlobalRegistry.getPlayerSlaveryDefs().keys().front(),
					"values": TFUtil.getPlayerSlaveryStartList(),
				},
			],
		},
		{
			"id": "stopSlavery",
			"name": "Stop Player Slavery",
			"args": [
			],
		},
		{
			"id": "addBodywritings",
			"name": "Add bodywritings",
			"args": [
				{
					"id": "amount",
					"name": "Amount",
					"type": "number",
					"value": 10,
				},
			],
		},
		{
			"id": "clearBodywritings",
			"name": "Clear writings",
			"args": [
			],
		},
		{
			"id": "startSoftSlavery",
			"name": "Start soft slavery",
			"args": [
			],
		},
		{
			"id": "makefriend",
			"name": "Make a friend",
			"args": [
			],
		},
		{
			"id": "becomeNPC",
			"name": "Become NPC",
			"args": [
				{
					"id": "npcID",
					"name": "NPC ID",
					"value": "pc",
					"type": "smartlist",
					"npc": true,
				},
				{
					"id": "cnpcID",
					"name": "Custom ID",
					"value": "",
					"type": "string",
				},
			],
		},
		{
			"id": "stuffEgg",
			"name": "Stuff Egg",
			"args": [
				{
					"id": "eggType",
					"name": "Egg type",
					"type": "list",
					"value": BigEggType.Plant,
					"values": [
						[BigEggType.Plant, "Plant egg"],
						[BigEggType.Unfertilized, "Unfertilized egg"],
						[BigEggType.Latex, "Latex egg (unused)"],
					],
				},
				{
					"id": "hole",
					"name": "Which hole",
					"type": "list",
					"value": BodypartSlot.Anus,
					"values": [
						[BodypartSlot.Anus, "Anus"],
						[BodypartSlot.Vagina, "Vagina"],
						[BodypartSlot.Head, "Throat"],
					],
				},
				{
					"id": "time",
					"name": "Seconds until lay",
					"type": "number",
					"value": 12*60*60,
				},
			],
		},
		{
			"id": "accelerateEggs",
			"name": "Accelerate eggs",
			"args": [
			],
		},
		{
			"id": "startRecruit",
			"name": "Start recruit",
			"args": [
				{
					"id": "who",
					"name": "Who",
					"type": "list",
					"value": GM.main.RCS.recruits.keys()[0],
					"values": GM.main.RCS.getDebugActionOptions(),
				},
			],
		},
		{
			"id": "startMission",
			"name": "Start mission",
			"args": [
				{
					"id": "mission",
					"name": "Mission",
					"type": "list",
					"value": GlobalRegistry.missions.keys()[0] if GlobalRegistry.missions.size() > 0 else "",
					"values": MS.getDebugMissionList(),
				},
			],
		},
		{
			"id": "allowMainRouteReset",
			"name": "Allow Main Route reset",
			"args": [
			],
		},
	]

func doDebugAction(id, args = {}):
	print(id, " ", args)
	
	if(id == "allowMainRouteReset"):
		GM.main.MRH.allowCanRestart(true)
		return
	if(id == "startMission"):
		if(!MS.canStartAnyMission()):
			MS.cancelCurrentMission()
		MS.startMission(args["mission"])
		return
	if(id == "startRecruit"):
		if(GM.main.RCS.hasCurrent()):
			addMessage("Can't start a recruiting scene. Already recruiting someone!")
			return
		
		GM.main.RCS.setCurrent(args["who"], true)
		runScene("RecruitStartScene")
		# Set loc?
		return
	if(id == "accelerateEggs"):
		var theCycle = GM.pc.getMenstrualCycle()
		if(theCycle):
			theCycle.boostBigEggs()
		return
	if(id == "stuffEgg"):
		var theMenstrualCycle:MenstrualCycle = GM.pc.getMenstrualCycle()
		if(!theMenstrualCycle):
			return
		var theTentacleType:int = args["eggType"]
		var theEggTime:int = int(args["time"])
		var theOrifice:int = OrificeType.fromBodypart(args["hole"])
		var _theResult:bool = theMenstrualCycle.addTentacleEgg("pc", theTentacleType, theEggTime, theOrifice)
		return
	
	if(id == "makefriend"):
		for _i in range(10):
			var randID:String = RNG.pick(dynamicCharacters)
			if(RS.hasSpecialRelationship(randID)):
				continue
			if(RS.getAffection(randID, "pc") >= 0.5):
				continue
			var theChar:BaseCharacter = getCharacter(randID)
			if(!theChar || theChar.hasEnslaveQuest() || theChar.isSlaveToPlayer()):
				continue
			RS.addAffection(randID, "pc", 2.0)
			return
			#
			
		return
	elif(id == "addBodywritings"):
		var theAm:int = args["amount"]
		for _i in range(theAm):
			GM.pc.addBodywritingRandom()
		GM.pc.updateAppearance()
	elif(id == "clearBodywritings"):
		GM.pc.clearBodywritings(true, true)
		GM.pc.updateAppearance()
	elif(id == "forceProgressTFs"):
		GM.pc.getTFHolder().forceProgressAll()
	elif(id == "accelerateTFs"):
		GM.pc.getTFHolder().accelerateAllFull()
	elif(id == "startTF"):
		if(!GM.pc.getTFHolder().canStartTransformation(args["tfid"])):
			addMessage(args["tfid"] +" transformation is currently not possible.")
		else:
			GM.pc.getTFHolder().startTransformation(args["tfid"])
	elif(id == "startSlavery"):
		if(PS):
			return
		#PSH.storePlayersItems()
		#runScene("PlayerSlaveryPickScene")
		runScene(GlobalRegistry.getModule("PlayerSlaveryModule").getSlaveryStartScene())
		#startPlayerSlavery(args["slaveryID"], true)
	elif(id == "startSlaveryFast"):
		if(PS):
			return
		#PSH.storePlayersItems()
		#runScene("PlayerSlaveryPickScene")
		#runScene(GlobalRegistry.getModule("PlayerSlaveryModule").getSlaveryStartScene())
		startPlayerSlavery(args["slaveryID"], true)
	elif(id == "stopSlavery"):
		if(PS):
			stopPlayerSlavery()
			GM.pc.setLocation(GM.pc.getCellLocation())
			while(sceneStack.size() > 1):
				endCurrentScene()
	elif(id == "undoTFs"):
		GM.pc.undoAllTransformations()
	elif(id == "applyTFs"):
		GM.pc.makeAllTransformationsPermanent()
	elif(id == "toggleISDebug"):
		isDebuggingIS = !isDebuggingIS
		if(isDebuggingIS):
			addMessage("Interaction System debug info is now Enabled")
		else:
			addMessage("Interaction System debug info is now Disabled")
	
	elif(id == "addRep"):
		GM.pc.getReputation().addRep(args["rep"], args["amount"])
	
	elif(id == "setRep"):
		GM.pc.getReputation().setLevel(args["rep"], args["level"])
	
	elif(id == "forceSmartlock"):
		if(GM.main.dynamicCharacters.size() == 0):
			return
		var tryAmount = 100
		while(tryAmount > 0):
			var itemID = RNG.pick(GlobalRegistry.getItemIDsByTag(ItemTag.BDSMRestraint))
			var anItem:ItemBase = GlobalRegistry.createItem(itemID)
			if(anItem.hasTag(ItemTag.ImaginaryRestraint) || anItem.getClothingSlotSafe().empty() || anItem.getClothingSlotSafe() in [InventorySlot.Static1, InventorySlot.Static2, InventorySlot.Static3] || anItem.hasTag(ItemTag.AllowsEnslaving) || anItem.hasTag(ItemTag.PortalPanties) || (anItem.restraintData != null && (anItem.restraintData is RestraintUnremovable))):
				tryAmount -= 1
				continue
			if(GM.pc.getInventory().hasSlotEquipped(anItem.getClothingSlotSafe())):
				tryAmount -= 5
				continue
			
			GM.pc.getInventory().forceEquipStoreOtherUnlessRestraint(anItem)
			anItem.addRandomSmartLock(RNG.pick(GM.main.dynamicCharacters))
			break
			
		
	elif(id == "damageClothes"):
		GM.pc.damageClothes()
	elif(id == "repairClothes"):
		GM.pc.repairAllClothes()
	
	elif(id == "healPC"):
		GM.pc.addPain(-GM.pc.painThreshold())
		GM.pc.addLust(-GM.pc.lustThreshold())
		GM.pc.addStamina(GM.pc.getMaxStamina())
		
		#for itemID in GlobalRegistry.getItemRefs():
		#	var newItem = GlobalRegistry.createItem(itemID)
		#	GM.pc.getInventory().addItem(newItem)
	
	elif(id == "addPain"):
		GM.pc.addPain(args["amount"])
	
	elif(id == "addLust"):
		GM.pc.addLust(args["amount"])
		
	elif(id == "addStamina"):
		GM.pc.addStamina(args["amount"])
		
	elif(id == "addCredits"):
		GM.pc.addCredits(args["amount"])
	
	elif(id == "addExp"):
		GM.pc.addExperience(args["amount"])
	
	elif(id == "addSkillExp"):
		GM.pc.addSkillExperience(args["skillID"], args["amount"])
	
	elif(id == "resetPCPerks"):
		GM.pc.getSkillsHolder().resetPickedPerks()
	
	elif(id == "resetPCStats"):
		GM.pc.getSkillsHolder().resetStats()
	
	elif(id == "characterCreator"):
		runScene("CharacterCreatorScene", [true])
	
	elif(id == "runScene"):
		var scargs = str2var(args["sceneArgs"])
		if typeof(scargs)!=TYPE_ARRAY: # invalid args
			scargs = []
		runScene(args["sceneID"],scargs,-1,args["sceneTag"])
	
	elif(id == "removePCRestraints"):
		GM.pc.removeAllRestraints()
	
	elif(id == "giveItem"):
		if(!args.has("itemID") || args["itemID"] == null):
			return
		
		var item:ItemBase = GlobalRegistry.createItem(args["itemID"])
		if(item.canCombine()):
			item.setAmount(args["amount"]) 
			GM.pc.getInventory().addItem(item)
			Log.print("Item "+item.getStackName()+" added to player")
		else:
			GM.pc.getInventory().addItem(item)
			args["amount"] -= 1
			while(args["amount"] > 0):
				item = GlobalRegistry.createItem(args["itemID"])
				GM.pc.getInventory().addItem(item)
				args["amount"] -= 1
			Log.print("Item "+item.getStackName()+" added to player")
		
	elif(id == "openConsole"):
		Console.toggleConsole()
	
	elif(id == "animBrowser"):
		runScene("SimpleAnimPlayerScene")

	elif(id == "skinEditor"):
		if(args["cnpcID"] != ""):
			runScene("ChangeSkinScene", [args["cnpcID"], true])
		else:
			runScene("ChangeSkinScene", [args["npcID"], true])
	
	elif(id == "lactatePC"):
		GM.pc.induceLactation()
		GM.pc.getBodypart(BodypartSlot.Breasts).getFluidProduction().fillPercent(1.0)
		
	elif(id == "enslaveRandom"):
		var npcID = NpcFinder.grabNpcIDFromPoolOrGenerate(CharacterPool.Inmates, [], InmateGenerator.new(), {})
		GlobalRegistry.getModule("NpcSlaveryModule").makeSurePCHasSlaveSpace()
		runScene("KidnapDynamicNpcScene", [npcID])
		# runScene("EnslaveDynamicNpcScene", [npcID])
		
	elif(id == "spyRandom"):
		runScene("SpyOnPawnScene")
	
	elif(id == "startSoftSlavery"):
		runScene("SoftSlaveryQuickStartScene")
	
	elif(id == "duplicateAndEnslave"):
		var theNpcID = args["npcID"]
		#if(args["cnpcID"] != ""):
		#	theNpcID = args["cnpcID"]
		
		var otherChar = getCharacter(theNpcID)
		if(otherChar == null):
			return
			
		var dynamicCharacter = DynamicCharacter.new()
		dynamicCharacter.id = GM.main.generateCharacterID("staticcopy")
		
		GM.main.addDynamicCharacter(dynamicCharacter)
		dynamicCharacter.copyEverythingFrom(otherChar)
		var poolType = args["pooltype"]
		if(poolType in ["inmate", "inmatehigh", "inmatesex"]):
			dynamicCharacter.npcCharacterType = CharacterType.Inmate
			addDynamicCharacterToPool(dynamicCharacter.getID(), CharacterPool.Inmates)
		elif(poolType == "guard"):
			dynamicCharacter.npcCharacterType = CharacterType.Guard
			addDynamicCharacterToPool(dynamicCharacter.getID(), CharacterPool.Guards)
		elif(poolType == "nurse"):
			dynamicCharacter.npcCharacterType = CharacterType.Nurse
			addDynamicCharacterToPool(dynamicCharacter.getID(), CharacterPool.Nurses)
		elif(poolType == "engineer"):
			dynamicCharacter.npcCharacterType = CharacterType.Engineer
			addDynamicCharacterToPool(dynamicCharacter.getID(), CharacterPool.Engineers)
		
		if(args["resequip"]):
			dynamicCharacter.getInventory().clear()
			if(poolType == "inmate"):
				dynamicCharacter.npcDefaultEquipment = ["inmatecollar", "inmateuniform"]
			if(poolType == "inmatehigh"):
				dynamicCharacter.npcDefaultEquipment = ["inmatecollar", "inmateuniformHighsec"]
			if(poolType == "inmatesex"):
				dynamicCharacter.npcDefaultEquipment = ["inmatecollar", "inmateuniformSexDeviant"]
			if(poolType == "guard"):
				dynamicCharacter.npcDefaultEquipment = ["oldcollar", "GuardArmor"]
			if(poolType == "nurse"):
				dynamicCharacter.npcDefaultEquipment = ["oldcollar", "NurseClothes"]
			if(poolType == "engineer"):
				dynamicCharacter.npcDefaultEquipment = ["oldcollar", "EngineerClothes"]
			
			dynamicCharacter.resetEquipment()
		else:
			if(!dynamicCharacter.getInventory().hasEquippedItemWithTag(ItemTag.AllowsEnslaving)):
				dynamicCharacter.getInventory().forceEquipRemoveOther(GlobalRegistry.createItem("oldcollar"))
		
		if(args.has("pcpers") && args["pcpers"]):
			dynamicCharacter.getPersonality().loadData(GM.pc.getPersonality().saveData().duplicate(true))
		if(args.has("pcfetish") && args["pcfetish"]):
			dynamicCharacter.getFetishHolder().loadData(GM.pc.getFetishHolder().saveData().duplicate(true))
			dynamicCharacter.getFetishHolder().removeImpossibleFetishes()
		#var npcID = NpcFinder.grabNpcIDFromPoolOrGenerate(CharacterPool.Inmates, [], InmateGenerator.new(), {})
		GlobalRegistry.getModule("NpcSlaveryModule").makeSurePCHasSlaveSpace()
		runScene("KidnapDynamicNpcScene", [dynamicCharacter.getID()])
		# runScene("EnslaveDynamicNpcScene", [npcID])
	
	elif(id == "becomeNPC"):
		if(args["cnpcID"] != ""):
			consoleBecome(args["cnpcID"])
		else:
			consoleBecome(args["npcID"])
	

func consoleSetFlagBool(flagID, valuestr):
	var value = false
	if(valuestr in ["true", "TRUE", "True", "1"]):
		value = true
	elif(valuestr in ["false", "FALSE", "False", "0"]):
		value = false
	else:
		Console.printLine("Accept values are true or false")
		return
		
	setFlag(flagID, value)
	Console.printLine("Flag set")

func consoleSetModuleFlagBool(moduleID, flagID, valuestr):
	var value = false
	if(valuestr in ["true", "TRUE", "True", "1"]):
		value = true
	elif(valuestr in ["false", "FALSE", "False", "0"]):
		value = false
	else:
		Console.printLine("Accept values are true or false")
		return
		
	setModuleFlag(moduleID, flagID, value)
	Console.printLine("Flag set")

func consoleClearFlag(flagID):
	clearFlag(flagID)
	Console.printLine("Flag cleared")

func consoleClearModuleFlag(moduleID, flagID):
	clearModuleFlag(moduleID, flagID)
	Console.printLine("Flag cleared")

func consoleBecome(charID):
	if charID == "pc":
		return
	var character = getCharacter(charID)
	if character == null:
		Log.printerr("ERROR: character with the id "+charID+" wasn't found")
		return
	if character == GM.pc:
		return
	# Hyper specialized code for the player
	GM.pc.getTFHolder().undoAllTransformations()
	GM.pc.setGender(character.getGender())
	GM.pc.setPronounGender(character.getPronounGender())
	GM.pc.setSpecies(character.getSpecies())
	GM.pc.pickedSkin = character.pickedSkin
	GM.pc.pickedSkinRColor = character.pickedSkinRColor
	GM.pc.pickedSkinGColor = character.pickedSkinGColor
	GM.pc.pickedSkinBColor = character.pickedSkinBColor
	GM.pc.setThickness(character.getThickness())
	GM.pc.setFemininity(character.getFemininity())
	for slot in BodypartSlot.getAll():
		if character.hasBodypart(slot):
			var charBodypart = character.getBodypart(slot)
			var playerBodypart = GM.pc.getBodypart(slot)
			if playerBodypart == null or charBodypart.id != playerBodypart.id:
				playerBodypart = GlobalRegistry.createBodypart(charBodypart.id)
				GM.pc.giveBodypart(playerBodypart)
			playerBodypart.loadData(charBodypart.saveData())
		else:
			GM.pc.removeBodypart(slot)
	GM.pc.updateAppearance()

func _on_GameUI_on_rollback_button():
	rollbacker.rollback()

func characterIsVisible(charID):
	if(charID == "pc"):
		return true
	
	for scene in sceneStack:
		if(scene.hasCharacter(charID)):
			return true
	
	return false

func isCharacterInAnySexEngine(_charID:String) -> bool:
	for scene in sceneStack:
		if(scene.sceneID == "GenericSexScene"):
			if(scene.sexEngine && scene.sexEngine.isInvolved(_charID)):
				return true
	return false

func getSexEngineForCharacterID(_charID:String) -> SexEngine:
	for scene in sceneStack:
		if(scene.sceneID == "GenericSexScene"):
			if(scene.sexEngine && scene.sexEngine.isInvolved(_charID)):
				return scene.sexEngine
	return null

func isCharacterInAnyScene(_charID:String, _excludeWorldScene:bool = true) -> bool:
	for scene in sceneStack:
		if(_excludeWorldScene && scene.sceneID == "WorldScene"):
			continue
		if(scene.hasCharacter(_charID)):
			return true
	return false

func isCharacterInAnyNPCEvent(_charID:String) -> bool:
	for scene in sceneStack:
		if(scene.sceneID == "NpcOwnerEventRunnerScene"):
			if(scene.runner && scene.runner.isCharIDInvolvedAllEvents(_charID)):
				return true
	
	return false

func updateCharacterUntilNow(charID:String):
	var character = getCharacter(charID)
	if(character != null):
		character.processUntilTime(currentDay, timeOfDay)
		character.updateNonBattleEffects()

func startUpdatingCharacter(charID):
	if(!charactersToUpdate.has(charID)):
		charactersToUpdate.append(charID)
		print("BEGAN PROCESSING "+str(charID))
		var character = getCharacter(charID)
		if(character != null):
			character.processUntilTime(currentDay, timeOfDay)
			character.updateNonBattleEffects()
	else:
		var character = getCharacter(charID)
		if(character != null):
			character.updateNonBattleEffects()

func generateCharacterID(beginPart = "dynamicnpc"):
	var numID = GlobalRegistry.generateNPCUniqueID()
	return beginPart+str(numID)

func getEncounterSettings() -> EncounterSettings:
	return encounterSettings

func canLootRoom(roomID):
	var room = GM.world.getRoomByID(roomID)
	if(room == null):
		return false
	
	if(!room.lootable):
		return false
	
	if(isRoomLooted(roomID)):
		if(room.lootEveryXDays > 0 && getDays() >= (lootedRooms[roomID] + room.lootEveryXDays)):
			return true
		
		return false
	return true

func markRoomAsLooted(roomID):
	lootedRooms[roomID] = getDays()

func isRoomLooted(roomID):
	if(lootedRooms.has(roomID)):
		return true
	return false

#func consoleAnimationEditor():
#	playAnimation(StageScene.SoloEditable, "stand")

func setIsTestingScene(newtest):
	currentlyTestingScene = newtest

func isTestingScene():
	return currentlyTestingScene

func _on_GameUI_onDevComButton():
	if(GM.ui.isShowingDevCommentary()):
		GM.ui.showGameScreen()
		return
	if(!OPTIONS.developerCommentaryEnabled()):
		return
	if(getCurrentScene() == null):
		return
	var devCommentary = getCurrentScene().getDevCommentary()
	getCurrentScene().markShownDevCommentary()
	if(devCommentary == null || devCommentary == ""):
		return
	GM.ui.showDevCommentary(devCommentary)

func setLocationName(locationName: String):
	if(GM.pc.isBlindfolded()):
		locationName = "???"
	
	GM.ui.setLocationName(locationName)

func aimCamera(roomID: String):
	GM.world.aimCamera(roomID)

func aimCameraAndSetLocName(roomID: String):
	GM.world.aimCamera(roomID)
	
	var room = GM.world.getRoomByID(roomID)
	if(!room):
		return
	setLocationName(room.getName())

func playerHasCompanions():
	for scene in sceneStack:
		var sceneComps = scene.getSceneCompanions()
		if(sceneComps != null && sceneComps.size() > 0):
			return true
	return false

func playerHasCompanion(charID):
	for scene in sceneStack:
		var sceneComps = scene.getSceneCompanions()
		if(sceneComps != null && sceneComps.has(charID)):
			return true
	return false

func loadDatapack(datapackID):
	var theDatapack:Datapack = GlobalRegistry.getDatapack(datapackID)
	
	if(theDatapack == null):
		Log.printerr("Trying to load a datapack that doesn't exist in the global registry: "+str(datapackID))
		return false
	
	if(loadedDatapacks.has(datapackID)):
		Log.printerr("Trying to load a datapack that was already loaded: "+str(datapackID))
		return false
	
	loadedDatapacks[datapackID] = true
	datapackCharacters[datapackID] = {}
	
	var newCharacters = theDatapack.characters
	
	for charID in newCharacters:
		addDatapackCharacter(theDatapack, newCharacters[charID])
	
	GM.ES.registerDatapackEvents(loadedDatapacks.keys())
	
	return true

func loadDatapackAndDependencies(datapackID, checked={}):
	if(checked.has(datapackID)): # Recursion protection
		return
	checked[datapackID] = true
	
	var theDatapack:Datapack = GlobalRegistry.getDatapack(datapackID)
	
	if(theDatapack == null):
		Log.printerr("Trying to load a datapack that doesn't exist in the global registry: "+str(datapackID))
		return
	
	var requiredDatapacks = theDatapack.requiredDatapacks
	for otherDatapackID in requiredDatapacks:
		loadDatapackAndDependencies(otherDatapackID, checked)
		
	if(loadedDatapacks.has(datapackID)):
		return
		
	if(!theDatapack.needsTogglingOn()):
		return
		
	loadDatapack(datapackID)

func addDatapackCharacter(theDatapack:Datapack, datapackChar:DatapackCharacter):
	var charID = datapackChar.id
	var datapackID = theDatapack.id
	var finalID = theDatapack.getFinalCharacterID(charID)#theDatapack.id+":"+charID
	
	if(!datapackCharacters.has(datapackID)):
		datapackCharacters[datapackID] = {}
	datapackCharacters[datapackID][finalID] = true
	
	var dynamicCharacter = DynamicCharacter.new()
	dynamicCharacter.id = finalID
	
	addDynamicCharacter(dynamicCharacter)
	
	dynamicCharacter.loadFromDatapackCharacter(theDatapack, datapackChar)
	
	var theCharType = dynamicCharacter.getCharacterType()
	if(theCharType == CharacterType.Inmate):
		addDynamicCharacterToPool(finalID, CharacterPool.Inmates)
	elif(theCharType == CharacterType.Guard):
		addDynamicCharacterToPool(finalID, CharacterPool.Guards)
	elif(theCharType == CharacterType.Nurse):
		addDynamicCharacterToPool(finalID, CharacterPool.Nurses)
	elif(theCharType == CharacterType.Engineer):
		addDynamicCharacterToPool(finalID, CharacterPool.Engineers)

func unloadDatapack(datapackID):
	if(!loadedDatapacks.has(datapackID)):
		Log.printerr("Trying to unload a datapack that was never loaded: "+str(datapackID))
		return false
	
	if(datapackCharacters.has(datapackID)):
		var charsToRemove = datapackCharacters[datapackID].keys()
		
		for idToRemove in charsToRemove:
			removeDynamicCharacter(idToRemove)
	
		datapackCharacters.erase(datapackID)
	
	loadedDatapacks.erase(datapackID)
	GM.ES.registerDatapackEvents(loadedDatapacks.keys())
	return true

func reloadDatapack(datapackID):
	if(!loadedDatapacks.has(datapackID)):
		Log.printerr("Trying to reload a datapack that was never loaded: "+str(datapackID))
		return false
	
	var theDatapack:Datapack = GlobalRegistry.getDatapack(datapackID)
	if(theDatapack == null):
		Log.printerr("Trying to reload a datapack that doesn't exist in the global registry: "+str(datapackID))
		return false
	
	for charID in theDatapack.characters:
		var finalID = theDatapack.getFinalCharacterID(charID)
		
		if(dynamicCharacters.has(finalID)):
			dynamicCharacters[finalID].loadFromDatapackCharacter(theDatapack, theDatapack.characters[charID], true)
		else:
			addDatapackCharacter(theDatapack, theDatapack.characters[charID])
	
	return true
			

func clearDatapackFlags(datapackID):
	if(datapackFlags.has(datapackID)):
		datapackFlags.erase(datapackID)

func isDatapackLoaded(datapackID):
	return loadedDatapacks.has(datapackID)

func getLoadedDatapacks():
	return loadedDatapacks

func isDatapackCharacter(charID):
	for datapackID in datapackCharacters:
		if(datapackCharacters[datapackID].has(charID)):
			return true
	return false

func shouldExecuteOnceCodeblocksRun() -> bool:
	return allowExecuteOnce

func isPawnIDBeingSpied(_charID:String):
	for scene in sceneStack:
		if(scene.isSpyingOnInteractionsWith(_charID)):
			return true
	return false

func playerCanBeInterrupted() -> bool:
	return sceneStack.size() == 1

func canShowPawns() -> bool:
	for scene in sceneStack:
		if(!scene.supportsShowingPawns()):
			return false
	return true

func isInDungeon() -> bool:
	return DrugDenRun != null

func isOnDrugDenRun() -> bool:
	return DrugDenRun != null

func stopDungeonRun():
	if(DrugDenRun != null):
		DrugDenRun.endRun()
	DrugDenRun = null

func startPlayerSlavery(_slaveryID:String, storeInv:bool = false):
	if(PS):
		Log.printerr("Trying to start player slavery while one is running already!")
		return
	
	var theDef = GlobalRegistry.getPlayerSlaveryDef(_slaveryID)
	if(!theDef):
		return
	
	var theSlavery = theDef.createSlavery()
	if(!theSlavery):
		Log.printerr("Slavery Def didn't gave the game a slavery object!")
		return
	
	if(storeInv):
		PSH.storePlayersItems()
		
	PS = theSlavery
	PS.onSlaveryStart()
	var theStartSceneID:String = PS.getStartScene()
	if(theStartSceneID == ""):
		Log.printerr("Player slavery didn't give us a start scene!")
		return
	runScene(theStartSceneID)

func isInPlayerSlavery() -> bool:
	if(!PS):
		return false
	return true

func isInSpecificPlayerSlavery(_id:String) -> bool:
	if(!PS):
		return false
	return PS.id == _id

func stopPlayerSlavery():
	if(!PS):
		return
		
	PS.onSlaveryEnd()
	PSH.givePlayerItemsBack()
	PS = null

func checkPCOnALeash() -> bool: # Maybe I could expand this onto other pawn reactions
	var theCurrentScene = getCurrentScene()
	if(theCurrentScene):
		if(theCurrentScene.sceneID == "ParadedOnALeashScene"):
			return true
		if(theCurrentScene.sceneID == "NpcOwnerEventRunnerScene"):
			if(theCurrentScene.runner.isPlayerOnALeash()):
				return true
	return false
	
# If this returns true, you shouldn't be able to agree to any new main routes
func hasCommittedToMainRoute() -> bool:
	if(hasCommittedToTaviMainRoute()):
		return true
	if(hasCommittedToKaitMainRoute()):
		return true
	if(hasCommittedToCaptainMainRoute()):
		return true
	
	return false

func hasCommittedToTaviMainRoute() -> bool:
	if(getFlag("TaviModule.Tavi_Quest2Completed", false)):
		return true
	return false
func hasCommittedToKaitMainRoute() -> bool:
	if(getFlag("KaitModule.joinedTeam", false)):
		return true
	return false
func hasCommittedToCaptainMainRoute() -> bool:
	# Change me when you add the new main route
	#if(getFlag("KaitModule.joinedTeam", false)):
	#	return true
	return false

# If we have gotten to any ending, we can restart the main route
func canRestartMainRoute() -> bool:
	return MRH.canRestartMainRoute()

func isEventBusy(_checkID:String) -> bool:
	var checkData = GM.ES.eventCheck(_checkID, [])
	if(checkData == null):
		return false
	return true

func calculateNpcsWithPortalPanties() -> Array:
	var result:Array = []
	if(GM.pc.isWearingPortalPantiesOrPortalCage()):
		result.append(GM.pc)
	var staticChars = GM.main.getCharacters()
	for charID in staticChars:
		var character:Character = staticChars[charID]
		if(character.isWearingPortalPantiesOrPortalCage() || character.isWearingInvisiblePortalPanties()):
			character.updateNonBattleEffects()
			result.append(character)
	var dynamicChars = GM.main.getDynamicCharacters()
	for charID in dynamicChars:
		var character:Character = dynamicChars[charID]
		if(character.isWearingPortalPantiesOrPortalCage() || character.isWearingInvisiblePortalPanties()):
			character.updateNonBattleEffects()
			result.append(character)
	return result
