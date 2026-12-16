extends Node2D

@export var SPEED = 300
@export var ROTATION_SPEED = 200
var velocity: Vector2
var colliding = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	velocity = Vector2.ZERO
	if Input.is_action_pressed("left"):
		rotate(deg_to_rad(-ROTATION_SPEED * delta))
	if Input.is_action_pressed("right"):
		rotate(deg_to_rad( ROTATION_SPEED * delta))
	if Input.is_action_pressed("forward"):
		velocity = Vector2(0, -1).rotated(rotation) * (SPEED * delta)
	if Input.is_action_pressed("backward"):
		velocity = Vector2(0, -1).rotated(rotation) * (-SPEED * delta)
	
	$raycast.position = velocity
	position += velocity
	queue_redraw()
	#if len($raycast.get_overlapping_areas()) == 0:
	#	position += velocity

func _draw() -> void:
	draw_line(Vector2.ZERO, -Vector2(0, 20), Color.GREEN)
	draw_circle(Vector2.ZERO, 1, Color.RED)
	
