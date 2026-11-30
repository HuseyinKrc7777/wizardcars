extends Node

@export var Player : RigidBody3D
@export var TimeCounter : Node

var timer = 0
var EnemyCount = 0
var enemySpawnTime = 45
var basicEnemy 
var laserEnemy 
var fireballEnemy 



func _ready() -> void:
	basicEnemy = preload("res://Enemies/basic_enemy.tscn")
	laserEnemy = preload("res://Enemies/basic_enemy_laser.tscn")
	fireballEnemy = preload("res://Enemies/basic_enemy_fireball.tscn")
	spawnEnemy(basicEnemy,2)
	enemies = [basicEnemy,laserEnemy,fireballEnemy]
	
	pass

var enemytypecounter = 0
var enemies = []
func _process(delta: float) -> void:
	timer += delta
	if(timer > enemySpawnTime):
		var number = clampi(1,TimeCounter.time/120,4)
		if(EnemyCount==1):
			number += 2
		if EnemyCount < 40:
			spawnEnemy(enemies[enemytypecounter],number)
		EnemyCount+=number
		enemytypecounter+=1
		if(enemytypecounter == enemies.size()):
			enemytypecounter=0
		timer = 0
	pass
	
func spawnEnemy(enemy,count : int) -> void:
	for i in range(count):
		var obj : RigidBody3D = enemy.instantiate()
		obj.Player = Player
		obj.Spawner = self
		var angle = randi_range(0,360)
		#needed help here for direction calculation
		var randomDirection = Vector3.RIGHT.rotated(Vector3.UP, angle)
		var randomPosition = Player.global_position + randomDirection * 100

		#var randomPosition = Player.global_position.
		randomPosition.y = Player.position.y + 1
		add_child(obj)
		obj.global_position = randomPosition
		
		# TimeCounter.time ' a göre hız , hasar ve can arttırılacak
		# 0-5 dk arası az
		#5-10 dk arası daha fazla
		# ve 10-30 dk arası daha da fazla
		# 30 dan sonra gittikçe daha da artarak  , her dakika artış değeri değişecek 
		#obj.setHealth(1500+TimeCounter.time) 
		
	pass
