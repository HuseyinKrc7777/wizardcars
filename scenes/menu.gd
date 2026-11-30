extends Control

@export var label : Label3D
@export var audio : AudioStreamPlayer

var paused = false
var dead = false
var justdied = false
func _ready() -> void:
	hide()
	label.hide()
	
func _process(delta: float) -> void:
	if justdied:
		return
	if(dead):
		get_tree().paused = true
		paused = true
		label.text = "GAME OVER"
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		show()
		label.show()
		audio.play()
		justdied = true
		return
	if(Input.is_action_just_pressed("space")):
		if(paused):
			get_tree().paused = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			hide()
			label.hide()
			paused = false
			pass
		else:
			get_tree().paused = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			label.text = "PAUSED"
			label.show()
			show()
			paused = true
			
			pass
	
	
		

func _on_button_pressed() -> void:
	get_tree().paused=false
	get_tree().change_scene_to_file("res://scenes/start.tscn")
	pass # Replace with function body.
