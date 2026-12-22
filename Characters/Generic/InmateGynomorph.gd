extends Character

func _init():
	id = "inmateGynomorph"
	disableSerialization = true
	
func _getName():
	return "%s inmate" % NpcGender.getVisibleName(NpcGender.Gynomorph)

func getGender():
	return Gender.Androgynous
	
func getSmallDescription() -> String:
	return "Generic %s inmate" % NpcGender.getVisibleName(NpcGender.Gynomorph)

func getSpecies():
	return ["canine"]

