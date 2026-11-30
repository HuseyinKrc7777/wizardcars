extends Node3D

var mark : MeshInstance3D
var markScene : PackedScene
var prev
var car : RigidBody3D
func _ready() -> void:
	markScene = preload("res://scenes/tire_mark.tscn")
	car = get_parent()
	pass
func PlaceMark():
	var obj : MeshInstance3D = markScene.instantiate()
	
	get_tree().root.add_child(obj)
	obj.global_position = global_position
	if(prev!=null):
		obj.look_at(prev.global_position)
		
		#obj.mesh.size.x = prev.global_position.distance_to(global_position)
		obj.mesh.size.y = prev.global_position.distance_to(global_position)*1.3
		obj.get_child(0).scale.x = obj.mesh.size.y
	prev = obj

var timer = 0
func _process(delta: float) -> void:
	timer+=delta
	if timer>0.03:
		timer=0
		PlaceMark()
	
