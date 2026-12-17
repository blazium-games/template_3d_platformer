extends Node3D

const Rules = preload("res://scripts/rules.gd")
var rules = Rules.new()
var leaving := false
var star_taken := false
var was_grounded := true

@onready var walker: CharacterBody3D = $Walker
@onready var look = $Walker/Look
@onready var goal_mark: Node3D = $GoalMark
@onready var star: Node3D = $Star
@onready var feel = $Feel
@onready var hud = $Hud
@onready var spawn_point: Vector3 = walker.global_position

func _ready() -> void:
	feel.follow($RigEye, walker)
	hud.say("Leap the gap and touch the flag", Color("#F2D6FF"))

func _physics_process(delta: float) -> void:
	var wish := Vector2(
		Input.get_action_strength("stride_east") - Input.get_action_strength("stride_west"),
		Input.get_action_strength("stride_south") - Input.get_action_strength("stride_north")
	)
	walker.velocity.x = wish.x * 4.0
	walker.velocity.z = wish.y * 4.0
	# Land before reading the leap, or the take-off frame counts as landed and a second air leap slips through.
	if walker.is_on_floor():
		rules.mark_landed()
	else:
		walker.velocity.y -= 14.0 * delta
	if Input.is_action_just_pressed("leap"):
		_leap()
	walker.move_and_slide()
	_feel_landing()
	look.pose(walker.velocity, walker.is_on_floor(), delta)
	if walker.global_position.y < -10.0:
		_respawn()
	var touching_wall := false
	for index in walker.get_slide_collision_count():
		var hit: KinematicCollision3D = walker.get_slide_collision(index)
		if hit.get_normal().y < 0.4:
			touching_wall = true
	if touching_wall and rules.cling(touching_wall, rules.cling_owned) and Input.is_action_just_pressed("leap"):
		walker.velocity.y = 6.0
	_spin_star(delta)
	if walker.global_position.distance_to(goal_mark.global_position) < 1.2:
		rules.take_goal()
		if rules.may_rise() and not leaving:
			leaving = true
			_celebrate()

func _leap() -> void:
	if rules.try_leap():
		walker.velocity.y = 6.0
		feel.play("leap")
		feel.puff(walker.global_position + Vector3(0, -0.6, 0), Color(0.95, 0.95, 0.9), 8, 1.5)
	else:
		# The rule said no: one leap until you land again.
		feel.play("reject")
		feel.bump(0.5)
		hud.say("No second leap in the air", Color("#FF8A8A"))

func _feel_landing() -> void:
	var grounded := walker.is_on_floor()
	if grounded and not was_grounded:
		feel.puff(walker.global_position + Vector3(0, -0.6, 0), Color(0.9, 0.9, 0.85), 10, 1.8)
	was_grounded = grounded

func _respawn() -> void:
	walker.global_position = spawn_point
	walker.velocity = Vector3.ZERO
	feel.play("fall")
	feel.bump(1.0)
	hud.say("You fell. Back to the start", Color("#FFB347"))

func _spin_star(delta: float) -> void:
	# The star is only for show: it does not change any rule.
	star.rotate_y(delta * 2.0)
	if star_taken or walker.global_position.distance_to(star.global_position) > 1.0:
		return
	star_taken = true
	feel.play("star")
	feel.puff(star.global_position, Color(1, 0.85, 0.2), 18, 3.0)
	hud.say("Star!", Color(1, 0.85, 0.2))
	var pop := create_tween()
	pop.tween_property(star, "scale", Vector3.ONE * 1.2, 0.12)
	pop.tween_property(star, "scale", Vector3.ZERO, 0.2)

func _celebrate() -> void:
	feel.play("goal")
	feel.bump(0.4)
	feel.puff(goal_mark.global_position + Vector3(0, 0.8, 0), Color(1, 0.85, 0.2), 30, 4.0)
	hud.say("Goal! On to the next scene", Color("#9CFF9C"))
	var pop := create_tween()
	pop.tween_property(goal_mark, "scale", Vector3(1.2, 1.4, 1.2), 0.15)
	pop.tween_property(goal_mark, "scale", Vector3.ONE, 0.3)
	# A short beat so the jingle and the burst are seen before the scene changes.
	await get_tree().create_timer(1.0, false).timeout
	_go.call_deferred("res://scenes/rise.tscn")

func _go(next_path: String) -> void:
	rules.grant_cling()
	get_tree().change_scene_to_file(next_path)
