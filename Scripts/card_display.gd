class_name CardDisplay
extends Node2D

@export var card_name: String
@export var card_description: String
@export var attack: int
@export var defense: int
@export var cost: int

@onready var is_dragging: bool = false


##
### Setters
##
func set_card_data(data) -> void:
	self.card_name = data.card_name
	self.card_description = data.card_description
	self.attack = data.attack
	self.defense = data.defense
	self.cost = data.cost


##
### Getters
##
func get_card_data() -> Dictionary:
	return {
		"card_name": self.card_name,
		"card_description": self.card_description,
		"attack": self.attack,
		"defense": self.defense,
		"cost": self.cost
	}
