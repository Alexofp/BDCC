extends SlaveJobBase

var earnedCreds:int = 0
var gaveCredsToday:bool = false

func _init():
	id = "ProstitutionJob"

func getName() -> String:
	return "Prostitution"

func getStartMessage() -> String:
	return "Your slave will now prostitute themselves when they can!"

func shouldSpawnPawn() -> bool:
	return true

func hoursPassed(_hours:int):
	var theSlave:NpcSlave = getNpcSlave()
	var _slutSkill:int = theSlave.getSlaveSkill(SlaveType.Slut) #TODO: USE ME
	
	if(theSlave.getPawn()):
		theSlave.addTired(RNG.randf_range(0.2, 0.8))

func getGoalScore(_pawn, _goalID:String) -> float:
	var theTiredEffect:float = getNpcSlave().getTiredEffect()
	if(theTiredEffect >= 0.9):
		if(!gaveCredsToday):
			if(_goalID == InteractionGoal.SlaveMeetDom):
				return 0.9
			if(_goalID == InteractionGoal.SlaveLeave):
				return 0.0 # No leaving until we give creds
		else:
			if(_goalID == InteractionGoal.SlaveLeave):
				return 0.7
	
	elif(_goalID == InteractionGoal.Prostitute):
		return 0.5
	return -1.0 # Values < 0.0 get ignored

func onInteractionEvent(_eventID:String, _args:Dictionary):
	if(_eventID == "slutPaid"):
		var howMuch:int = _args["credits"] if _args.has("credits") else 1
		earnedCreds += howMuch
		getNpcSlave().addExperience(2)
	if(_eventID == "slutReturnedCredits"):
		var howMuch:int = _args["credits"] if _args.has("credits") else 1
		earnedCreds -= howMuch
	pass

func onMeetWithOwner(_pawn):
	GM.main.runScene("SlutProstitutionReceiveCredits", [_pawn.getID(), earnedCreds])
	earnedCreds = 0
	gaveCredsToday = true

func onNewDay():
	gaveCredsToday = false

func saveData() -> Dictionary:
	return {
		ec = earnedCreds,
		gct = gaveCredsToday,
	}

func loadData(_data:Dictionary):
	earnedCreds = SAVE.loadVar(_data, "ec", 0)
	gaveCredsToday = SAVE.loadVar(_data, "gct", false)
