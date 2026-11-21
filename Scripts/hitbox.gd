extends Area2D

@onready var character_body_2d: CharacterBody2D = $".."

func _on_area_entered(area: Area2D) -> void:
	if area is Hurtbox:
		character_body_2d.health -= area.damage
		print(character_body_2d.health)
