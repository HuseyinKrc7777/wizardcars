extends Control

var selectOptionScene
@export var shifter : Control
enum MODE {new,upgrade,playerUpgrade}
func _ready() -> void:
	if not shifter.is_node_ready():
		await shifter.ready
	selectOptionScene = preload("res://select_option.tscn")

var stuff = []
var panels = []

func _dostuff(list,count,mode : MODE)->void:
	if selectOptionScene == null:
		selectOptionScene = preload("res://select_option.tscn")
	list.shuffle()
	for i in range(count):
		if(list.size()<=i):
			break
		var a =  list[i]
		stuff.append(a)
	
	for i in range(stuff.size()):
		var thing = stuff.get(i)
		var obj :Control= selectOptionScene.instantiate()
		obj.mode = mode
		add_child(obj)
		if mode == MODE.new:
			var thinga : Node3D = thing.instantiate()
			thinga.process_mode = Node.PROCESS_MODE_DISABLED
			thinga.hide()
			obj.add_child(thinga)
			obj.objEffected = thinga
			var l = shifter.PowersByGear
			var j = []
			for k in range(0,l.size()):
				if(l[k]==null):
					j.append(k+1)
			
			obj.gear =j.pick_random()
		elif mode == MODE.upgrade:
			obj.objEffected =thing
			var randf = randf_range(0.5,2)
			obj.damageBuff = randf
		var button : Button= obj.find_child("Button")
		button.pressed.connect(pressed.bind(i))
		panels.append(obj)
		
	pass

func generateSelectOption(count):
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED

	var list = shifter.notaquiredpowers.duplicate()
	_dostuff(list,count,MODE.new)
	get_tree().paused = true
	for panel : Control in panels:
		var lbl :Label = panel.find_child("Label")
		lbl.text = panel.objEffected.nameOfPower + "\n" + "Assigned Gear : %d"%panel.gear
		pass

func pressed(pressint)->void:
	
	#seçimyapıldı
	print(pressint)
	
	var panel = panels[pressint]
	if panel.mode == MODE.new:
		shifter.SetPowerToGear(stuff[pressint],panel.gear)
	if panel.mode == MODE.upgrade:
		stuff[pressint].damageAmount += panel.damageBuff
	stuff.clear()
	for child in panels:
		child.queue_free()
	panels.clear()
	get_tree().paused = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pass

func generateUpgradeOption(count):
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	
	var list = shifter.acquiredpowers.duplicate()
	_dostuff(list,count,MODE.upgrade)
	for panel : Control in panels:
		var lbl :Label = panel.find_child("Label")
		lbl.text = panel.objEffected.nameOfPower + "\n" + "damage buff :+%.1f"%panel.damageBuff 
		#+ "\n"+"area buff:+%.1f"%panel.areaBuff
		pass
	pass

func generatePlayerUpgradeOption(count):
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	
	#var list = shifter.notaquiredpowers.duplicate()
	#_dostuff(list,count)
	pass
