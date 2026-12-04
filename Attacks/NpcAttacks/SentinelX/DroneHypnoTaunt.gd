extends Attack

func _init():
	id = "DroneHypnoTaunt"
	category = Category.Lust
	aiCategory = AICategory.Lust
	
func getVisibleName(_context = {}):
	return "Hypno taunt"
	
func getVisibleDesc(_context = {}):
	return "Shouldn't see this"
	
func _doAttack(_attacker, _receiver, _context = {}):
	var texts = [
		"{attacker.name} tilts {attacker.his} head and stares at {receiver.name}, {attacker.his} glossy surface pulsing softly.",
	]
	var text = RNG.pick(texts)
	text += " You feel aroused after thinking about what you saw and heard.."
	return {
		text = text,
		lust = 35,
	}
	
func _canUse(_attacker, _receiver, _context = {}):
	return true

func getAnticipationText(_attacker, _receiver):
	var theText:String = "{attacker.name} steps closer and fixes {attacker.his} gaze on you. The latex coating {attacker.him} begins to pulse in a slow, steady rhythm."
	theText += "\n\n"
	theText += "[say=attacker]"+RNG.pick([
		"Obey. Obey. OBEY.",
		"Attention detected. Commencing cognitive override. Please obey.",
		"Visual contact established. Preparing mental interface. Do not resist.",
	])+"[/say]"
	return theText

func getRequirements():
	return [AttackRequirement.CanTalk]

func canSeeAnticipationTextWhenBlind():
	return true

func getAttackSoloAnimation():
	return "TauntPoint"
