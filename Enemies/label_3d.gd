extends Label3D
var camera
var timer = 0.0
func _ready() -> void:
	camera = get_viewport().get_camera_3d()
	
func _process(delta: float) -> void:
	look_at(camera.position,camera.global_basis.y,true)
	timer+=delta
	translate(Vector3(0,0.05,0))
	if(timer>1):
		queue_free()
	pass
