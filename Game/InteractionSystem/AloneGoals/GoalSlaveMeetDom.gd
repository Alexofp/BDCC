extends InteractionGoalBase

func getScore(_pawn:CharacterPawn) -> float:
	if(_pawn.isSlaveToPlayer()):
		var npcSlave:NpcSlave = _pawn.getNpcSlavery()
		var theScore:float = npcSlave.getGoalScore(_pawn, id)
		if(theScore >= 0.0):
			return theScore
	return 0.0

func getKeepScore() -> float:
	var _pawn:CharacterPawn = getPawn()
	if(_pawn.isSlaveToPlayer()):
		var npcSlave:NpcSlave = _pawn.getNpcSlavery()
		var theScore:float = npcSlave.getGoalScoreKeep(_pawn, id, self)
		if(theScore >= 0.0):
			return theScore
	return 100.0

func getText():
	return "{main.name} is trying to meet with you.."

func getActions() -> Array:
	return [
		{
			id = "go",
			name = "Go",
			desc = "Do something",
			score = 1.0,
			args = {},
			time = 30,
		},
	]

func doAction(_id:String, _args:Dictionary):
	if(_id == "go"):
		var theSlave:NpcSlave = getPawn().getNpcSlavery()
		if(!theSlave || !theSlave.hasJob()):
			completeGoal()
			return
		
		var leaveTarget:String = GM.pc.getLocation()
		var room = GM.world.getRoomByID(leaveTarget)
		if(room != null && !room.isOfflimitsForInmates()):
			goTowards(leaveTarget)
			goTowards(leaveTarget)
		if(GM.main.IS.hasPawn("pc") && GM.main.IS.getPawn("pc").canBeInterrupted()):
			if(getLocation() == leaveTarget):
				completeGoal()
				
				if(theSlave.job):
					theSlave.job.onMeetWithOwner(getPawn())
				
				#GM.main.runScene("SlutProstitutionReceiveCredits", [getPawn().charID])
		

func getAnimData() -> Array:
	return [StageScene.Solo, "walk", {pc="main"}]

func getActivityIcon():
	return RoomStuff.PawnActivity.None
