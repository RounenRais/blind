extends Camera3D
## Demo camera: WASD to move, mouse to look, Q/E down/up, Shift to run, Esc frees the mouse.

@export var speed := 3.0
@export var sensitivity := 0.003
var _yaw := 0.0
var _pitch := 0.0


func _ready() -> void:
	_yaw = rotation.y
	_pitch = rotation.x
	if DisplayServer.get_name() != "headless":
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(e: InputEvent) -> void:
	if e is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_yaw -= e.relative.x * sensitivity
		_pitch = clamp(_pitch - e.relative.y * sensitivity, -1.4, 1.4)
		rotation = Vector3(_pitch, _yaw, 0.0)
	elif e is InputEventKey and e.pressed and e.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED
	elif e is InputEventMouseButton and e.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _process(delta: float) -> void:
	var d := Vector3.ZERO
	if Input.is_physical_key_pressed(KEY_W): d -= basis.z
	if Input.is_physical_key_pressed(KEY_S): d += basis.z
	if Input.is_physical_key_pressed(KEY_A): d -= basis.x
	if Input.is_physical_key_pressed(KEY_D): d += basis.x
	if Input.is_physical_key_pressed(KEY_E): d += Vector3.UP
	if Input.is_physical_key_pressed(KEY_Q): d -= Vector3.UP
	var s := speed * (3.0 if Input.is_physical_key_pressed(KEY_SHIFT) else 1.0)
	position += d.normalized() * s * delta
