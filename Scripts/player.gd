extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


const SPEED = 500.0



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	
		
	if velocity.x > 1 or velocity.x < -1:
		animated_sprite_2d.animation = "Walk"
	elif velocity.y > 0 : 
		animated_sprite_2d.animation = "Down-walk"
	elif velocity.y < -1 : 
		animated_sprite_2d.animation = "Up-walk"
	
	elif velocity.y or velocity.x == 0 :
		animated_sprite_2d.animation = "Idle"
		

	var direction_x := Input.get_axis("Left", "Right")
	if direction_x:
		velocity.x = direction_x * SPEED 
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	var direction_y := Input.get_axis("Up","Down")
	if direction_y:
		velocity.y = direction_y*SPEED
	else :
		velocity.y = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if direction_x == 1.0:
		animated_sprite_2d. flip_h = true
	elif direction_x == -1.0:
		animated_sprite_2d. flip_h = false
