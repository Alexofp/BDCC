extends Attack

func _init():
	id = "trygetupattackalways"
	category = Category.Physical
	
func getVisibleName(_context = {}):
	return "Try to get up"
	
func getVisibleDesc(_context = {}):
	return "You shouldn't see this"
	
func _doAttack(_attacker, _receiver, _context = {}):
	var success = false
	if(true):
		_attacker.removeEffect(StatusEffect.Collapsed)
		success = true
	
	var text
	if(success):
		text = "{attacker.name} [b]swiftly gets up![/b]"
	else:
		text = "{attacker.name} tries to get up [b]but fails to do so[/b] in time"
	
	return {
		text = text,
	}
	
func _canUse(_attacker, _receiver, _context = {}):
	return _attacker.hasEffect(StatusEffect.Collapsed) && _attacker.canStandUpCombat()

func canBeDodgedByPlayer(_attacker, _receiver):
	return false

func getAIScore(_attacker, _receiver):
	if(_attacker.hasEffect(StatusEffect.Collapsed)):
		return 5.0
	return 0.0
