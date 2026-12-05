extends OmniLight3D
## Random fluorescent flicker. Turn `flicker` off for a steady light.
@export var flicker := true
var base := 1.0
var t := 0.0
func _ready() -> void:
	base = light_energy
func _process(d: float) -> void:
	if not flicker:
		return
	t -= d
	if t <= 0.0:
		t = randf_range(0.03, 0.5)
		light_energy = base if randf() > 0.2 else base * randf_range(0.0, 0.3)
