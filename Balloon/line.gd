extends Line2D

@export var node_a: Node2D
@export var node_b: Node2D

func _ready() -> void:
	top_level = true
	clear_points()
	add_point(Vector2.ZERO)
	add_point(Vector2.ZERO)

func _process(_delta: float) -> void:
	if node_a and node_b:
		set_point_position(0, node_a.global_position)
		set_point_position(1, node_b.global_position)
