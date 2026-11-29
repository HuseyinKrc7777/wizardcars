extends MeshInstance3D

var timer=0

func _process(delta: float) -> void:
	timer+=delta
	if timer > 5:
		queue_free()
