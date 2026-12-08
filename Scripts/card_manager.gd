extends Node2D

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		var card = check_for_card()
		if event.pressed and card:
			print(card.card_name)
			print(card.attack)
			print(card.health)
			print(card.cost)
			print(card.card_description)
		elif event.pressed and !card:
			print("no card")

func check_for_card():
	# Get world space and creat params object
	var space_state = get_world_2d().direct_space_state
	var params = PhysicsPointQueryParameters2D.new() # Obj used to detect entities where clicked

	# Set position to check for card
	params.position = get_global_mouse_position()
	# Params should collide with Area objects on collision mask 1
	params.collide_with_areas = true
	params.collision_mask = 1

	# Get results from clicked world space and if there is a result, set the card
	var results = space_state.intersect_point(params)
	var card = results[0].collider.get_parent() if results else false

	if card:
		var card_data = card.get_node("CardData").get_meta("resource")
		card = card_data

	return card

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
