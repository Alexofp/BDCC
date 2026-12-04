extends Attack

func _init():
	id = "SentinelKaitKickGetUp"
	category = Category.Physical
	aiCategory = AICategory.Offensive
	attackPriority = 10
	aiScoreMultiplier = 15.0
	
func getVisibleName(_context = {}):
	return "Kick get up"
	
func getVisibleDesc(_context = {}):
	return ""
	
func _doAttack(_attacker, _receiver, _context = {}):
	if(checkMissed(_attacker, _receiver, DamageType.Physical)):
		return genericMissMessage(_attacker, _receiver, "kick")
	
	if(checkDodged(_attacker, _receiver, DamageType.Physical)):
		return genericDodgeMessage(_attacker, _receiver, "kick")
	
	var texts = [
		"{attacker.name} rises from the floor and drives {attacker.his} leg into {receiver.name}."
	]
	var text = RNG.pick(texts)
	
	_attacker.removeEffect(StatusEffect.Collapsed)
	
	#if(_receiver.addEffect(StatusEffect.Collapsed)):
	#	text += "\n[b]{receiver.name} loses {receiver.his} balance and collapses onto the floor[/b]."

	return {
		text = text,
		pain = RNG.randi_range(10, 15),
	}
	
func getRequirements():
	return [AttackRequirement.FreeLegs]

func getAnticipationText(_attacker, _receiver):
	var theText:String = "{attacker.name} pushes {attacker.himself} up from the floor, latex surging down {attacker.his} leg as {attacker.he} swings it at you!"
	theText += "\n\n"
	theText += "[say=attacker]"+RNG.pick([
		"Wake-up attack!",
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

func _canUse(_attacker, _receiver, _context = {}):
	return _attacker.hasEffect(StatusEffect.Collapsed) && _attacker.canStandUpCombat()
