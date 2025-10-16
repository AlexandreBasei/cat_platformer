extends CharacterBody2D


@export var speed = 100.0
var direction = 1
@export var target:Node2D = null

func _ready() -> void:
	call_deferred("setup")
	
func add_gravity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
		
func move_enemy():
	velocity.x = speed * direction
	
func platform_edge():
	if not $RayCast2D.is_colliding():
		direction = -direction
		$RayCast2D.position.x *= -1

func reverse_direction():
	if is_on_wall():
		direction = -direction

func physics_process(delta: float) -> void:
	add_gravity(delta)
	move_enemy()
	move_and_slide()
	reverse_direction()
	platform_edge()
