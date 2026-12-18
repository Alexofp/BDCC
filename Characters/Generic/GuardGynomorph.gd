extends Character

func _init():
	id = "gynomorphguard"
	
func _getName():
	return "%s Guard" % NpcGender.getVisibleName(NpcGender.Gynomorph)

func getGender():
	return Gender.Female
	
func getSmallDescription() -> String:
	return "Generic %s guard" % NpcGender.getVisibleName(NpcGender.Gynomorph)

func getSpecies():
	return ["canine"]

func createBodyparts():
	var penis:BodypartPenis = GlobalRegistry.createBodypart("caninepenis")
	penis.lengthCM = 21
	giveBodypartUnlessSame(penis)
