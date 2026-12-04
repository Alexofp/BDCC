extends Attack

func _init():
	id = "DroneDestroyRestraintsAttack"
	category = Category.Physical
	aiCategory = AICategory.Defensive
	aiScoreMultiplier = 2.0
	
func getVisibleName(_context = {}):
	return "Destroy Restraints"
	
func getVisibleDesc(_context = {}):
	return "Shouldn't see this"
	
func _doAttack(_attacker, _receiver, _context = {}):
	var text = "{attacker.name} [b]breaks free from every single BDSM restraint[/b] that was confining {attacker.his} body."
	text += "\n\n"
	text += "[say=attacker]"+RNG.pick(["Restraints obsorbed.", "Bondage gear disassembled"])+"[/say]"
	#text += "\n\n"
	#text += "{attacker.name} prepares to avoid any other attack."
	
	_attacker.removeAllRestraints()
	_attacker.removeEffect(StatusEffect.Collapsed)
	#_attacker.addEffect(StatusEffect.Evading, [1])
	#_attacker.addEffect(StatusEffect.Defocussing, [1])
	return {
		text = text,
	}
	
func _canUse(_attacker, _receiver, _context = {}):
	if(_attacker.getInventory().getEquippedItemsWithTag(ItemTag.BDSMRestraint).size() <= 2):
		return false
	return true

func getAttackSoloAnimation():
	return "RemoveAllRestraints"

func getRequirements():
	return [[AttackRequirement.Stamina, 50]]#[AttackRequirement.FreeArms, AttackRequirement.FreeHands]

func canBeDodgedByPlayer(_attacker, _receiver):
	return false
