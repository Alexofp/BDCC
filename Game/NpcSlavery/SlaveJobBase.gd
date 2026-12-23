extends Reference
class_name SlaveJobBase

var id:String = "error"

var npcSlave

func getName() -> String:
	return "FILL ME"

func getStartMessage() -> String:
	return "Your slave will now do this job!"

func canStart(_npcSlave) -> bool:
	return true

func shouldSpawnPawn() -> bool:
	return false

func onStart():
	pass

func onStop():
	pass

func hoursPassed(_hours:int):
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

func saveData() -> Dictionary:
	return {}

func loadData(_data:Dictionary):
	pass
