extends CharacterBody2D

@onready var fish_sprite: Sprite2D = $fish_sprite


func _physics_process(delta: float) -> void:
	if GLOBAL.mouse_in_water:
		global_position = lerp(global_position,get_global_mouse_position(),0.02)
		flip_fish_sprite(get_global_mouse_position())
	elif get_tree().get_nodes_in_group("food").size() > 0:
		var target_food = get_tree().get_nodes_in_group("food")[0]
		global_position = lerp(global_position,target_food.global_position,0.02)
		flip_fish_sprite(target_food.global_position)
			
func flip_fish_sprite(_target_position):
	
	if _target_position.x > global_position.x:
		fish_sprite.flip_h = true
	else:
		fish_sprite.flip_h = false 
