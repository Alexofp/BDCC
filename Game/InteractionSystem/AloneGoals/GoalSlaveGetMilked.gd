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
	return 10.0

func getText():
	if(getLocation() == "medical_nursery"):
		return "{main.name} is being milked!"
	return "{main.name} is heading to Eliza Quinn to get milked!"

func getActions() -> Array:
	if(getLocation() == "med_milkingroom"):
		return [
			{
				id = "getMilked",
				name = "Get milked!",
				desc = "Do something",
				score = 1.0,
				args = {},
				time = 300,
			},
		]
	return [
		{
			id = "go",
			name = "Go!",
			desc = "Do something",
			score = 1.0,
			args = {},
			time = 60,
		},
	]

func doAction(_id:String, _args:Dictionary):
	if(_id == "go"):
		goTowards("med_milkingroom")
	if(_id == "getMilked"):
		var fluidsGot:Dictionary = GM.main.SCI.doMilkCharacter(getPawn().getChar())
		var lastReport:String = ""
		if(fluidsGot.empty()):
			lastReport = " - Nothing"
			return
		lastReport = ""
		for fluidID in fluidsGot:
			var theFluidOBJ:FluidBase = GlobalRegistry.getFluid(fluidID)
			var fluidName:String = theFluidOBJ.getVisibleName() if theFluidOBJ != null else fluidID
			
			lastReport += " - "+fluidName+": "+str(Util.roundF(fluidsGot[fluidID], 1))+" ml"
		var theSlave:NpcSlave = getPawn().getNpcSlavery()
		if(theSlave):
			var theJob:SlaveJobBase = theSlave.job
			if(theJob):
				theJob.onMilkedByEliza(lastReport)
		completeGoal()

func getAnimData() -> Array:
	if(getLocation() != "med_milkingroom"):
		return [StageScene.Solo, "walk", {pc="main"}]
	return [StageScene.MilkingStallSolo, "start", {pc="main"}]

func getActivityIcon():
	return RoomStuff.PawnActivity.Milking
