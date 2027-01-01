extends Node2D

@onready var card_manager = $CardManager
@onready var card_display = preload('res://Scenes/card_display.tscn')

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var starter_01 = CardDB.starter_01;

	for i in starter_01.size():
		var card = card_display.instantiate()
		card_manager.add_child(card)

		# Set card stats
		card.set_card_data(starter_01[i])




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
