extends Attack

func _init():
	id = "DroneLatexRegenAttack"
	category = Category.Lust
	aiCategory = AICategory.Defensive
	aiScoreMultiplier = 0.5
	
func getVisibleName(_context = {}):
	return "Latex regeneration"
	
func getVisibleDesc(_context = {}):
	return "You shouldn't see this"
	
func _doAttack(_attacker, _receiver, _context = {}):
	var texts = [
		"{attacker.name} spent some of its energy to regenerate!"
	]
	var text = RNG.pick(texts)
	
	_attacker.addPain(-30)
	_attacker.addLust(-40)
	_attacker.addEffect(StatusEffect.Evading, [1])
	
	text += " {attacker.name} is ready for the next attack!"
	
	return {
		text = text,
		lust = RNG.randi_range(20, 20),
	}

func canBeDodgedByPlayer(_attacker, _receiver):
	return true

func getAnticipationText(_attacker, _receiver):
	var theText:String = "{attacker.name} starts moving in hypnotic ways, its latex skin regenerating while doing so!"
	theText += "\n\n"
	theText += "[say=attacker]"+RNG.pick([
		"Damage detected. Latex reserves deploying.",
		"Material loss confirmed. Replenishing.",
		"Self-repair protocol initiated.",
	])+"[/say]"
	return theText

func getRequirements():
	return [[AttackRequirement.Stamina, 40]]

func getAttackSoloAnimation():
	return "LustStretchAttack"
