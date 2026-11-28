extends Node

@export var Player : RigidBody3D

@export var Floor1 : StaticBody3D
@export var Floor2: StaticBody3D
@export var Floor3: StaticBody3D
@export var Floor4: StaticBody3D
@export var Floor5 : StaticBody3D
@export var Floor6: StaticBody3D
@export var Floor7: StaticBody3D
@export var Floor8: StaticBody3D
@export var Floor9: StaticBody3D

@export var ObstacleController : Node


var middle
var floors = []



func _ready() -> void:
	floors = [Floor1,Floor2,Floor3,Floor4,Floor5,Floor6,Floor7,Floor8,Floor9]
	currentClosest = floors[4]
	if not ObstacleController.is_node_ready():
		await ObstacleController.ready
	var stuffToSend = []
	for floor in floors:
		stuffToSend.append(Vector4(floor.global_position.x-edgeLength/2,floor.global_position.z-edgeLength/2,floor.global_position.x+edgeLength/2,floor.global_position.z+edgeLength/2))
	ObstacleController.OnNewAreaLoad(stuffToSend)
	
	
var counter = 0
func _physics_process(delta: float) -> void:
	counter += delta
	if(counter > 1):
		changeGroundPositions()
		
		counter = 0
		

var currentClosest : StaticBody3D 
var edgeLength = 100

func changeGroundPositions()->void:
	var playerPos = Player.global_position + Player.linear_velocity 
	var dist = INT64_MAX
	var newClosest : StaticBody3D
	for floor in floors:
		var value = floor.global_position.distance_to(playerPos)
		if value < dist :
			dist = value
			newClosest = floor
	
	if newClosest != currentClosest:
		
		
		var floorsToMove = []
		var distBetweenMiddles = newClosest.global_position.distance_to(currentClosest.global_position)
		var count = 0
		if distBetweenMiddles > edgeLength:
			count = 5
		else:
			count = 3
		var dists = []
		for floor in floors:
			var pos1 = newClosest.global_position
			var pos2 = floor.global_position
			dists.append(pos1.distance_to(pos2))
		
		var indexesToMove = []
		for i in range(count):
			var x = dists.max()
			var xindex = dists.find(x)
			indexesToMove.append(xindex)
			dists[xindex] = -1
			pass
		
		var dir = currentClosest.global_position.direction_to(newClosest.global_position)
		var stuffToSend = []
		var stuffToSend2 = []
		
		if count ==3:
			for i in indexesToMove:
				stuffToSend2.append(Vector4(floors[i].global_position.x-edgeLength/2,floors[i].global_position.z-edgeLength/2,floors[i].global_position.x+edgeLength/2,floors[i].global_position.z+edgeLength/2))
				floors[i].translate(3*edgeLength*dir) 
				stuffToSend.append(Vector4(floors[i].global_position.x-edgeLength/2,floors[i].global_position.z-edgeLength/2,floors[i].global_position.x+edgeLength/2,floors[i].global_position.z+edgeLength/2))
		else:
			var amount = edgeLength*sqrt(2)
			for i in range(5):
				stuffToSend2.append(Vector4(floors[i].global_position.x-edgeLength/2,floors[i].global_position.z-edgeLength/2,floors[i].global_position.x+edgeLength/2,floors[i].global_position.z+edgeLength/2))
				
			floors[indexesToMove[0]].translate(amount*3*dir)
			
			floors[indexesToMove[1]].translate(amount*2*dir)
			floors[indexesToMove[2]].translate(amount*2*dir)
			
			floors[indexesToMove[3]].translate(amount*1*dir)
			floors[indexesToMove[4]].translate(amount*1*dir)
			
			for i in range(5):
				stuffToSend.append(Vector4(floors[i].global_position.x-edgeLength/2,floors[i].global_position.z-edgeLength/2,floors[i].global_position.x+edgeLength/2,floors[i].global_position.z+edgeLength/2))
				

			pass
		currentClosest = newClosest
		ObstacleController.OnNewAreaLoad(stuffToSend)
		ObstacleController.OnAreaUnLoad(stuffToSend2)
		
		
		pass
		
func spawnObstacles() ->void:
	pass
