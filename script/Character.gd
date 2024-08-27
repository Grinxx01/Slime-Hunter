extends CharacterBody2D

@onready var animated_sprite : AnimatedSprite2D = $Player
@onready var collision_shape : CollisionShape2D = $CollisionShape2D
@export var speed : float = 150

@export var joystick_left : VirtualJoystick
@export var joystick_right : VirtualJoystick
@onready var attack_button : TouchScreenButton

var move_vector := Vector2.ZERO
var is_attacking: bool = false
var current_direction: String = "FrontView"
var enemy_attack_range = false
var enemy_cooldown = true
var health = 100
var player_alive = true
var respawning = false
var respawn_position : Vector2

func _ready():
	respawn_position = position

func _physics_process(delta):
	if not respawning:
		player_movement(delta)
		enemy_attack()
		health_update()
	
	if Input.is_action_just_pressed("Attack"):
		_on_attack_pressed()
	
	if health <= 0 and player_alive:
		player_alive = false
		health = 0
		animated_sprite.play("Death")
		respawning = true

func player_movement(delta):
	if joystick_left and joystick_left.is_pressed:
		move_vector = joystick_left.output
		position += move_vector * speed * delta
		
		# Check the direction of the joystick movement
		if move_vector.length() > 0 and not is_attacking:
			var horizontal_output : float = move_vector.x
			var vertical_output : float = move_vector.y

			# Determine the dominant direction
			if abs(horizontal_output) > abs(vertical_output):
				if horizontal_output > 0:
					current_direction = "RightView"
					animated_sprite.play("RightView")
				elif horizontal_output < 0:
					current_direction = "LeftView"
					animated_sprite.play("LeftView")
			else:
				if vertical_output > 0:
					current_direction = "FrontView"
					animated_sprite.play("FrontView")
				elif vertical_output < 0:
					current_direction = "BackView"
					animated_sprite.play("BackView")
		elif is_attacking:
			animated_sprite.play("AttackFrontView")
	else:
		move_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		position += move_vector * speed * delta

		if move_vector != Vector2.ZERO and not is_attacking:
			var horizontal_output : float = move_vector.x
			var vertical_output : float = move_vector.y

			if abs(horizontal_output) > abs(vertical_output):
				if horizontal_output > 0:
					current_direction = "RightView"
					animated_sprite.play("RightView")
				elif horizontal_output < 0:
					current_direction = "LeftView"
					animated_sprite.play("LeftView")
			else:
				if vertical_output > 0:
					current_direction = "FrontView"
					animated_sprite.play("FrontView")
				elif vertical_output < 0:
					current_direction = "BackView"
					animated_sprite.play("BackView")
		elif is_attacking:
			animated_sprite.play("Attack"+current_direction)
		else:
			animated_sprite.stop()

	# Rotation:
	if joystick_right and joystick_right.is_pressed:
		rotation = joystick_right.output.angle()
	
	move_and_slide()


func _on_attack_pressed():
	is_attacking = true
	animated_sprite.play("Attack"+current_direction)
	MainNode.player_current_attack = true


func _on_player_animation_finished():
	if animated_sprite.animation.begins_with("Attack"):
		is_attacking = false
		animated_sprite.play(current_direction)
		MainNode.player_current_attack = false
	if respawning:
		position = respawn_position
		health = 100
		player_alive = true
		respawning = false
		animated_sprite.play("FrontView")
		restart()

func player():
	pass

func _on_player_hitbox_body_entered(body):
	if body.has_method("Enemy"):
		enemy_attack_range = true


func _on_player_hitbox_body_exited(body):
	if body.has_method("Enemy"):
		enemy_attack_range = false

func enemy_attack():
	if enemy_attack_range and enemy_cooldown == true:
		health -= 10
		enemy_cooldown = false
		$cooldown.start()
		print(health)


func _on_cooldown_timeout():
	enemy_cooldown = true


func health_update():
	var healthbar = $HealthBar/TextureProgressBar
	healthbar.value = health


func _on_regen_timeout():
	if health < 100:
		health += 8
		if health > 100:
			health = 100
	if health <= 0:
		health = 0

func restart():
	get_tree().reload_current_scene()
