extends Node2D
@export var fruitscene : PackedScene
@export var fruittextures : Array[Texture2D] = []
var score :int = 0
var targetfruitindex : int = 0
var targetfruitremaining : int = 1
var isgameover : bool = false
func _ready() -> void:
	$canvasLayer/gameover. visible = false
	picknewtarget()
func _process(delta:float)-> void:
	if isgameover and Input.is_action_just_pressed("ui_accept"):
		get_tree().reload_current_scene()
func picknewtarget()-> void:
	if fruittextures.is_empty():
		return
	targetfruitindex = randi()%fruittextures.size()
	targetfruitremaining = randi_range(1,4)
	update_ui()
func update_ui() -> void:
	$CanvasLayer/ScoreLabel.text = "Score: " + str(score)
	$CanvasLayer/TargetIcon.texture = fruittextures[targetfruitindex]
	$CanvasLayer/TargetCountLabel.text = "x " + str(targetfruitremaining)
func onspawntimertimeout()-> void:
	if isgameover or fruitscene == null or fruittextures.is_empty():
		return
	var fruit = fruitscene.instantiate()
	var choosenindex : int
	if randf() < 0.4:
		choosenindex = targetfruitindex
	else:
		choosenindex = randi()*fruittextures.size()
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
		trigger_gameover()
func gameover()-> void:
	isgameover = true
	$spawntimer.stop()
	$CanvasLayer/gameover.visible = true
	$CanvasLayer/gameover/gamoverlabel.text = "Game Over! n/final score:"+ str(score) + "/n/nPress space or enter to retry"
	
		
		
	
