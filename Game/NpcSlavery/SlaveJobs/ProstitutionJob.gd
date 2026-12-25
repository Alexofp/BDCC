extends SlaveJobBase

var earnedCreds:int = 0
var gaveCredsToday:bool = false
var workedHours:int = 0
var clientAmount:int = 0

func _init():
	id = "ProstitutionJob"
	
	skillConditions = {
		SlaveType.Slut: 5,
	}

func getName() -> String:
	return "Prostitution"

func getStartMessage() -> String:
	return "Your slave will now prostitute themselves when they can!"

func shouldSpawnPawn() -> bool:
	return getNpcSlave().getTiredEffect() < 0.9

func hoursPassed(_hours:int):
	var theSlave:NpcSlave = getNpcSlave()
	
	if(theSlave.getPawn()):
		var _slutSkill:int = theSlave.getSlaveSkill(SlaveType.Slut)
		theSlave.addTired(5.0*RNG.randf_range(0.7, 1.3)/calcHoursOfWork(_slutSkill))
		workedHours += _hours

func calcHoursOfWork(_slutSkill:int) -> float:
	if(_slutSkill < 8):
		return 4.0
	if(_slutSkill < 10):
		return 5.0
	if(_slutSkill < 12):
		return 7.0
	if(_slutSkill < 14):
		return 9.0
	return 12.0

func getGoalScore(_pawn, _goalID:String) -> float:
	var theTiredEffect:float = getNpcSlave().getTiredEffect()
	if(theTiredEffect >= 0.9):
		if(!gaveCredsToday):
			if(_goalID == InteractionGoal.SlaveMeetDom):
				return 0.9
			if(_goalID == InteractionGoal.SlaveLeave):
				return 0.0 # No leaving until we give creds
		else:
			if(_goalID == InteractionGoal.SlaveMeetDom):
				return 0.0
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
		clientAmount += 1
	if(_eventID == "slutReturnedCredits"):
		var howMuch:int = _args["credits"] if _args.has("credits") else 1
		earnedCreds -= howMuch
	pass

func onMeetWithOwner(_pawn):
	GM.main.runScene("SlutProstitutionReceiveCredits", [_pawn.getID(), earnedCreds, workedHours])
	earnedCreds = 0
	workedHours = 0
	gaveCredsToday = true
	clientAmount = 0

func onNewDay():
	gaveCredsToday = false
	workedHours = 0

func getAloneGoals() -> Array:
	return [InteractionGoal.SlaveMeetDom]

func getJobInfoTextLines() -> Array:
	return [
		"Worked for "+str(workedHours)+" hour"+("s" if workedHours != 1 else "")+" today",
		"Had "+str(clientAmount)+" client"+("s" if clientAmount != 1 else ""),
		"Earned "+str(earnedCreds)+" credit"+("s" if clientAmount != 1 else ""),
	]

func saveData() -> Dictionary:
	return {
		ec = earnedCreds,
		gct = gaveCredsToday,
		wh = workedHours,
		ca = clientAmount,
	}

func loadData(_data:Dictionary):
	earnedCreds = SAVE.loadVar(_data, "ec", 0)
	gaveCredsToday = SAVE.loadVar(_data, "gct", false)
	workedHours = SAVE.loadVar(_data, "wh", 0)
	clientAmount = SAVE.loadVar(_data, "ca", 0)
