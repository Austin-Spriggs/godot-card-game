extends Node2D

var cardDisplay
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

			if card is CardDisplay:
				# Set card being dragged
				card_being_dragged = card

				# I want the card being dragged to be in front of others
				card_being_dragged.move_to_front()

				# Get card position in relation to the mouse to set the drag offset
				drag_offset = get_global_mouse_position() - card_being_dragged.position
		else:
			card_being_dragged = null


##
### Check if a card is under the mouse and return it
### @returns CardDisplay Object or null
##
func check_for_card() -> Variant:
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

	# Ensure raycast always detects the top card
	var top_card: CardDisplay
	var top_index = -1
	for result in results:
		var card = result.collider.get_parent()

		if card is CardDisplay:
			var index = card.get_index()

			# Set top_card if card's index is higher than previous
			if index > top_index:
				top_index = index
				top_card = card

	# Return the top card
	return top_card
