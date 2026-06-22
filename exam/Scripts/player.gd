extends CharacterBody2D

const SPEED = 250.0
const JUMP_VELOCITY = -400.0
const GRAVITY = 900.0

var lives = 3
var is_dead = false
var jump_count = 0  # счётчик прыжков

signal died

func _physics_process(delta):
	if is_dead:
		return
	

	if not is_on_floor():
		velocity.y += GRAVITY * delta
	else:
		jump_count = 0
	

	if Input.is_action_just_pressed("ui_accept") and jump_count < 2:
		velocity.y = JUMP_VELOCITY
		jump_count += 1
	

	var direction = Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		velocity.x = direction * SPEED
		$AnimatedSprite2D.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# Анимации
	if not is_on_floor():
		if jump_count == 2:
			$AnimatedSprite2D.play("doublejump")
		elif jump_count == 1:
			$AnimatedSprite2D.play("jump")
		else:
			$AnimatedSprite2D.play("fall")
	elif direction != 0:
		$AnimatedSprite2D.play("walk")
	else:
		$AnimatedSprite2D.play("idle")
	
	move_and_slide()
	
	if position.y > 1000:
		die()

func die():
	if is_dead:
		return
	is_dead = true
	lives -= 1
	emit_signal("died")

func respawn(spawn_point: Vector2):
	position = spawn_point
	velocity = Vector2.ZERO
	is_dead = false
	jump_count = 0
