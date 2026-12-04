extends Attack

func _init():
	id = "SentinelFerriScratch"
	category = Category.Physical
	aiCategory = AICategory.Offensive
	
func getVisibleName(_context = {}):
	return "Scratch"
	
func getVisibleDesc(_context = {}):
	return "Shouldn't see this"
	
func _doAttack(_attacker, _receiver, _context = {}):
	if(checkMissed(_attacker, _receiver, DamageType.Physical)):
		return genericMissMessage(_attacker, _receiver)
	
	if(checkDodged(_attacker, _receiver, DamageType.Physical)):
		return genericDodgeMessage(_attacker, _receiver)
	
	var text = "{attacker.name} sinks {attacker.his} sharp claws under {receiver.name}’s skin and leaves a deep scratch!"
	
	if(_receiver.addEffect(StatusEffect.Bleeding)):
		text += " Sharp claws caused {receiver.name} to start [color=red]bleeding[/color]."
	return {
		text = text,
		pain = RNG.randi_range(30, 40),
	}
	
func _canUse(_attacker, _receiver, _context = {}):
	return true

func getAnticipationText(_attacker, _receiver):
	var text = "{attacker.name} forms bright long claws on its hands, about to cut you up!"

	text += "\n\n"
	text += "[say=attacker]"+RNG.pick([
		"Claws upgraded! Prepare for BIG ear scritches!",
		"Sharpness setting at max. Do not avoid this attack.",
		"Mega claws deployed! Entering offense mode.",
		"Mega claws engaged. Try not to die.",
	])+"[/say]"

	return text

func getAttackSoloAnimation():
	return "punch"

func getRequirements():
	return [AttackRequirement.FreeArms, AttackRequirement.FreeHands]
