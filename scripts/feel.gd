extends Node3D

# Game feel for the opener: sounds, small particle puffs, and a camera that
# follows the Walker and shakes a little. No rules live here.

const SOUNDS := {
	"leap": preload("res://assets/pixelboy_ninja_adventure/Jump.wav"),
	"reject": preload("res://assets/obsydianx_interface_sfx/error_style_1_001.ogg"),
	"star": preload("res://assets/pixelboy_ninja_adventure/Coin.wav"),
	"fall": preload("res://assets/pixelboy_ninja_adventure/Impact.wav"),
	"goal": preload("res://assets/pixelboy_ninja_adventure/Success1.wav"),
}
const EYE_OFFSET := Vector3(0, 3.4, 6.0)

var players := {}
var shake := 0.0
var eye: Camera3D
var target: Node3D

func _ready() -> void:
	for key in SOUNDS:
		var player := AudioStreamPlayer.new()
		player.stream = SOUNDS[key]
		player.volume_db = -12.0
		add_child(player)
		players[key] = player

func follow(camera: Camera3D, walker: Node3D) -> void:
	eye = camera
	target = walker
	eye.global_position = target.global_position + EYE_OFFSET

func _process(delta: float) -> void:
	if eye == null:
		return
	# Follow the Walker, but not below the deck, so a fall reads as a fall.
	var focus := target.global_position
	focus.y = maxf(focus.y, 0.0)
	eye.global_position = eye.global_position.lerp(focus + EYE_OFFSET, minf(1.0, delta * 4.0))
	shake = move_toward(shake, 0.0, delta * 1.5)
	var jitter := Vector3(randf_range(-1, 1), randf_range(-1, 1), 0) * shake * 0.15
	eye.look_at(focus + Vector3(0, 0.6, -2.0) + jitter)

func play(key: String) -> void:
	players[key].play()

func bump(amount: float) -> void:
	shake = maxf(shake, amount)

# A short one-shot burst of small cubes at a point.
func puff(at: Vector3, tint: Color, count := 14, speed := 2.5) -> void:
	var burst := CPUParticles3D.new()
	var cube := BoxMesh.new()
	cube.size = Vector3.ONE * 0.08
	var paint := StandardMaterial3D.new()
	paint.albedo_color = tint
	paint.emission_enabled = true
	paint.emission = tint
	paint.emission_energy_multiplier = 0.6
	cube.material = paint
	burst.mesh = cube
	burst.one_shot = true
	burst.amount = count
	burst.lifetime = 0.6
	burst.explosiveness = 0.95
	burst.direction = Vector3.UP
	burst.spread = 70.0
	burst.initial_velocity_min = speed * 0.5
	burst.initial_velocity_max = speed
	burst.gravity = Vector3(0, -6, 0)
	burst.scale_amount_min = 0.6
	burst.scale_amount_max = 1.2
	add_child(burst)
	burst.global_position = at
	burst.emitting = true
	burst.finished.connect(burst.queue_free)
