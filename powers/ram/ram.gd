extends Node3D
var Player : RigidBody3D
var damageAmount = 3
var nameOfPower = "RAM"
var usefullness = 10
var isenabled = false
var baseArea
func _process(delta: float) -> void:
	pass
	#scale=Vector3(1,1,1)*usefullness/10


func enabled() :
	isenabled =true
	pass

func disabled():
	isenabled=false
	pass
func _on_area_3d_body_entered(body: Node3D) -> void:
	if !isenabled:
		return
	if(body.is_in_group("Enemy")):
		body.DealDamage(damageAmount + Player.linear_velocity.length() * 13* Player.BaseDamage /10*usefullness/100)
		
	pass # Replace with function body.
