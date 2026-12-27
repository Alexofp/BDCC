extends SlaveJobBase

var lastReport:String = ""
var readyToGo:bool = false
var gotMilkedToday:bool = false

func _init():
	id = "GettingMilkedJob"
	
	skillConditions = {
	}

func getName() -> String:
	return "Milking"

func getStartMessage() -> String:
	return "Your slave will now visit the medical wing to get milked every morning."

func canStart(_npcSlave) -> bool:
	# Check Eliza's content flags here
	if(!DEBUG_IGNORE_SKILL_CONDITIONS && !GlobalRegistry.getModule("ElizaModule").canSendSlavesToBeMilked()):
		return false
	return true

func shouldSpawnPawn() -> bool:
	return readyToGo && !gotMilkedToday && getNpcSlave().canDoAnyJobTask()

func processSometimes():
	if(!readyToGo):
		readyToGo = RNG.chance(30) # Make them lazy to spread them out a bit more rather than all slaves spawning together

func getGoalScore(_pawn, _goalID:String) -> float:
	if(readyToGo && !gotMilkedToday):
		if(_goalID == InteractionGoal.SlaveGetMilked):
			return 0.7
		if(_goalID == InteractionGoal.SlaveLeave):
					return 0.0
	return -1.0

func onNewDay():
	readyToGo = false
	gotMilkedToday = false

func onStart():
	readyToGo = true

func getAloneGoals() -> Array:
	return [InteractionGoal.SlaveGetMilked]

func getJobInfoTextLines() -> Array:
	return [
		"Got milked today: "+str("Yes" if gotMilkedToday else "Not yet"),
		"Last report:\n"+(lastReport if !lastReport.empty() else "- Empty")
	]

func onMilkedByEliza(_reportText:String):
	gotMilkedToday = true
	lastReport = _reportText

func saveData() -> Dictionary:
	return {
		rtg = readyToGo,
		gmt = gotMilkedToday,
		lr = lastReport,
	}

func loadData(_data:Dictionary):
	readyToGo = SAVE.loadVar(_data, "rtg", false)
	gotMilkedToday = SAVE.loadVar(_data, "gmt", false)
	lastReport = SAVE.loadVar(_data, "lr", "")
