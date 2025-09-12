extends RigidBody2D


@export var slow_speed = 1.00001

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if(linear_velocity.length() > 0):
		print(linear_velocity.length())
	linear_velocity = linear_velocity / slow_speed
	#if (linear_velocity.length() < 0.000001):
		#linear_velocity = Vector2.ZERO
	pass
