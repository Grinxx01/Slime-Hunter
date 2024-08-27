extends AnimatedSprite2D

@export var speed : float = 100

@export var joystick_left : VirtualJoystick
@export var joystick_right : VirtualJoystick
@onready var attack_button : TouchScreenButton

var move_vector := Vector2.ZERO
var is_attacking: bool = false
var current_direction: String = "FrontView"

func _process(delta: float) -> void:
	## Movement using the joystick output:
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
					if animation != "RightView":
						current_direction = "RightView"
						play("RightView")
				elif horizontal_output < 0:
					if animation != "LeftView":
						current_direction = "LeftView"
						play("LeftView")
			else:
				if vertical_output > 0:
					if animation != "FrontView":
						current_direction = "FrontView"
						play("FrontView")
				elif vertical_output < 0:
					current_direction = "BackView"
					play("BackView")
		elif is_attacking:
			play("AttackFrontView")
	else:
		move_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		position += move_vector * speed * delta

		if move_vector != Vector2.ZERO and not is_attacking:
			var horizontal_output : float = move_vector.x
			var vertical_output : float = move_vector.y

			if abs(horizontal_output) > abs(vertical_output):
				if horizontal_output > 0:
					if animation != "RightView":
						current_direction = "RightView"
						play("RightView")
				elif horizontal_output < 0:
					if animation != "LeftView":
						current_direction = "LeftView"
						play("LeftView")
			else:
				if vertical_output > 0:
					if animation != "FrontView":
						current_direction = "FrontView"
						play("FrontView")
				elif vertical_output < 0:
					current_direction = "BackView"
					play("BackView")
		elif is_attacking:
			play("Attack"+current_direction)
		else:
			stop()

	# Rotation:
	if joystick_right and joystick_right.is_pressed:
		rotation = joystick_right.output.angle()

func _on_attack_pressed() -> void:
	is_attacking = true
	play("Attack"+current_direction)

func _on_animation_finished() -> void:
	if animation.begins_with("Attack"):
		is_attacking = false
		play(current_direction)  # Back to front view or idle animation
