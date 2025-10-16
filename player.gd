extends CharacterBody2D


@export var speed:float = 300.0
@export var jump_velocity:float = -400.0
@export var roll_velocity:float = 200.0

var isDead:bool = false
var isRolling:bool = false
var isFacingRight:bool = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and !isDead:
		velocity += get_gravity() * delta
		if velocity.y > 0: $Animations.play("fall")
		else: $Animations.play("jump")

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor() and !isDead:
		velocity.y = jump_velocity
		
	#Handle roll
	if Input.is_action_just_pressed("roll") and is_on_floor() and !isDead:
		isRolling = true
		$Animations.play("roll")
		if isFacingRight:
			velocity.x += roll_velocity
		else:
			velocity.x += -roll_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction and !isDead:
		velocity.x = direction * speed
		if is_on_floor() and !isRolling: $Animations.play("run")
		if direction == -1.0:
			$Animations.flip_h = true
			isFacingRight = false
		else:
			$Animations.flip_h = false
			isFacingRight = true
	elif !direction and !isDead and !isRolling:
		velocity.x = move_toward(velocity.x, 0, speed)
		$Animations.play("idle")

	if !isDead:
		move_and_slide()
	
	if position.y > 200.0 and !isDead:
		killPlayer()

func killPlayer() -> void:
	isDead = true
	$Animations.play("death")


func _on_animations_animation_finished() -> void:
	if $Animations.animation == "roll":
		velocity.x = 0
		isRolling = false
