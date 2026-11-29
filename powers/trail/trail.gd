extends Node3D

var timer = 0
var listOfObjs = []
var LastPos = null
var TrailObj 
var Player
var damageAmount = 1
var nameOfPower = "POISON TRAIL"
var usefullness = 10
var isenabled = false
var baseArea

func disabled():
	isenabled=false
	pass

func enabled() :
	isenabled =true
	LastPos = global_position
	pass

func _ready() -> void:
	TrailObj = preload("res://powers/trail/trail_obj.tscn")

func _process(delta: float) -> void:
	timer += delta
	
	if(timer > 0.2):
		if(LastPos!=null):
			SpawnTrail(LastPos,global_position)
			#listOfObjs.append(SpawnTrail(LastPos,global_position))
			if(listOfObjs.size() > 40):
				listOfObjs.pop_front().queue_free()
			
		timer = 0
		LastPos = global_position

func SpawnTrail(pos1 : Vector3,pos2 : Vector3) -> Object:
		var obj :Area3D = TrailObj.instantiate()
		var height = pos1.distance_to(pos2)
		if height <0.1:
			height=0.1
		obj.changeHeight(height)
		
		obj.look_at_from_position(pos1,pos2)
		get_parent_node_3d().get_parent_node_3d().add_child(obj)
		
		obj.damageAmount = damageAmount
		obj.damageAmount *= Player.BaseDamage / 100*usefullness/10
		
		obj.scale = Vector3(1,1,1)*usefullness/10
		
		return obj
			
