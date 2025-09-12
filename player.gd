extends CharacterBody2D


const SPEED = 300.0
@export var jump = 50
@export var rotation_speed = 1.5
@export var speed = 400
var rotation_direction = 0
var target:Vector2

const PUSH_FORCE := 1.0
const MIN_PUSH_FORCE := 1.0

func _ready() -> void:
	target = position
	print(position)

func _physics_process(delta: float) -> void:
	get_input()
	#print(global_position, position)
	if Input.is_action_just_pressed("shuffle_forward")||Input.is_action_just_pressed("shuffle_backward"):
		print("forward shuffle")
		velocity = velocity + (transform.y * Input.get_axis("shuffle_forward", "shuffle_backward")) * speed
		
		target = position + ((transform.y * jump) * Input.get_axis("shuffle_forward", "shuffle_backward"))
		#target = target + ((transform.y * jump) * Input.get_axis("shuffle_forward", "shuffle_backward"))
		
		
		
#		Target should be jump distance in front of the player. 
		#print(target)
		#print(global_position, position)
	
	update_rotation(delta)
		
#	Update the move so it impulses towards the directon of rotation. 
	#move_towards_target()
	
	# look_at(target)
	if global_position.distance_to(target) > 10:
		move_and_slide()
		
	for i in get_slide_collision_count():
		var c = get_slide_collision(i)
		if c.get_collider() is RigidBody2D:
			var push_force = (PUSH_FORCE * velocity.length() / SPEED) + MIN_PUSH_FORCE
			c.get_collider().apply_central_impulse(-c.get_normal() * push_force)
			

func get_input():
	rotation_direction = Input.get_axis("turn_left", "turn_right")

func update_rotation(delta: float) -> void:
	rotation += rotation_direction * rotation_speed * delta

func move_towards_target():
	velocity = global_position.direction_to(target) * speed
