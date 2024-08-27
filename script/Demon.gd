extends CharacterBody2D
@onready var enemy : AnimatedSprite2D = $Demon 
@export var backsong : AudioStreamPlayer
var speed = 80
var player_chase : bool = false
var player = null

var health = 200
var in_attack_zone = false
var damage = true
var death = false


func _physics_process(_delta):
	if death:
		return
		
	deal_damage()
	health_update()
	
	
	if in_attack_zone:
		if not death:
			if enemy.animation != "Attack":
				enemy.play("Attack")
	else:
		if player_chase:
			position += (player.position - position).normalized() * speed * _delta
			if not death:
				enemy.play("Chase")
			if(player.position.x - position.x) <0:
				enemy.flip_h = false
			else:
				enemy.flip_h = true
		else:
			if not death:
				enemy.play("Stay")
	
	move_and_slide()

func _on_area_detection_body_entered(body):
	player = body
	player_chase = true


func _on_area_detection_body_exited(_body):
	player = null
	player_chase = false


func Enemy():
	pass


func _on_enemey_hitbox_body_entered(body):
	if body.has_method("player"):
		in_attack_zone = true


func _on_enemey_hitbox_body_exited(body):
	if body.has_method("player"):
		in_attack_zone = false

func deal_damage():
	if in_attack_zone and MainNode.player_current_attack == true:
		if damage == true:
			health -= 20
			$take_damage.start()
			damage = false
			print("enemy health =", health)
			if health <= 0:
				death = true
				enemy.stop()
				enemy.play("Death")
				await enemy.animation_finished
				queue_free()


func _on_take_damage_timeout():
	damage = true

func _on_demon_animation_finished():
	if death:
		queue_free()
		
func health_update():
	var healthbar = $Health
	healthbar.value = health
