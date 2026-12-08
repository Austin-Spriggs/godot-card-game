extends Node2D

@onready var cardManager = $CardManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var card = cardManager.get_child(0)
	var knight = CardDB.cards['Forest_Knight']

#	Set card stats
	card.get_node("Stats/AttackDefense").text = "%s / %s" % [knight.attack, knight.health]
	card.get_node("ArtDisplay/CardName").text = "%s" % knight.card_name
	card.get_node("ArtDisplay/Cost").text = "%s" % knight.cost
	card.get_node("CardData").set_meta("resource", knight)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
