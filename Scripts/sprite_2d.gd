extends Sprite2D

@onready var sprite_2d: Sprite2D = $"."
var active_tween : Tween
var is_squashed = false
const mercy = float(0.15)
func _process(_delta: float) -> void:
	var is_moving = Input.is_action_pressed("left") or Input.is_action_pressed("right")
	if is_moving and not is_squashed:
		tweens()
		is_squashed = true
	if not is_moving and is_squashed:
		unsquash()
		is_squashed = false

func tweens():
	if is_instance_valid(active_tween):
		active_tween.kill()

	active_tween = create_tween()
	active_tween.set_trans(Tween.TRANS_QUART)
	active_tween.set_ease(Tween.EASE_OUT)
	active_tween.tween_property(self, "scale", Vector2(8.315,5.25),0.8)
	
	
func unsquash():
	if is_instance_valid(active_tween):
		active_tween.kill()
	active_tween = create_tween()
	active_tween.set_trans(Tween.TRANS_QUART)
	active_tween.set_ease(Tween.EASE_OUT)
	active_tween.tween_property(self, "scale", Vector2(6.925,6.925), 0.2)
