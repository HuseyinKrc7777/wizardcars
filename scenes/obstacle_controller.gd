extends Node

@export var Car :RigidBody3D

var presettowns = []
var tree1
var tree2
var rock
var fuelScene
var fuelobj


var randomSeed = 67
var RandomGenerator : RandomNumberGenerator
class loadedArea:
	var bottomLeft : Vector2
	var topRight : Vector2
	var parentObj : Node
	pass
var loadedAreas = []
func _ready() -> void:
	presettowns.append(preload("res://OtherAssets/MedievalTown/town1.tscn"))
	tree1 = preload("res://OtherAssets/MedievalTown/bigtree.tscn")
	tree2 = preload("res://OtherAssets/MedievalTown/smalltree.tscn")
	rock = preload("res://OtherAssets/MedievalTown/rock.tscn")
	fuelScene = preload("res://OtherAssets/gas.tscn")
	
	RandomGenerator = RandomNumberGenerator.new()
	RandomGenerator.seed = randomSeed
	pass

func OnNewAreaLoad(coordinatesloaded) ->void:
	for coordinate in coordinatesloaded:
		var newArea := loadedArea.new()
		newArea.parentObj = Node.new()
		add_child(newArea.parentObj)
		var bottomLeft := Vector2(coordinate.x,coordinate.y)
		var topRight := Vector2(coordinate.z,coordinate.w)
		newArea.topRight=topRight
		newArea.bottomLeft=bottomLeft
		
		
		var largeTreeAmount = RandomGenerator.randi_range(10,25)
		var smallTreeAmount = RandomGenerator.randi_range(10,25)
		var rockAmount = RandomGenerator.randi_range(10,25)
		var towninhere = RandomGenerator.randf() < 0.1
		var pos :Vector3 = Car.fuelPosition
		var checkingForFuelobj = false
		if(pos.x <= topRight.x and pos.x >= bottomLeft.x and pos.z >=bottomLeft.y and pos.z <= topRight.y ):
			if fuelobj==null:
				fuelobj = fuelScene.instantiate()
				add_child(fuelobj)
				fuelobj.global_position = pos
				towninhere = false
				checkingForFuelobj=true
		
		if(towninhere):
			var obj = presettowns[0].instantiate()
			var randPosx = RandomGenerator.randf_range(minf(bottomLeft.x,topRight.x),maxf(bottomLeft.x,topRight.x))
			var randPosz = RandomGenerator.randf_range(minf(bottomLeft.y,topRight.y),maxf(bottomLeft.y,topRight.y))
			obj.global_position = Vector3(randPosx,0,randPosz)
			newArea.parentObj.add_child(obj)
			
			
		for i in range(largeTreeAmount):
			var randPosx = RandomGenerator.randf_range(minf(bottomLeft.x,topRight.x),maxf(bottomLeft.x,topRight.x))
			var randPosz = RandomGenerator.randf_range(minf(bottomLeft.y,topRight.y),maxf(bottomLeft.y,topRight.y))
			if(checkingForFuelobj and pos.distance_to(Vector3(randPosx,0,randPosz)) < 3):
				continue
				
			var obj : StaticBody3D = tree1.instantiate()
			newArea.parentObj.add_child(obj)
			obj.global_position = Vector3(randPosx,0,randPosz)
		
		for i in range(smallTreeAmount):
			var randPosx = RandomGenerator.randf_range(minf(bottomLeft.x,topRight.x),maxf(bottomLeft.x,topRight.x))
			var randPosz = RandomGenerator.randf_range(minf(bottomLeft.y,topRight.y),maxf(bottomLeft.y,topRight.y))
			if(checkingForFuelobj and pos.distance_to(Vector3(randPosx,0,randPosz)) < 3):
				continue
			var obj : StaticBody3D = tree2.instantiate()
			newArea.parentObj.add_child(obj)
			obj.global_position = Vector3(randPosx,0,randPosz)
			
		for i in range(rockAmount):
			var randPosx = RandomGenerator.randf_range(minf(bottomLeft.x,topRight.x),maxf(bottomLeft.x,topRight.x))
			var randPosz = RandomGenerator.randf_range(minf(bottomLeft.y,topRight.y),maxf(bottomLeft.y,topRight.y))
			if(checkingForFuelobj and pos.distance_to(Vector3(randPosx,0,randPosz)) < 3):
				continue
			var obj : StaticBody3D = rock.instantiate()
			newArea.parentObj.add_child(obj)
			obj.global_position = Vector3(randPosx,0,randPosz)
		
		
		
		loadedAreas.append(newArea)
	pass

func OnAreaUnLoad(coordinatesloaded) ->void:
	
	for coordinate in coordinatesloaded:
		var bottomLeft := Vector2(coordinate.x,coordinate.y)
		var topRight := Vector2(coordinate.z,coordinate.w)
		for area : loadedArea in loadedAreas:
			if(area.bottomLeft==bottomLeft && area.topRight==topRight):
				area.parentObj.queue_free()
				loadedAreas.remove_at(loadedAreas.find(area))
				break
		
	pass
