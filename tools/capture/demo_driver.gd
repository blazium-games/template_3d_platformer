extends Node

# Scripted demo for the preview video and a quick smoke check of the loop.
# Run it with: blazium --path . res://tools/capture/capture.tscn
# It loads the real opener, plays it with fake input, and prints CHECK lines.
# Opening this scene in the editor does nothing until you press Play.

const OPENER := "res://scenes/opener.tscn"

var caption: Label
var clock := 0.0
var stage := 0
var start_y := 0.0
var peak_y := 0.0
var failures := 0
# DEMO_NO_CAPTIONS=1 hides the captions and the HUD for a clean header frame.
var clean := OS.get_environment("DEMO_NO_CAPTIONS") == "1"

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	var layer := CanvasLayer.new()
	layer.layer = 10
	add_child(layer)
	caption = Label.new()
	caption.position = Vector2(24, 116)
	caption.add_theme_font_size_override("font_size", 26)
	caption.add_theme_color_override("font_outline_color", Color.BLACK)
	caption.add_theme_constant_override("outline_size", 8)
	caption.visible = not clean
	layer.add_child(caption)
	_load_opener.call_deferred()

func _load_opener() -> void:
	# The opener becomes the current scene so its own scene change still works.
	var opener: Node = load(OPENER).instantiate()
	get_tree().root.add_child(opener)
	get_tree().current_scene = opener

func _say(text: String) -> void:
	if caption.text == text:
		return
	caption.text = text
	print("DEMO: ", text)

func _check(label: String, ok: bool) -> void:
	print("CHECK %s: %s" % [label, "ok" if ok else "FAIL"])
	if not ok:
		failures += 1

func _tap(action: String) -> void:
	Input.action_press(action)
	await get_tree().physics_frame
	await get_tree().physics_frame
	Input.action_release(action)

func _key(code: Key) -> void:
	# Real key events go through _unhandled_input, the same path as a keyboard.
	for down in [true, false]:
		var event := InputEventKey.new()
		event.physical_keycode = code
		event.keycode = code
		event.pressed = down
		Input.parse_input_event(event)
		await get_tree().process_frame

func _stick_check() -> void:
	# Push the left stick up for a frame, read the action, then let go.
	var push := InputEventJoypadMotion.new()
	push.axis = JOY_AXIS_LEFT_Y
	push.axis_value = -1.0
	Input.parse_input_event(push)
	# Parsed events are flushed once per rendered frame, so wait for two of them.
	await get_tree().process_frame
	await get_tree().process_frame
	_check("left stick maps to stride_north", Input.get_action_strength("stride_north") > 0.5)
	var rest := InputEventJoypadMotion.new()
	rest.axis = JOY_AXIS_LEFT_Y
	Input.parse_input_event(rest)

func _physics_process(delta: float) -> void:
	var scene := get_tree().current_scene
	if scene == null or scene == self:
		return
	if get_tree().paused and stage not in [3, 4]:
		return
	clock += delta
	if clean and scene.has_node("Hud"):
		scene.get_node("Hud").visible = false
	if scene.name != "Opener":
		# The presenter changed scenes after the goal post was touched.
		Input.action_release("stride_north")
		_check("goal sends you to rise.tscn", scene.scene_file_path == "res://scenes/rise.tscn")
		_say("Goal reached: on to scenes/rise.tscn")
		print("DEMO: done, failures=%d" % failures)
		set_physics_process(false)
		return
	var walker: Node3D = scene.get_node("Walker")
	match stage:
		0:
			_say("Platformer 3D: jump the gap and touch the goal post")
			if clock > 1.5 and walker != null:
				start_y = walker.global_position.y
				peak_y = start_y
				_say("Space: leap. A second leap in the air is rejected")
				_tap("leap")
				stage = 1
				clock = 0.0
		1:
			peak_y = maxf(peak_y, walker.global_position.y)
			if clock > 0.3 and clock - delta <= 0.3:
				_tap("leap")
				print("DEMO: off_ground after air leap = ", scene.rules.off_ground)
			if clock > 1.6:
				var rise := peak_y - start_y
				print("DEMO: jump height with air leap = %.2f" % rise)
				_check("air leap rejected", rise < 1.6)
				stage = 2
				clock = 0.0
		2:
			_say("Esc pauses the game")
			_key(KEY_ESCAPE)
			stage = 3
			clock = 0.0
		3:
			if clock > 0.1:
				_check("esc pauses", get_tree().paused)
				_say("Paused. Esc again resumes")
				stage = 4
				clock = 0.0
		4:
			if clock > 1.2:
				_key(KEY_ESCAPE)
				stage = 5
				clock = 0.0
		5:
			if clock > 0.1:
				_check("esc resumes", not get_tree().paused)
				_stick_check()
				stage = 10
				clock = 0.0
		10:
			if clock > 0.2:
				_say("W walks forward, Space leaps the gap")
				Input.action_press("stride_north")
				stage = 6
				clock = 0.0
		6:
			if walker.global_position.z < -2.6:
				_tap("leap")
				stage = 7
		7:
			if walker.global_position.z < -5.9:
				Input.action_release("stride_north")
				stage = 8
				clock = 0.0
			elif walker.global_position.y < -3.0:
				_check("landed on the step", false)
				stage = 9
		_:
			pass
