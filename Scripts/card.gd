class_name Card
extends Resource

enum CardTypes {
	CHARACTER = 1 << 0,
	EVENT = 1 << 1,
	STAGE = 1 << 2,
	DON = 1 << 3,
	LEADER = 1 << 4,
}

enum ActivatePhases {
	NONE = 0,
	MAIN = 1 << 0,
	ON_PLAY = 1 << 1,
	ON_KO = 1 << 2,
	ATTACKING = 1 << 3,
	OPPONENT_ATTACK = 1 << 4,
}

enum Keywords {
	NONE = 0,
	ONCE_PER_TURN = 1 << 0,
	RUSH = 1 << 1,
	BLOCKER = 1 << 2,
	COUNTER = 1 << 3,
	TRIGGER = 1 << 4,
}

@export var card_name: String
@export var effect: String
@export var power: int
@export var cost: int
@export var effect_cost: int
@export var counter: int
@export var trigger: String
@export var art_path: String

@export_flags(
	'Character',
	'Event',
	'Stage',
	'DON',
	'Leader',
) var card_types: int = 0

@export_flags(
	'Main',
	'On Play',
	'On K.O.',
	'Attacking',
	'Opponent Attack',
) var activate_phases: int = 0

@export_flags(
	'Once Per Turn',
	'Rush',
	'Blocker',
	'Counter',
	'Trigger'
) var keywords: int = 0
