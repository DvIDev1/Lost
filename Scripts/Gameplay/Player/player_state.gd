class_name PlayerState extends State

const IDLE = "Idle"
const WALKING = "Walking"
const RUNNING = "Running"
const JUMPING = "Jumping"
const DOUBLEJUMP = "Doublejump"
const FALLING = "Falling"
const WALLJUMP = "Walljump"
const DEAD = "Dead"
const WALL = "Wall"

var player: Player


func _ready() -> void:
	await owner.ready
	player = owner as Player
	assert(player != null, "The PlayerState state type must be used only in the player scene. It needs the owner to be a Player node.")
