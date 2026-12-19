extends Area2D
@export var fruittextures: Array[Texture2D] = []
@export var fallspeed :float = 320
var fruitindex: int = 0
signal caught(caughtindex: int)
func setup(index:int, speed:float)-> void:
	fruitindex = index
	fallspeed = speed
	if fruitindex< fruittextures.size():
		$Sprite2D.texture = fruittextures[fruitindex]
func _process(delta: float) -> void:
	position.y += fallspeed * delta
	if position.y > get_viewport_rect().size.y + 100:
		queue_free()
func _on_area_entered(area: Area2D)-> void:
	if area.name == "basket" or area.name == "Basket":
		caught.emit(fruitindex)
		queue_free()
