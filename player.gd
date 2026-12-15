extends Node2D

@export var SPEED = 300
@export var ROTATION_SPEED = 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
# adasdasdasdasdasdasdasdasdasdasdasdasda
# hiiiiiiiii I am really cool &&&&&& awesome wow

func _process(delta: float) -> void:
	if Input.is_action_pressed("left"):
		rotate(deg_to_rad(-ROTATION_SPEED * delta))
	if Input.is_action_pressed("right"):
		rotate(deg_to_rad( ROTATION_SPEED * delta))
	if Input.is_action_pressed("forward"):
		position += Vector2(0, -1).rotated(rotation) * (SPEED * delta)
	if Input.is_action_pressed("backward"):
		position += Vector2(0, -1).rotated(rotation) * (-SPEED * delta)

func _draw() -> void:
	draw_circle(Vector2.ZERO, 1, Color.RED)
