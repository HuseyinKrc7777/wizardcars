extends Area3D
@export var mesh : MeshInstance3D
@export var collisonShape : CollisionShape3D
var damageAmount = 2
var counter = 0
func _process(delta: float) -> void:
	counter+=delta
	if(counter > 10):
		queue_free()
func changeHeight(height : float) -> void:
	mesh.mesh.height = height
	collisonShape.shape.height = height

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemy"):
		
		body.DealDamage(damageAmount*clampf(2.5-counter*1,2,2.5))
		print(damageAmount)
	pass # Replace with function body.
