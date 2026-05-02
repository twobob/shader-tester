extends Camera3D

@export var zoom_speed: float = 0.5
@export var min_zoom: float = 1.0
@export var max_zoom: float = 20.0
@export var rotation_speed: float = 0.005

var distance: float = 4.0
var pitch: float = -0.5 # Initial pitch (looking down a bit)
var yaw: float = 0.0
var is_dragging: bool = false

func _ready() -> void:
	distance = position.length()
	# Optional: initialize pitch/yaw from starting rotation, but manual values are more robust
	update_transform()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			distance -= zoom_speed
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			distance += zoom_speed
			
		distance = clamp(distance, min_zoom, max_zoom)
		update_transform()
		
		if event.button_index == MOUSE_BUTTON_LEFT:
			is_dragging = event.pressed
			
	elif event is InputEventMouseMotion and is_dragging:
		yaw -= event.relative.x * rotation_speed
		pitch -= event.relative.y * rotation_speed
		pitch = clamp(pitch, -PI/2 + 0.01, PI/2 - 0.01)
		update_transform()

func update_transform() -> void:
	var new_basis = Basis()
	new_basis = new_basis.rotated(Vector3.UP, yaw)
	new_basis = new_basis.rotated(new_basis.x, pitch)
	transform.basis = new_basis
	position = transform.basis.z * distance
