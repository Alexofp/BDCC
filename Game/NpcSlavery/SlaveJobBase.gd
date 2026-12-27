extends Reference
class_name SlaveJobBase

var id:String = "error"

var skillConditions:Dictionary = {}

const DEBUG_IGNORE_SKILL_CONDITIONS:bool = false

var npcSlave

func getName() -> String:
	return "FILL ME"

func getStartMessage() -> String:
	return "Your slave will now do this job!"

func canStart(_npcSlave) -> bool:
	return true

func canStartFinal(_npcSlave) -> bool:
	if(!DEBUG_IGNORE_SKILL_CONDITIONS):
		for theSkill in skillConditions:
			var theRequiredAm:int = skillConditions[theSkill]
			var theHasAm:int = _npcSlave.getSlaveSkill(theSkill)
			if(theHasAm < theRequiredAm):
				return false
	
	return canStart(_npcSlave)

func shouldSpawnPawn() -> bool:
	return false

func preventWandering() -> bool:
	return false

func onStart():
	pass

func onStop():
	pass

func hoursPassed(_hours:int):
	pass

# Called roughly every 10 minutes. Pawn might be null
func processSometimes():
	pass

func onNewDay():
	pass

func getGoalScore(_pawn, _goalID:String) -> float:
	return -1.0 # Values < 0.0 get ignored

func getGoalScoreKeep(_pawn, _goalID:String, _goal) -> float:
	return -1.0

func onInteractionEvent(_eventID:String, _args:Dictionary):
	pass

func onMeetWithOwner(_pawn):
	pass

func getPawn():
	return npcSlave.getPawn()

func getCharacter():
	return npcSlave.getChar()

func setNpcSlave(_npcSlave):
	npcSlave = _npcSlave

func getNpcSlave():
	return npcSlave

func getAloneGoals() -> Array:
	return []

func getButtons() -> Array:
	return [
#		{
#			id = "doSomething",
#			name = "Meow",
#			desc = "Do something",
#			disabled = false,
#			args = [],
#		},
	]

func doButton(_id:String, _args:Array):
	pass

func getJobInfoTextLines() -> Array:
	return []

func onMilkedByEliza(_reportText:String):
	pass

func saveData() -> Dictionary:
	return {}

func loadData(_data:Dictionary):
	pass
