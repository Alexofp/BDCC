extends Reference
class_name InteractionSystem

var pawns:Dictionary = {}
var pawnsByLoc:Dictionary = {}
var interactions:Array = []

var globalTasks:Dictionary = {}

var usedCharIDsToday:Dictionary = {}

var extraText:String = ""
var reactCooldowns:Dictionary = {}

# Unsaved
var interactionsDisabled:bool = false
var pawnDistribution:Dictionary = {}

func saveData():
	var pawnData := {}
	for pawnID in pawns:
		pawnData[pawnID] = getPawn(pawnID).saveData()
	
	var interactionData := []
	for interaction in interactions:
		interactionData.append({
			id = interaction.id,
			data = interaction.saveData(),
		})
	
	return {
		"pawns": pawnData,
		"interactions": interactionData,
		"usedIDs": usedCharIDsToday,
		"reactCooldowns": reactCooldowns,
	}

func loadData(_data):
	usedCharIDsToday = SAVE.loadVar(_data, "usedIDs", {})
	reactCooldowns = SAVE.loadVar(_data, "reactCooldowns", {})
	
	pawns.clear()
	pawnsByLoc.clear()
	var pawnData = SAVE.loadVar(_data, "pawns", {})
	for charID in pawnData:
		if(charID == "" || GlobalRegistry.getCharacter(charID) == null):
			Log.printerr("Unable to load pawn with character id "+str(charID)+" as the character is missing!")
			continue
		var pawnEntry:Dictionary = SAVE.loadVar(pawnData, charID, {})
		
		var newPawn: CharacterPawn = CharacterPawn.new()
		newPawn.charID = charID
		newPawn.loadData(pawnEntry)
		pawns[charID] = newPawn
		
		var loc = newPawn.getLocation()
		if(!pawnsByLoc.has(loc)):
			pawnsByLoc[loc] = {}
		pawnsByLoc[loc][charID] = true
	
	interactions.clear()
	var interactionsData = SAVE.loadVar(_data, "interactions", [])
	for interactionEntry in interactionsData:
		var interactionID = SAVE.loadVar(interactionEntry, "id", "")
		
		var interaction = GlobalRegistry.createInteraction(interactionID)
		if(interaction == null):
			Log.printerr("Unable to load interaction with the id "+str(interactionID)+" because it's not registered.")
			continue
		interaction.loadData(SAVE.loadVar(interactionEntry, "data", {}))
		
		if(interaction.hasMissingCharacters()):
			Log.printerr("Unable to load interaction with the id "+str(interactionID)+" because it has missing characters.")
			continue
		interactions.append(interaction)

		for pawnRole in interaction.involvedPawns:
			var pawn = getPawn(interaction.involvedPawns[pawnRole])
			if(pawn != null):
				pawn.setInteraction(interaction)
	
	for taskID in globalTasks:
		globalTasks[taskID].resetTask()
	
	recalculateAllAssignedGlobalTasks()
	
func getMaxPawnCount() -> int:
	var settingsValue:int = OPTIONS.getSandboxPawnCount()
#	if(GM.main.getDays() <= 1):
#		return Util.mini(10, settingsValue)
#	elif(GM.main.getDays() <= 2):
#		return Util.mini(15, settingsValue)
#	elif(GM.main.getDays() <= 5): # First 5 days have reduced amount of pawns
#		return Util.mini(20, settingsValue)
	return settingsValue

func TEST_DELETE_ME():
	#spawnPawn("pc")
	#spawnPawn(RNG.pick(GM.main.dynamicCharacters))
	#spawnPawn(RNG.pick(GM.main.dynamicCharacters))
	pass

func _init():
	for taskID in GlobalRegistry.getGlobalTasks():
		var newTask = GlobalRegistry.createGlobalTask(taskID)
		globalTasks[newTask.id] = newTask
	pawnDistribution = calculatePawnDistribution()

func processTime(_howMuch:int):
	if(GM.main.isInDungeon()): # No pawn activity while in a dungeon
		return
	GM.PROFILE.start("IS.processTime")

	for pawnID in pawns:
		var pawn:CharacterPawn = pawns[pawnID]
		pawn.checkAloneInteraction()
	for pawnID in reactCooldowns.keys():
		reactCooldowns[pawnID] -= _howMuch
		if(reactCooldowns[pawnID] <= 0):
			var _ok = reactCooldowns.erase(pawnID)

	# Slices the passed time into 60 second simulation ticks
	# Only does 10 of them at max to help perfomance
	var _timeCopy:int = _howMuch
	var didSimulations:int = 0
	while(_timeCopy > 0 && didSimulations < 10):
		var timeslice:int = Util.mini(60, _timeCopy)
		_timeCopy -= timeslice
		didSimulations += 1
		processBusyAllInteractions(timeslice)
	
	processBusyAllInteractions(_timeCopy)
	
	checkAddNewPawns()

	GM.PROFILE.finish("IS.processTime")
	pass

func decideNextAction(interaction, _context:Dictionary = {}):
	if(interaction == null):
		assert(false, "Interaction is null!")
		return
	if(interaction.wasDeleted):
		return
	if(interaction.isPlayersTurn()):
		return
	var actions = interaction.getActionsFinal()
	
	if(actions == null || !(actions is Array) || actions.size() <= 0):
		Log.printerr("No actions found for interaction: "+str(interaction.id))
		return
	
	var maxScore:float = 0.0
	for action in actions:
		var newScore:float = interaction.calcFinalActionScore(action)
		action["finalScore"] = newScore
		if(newScore > maxScore):
			maxScore = newScore
	
	var minScore:float = maxScore * 0.1 # Filtering out unlikely actions
	var possibleActions := []
	for action in actions:
		if(action["finalScore"] >= minScore):
			possibleActions.append([action, action["finalScore"]])
	
	if(possibleActions.size() <= 0):
		Log.printerr("No possible actions found for interaction: "+str(interaction.id))
		interaction.setPickedAction(RNG.pick(actions), _context)
		return
	
	var selectedAction = RNG.pickWeightedPairs(possibleActions)#actions[0]
	interaction.setPickedAction(selectedAction, _context)

var internalTick:int = 0
func calcSpreadTickAmountForInteractions() -> int:
	var amountOfInteractions:int = interactions.size()
	
	var amTicks:int = int(ceil(float(amountOfInteractions) / 40.0))
	if(amTicks < 1):
		amTicks = 1
	elif(amTicks > 5):
		amTicks = 5

	return amTicks

func processBusyAllInteractions(howManySeconds:int):
	if(howManySeconds <= 0):
		return
	GM.PROFILE.start("processBusyAllInteractions("+str(howManySeconds)+")")
	GM.PROFILE.start("globalTasks")
	var theMaxPawnCount:int = getMaxPawnCount()
	for taskID in globalTasks:
		var task = globalTasks[taskID]
		task.processTime(howManySeconds)
		task.maxAssignedCached = task.getMaxAssigned(theMaxPawnCount)
		#task.sanityCheckPawns()
	GM.PROFILE.finish("globalTasks")
	GM.PROFILE.start("pawns")
	for pawnID in pawns:
		var pawn:CharacterPawn = pawns[pawnID]
		pawn.processTime(howManySeconds)
	GM.PROFILE.finish("pawns")
	GM.PROFILE.start("interactions")
	var howManyTicks:int = calcSpreadTickAmountForInteractions()
	var howManyToProcess:int = int(ceil(float(interactions.size()) / float(howManyTicks)))
	
	var interactionsCopy:Array = interactions.duplicate() # Duplicate because we will might be deleting them while iterating over them

	for _i in howManyToProcess:
		var _indx:int = _i * howManyTicks + internalTick
		if(_indx >= interactionsCopy.size()):
			continue
		
		var interaction:PawnInteractionBase = interactionsCopy[_indx]
		GM.PROFILE.start(interaction.id)
		
		var finalHowManySeconds:int = howManySeconds * howManyTicks
		
		interaction.busyActionSeconds -= finalHowManySeconds
		interaction.processTime(finalHowManySeconds)

		if(interaction.busyActionSeconds <= 0 && !interaction.isBeingSpied() && !interaction.isWaitingForScene()):
			interaction.doCurrentAction()
			if(!interaction.wasDeleted && !interaction.getCurrentPawn().isPlayer()):
				decideNextAction(interaction)
		GM.PROFILE.finish(interaction.id, 1.0)
		
	#print("PROCESSED: "+str(howManyToProcess))

#	for interaction in interactionsCopy:
#		#GM.PROFILE.start(interaction.id)
#		interaction.busyActionSeconds -= howManySeconds
#		interaction.processTime(howManySeconds)
#
#		if(interaction.busyActionSeconds <= 0 && !interaction.isBeingSpied() && !interaction.isWaitingForScene()):
#			interaction.doCurrentAction()
#			if(!interaction.wasDeleted && !interaction.getCurrentPawn().isPlayer()):
#				decideNextAction(interaction)
#
#		#GM.PROFILE.finish(interaction.id, 0.1)
	
	internalTick += 1
	if(internalTick >= howManyTicks):
		internalTick = 0
	
	GM.PROFILE.finish("interactions")
	GM.PROFILE.finish("processBusyAllInteractions("+str(howManySeconds)+")")

func getClosestInteraction() -> PawnInteractionBase:
	var result = null
	for interaction in interactions:
		if(interaction == null):# || interaction.isNew):
			continue
		if(result == null || interaction.busyActionSeconds < result.busyActionSeconds):
			if(!interaction.isBeingSpied() && !interaction.isWaitingForScene()):
				result = interaction
	return result

# GM.main.IS.spawnPawnWithTypeAt(CharacterType.Nurse, "loc")
func spawnPawnWithTypeAt(_type:String, _loc:String):
	return trySpawnPawnReturnPawn(_type, _loc)

func removePawnsWithType(_type:String, _allowReuse:bool = true):
	var toRem:Array = []
	for _charID in pawns:
		var thePawn:CharacterPawn = pawns[_charID]
		if(thePawn.getCharType() == _type):
			toRem.append(_charID)
	
	for theCharID in toRem:
		deletePawn(theCharID)
		if(_allowReuse):
			usedCharIDsToday.erase(theCharID)

func spawnPawn(charID, pawnTypeID:String="", _loc:String=""):
	if(charID == null):
		return null
	var character:BaseCharacter = GlobalRegistry.getCharacter(charID)
	if(character == null):
		return null
	if(pawnTypeID == ""):
		pawnTypeID = character.getCharType()
	var pawnType:PawnTypeBase = GlobalRegistry.getPawnType(pawnTypeID)
		
	var newPawn: CharacterPawn = CharacterPawn.new()
	newPawn.charID = charID
	
	if(pawns.has(charID)):
		deletePawn(charID)
	pawns[charID] = newPawn
	
	if(charID == "pc"):
		newPawn.setLocation(GM.pc.getLocation())
	elif(!_loc.empty()):
		newPawn.setLocation(_loc)
	else:
		var newLoc:String = "main_punishment_spot"
		
		if(pawnType != null):
			var possibleLocs:Array = pawnType.getSpawnLocations(character)
			if(possibleLocs.size() == 1):
				newLoc = possibleLocs[0]
			elif(possibleLocs.size() > 1):
				newLoc = GM.world.getSafeFromPCRandomRoom(possibleLocs, GM.pc.getLocation())
		
		newPawn.setLocation(newLoc)
	
	var loc = newPawn.getLocation()
	if(!pawnsByLoc.has(loc)):
		pawnsByLoc[loc] = {}
	pawnsByLoc[loc][charID] = true
	
	usedCharIDsToday[charID] = true
	
	newPawn.pawnTypeID = pawnTypeID
	newPawn.onSpawn()
	return newPawn

func spawnPawnIfNeeded(charID, pawnTypeID:String="", _loc:String = ""):
	if(hasPawn(charID)):
		return getPawn(charID)
	return spawnPawn(charID, pawnTypeID, _loc)

func deletePawn(charID):
	if(charID == null):
		return
	
	if(!pawns.has(charID)):
		return
	stopInteractionsForPawnID(charID)
	
	var pawn:CharacterPawn = pawns[charID]
	pawn.onDelete()
	
	pawn.isDeleted = true
	var loc = pawn.getLocation()
	var _ok = pawns.erase(charID)
	if(pawnsByLoc.has(loc)):
		var _ok2 = pawnsByLoc[loc].erase(charID)

func onPawnMoved(charID, oldLoc:String, newLoc:String):
	if(charID == null):
		return
	if(oldLoc == newLoc):
		return
	var pawn = getPawn(charID)
	if(pawn == null):
		return
	if(pawnsByLoc.has(oldLoc)):
		var _ok2 = pawnsByLoc[oldLoc].erase(charID)
		if(pawnsByLoc[oldLoc].empty()):
			var _ok3 = pawnsByLoc.erase(oldLoc)
	if(!pawnsByLoc.has(newLoc)):
		pawnsByLoc[newLoc] = {}
	pawnsByLoc[newLoc][charID] = true
	
	if(areInteractionsDisabled()):
		return
	
	var allNewPawns:Array = getPawnsAt(newLoc)
	for otherpawn in allNewPawns:
		if(otherpawn.charID == pawn.charID):
			continue
		
		if(otherpawn.onMeetWith(pawn, true)):
			break
		if(pawn.onMeetWith(otherpawn, false)):
			break

func getPawns() -> Dictionary:
	return pawns

func hasPawn(charID:String) -> bool:
	return pawns.has(charID)

func getPawn(charID:String) -> CharacterPawn:
	if(!pawns.has(charID)):
		return null
	return pawns[charID]

func getPawnsAt(loc:String) -> Array:
	if(!pawnsByLoc.has(loc)):
		return []
	var result := []
	
	for pawnID in pawnsByLoc[loc]:
		result.append(getPawn(pawnID))
	return result

func getPawnsNear(loc:String, maxDepth:int, maxDist:float=-1.0) -> Array:
	var result:Array = []
	var allRooms:Array
	if(maxDist >= 0.0):
		allRooms = GM.world.getConnectedRoomsNearLimitDistance(loc, maxDepth, maxDist)
	else:
		allRooms = GM.world.getConnectedRoomsNear(loc, maxDepth)
	
	for roomID in allRooms:
		result.append_array(getPawnsAt(roomID))
	return result

func getPawnIDsAt(loc:String) -> Array:
	if(!pawnsByLoc.has(loc)):
		return []
	var result := []
	
	for pawnID in pawnsByLoc[loc]:
		result.append(pawnID)
	return result

func getPawnIDsNear(loc:String, maxDepth:int, maxDist:float=-1.0) -> Array:
	var result:Array = []
	var allRooms:Array
	if(maxDist >= 0.0):
		allRooms = GM.world.getConnectedRoomsNearLimitDistance(loc, maxDepth, maxDist)
	else:
		allRooms = GM.world.getConnectedRoomsNear(loc, maxDepth)
	
	for roomID in allRooms:
		result.append_array(getPawnIDsAt(roomID))
	return result

func hasPawnsAt(loc:String) -> bool:
	if(!pawnsByLoc.has(loc)):
		return false
	if(pawnsByLoc[loc].size() > 0):
		return true
	return false

func hasPawnsAtIgnorePC(loc:String) -> bool:
	if(!pawnsByLoc.has(loc)):
		return false
	for pawnID in pawnsByLoc[loc]:
		if(pawnID != "pc"):
			return true
	return false

func getInteractionsAt(loc:String) -> Array:
	var result := []
	
	for interaction in interactions:
		if(interaction.getLocation() == loc):
			result.append(interaction)
	
	return result

func getInteractionsOfTypeAmount(id:String) -> int:
	var result:int = 0
	for interaction in interactions:
		if(interaction.wasDeleted):
			continue
		if(interaction.id == id):
			result += 1
	return result

func getInteractionsOfType(id:String) -> Array:
	var result:Array = []
	for interaction in interactions:
		if(interaction.wasDeleted):
			continue
		if(interaction.id == id):
			result.append(interaction)
	return result

# slow
func rebuildPawnsByLoc():
	pawnsByLoc.clear()
	
	for pawnID in pawns:
		var pawn = pawns[pawnID]
		var loc = pawn.getLocation()
		if(!pawnsByLoc.has(loc)):
			pawnsByLoc[loc] = {}
		pawnsByLoc[loc][pawnID] = true

func clearAll():
	for charID in pawns.keys():
		deletePawn(charID)
	pawns.clear()
	interactions.clear()

func beforeNewDay():
	deleteAllNonImportantPawns()

func afterNewDay():
	usedCharIDsToday.clear()
	spawnMorningWave()

func deleteAllNonImportantPawns():
	for interaction in interactions.duplicate():
		if(!interaction.shouldBeStoppedOnNewDay()):
			continue
		
		var involvedPawns = interaction.getInvolvedPawnIDs()
		stopInteraction(interaction)
		for thePawnID in involvedPawns:
			deletePawn(thePawnID)

func startInteraction(interactionID:String, involvedPawns:Dictionary, args:Dictionary = {}):
	var interaction = GlobalRegistry.createInteraction(interactionID)
	assert(interaction != null)
	interactions.append(interaction)
	
	if(!involvedPawns.empty()):
		var firstPawn = getPawn(involvedPawns[involvedPawns.keys()[0]])
		if(firstPawn != null):
			interaction.setLocation(firstPawn.getLocation())
	
	for pawnRole in involvedPawns:
		#var pawn = getPawn(involvedPawns[pawnRole])
		stopInteractionsForPawnID(involvedPawns[pawnRole])
		
	for pawnRole in involvedPawns:
		var pawn = getPawn(involvedPawns[pawnRole])
		pawn.setInteraction(interaction)
	
	#interaction.isNew = waitUntilNextProcess
	interaction.start(involvedPawns, args)

func stopInteraction(interaction:PawnInteractionBase):
	if(interaction == null || !interactions.has(interaction) || interaction.wasDeleted):
		return
	interaction.onStopped()
	interactions.erase(interaction)
	interaction.wasDeleted = true
	
	for pawnRole in interaction.involvedPawns:
		var pawn = getPawn(interaction.involvedPawns[pawnRole])
		if(pawn != null):
			pawn.setInteraction(null)

func stopInteractionsForPawnID(charID:String):
	for interaction in interactions.duplicate():
		for pawnRole in interaction.involvedPawns:
			if(interaction.involvedPawns[pawnRole] == charID):
				stopInteraction(interaction)
				break

func stopInteractionsForPawn(pawn):
	stopInteractionsForPawnID(pawn.charID)

# very slow
func recalculateAllAssignedGlobalTasks():
	for taskID in globalTasks:
		var theTask:GlobalTask = globalTasks[taskID]
		theTask.assigned.clear()
		theTask.assignedCached = 0
	
	for pawnID in pawns:
		var thePawn:CharacterPawn = getPawn(pawnID)
		var theInteraction:PawnInteractionBase = thePawn.getInteraction()
		if(theInteraction && theInteraction.id == "AloneInteraction"):
			var theGoal:InteractionGoalBase = theInteraction.goal
			if(theGoal):
				var theGlobalTaskID:String = theGoal.globalTask
				if(!theGlobalTaskID.empty() && globalTasks.has(theGlobalTaskID)):
					var theTask:GlobalTask = globalTasks[theGlobalTaskID]
					theTask.assigned.append(pawnID)
					theTask.assignedCached += 1
			

func checkOnMeetInteractions(pawn1, pawn2, pawn2Moved:bool):
	for interacitonID in GlobalRegistry.getInteractions():
		var interaction:PawnInteractionBase = GlobalRegistry.getInteractionRef(interacitonID)
		
		var shouldRunData = interaction.shouldRunOnMeet(pawn1, pawn2, pawn2Moved)
		
		if(shouldRunData[0]):
			startInteraction(interaction.id, shouldRunData[1], shouldRunData[2] if shouldRunData.size() > 2 else {})
			return true
			
	# Reacts here?
	if(pawn2.isPlayer() && GM.main.canShowPawns()):
		var pcPawn = pawn2
		var otherPawn = pawn1
		#if(pawn2.isPlayer()):
		#	pcPawn = pawn2
		#	otherPawn = pawn1
		
		if(otherPawn.canInterrupt()):
			if(!reactCooldowns.has(otherPawn.charID)):
				if(PawnReactions.doReact(pcPawn, otherPawn)):
					reactCooldowns[otherPawn.charID] = 1200
			
	return false

func getGlobalTasks() -> Dictionary:
	return globalTasks

func getGlobalTask(id:String) -> GlobalTask:
	if(!globalTasks.has(id)):
		return null
	return globalTasks[id]

func areInteractionsDisabled() -> bool:
	return interactionsDisabled

func getPawnCount() -> int:
	return pawns.size()

func calculatePawnDistribution() -> Dictionary:
	var result:Dictionary = {}
	
	for pawnTypeID in GlobalRegistry.getPawnTypes():
		var pawnType = GlobalRegistry.getPawnType(pawnTypeID)
		result[pawnTypeID] = pawnType.getDistributionWeight()
	
	return result

func trySpawnSpecialRelationshipPawn() -> bool:
	var allSpecial:Dictionary = GM.main.RS.special
	if(allSpecial.empty()):
		return false
	
	#for _i in 5:
	var theRandomSpecialCharID:String = RNG.pick(allSpecial)
	if(usedCharIDsToday.has(theRandomSpecialCharID)):
		#continue
		return false
	var theRelationship:SpecialRelationshipBase = allSpecial[theRandomSpecialCharID]
	if(theRelationship.shouldPreferToSpawnPawn()):
		spawnPawn(theRandomSpecialCharID)
		return true
	
	return false

func trySpawnPawn(specificPawnType = null, _loc:String = ""):
	return trySpawnPawnReturnPawn(specificPawnType, _loc) != null
	
func trySpawnPawnReturnPawn(specificPawnType = null, _loc:String = ""):
	var randomPawnType = specificPawnType
	if(randomPawnType == null):
		randomPawnType = RNG.pickWeightedDict(pawnDistribution)
		if(randomPawnType == null):
			return null
	
	var pawnType:PawnTypeBase = GlobalRegistry.getPawnType(randomPawnType)
	if(pawnType == null || !pawnType.shouldSpawnPawns()):
		return null
	
	var pickedRandomCharID:String = pawnType.tryPickCharacterID()
	if(pickedRandomCharID != ""):
		return spawnPawn(pickedRandomCharID, randomPawnType, _loc)
	
	# Generating a new npc
	var generatedRandomCharID:String = pawnType.generateCharacterID()
	if(generatedRandomCharID != ""):
		return spawnPawn(generatedRandomCharID, randomPawnType, _loc)
	
	return null
	
func processAllPawnsNoInteractions(howManySeconds:int):
	interactionsDisabled = true
	processTime(howManySeconds)
	interactionsDisabled = false

func spawnMorningWave():
	if(pawnDistribution.empty()):
		return
	var howManyToSpawnF:float = getMaxPawnCount()
	howManyToSpawnF *= RNG.randf_range(0.7, 0.9)
	var howManyToSpawn:int = int(howManyToSpawnF)
	
	var totalDistAm:float = 0
	for charType in pawnDistribution:
		totalDistAm += pawnDistribution[charType]
	
	for charType in pawnDistribution:
		var share:float = float(pawnDistribution[charType]) / totalDistAm
		var am:int = int(round(share * howManyToSpawn))
		
		for _i in am:
			trySpawnPawn(charType)
	
	#print("THERE ARE NOW "+str(getPawnCount())+" PAWNS")
	processAllPawnsNoInteractions(60*RNG.randi_range(150,170))

func checkAddNewPawns():
	if(GM.main.getTime() >= 19*60*60): # No new pawns in the evening
		return
	if(GM.main.isInDungeon()): # No pawn activity while in a dungeon
		return
	
	var maxPawns:int = getMaxPawnCount()
	var curPawns:int = getPawnCount()
	
	if(curPawns >= maxPawns || maxPawns <= 0):
		return
	
	var fullNess:float = float(curPawns) / float(maxPawns)
	
	var chanceToAddNew:float = (1.0 - fullNess) * 10.0
	
	if(!RNG.chance(chanceToAddNew)):
		return
	
	if(trySpawnSpecialRelationshipPawn()):
		return
	trySpawnPawn()

func updatePCLocation():
	if(!pawns.has("pc")):
		spawnPawn("pc")
	
	var pawn:CharacterPawn = getPawn("pc")
	if(pawn == null):
		return
	
	var latestPCLoc:String = GM.pc.getLocation()
	pawn.setLocation(latestPCLoc)

func getAllUnconsciousPawns() -> Array: # The ones that can be saved
	var allUnconInteractions:Array = getInteractionsOfType("Unconscious")
	
	var result:Array = []
	for interaction in allUnconInteractions:
		if(!interaction.canNurseSave()):
			continue
		result.append(interaction.getRolePawn("main"))
	return result

func getExtraText() -> String:
	return extraText

func hasExtraText() -> bool:
	return !extraText.empty()

func resetExtraText():
	extraText = ""

func saynnExtra(newT:String):
	extraText += newT + "\n\n"

func getAvailableNursesAmount() -> int:
	var result:int = 0
	
	for pawnID in pawns:
		var pawn:CharacterPawn = pawns[pawnID]
		if(pawn.isNurse() && pawn.canBeInterrupted()):
			result += 1
	
	return result

func wasCharIDUsedToday(charID:String) -> bool:
	if(usedCharIDsToday.has(charID)):
		return true
	return false

# allow pawns chasing the player to play their scenes back to back
func startNextPlayerScene() -> bool:
	var pc:CharacterPawn = getPawn("pc")
	if(pc == null || !pc.canBeInterrupted()):
		return false
	var pcLocation:String = pc.getLocation()
	for pawnID in pawns:
		var pawn:CharacterPawn = pawns[pawnID]
		if(pawn.getLocation() != pcLocation):
			continue
		var interaction:PawnInteractionBase = pawn.getInteraction()
		if(interaction != null && interaction.startNextPlayerScene()):
			return true
	return false
