extends RigidBody2D

var is_pickup: bool = false
var offset_mouse: Vector2 = Vector2.ZERO

var last_position: Vector2 = Vector2.ZERO
var throw_speed: Vector2 = Vector2.ZERO

func _ready() -> void:
	input_pickable = true

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_pickup = true
			freeze = true
			offset_mouse = global_position - get_global_mouse_position()
			last_position = global_position

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not event.pressed and is_pickup:
			is_pickup = false
			freeze = false
			linear_velocity = throw_speed

func _physics_process(delta: float) -> void:
	if is_pickup:
		var target_position: Vector2 = get_global_mouse_position() + offset_mouse
		throw_speed = (target_position - last_position) / delta
		last_position = target_position
		
		global_position = target_position
