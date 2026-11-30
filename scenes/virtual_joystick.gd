extends VirtualJoystick
@export var button : Button
func _ready() -> void:
	visible = DisplayServer.is_touchscreen_available()
	button.visible = DisplayServer.is_touchscreen_available()


func _on_button_pressed() -> void:
	var pauseevent = InputEventAction.new()
	pauseevent.action = "space"
	pauseevent.pressed = true
	Input.parse_input_event(pauseevent)
	pass # Replace with function body.
