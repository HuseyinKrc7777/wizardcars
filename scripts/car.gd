extends RigidBody3D
@export var shifter : Control
@export var Camera : Camera3D
@export var TimeCounter : Node
@export var Arrow : Node3D
@export var audioPlayer : AudioStreamPlayer 
@export var tireAudioPlayer : AudioStreamPlayer 
@export var Ram : Node3D

var fuelPosition = Vector3(999,0,99)

enum gears{Neutral,First,Second,Third,Fourth,Fifth,Sixth,Reverse}

var health :float = 300
var contactDamageVelocityMultiplier = 1.5
var baseContactDamage = 2
var Defense = 2
var acceleration = 30
var xpToNextLevel := 100.0
var currentLevel = 0

var BaseDamage = 100


@export var healthLabel : Label
@export var xpLabel : Label
@export var selectScreen : Control
@export var Menu : Control


func _ready() -> void:
	if not shifter.is_node_ready():
		await shifter.ready
	#selectScreen.generateSelectOption(3)
	var angle = randi_range(0,360)
	var randomDirection = Vector3.RIGHT.rotated(Vector3.UP, angle)
	fuelPosition = global_position+linear_velocity*5 + randomDirection * (500.0 + minf(TimeCounter.time,TimeCounter.time*TimeCounter.time/60))
	print(fuelPosition)
	Ram.Player = self
	pass
var maxspeedcounter = 0
func _physics_process(delta: float) -> void:
	var gear = shifter.CurrentGear
	var movement = Input.get_axis("left","right")
	var forward := -global_transform.basis.z
	var value = acceleration
	if linear_velocity.length() > 17:
		Ram.show()
		Ram.isenabled = true
		Ram.process_mode=Node.PROCESS_MODE_ALWAYS
	else:
		Ram.hide()
		Ram.isenabled = false
		Ram.process_mode=Node.PROCESS_MODE_DISABLED
	if linear_velocity.length() > 1:
		if(audioPlayer.pitch_scale < 1 + (1-gear/10)*2):
			audioPlayer.pitch_scale+=delta
	else:
		if(audioPlayer.pitch_scale>0.5):
			audioPlayer.pitch_scale -= delta*3
		
	if  gear != gears.Reverse and gear != gears.Neutral and linear_velocity.length() >= (gear-1)*2 and linear_velocity.length() < (gear+1)*3 + maxspeedcounter :
		apply_force(forward * value,forward)
	elif gear == gears.Reverse and linear_velocity.length() < 7: 
		apply_force(forward * value*-1,forward*-1)
		audioPlayer.pitch_scale+=delta
	elif gear == gears.Sixth and linear_velocity.length() > 17:
		maxspeedcounter+=delta
		pass
	else:
		maxspeedcounter = 0
		if audioPlayer.pitch_scale > 0.5:
			audioPlayer.pitch_scale-=delta
		
	
	
	DealDamage(gear*0.003)
	Arrow.look_at(fuelPosition)
	
	
	angular_velocity.y = movement * 3 * -+1
	
	if(angular_velocity.length() > 2.0):
		pass
		#tireAudioPlayer.stream_paused = false
	else:
		tireAudioPlayer.stream_paused = true
		
	
	pass

func jump() -> void:
	pass
	#apply_impulse(global_basis.y * 17)
	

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
	return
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
	healthLabel.label_settings.font_color.g = health-100
	if(health<0):
		Menu.dead = true
func Heal(damage):
	health+=damage
	healthLabel.text = "fuel = %d"%health
	healthLabel.label_settings.font_color.g = health-100
	

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Enemy"):
		var speedDiff = (linear_velocity - body.linear_velocity).length()
		var damage = BaseDamage /100 * baseContactDamage + speedDiff * contactDamageVelocityMultiplier
		var recievedDamage = clamp(body.DealDamage(damage) - Defense,0,99)
		DealDamage(recievedDamage)
	if body.is_in_group("GasCanister"):
		var dir = global_basis.z*-1
		apply_impulse(dir*20,dir)
		health+=200
		body.queue_free()
		var angle = randi_range(0,360)
		var randomDirection = Vector3.RIGHT.rotated(Vector3.UP, angle)
		fuelPosition = global_position+linear_velocity*5 + randomDirection * minf(2500,(500.0 + minf(TimeCounter.time,TimeCounter.time*TimeCounter.time/180)))
	var is_on_layer_2 = (body.collision_layer & (1 << 1)) != 0
	if(is_on_layer_2):
		var dir = global_position.direction_to(body.global_position)
		apply_impulse(dir*-1*5)
		apply_impulse(dir*1*3*Vector3.RIGHT)
		
		
	pass # Replace with function body.


func _on_area_3d_area_entered(area: Area3D) -> void:
	pass # Replace with function body.
