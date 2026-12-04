extends Attack

func _init():
	id = "SentinelAvyCharge"
	category = Category.Physical
	aiCategory = AICategory.Offensive
	attackPriority = 10
	
func getVisibleName(_context = {}):
	return "Charge"
	
func getVisibleDesc(_context = {}):
	return ""
	
func _doAttack(_attacker, _receiver, _context = {}):
	if(checkMissed(_attacker, _receiver, DamageType.Physical)):
		return genericMissMessage(_attacker, _receiver, "kick")
	
	if(checkDodged(_attacker, _receiver, DamageType.Physical)):
		return genericDodgeMessage(_attacker, _receiver, "kick")
	
	var texts = [
		"{attacker.name} smashes into {receiver.name} hard."
	]
	var text = RNG.pick(texts)
	
	if(_receiver.addEffect(StatusEffect.Collapsed)):
		text += "\n[b]{receiver.name} loses {receiver.his} balance and collapses onto the floor[/b]."
	elif(_receiver.addEffect(StatusEffect.Stunned)):
		text += "\n[b]{receiver.name} gets stunned![/b]"

	return {
		text = text,
		pain = RNG.randi_range(20, 25),
	}
	
func _canUse(_attacker, _receiver, _context = {}):
	return true

func getRequirements():
	return [AttackRequirement.FreeLegs]

func getAnticipationText(_attacker, _receiver):
	var theText:String = "{attacker.name} prepares to charge you, latex flowing towards {attacker.his} muscles, making them more pronounced!"
	theText += "\n\n"
	theText += "[say=attacker]"+RNG.pick([
		"Charge protocol armed. Muscle augmentation active. About to fuck the target's day up.",
		"Charge primed. Target lock confirmed. Prediction: target is gonna get fucked up.",
		"Charge attack selected. Calculating the best trajectory to fuck the target up.",
	])+"[/say]"
	return theText

func canSeeAnticipationTextWhenBlind():
	return true

func getAttackSoloAnimation():
	return "charge"

func getExperience():
	return [[Skill.Combat, 10]]

func getRecieverArmorScaling(_attacker, _receiver, _damageType) -> float:
	return 0.25
