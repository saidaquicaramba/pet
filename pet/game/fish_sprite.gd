extends Sprite2D

@onready var fish_area: Area2D = $"../fish_area"

func _physics_process(delta: float) -> void:
	if flip_h:
		fish_area.position.x = texture.get_width()/2
	else:
		fish_area.position.x = texture.get_width()/2
