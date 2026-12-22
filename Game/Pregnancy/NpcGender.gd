extends Object
class_name NpcGender

const Male = "male"
const Female = "female"
const Gynomorph = "gynomorph"
const Herm = "herm"
const Andromorph = "andromorph"
const Maleherm = "maleherm"

static func getAll():
	return [Male, Female, Gynomorph, Herm, Andromorph, Maleherm]

static func getAllWithPenis():
	return [Male, Gynomorph, Herm, Maleherm]

static func getAllWithVagina():
	return [Female, Herm, Andromorph, Maleherm]

static func getVisibleName(gender):
	return OPTIONS.getGenderOverrideName(gender, getDefaultVisibleName(gender))

static func getDefaultVisibleName(gender):
	if (gender == Male):
		return "Male"
	elif(gender == Female):
		return "Female"
	elif(gender == Gynomorph):
		return "Gynomorph"
	elif(gender == Herm):
		return "Herm"
	elif(gender == Andromorph):
		return "Andromorph"
	elif(gender == Maleherm):
		return "Maleherm"
	
	return "???"

static func getOptionsDesc(gender):
	if(gender == Male):
		return "Penis"
	if(gender == Female):
		return "Breasts,Vagina"
	if(gender == Gynomorph):
		return "Breasts,Penis"
	if(gender == Herm):
		return "Breasts,Penis,Vagina"
	if(gender == Andromorph):
		return "Vagina"
	if(gender == Maleherm):
		return "Vagina,Penis"
	
	return "???"

static func getVisibleNameColored(gender):
	var theName = getVisibleName(gender)
	var theColor = getColorString(gender)
	
	return "[color="+str(theColor)+"]"+str(theName)+"[/color]"

static func getGenderExplanation(gender):
	if(gender == Gynomorph):
		return "Female with a penis but no pussy"
	if(gender == Herm):
		return "Female with a penis and a pussy"
	if(gender == Andromorph):
		return "Male with a pussy and no penis"
	if(gender == Male):
		return "Male with a penis"
	if(gender == Female):
		return "Female with a pussy"
	if(gender == Maleherm):
		return "Male with a pussy and a penis"
	return null

static func getColorString(gender):
	if(gender in [Male, Andromorph]):
		return "#5696EA"
	if(gender in [Female]):
		return "#FF837A"
	if(gender in [Gynomorph, Herm]):
		return "#BA82FF"
	if(gender in [Maleherm]):
		return "#3F4CEA"
	if(gender in []):
		return "#77D86C"
	return "#FF0000"

static func generate():
	var variants = [
		[Male, 50],
		[Female, 50],
		[Gynomorph, 10],
		[Herm, 10],
		[Andromorph, 10],
		[Maleherm, 10]
	]
	
	return RNG.pickWeightedPairs(variants)

static func toNormalGender(gender):
	if(gender in [Male, Andromorph]):
		return Gender.Male
	if(gender in [Female]):
		return Gender.Female
	if(gender in [Gynomorph, Herm, Maleherm]):
		return Gender.Androgynous
	return Gender.Male

# Used for converting genders for dynamic npcs
static func fromNormalGender(thegender):
	if(thegender == Gender.Male):
		return Male
	if(thegender == Gender.Female):
		return Female
	if(thegender == Gender.Androgynous):
		return Herm
	return Female

static func getDefaultWeight(gender):
	if(gender in [Male, Female]):
		return 1.0
	if(gender in [Herm, Maleherm]):
		return 0.3
	if(gender in [Gynomorph, Andromorph]):
		return 0.1
	
	return 0.0

static func fixOldGender(_old:String) -> String:
	if(GENDER_FIXES.has(_old)):
		return GENDER_FIXES[_old]
	return _old

const GENDER_FIXES:Dictionary = {
	peachboy = Andromorph,
	shemale = Gynomorph,
}
