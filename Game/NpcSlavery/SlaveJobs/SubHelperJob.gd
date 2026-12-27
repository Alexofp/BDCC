extends SlaveJobBase

var willWashSlaves:bool = true
var willHelpGiveBirth:bool = true
var hasAnyJobs:bool = false # No need to save

const HELP_WASH:int = 0
const HELP_GIVE_BIRTH:int = 1

func _init():
	id = "SubHelperJob"
	
	skillConditions = {
		SlaveType.Submissive: 15,
	}

func getName() -> String:
	return "Slave helper"

func getStartMessage() -> String:
	return "Your slave will now wash your other slaves and help them give birth!"

func getButtons() -> Array:
	return [
		{
			id = "willWashSlaves",
			name = "Toggle washing",
			desc = "Should your slave wash other slaves",
		},
		{
			id = "willHelpGiveBirth",
			name = "Toggle birth",
			desc = "Should your slave help other slaves give birth",
		},
	]

func doButton(_id:String, _args:Array):
	if(_id == "willWashSlaves"):
		willWashSlaves = !willWashSlaves
		if(willWashSlaves):
			GM.main.addMessage("Your slave will help wash other slaves.")
		else:
			GM.main.addMessage("Your slave will NOT help wash other slaves.")
	if(_id == "willHelpGiveBirth"):
		willHelpGiveBirth = !willHelpGiveBirth
		if(willHelpGiveBirth):
			GM.main.addMessage("Your slave will help other slaves give birth.")
		else:
			GM.main.addMessage("Your slave will NOT help other slaves give birth.")

func getJobInfoTextLines() -> Array:
	return [
		"Will"+(" NOT" if !willWashSlaves else "")+" help wash other slaves.",
		"Will"+(" NOT" if !willHelpGiveBirth else "")+" help other slaves give birth.",
	]

func shouldSpawnPawn() -> bool:
	return false # We will spawn the pawn ourselves

func preventWandering() -> bool:
	if(hasAnyJobs): # If we have anyone to help, go back to the cell
		return true
	return false

func processSometimes():
	hasAnyJobs = false
	var _pawn = getPawn()
	if(!willWashSlaves && !willHelpGiveBirth):
		return
	if(!getNpcSlave().canDoAnyJobTask()):
		return
	var toHelp:Array = getCharToHelpAndHow()
	if(!toHelp.empty()):
		hasAnyJobs = true
		if(!_pawn):
			startHelp(toHelp[0], toHelp[1])
			return

func getCharToHelpAndHow() -> Array: #[ char1, WASH ] or []
	var theSlaveChars:Array = getNotBusySlaves()
	if(willHelpGiveBirth):
		for theSlave in theSlaveChars:
			if(!theSlave.isReadyToGiveBirth()):
				continue
			return [theSlave, HELP_GIVE_BIRTH]
	if(willWashSlaves):
		for theSlave in theSlaveChars:
			if(!theSlave.hasShowerableStatusEffect()):
				continue
			return [theSlave, HELP_WASH]
	return []

func startHelp(_otherSlave:BaseCharacter, _kind:int):
	var theLoc:String = GM.pc.getCellLocation()
	var _ourID:String = getCharacter().getID()
	var _otherID:String = _otherSlave.getID()
	var _ourPawn = GM.main.IS.spawnPawnIfNeeded(_ourID, "", theLoc)
	var _otherPawn = GM.main.IS.spawnPawnIfNeeded(_otherID, "", theLoc)
	
	getNpcSlave().addTired(2)
	
	if(_kind == HELP_WASH):
		GM.main.IS.startInteraction("NpcSlaveryWashSlave", {sub=_ourID, target=_otherID})
	elif(_kind == HELP_GIVE_BIRTH):
		GM.main.IS.startInteraction("NpcSlaveryHelpGiveBirth", {sub=_ourID, target=_otherID})

func getNotBusySlaves() -> Array:
	var result:Array = []
	var slaveIDs = GM.main.getPCSlavesIDs()
	for slaveID in slaveIDs:
		var otherSlave:BaseCharacter = GlobalRegistry.getCharacter(slaveID)
		if(getCharacter() == otherSlave):
			continue
		if(GM.main.characterIsVisible(slaveID)):
			continue
		var npcSlavery:NpcSlave = otherSlave.getNpcSlavery()
		if(!npcSlavery):
			continue
		if(npcSlavery.isBusyWithActivity()):
			continue
		var thePawn = GM.main.IS.getPawn(slaveID)
		if(thePawn && !thePawn.canBeInterrupted()): # pawns that can be interrupted will be yoinked back to the cell
			continue
		result.append(otherSlave)
	return result

func saveData() -> Dictionary:
	return {
		wws = willWashSlaves,
		whgb = willHelpGiveBirth,
	}

func loadData(_data:Dictionary):
	willWashSlaves = SAVE.loadVar(_data, "wws", true)
	willHelpGiveBirth = SAVE.loadVar(_data, "whgb", true)
