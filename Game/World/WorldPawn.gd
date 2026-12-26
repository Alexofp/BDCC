extends Node2D

var pawn
var id
var loc
var floorid

onready var move_tween = $MoveTween
onready var icon = $Icon
onready var icon_2 = $Icon2
onready var icon_3 = $Icon/Icon3
onready var relationship_label = $RelationshipLabel

func moveToPos(thePos:Vector2):
	move_tween.interpolate_property(self, "position",
			global_position, thePos + Vector2(RNG.randi_range(-16, 16), RNG.randi_range(-16, 16)), 0.5,
			Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	move_tween.start()
	
	#global_position = thePos + Vector2(RNG.randi_range(-16, 16), RNG.randi_range(-16, 16))

func setPawnTexture(theText):
	if(theText == RoomStuff.PawnTexture.Fem):
		icon.texture = preload("res://Images/WorldPawns/fem.png")
	elif(theText == RoomStuff.PawnTexture.Masc):
		icon.texture = preload("res://Images/WorldPawns/masc.png")
	else:
		icon.texture = null

func setPawnActivityIcon(theIcon):
	if(theIcon == RoomStuff.PawnActivity.Chat):
		icon_2.texture = preload("res://Images/WorldPawnActivity/chat.png")
	elif(theIcon == RoomStuff.PawnActivity.Fight):
		icon_2.texture = preload("res://Images/WorldPawnActivity/fight.png")
	elif(theIcon == RoomStuff.PawnActivity.Sex):
		icon_2.texture = preload("res://Images/WorldPawnActivity/sex.png")
	elif(theIcon == RoomStuff.PawnActivity.Eat):
		icon_2.texture = preload("res://Images/WorldPawnActivity/eating.png")
	elif(theIcon == RoomStuff.PawnActivity.Shower):
		icon_2.texture = preload("res://Images/WorldPawnActivity/showering.png")
	elif(theIcon == RoomStuff.PawnActivity.Stocks):
		icon_2.texture = preload("res://Images/WorldPawnActivity/stocks.png")
	elif(theIcon == RoomStuff.PawnActivity.Unconscious):
		icon_2.texture = preload("res://Images/WorldPawnActivity/unconscious.png")
	elif(theIcon == RoomStuff.PawnActivity.Work):
		icon_2.texture = preload("res://Images/WorldPawnActivity/working.png")
	elif(theIcon == RoomStuff.PawnActivity.Help):
		icon_2.texture = preload("res://Images/WorldPawnActivity/help.png")
	elif(theIcon == RoomStuff.PawnActivity.Down):
		icon_2.texture = preload("res://Images/WorldPawnActivity/down.png")
	elif(theIcon == RoomStuff.PawnActivity.Prostitution):
		icon_2.texture = preload("res://Images/WorldPawnActivity/prostitution.png")
	elif(theIcon == RoomStuff.PawnActivity.Struggle):
		icon_2.texture = preload("res://Images/WorldPawnActivity/struggle.png")
	elif(theIcon == RoomStuff.PawnActivity.GiveBirth):
		icon_2.texture = preload("res://Images/WorldPawnActivity/givebirth.png")
	elif(theIcon == RoomStuff.PawnActivity.LayEggs):
		icon_2.texture = preload("res://Images/WorldPawnActivity/layeggs.png")
	elif(theIcon == RoomStuff.PawnActivity.Lactating):
		icon_2.texture = preload("res://Images/WorldPawnActivity/lactation.png")
	elif(theIcon == RoomStuff.PawnActivity.Milking):
		icon_2.texture = preload("res://Images/WorldPawnActivity/splurt.png")
	else:
		icon_2.texture = null

func setPawnColor(theColor:Color):
	icon.self_modulate = theColor

func setShowCollar(isShow:bool):
	icon_3.visible = isShow

func setRelationshipText(_text:String, _color:Color = Color.white):
	if(_text.empty()):
		relationship_label.visible = false
		relationship_label.text = _text
		return
	relationship_label.visible = true
	relationship_label.text = _text
	relationship_label["custom_colors/font_color"] = _color
