extends Node3D
var bodyList = []

var counter = 0
var damageTime = 0.7
var damageAmount = 1
var Player
var nameOfPower = "LASER"
var usefullness = 10
var isenabled = false
var baseArea
@export var enemyGroup : String

func enabled() :
	isenabled =true
	pass

func disabled():
	isenabled=false
	pass
func _process(delta: float) -> void:
	counter+=delta
	if(counter > damageTime):
		counter = 0
		for enemy in bodyList:
			enemy.DealDamage(damageAmount)
	scale=Vector3(1,1,1)*usefullness/10

func _on_area_3d_body_entered(body: Node3D) -> void:
	if(body.is_in_group(enemyGroup)):
		bodyList.append(body)
		body.DealDamage(0.5)
		
	pass # Replace with function body.


func _on_area_3d_body_exited(body: Node3D) -> void:
	var a = bodyList.find(body)
	if(a!=-1):
		bodyList.remove_at(a)
	pass # Replace with function body.
