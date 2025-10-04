

extends CharacterBody2D

@export var target_node_path = "../CharacterBody2D"

# Movement speed of the follower
@export var speed: float = 100.0

var target: Node2D

func _ready():
	# Get the target node
	target = get_node(target_node_path)

func _physics_process(delta):
	if target:
		# Get direction vector toward target
		var direction = (target.global_position - global_position).normalized()
		# Move in that direction
		velocity = direction * speed
		move_and_slide()
