extends Node2D

var card_being_dragged
var drag_offset = Vector2.ZERO

##
### Called every frame. 'delta' is the elapsed time since the previous frame.
##
func _process(_delta: float) -> void:
	if card_being_dragged:
		var mouse_pos = get_global_mouse_position()

		card_being_dragged.position = mouse_pos - drag_offset

##
###	Handle input events
##
func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			var card = check_for_card()

			if card:
				card_being_dragged = card

				# Get card position in relation to the mouse to set the drag offset
				drag_offset = get_global_mouse_position() - card_being_dragged.position
				card_hover(card_being_dragged, event.pressed)
		else:
			card_hover(card_being_dragged, event.pressed)
			card_being_dragged = null





##
### Check if a card is under the mouse and return it
##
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
	var card = results[0].collider.get_parent() if results.size() > 0 else null

	# if card:
	# 	var card_data = card.get_node("CardData").get_meta("resource")
	# 	card = card_data

	return card


func card_hover(card, is_dragging) -> void:
	if is_dragging:
		card.scale = Vector2(1.1, 1.1)
	else:
		card.scale = Vector2(1, 1)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
