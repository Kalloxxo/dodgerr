extends Node

@export var Spikes: PackedScene
var spawnheight = -1697
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var random_spawn = randf_range(-1498.0, 1695.0)
	var spike = Spikes.instantiate()
	spike.global_position = Vector2(random_spawn, spawnheight)
	add_child(spike)
	
