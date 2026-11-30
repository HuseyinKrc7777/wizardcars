extends Node3D

var Player

var timer = 0
var firetime = 0.7
@export var enemyGroup : String
var fireballScene : PackedScene
func _ready() -> void:
	Player = get_parent().Player
	fireballScene = preload("res://fireball.tscn")
func _process(delta: float) -> void:
	timer+=delta
	if(timer>firetime):
		timer=0
		var angle = randi_range(0,360)
		var randomDirection = Vector3.RIGHT.rotated(Vector3.UP, angle)
		var randomDistance = randf_range(0,55+Player.linear_velocity.length())
		var randomPosition = Player.global_position + randomDirection * randomDistance
		fire(randomPosition)
	pass

func fire(pos : Vector3):
	var obj : Node3D = fireballScene.instantiate()
	get_tree().root.add_child(obj)
	obj.enemyGroup = enemyGroup
	obj.global_position = pos + Vector3.UP * 50
	pass
