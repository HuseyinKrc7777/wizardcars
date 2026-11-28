extends Control

@export var label : Label
var objEffected
var damageBuff = 0
var areaBuff = 0
var gear = -1
enum MODE {new,upgrade,playerUpgrade}
var mode

func changeText(text):
	label.text = text
