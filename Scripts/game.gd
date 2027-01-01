extends Node2D

@onready var cardManager = $CardManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var card = cardManager.get_child(0)
	var knight = CardDB.cards['Forest_Knight']

	# Set card stats
	card.set_card_data(knight)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
