extends CharacterBody2D

var speed = 1200
var health = 100

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("left","right")
	
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x , 0 , speed)
	move_and_slide()
