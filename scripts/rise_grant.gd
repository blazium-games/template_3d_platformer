extends Node3D

const Rules = preload("res://scripts/rules.gd")

func _ready() -> void:
	var rules = Rules.new()
	rules.grant_cling()
	# Tell the player what the goal earned them.
	$Hud.say("Wall cling unlocked", Color("#9CFF9C"))
