extends Node

@export var Spikes: PackedScene
var spawnheight = -1697
var time = 28
var first_boost = false
var second_boost = false
@onready var timer: Timer = $Timer
@onready var timer_1: Label = $"../Timer1"
@onready var timer_2: Timer = $Timer2


func _process(delta: float) -> void:
	if time == 30 and first_boost == false:
		timer.wait_time -= 0.030
		first_boost = true




func _on_timer_timeout() -> void:
	var random_spawn = randf_range(-1498.0, 1695.0)
	var spike = Spikes.instantiate()
	spike.global_position = Vector2(random_spawn, spawnheight)
	add_child(spike)
	


func _on_timer_2_timeout() -> void:
	time += 1
	timer_1.text = "TIME ALIVE :" + str(time)
