extends Label3D
var camera
var timer = 0.0
func _ready() -> void:
	pass
func _process(delta: float) -> void:
	timer+=delta
	translate(Vector3(0,0.05,0))
	if(timer>1):
		queue_free()
	pass
