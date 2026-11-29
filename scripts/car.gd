extends RigidBody3D
@export var shifter : Control
@export var Camera : Camera3D
@export var TimeCounter : Node
@export var Arrow : Node3D
@export var audioPlayer : AudioStreamPlayer 


var fuelPosition = Vector3(999,0,99)

enum gears{Neutral,First,Second,Third,Fourth,Fifth,Sixth,Reverse}

var health :float = 200
var contactDamageVelocityMultiplier = 1.2
var baseContactDamage = 10
var Defense = 2
var acceleration = 30
var xpToNextLevel := 100.0
var currentLevel = 0

var BaseDamage = 100


@export var healthLabel : Label
@export var xpLabel : Label
@export var selectScreen : Control

func _ready() -> void:
	if not shifter.is_node_ready():
		await shifter.ready
	selectScreen.generateSelectOption(3)
	var angle = randi_range(0,360)
	var randomDirection = Vector3.RIGHT.rotated(Vector3.UP, angle)
	fuelPosition = global_position+linear_velocity*5 + randomDirection * (500.0 + minf(TimeCounter.time,TimeCounter.time*TimeCounter.time/60))
	print(fuelPosition)
	pass

func _physics_process(delta: float) -> void:
	var gear = shifter.CurrentGear
	var movement = Input.get_axis("left","right")
	var forward := -global_transform.basis.z
	var value = acceleration
	if linear_velocity.length() > 1:
		if(audioPlayer.pitch_scale < 1 + (1-gear/10)*1.3):
			audioPlayer.pitch_scale+=delta
			
	if  gear != gears.Reverse and gear != gears.Neutral and linear_velocity.length() >= (gear-1)*2 and linear_velocity.length() < (gear+1)*3 :
		apply_force(forward * value,forward)
	elif gear == gears.Reverse and linear_velocity.length() < 7: 
		apply_force(forward * value*-1,forward*-1)
		audioPlayer.pitch_scale+=delta
	else:
		if audioPlayer.pitch_scale > 0.5:
			audioPlayer.pitch_scale-=delta
		
	
	
	DealDamage(gear*0.003)
	Arrow.look_at(fuelPosition)
	
	
	angular_velocity.y = movement * 3 * -+1
	pass

func jump() -> void:
	pass
	#apply_impulse(global_basis.y * 15)
	

var prepos : Vector3 
func _process(delta: float) -> void:
	if prepos ==null:
		prepos = position
		return
	
	var diffrence = position - prepos
	Camera.position += diffrence
	prepos = position
	
	

func _unhandled_key_input(event: InputEvent) -> void:
	pass

func addXp(value)->void:
	xpToNextLevel-=value
	while(xpToNextLevel<0):
		currentLevel+=1
		xpToNextLevel += 100 + xpToNextLevel*xpToNextLevel
		if(shifter.acquiredpowers.size() >3):
			selectScreen.generateUpgradeOption(3)
		else:
			selectScreen.generateSelectOption(3)
			
		
	xpLabel.text = "xpToNext = %.0f"%xpToNextLevel

func DealDamage(damage):
	health-=damage
	healthLabel.text = "fuel = %d"%health

func Heal(damage):
	health+=damage
	healthLabel.text = "fuel = %d"%health

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Enemy"):
		var speedDiff = (linear_velocity - body.linear_velocity).length()
		var damage = BaseDamage /100 * baseContactDamage + speedDiff * contactDamageVelocityMultiplier
		var recievedDamage = clamp(body.DealDamage(damage) - Defense,0,99)
		DealDamage(recievedDamage)
	if body.is_in_group("GasCanister"):
		health+=100
		body.queue_free()
		var angle = randi_range(0,360)
		var randomDirection = Vector3.RIGHT.rotated(Vector3.UP, angle)
		fuelPosition = global_position+linear_velocity*5 + randomDirection * (500.0 + minf(TimeCounter.time,TimeCounter.time*TimeCounter.time/60))

	pass # Replace with function body.


func _on_area_3d_area_entered(area: Area3D) -> void:
	pass # Replace with function body.
