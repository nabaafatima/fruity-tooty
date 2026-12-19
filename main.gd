extends Node2D
@export var fruitscene : PackedScene
@export var fruittextures : Array[Texture2D] = []
var score :int = 0
var targetfruitindex : int = 0
var targetfruitremaining : int = 1
var isgameover : bool = false
func _ready() -> void:
	$CanvasLayer/gameover. visible = false
	picknewtarget()
func _process(_delta:float)-> void:
	if isgameover and Input.is_action_just_pressed("ui_accept"):
		get_tree().reload_current_scene()
func picknewtarget()-> void:
	if fruittextures.is_empty():
		return
	targetfruitindex = randi()%fruittextures.size()
	targetfruitremaining = randi_range(1,4)
	update_ui()
func update_ui() -> void:
	$CanvasLayer/scorelabel.text = "Score: " + str(score)
	$CanvasLayer/target.texture = fruittextures[targetfruitindex]
	$CanvasLayer/targetcount.text = "x " + str(targetfruitremaining)
func onspawntimertimeout()-> void:
	print("TIMER FIRED! fruitscene = ", fruitscene)
	if isgameover or fruitscene == null or fruittextures.is_empty():
		return
	var fruit = fruitscene.instantiate()
	var choosenindex : int
	if randf() < 0.4:
		choosenindex = targetfruitindex
	else:
		choosenindex = randi()%fruittextures.size()
	var fallspeed:= 350.0 + (score * 8.0)
	var screenwidth:= get_viewport_rect().size.x
	fruit.position = Vector2(randf_range(70, screenwidth - 70), -50)
	fruit.caught.connect(onfruitcaught)
	add_child(fruit)
	fruit.setup(choosenindex, fallspeed)
func onfruitcaught(caughtindex: int)->void:
	if isgameover:
		return
	if caughtindex==targetfruitindex:
		score += 1
		targetfruitremaining -= 1
		if targetfruitremaining<=0:
			score += 2
			picknewtarget()
		else:
			update_ui()
	else:
		gameover()
func gameover()-> void:
	isgameover = true
	$spawntimer.stop()
	$CanvasLayer/gameover.visible = true
	$CanvasLayer/gameover/gameoverlabel.text = "Game Over! \nfinal score:"+ str(score) + "\n\nPress space or enter to retry"
	
		
		
	


func _on_spawntimer_timeout() -> void:
	pass # Replace with function body.
