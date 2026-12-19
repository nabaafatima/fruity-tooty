extends Area2D
@export   var speed:float = 650.0
func _process(delta: float) -> void:
	var direction:= Input.get_axis("ui_left","ui_right")
	position.x += speed*direction*delta
	var screen_width = get_viewport_rect().size.x
	position.x = clamp(position.x, 80, screen_width - 80)
