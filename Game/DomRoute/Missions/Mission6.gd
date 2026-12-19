extends MissionBase

func _init():
	id = "Mission6"
	name = "Big talk"
	desc = "It's time to recruit Alex Rynard."
	
	startScene = "DomM6s1Intro"
	requiredMissions = ["Mission5"]
	
	flags = {
		"b": flag(FlagType.Bool), # Did we catch Alex
		"plan": flag(FlagType.Text), # "seduction" "intimidation"
	}
	
	decisions = {
		"plan": {
			name = "Plan",
			outcomes = {
				"seduction": {
					text = "Seduction",
					effects = [
						DECISION_EFFECT_KAIT_LOVE,
					],
					kaitLine = "Kinda glad that I wasn't the one who got turned into a drone.",
					avyLine = "Kait's seduction idea failed. Color me surprised. We should have just attacked the guy.",
				},
				"intimidation": {
					text = "Intimidation",
					effects = [
						DECISION_EFFECT_AVY_LOVE,
					],
					kaitLine = "Being a drone felt weird. Like my limbs were being pulled by strings.",
					avyLine = "More and more I realize that I should talk less and punch more.",
				},
			},
		}
	}
	
	rewardExp = 400
	rewardCredits = 25

func onMissionStart():
	setMissionMarker("eng_near_lab")
	pass

func getObjectives() -> Array:
	var result:Array = []
	
	result.append("Find Alex Rynard in the engineering block.")
	if(getFlag("b", false)):
		result.append("Recruit Alex Rynard!")
	
	return result

func getStartSceneButtonsLoc(_loc:String) -> Array:
	#if(!getFlag("s2", false) && _loc == "cellblock_red_nearcell"): # Check flags
	#	return [startSceneButton("DomM2s2", [], "Mission", "Meet your team here and look for Ferri!")]
	
	return []

func onSceneStart(_sceneID:String, _args:Array):
	if(_sceneID == "DomM6s2SentinelX"):
		clearMissionMarkers()
		#setFlag("t", true)
	pass

func onSimpleScene(_eventID:String, _args:Array, _scene):
	pass

func getEventSceneLoc(_loc:String) -> Array:
	if(_loc in ["eng_near_lab"]):
		return ["DomM6s2SentinelX", []]

	return [] # [sceneid, args]
