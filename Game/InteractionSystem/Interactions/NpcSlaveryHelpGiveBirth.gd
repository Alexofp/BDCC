extends PawnInteractionBase

var sstate:String = "" # nursery

func _init():
	id = "NpcSlaveryHelpGiveBirth"

func start(_pawns:Dictionary, _args:Dictionary):
	doInvolvePawn("sub", _pawns["sub"])
	doInvolvePawn("target", _pawns["target"])
	setState("", "sub")

func getOutputText():
	if(sstate == "nursery"):
		return "{target.name} is giving birth!"
	return "{sub.name} is leading {target.name} to the nursery!"

func getActions() -> Array:
	return [
		{
			id = "go",
			name = "Go",
			desc = "Do something",
			score = 1.0,
			args = {},
			time = (60 if sstate == "" else 300),
		},
	]

func doAction(_id:String, _args:Dictionary, _context:Dictionary):
	if(_id == "go"):
		if(sstate == ""):
			goTowards("medical_nursery")
			if(getLocation() == "medical_nursery"):
				sstate = "nursery"
		elif(sstate == "nursery"):
			var sub = getCharByRole("sub")
			var target = getCharByRole("target")

			var bornChilds = target.giveBirth()
			var bornChildAmount = bornChilds.size()
			var bornString = GM.CS.getChildBirthInfoString(bornChilds)

			if(bornChildAmount > 0):
				GM.main.addLogMessage("News (Slave)", "You just received news that "+target.getName()+" was just brought into nursery by "+sub.getName()+" where "+target.heShe()+" gave birth to "+str(bornChildAmount)+" kid"+("s" if bornChildAmount != 1 else "")+":\n\n"+bornString)

			sub.getNpcSlavery().addExperience(30)
			target.getNpcSlavery().addExperience(50)
			stopMe()

func getAnimData() -> Array:
	if(sstate == "nursery"):
		return [StageScene.GivingBirth, "birth", {pc="target", bodyState={naked=true}}]
	return [StageScene.Duo, "walk", {pc="target", npc="sub", npcAction="walk", flipNPC=true, bodyState={leashedBy="sub"}}]

func getActivityIconForRole(_role:String):
	if(_role == "target"):
		return RoomStuff.PawnActivity.GiveBirth
	else:
		return RoomStuff.PawnActivity.None

func getPreviewLineForRole(_role:String) -> String:
	if(_role == "target"):
		return "{target.name} is being led by {sub.name} to the nursery."
	if(_role == "sub"):
		return "{sub.name} is escorting {target.name} to the nursery."
	return .getPreviewLineForRole(_role)

func isRoleOnALeash(_role:String) -> bool:
	if(_role == "target"):
		return true
	return false

func isRoleLeashing(_role:String) -> bool:
	if(_role == "sub"):
		return true
	return false

func saveData():
	var data = .saveData()

	data["s"] = sstate
	return data

func loadData(_data):
	.loadData(_data)

	sstate = SAVE.loadVar(_data, "s", "")
