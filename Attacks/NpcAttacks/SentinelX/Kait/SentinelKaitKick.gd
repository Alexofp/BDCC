extends Attack

func _init():
	id = "SentinelKaitKick"
	category = Category.Physical
	aiCategory = AICategory.Offensive
	attackPriority = 10
	
func getVisibleName(_context = {}):
	return "Kick"
	
func getVisibleDesc(_context = {}):
	return ""
	
func _doAttack(_attacker, _receiver, _context = {}):
	if(checkMissed(_attacker, _receiver, DamageType.Physical)):
		return genericMissMessage(_attacker, _receiver, "kick")
	
	if(checkDodged(_attacker, _receiver, DamageType.Physical)):
		return genericDodgeMessage(_attacker, _receiver, "kick")
	
	var texts = [
		"{attacker.name} kicks {receiver.name} hard."
	]
	var text = RNG.pick(texts)
	
	if(_receiver.addEffect(StatusEffect.Collapsed)):
		text += "\n[b]{receiver.name} loses {receiver.his} balance and collapses onto the floor[/b]."

	return {
		text = text,
		pain = RNG.randi_range(20, 25),
	}
	
func _canUse(_attacker, _receiver, _context = {}):
	return true

func getRequirements():
	return [AttackRequirement.FreeLegs]

func getAnticipationText(_attacker, _receiver):
	var theText:String = "{attacker.name} lunges forward and tries to kick you, latex flowing towards {attacker.his} leg to increase the damage!"
	theText += "\n\n"
	theText += "[say=attacker]"+RNG.pick([
		"Initiating ass kicking.",
		"Kicking sequence initiated. Please remain still.",
		"Adding a kick command to the action queue. Commencing immediately.",
	])+"[/say]"
	return theText

func canSeeAnticipationTextWhenBlind():
	return true

func getAttackSoloAnimation():
	return "kick"

func getExperience():
	return [[Skill.Combat, 10]]

func getRecieverArmorScaling(_attacker, _receiver, _damageType) -> float:
	return 0.25
