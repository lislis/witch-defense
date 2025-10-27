extends PathFollow3D

var speed : float = 120

func _process(delta):
	move(delta)
	
func move(delta):
	set_offset(get_offset() * speed * delta)
