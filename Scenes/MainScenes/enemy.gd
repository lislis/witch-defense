extends CharacterBody3D


const SPEED = 50.0
const JUMP_VELOCITY = 4.5

@onready var nav = $NavigationAgent3D


func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	var next_location = nav.get_next_path_position()
	var current_location = global_transform.origin
	var new_velocity = (next_location - current_location).normalized() * SPEED * delta

	velocity = velocity.move_toward(new_velocity, 0.25)
	move_and_slide()

func target_position(target):
	nav.target_position = target
