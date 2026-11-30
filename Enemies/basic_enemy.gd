extends RigidBody3D

var Player
@export var speed = 15
@export var maxSpeed = 15
@export var health = 500
var startHealth = health
var contactDamage = 5
var Spawner
var counter = 0
var damageLabelScene
@export var isLasering = false
@export var laserObject : Node3D
@export var isFireBalling = false
@export var fireballObject : Node3D

func _ready() -> void:
	damageLabelScene = preload("res://Enemies/damage_label.tscn")
	if(!isLasering and laserObject!=null):
		laserObject.queue_free()
	if(!isFireBalling and fireballObject!=null):
		fireballObject.queue_free()
func setHealth(health):
	startHealth =health
	health = health
func _physics_process(delta: float) -> void:
	if linear_velocity.length() < maxSpeed:
		apply_force(position.direction_to(Player.position) * speed,global_basis.z*-1)
	if(global_position.y < -20):
		Die()
	if(global_position.distance_to(Player.global_position) >100):
		Respawn()
	elif (global_position.distance_to(Player.global_position) >50):
		apply_force(position.direction_to(Player.position) * 3*speed,global_basis.z*-1)
	pass

var damageTextCooldownCounter = 1
func DealDamage(damage) -> int:
	health-=damage
	print(health)
	damageTextCooldownCounter = 0
	#TODO animasyon
	#TODO sayı çıkması
	var obj :Label3D= damageLabelScene.instantiate()
	get_parent().add_child(obj)
	obj.text = "%.1f"%damage
	obj.scale = Vector3(1,1,1) * (1 + damage / 50 ) 
	obj.global_position=global_position
	if(health>0):
		return contactDamage
	else :
		Die()
		return contactDamage*(health+startHealth / startHealth) 

func Respawn()->void:
	var angle = randf_range(0,360)
	var randomDirection = Vector3.RIGHT.rotated(Vector3.UP, angle)
	var randomPosition = Player.global_position + randomDirection * 50
	global_position = randomPosition
	global_position.y=1
func Die()->void:
	#TODO animasyon
	Spawner.EnemyCount-=1
	Player.addXp(startHealth/5)
	queue_free()
	
