class_name CardDisplay
extends Node2D

@onready var card_name: String
@onready var effect: String
@onready var power: int
@onready var cost: int
@onready var effect_cost: int
@onready var counter: int
@onready var trigger: String

@onready var card_type: String
@onready var activate_phase: String
@onready var keywords: Array

# Art
@onready var art_path: String
@onready var card_art := $CardArt

##
### Setters
##
func set_card_data(data: Card) -> void:
	# Load the card art
	self.art_path = data.art_path
	card_art.texture = load(self.art_path)

	# Set general card info
	self.card_name = data.card_name
	self.effect = data.effect
	self.power = data.power
	self.cost = data.cost

	# ? '&' is a bitwise comparitor - NOT the same as 'and'

	# Handle card type
	if data.card_types & Card.CardTypes.CHARACTER:
		self.card_type = 'Character'
	if data.card_types & Card.CardTypes.EVENT:
		self.card_type = 'Event'
	if data.card_types & Card.CardTypes.STAGE:
		self.card_type = 'Stage'
	if data.card_types & Card.CardTypes.DON:
		self.card_type = 'DON'
	if data.card_types & Card.CardTypes.LEADER:
		self.card_type = 'Leader'

	# Handle activation phase
	if data.activate_phases & Card.ActivatePhases.MAIN:
		self.activate_phase = 'Main'
	if data.activate_phases & Card.ActivatePhases.ON_PLAY:
		self.activate_phase = 'On Play'
	if data.activate_phases & Card.ActivatePhases.ON_KO:
		self.activate_phase = 'On K.O.'
	if data.activate_phases & Card.ActivatePhases.ATTACKING:
		self.activate_phase = 'When Attacking'
	if data.activate_phases & Card.ActivatePhases.OPPONENT_ATTACK:
		self.activate_phase = 'When Opponent Attacks'

	# Handle keywords
	if data.keywords & Card.Keywords.ONCE_PER_TURN:
		self.keywords.append('Once Per Turn')
	if data.keywords & Card.Keywords.RUSH:
		self.keywords.append('Rush')
	if data.keywords & Card.Keywords.BLOCKER:
		self.keywords.append('Blocker')
	if data.keywords & Card.Keywords.COUNTER:
		self.keywords.append('Counter')

		# Set counter power
		self.counter = data.counter
	if data.keywords & Card.Keywords.TRIGGER:
		self.keywords.append('Trigger')

			# Set trigger effect
		self.trigger = data.trigger


##
### Getters
##
func get_card_data() -> Dictionary:
	return {
		'card_name': self.card_name,
		'effect': self.effect,
		'power': self.power,
		'counter': self.counter,
		'cost': self.cost,
		'trigger': self.trigger,
		'card_type': self.card_type,
		'activate_phase': self.activate_phase,
		'keywords': self.keywords,
	}
