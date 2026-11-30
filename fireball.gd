extends Node3D

var speed = 0.05
var enemyGroup
var damage = 25

func _process(delta: float) -> void:
	translate(Vector3.DOWN*speed)
	if(global_position.y<-10):
		queue_free()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group(enemyGroup):
		body.DealDamage(damage)
	pass # Replace with function body.
	
