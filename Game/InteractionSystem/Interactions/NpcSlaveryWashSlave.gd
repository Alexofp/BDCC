extends PawnInteractionBase

var sstate:String = "" # undress, shower

func _init():
	id = "NpcSlaveryWashSlave"

func start(_pawns:Dictionary, _args:Dictionary):
	doInvolvePawn("sub", _pawns["sub"])
	doInvolvePawn("target", _pawns["target"])
	setState("", "sub")

func getOutputText():
	if(sstate == "shower"):
		return "{sub.name} and {target.name} are showering!"
	if(sstate == "undress"):
		return "{sub.name} and {target.name} have undressed and are now going into the showers!"
	return "{sub.name} and {target.name} are heading to the shower!"

func getActions() -> Array:
	return [
		{
			id = "go",
			name = "Go",
			desc = "Do something",
			score = 1.0,
			args = {},
			time = (60 if sstate == "" else 180),
		},
	]

func doAction(_id:String, _args:Dictionary, _context:Dictionary):
	if(_id == "go"):
		if(sstate == ""):
			if(GM.main.SCI.hasUpgrade("shower1")):
				goTowards("med_researchlab")
				if(getLocation() == "med_researchlab"):
					sstate = "undress"
			else:
				goTowards("main_dressing1")
				if(getLocation() == "main_dressing1"):
					sstate = "undress"
		elif(sstate == "undress"):
			if(getLocation() == "main_dressing1"):
				setLocation("main_shower1")
			sstate = "shower"
		elif(sstate == "shower"):
			var sub = getCharByRole("sub")
			var target = getCharByRole("target")
			if(GM.main.SCI.hasUpgrade("shower1")):
				GM.main.addMessage(sub.getName()+" just washed your slave named "+target.getName()+" in the Biolab shower.")
				GM.main.SCI.doNPCShower(sub)
				GM.main.SCI.doNPCShower(target)
				if(GM.main.SCI.hasUpgrade("shower2") && (sub.isPregnant() || !sub.hasAnyWomb())):
					GM.main.SCI.doNPCShowerInside(sub)
				if(GM.main.SCI.hasUpgrade("shower2") && (target.isPregnant() || !target.hasAnyWomb())):
					GM.main.SCI.doNPCShowerInside(target)
			else:
				GM.main.addMessage(sub.getName()+" just washed your slave named "+target.getName()+" in the shower.")
				sub.afterTakingAShower()
				target.afterTakingAShower()
			sub.getNpcSlavery().addExperience(10)
			stopMe()

func getAnimData() -> Array:
	if(sstate == "shower"):
		return [StageScene.ShoweringDuo, "shower", {pc="target", npc="sub", bodyState={naked=true, leashedBy="sub"}, npcBodyState={naked=true}}]
	if(sstate == "undress"):
		return [StageScene.Duo, "stand", {pc="target", npc="sub", bodyState={naked=true, leashedBy="sub"}, npcBodyState={naked=true}}]
	return [StageScene.Duo, "walk", {pc="target", npc="sub", npcAction="walk", flipNPC=true, bodyState={leashedBy="sub"}}]

func getActivityIconForRole(_role:String):
	if(_role == "target"):
		return RoomStuff.PawnActivity.Shower
	else:
		return RoomStuff.PawnActivity.None

func getPreviewLineForRole(_role:String) -> String:
	if(_role == "target"):
		return "{target.name} is being led by {sub.name} to the showers."
	if(_role == "sub"):
		return "{sub.name} is escorting {target.name} to the showers."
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
