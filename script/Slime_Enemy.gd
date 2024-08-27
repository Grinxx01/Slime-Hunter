extends CharacterBody2D

@onready var enemy : AnimatedSprite2D = $Slime 
var speed = 80
var player_chase : bool = false
var player = null

var health = 100
var in_attack_zone = false
var damage = true


func _physics_process(_delta):
	deal_damage()
	health_update()
	
	if player_chase:
		position += (player.position - position).normalized() * speed * _delta
		enemy.play("Chase")
		if(player.position.x - position.x) <0:
			enemy.flip_h = true
		else:
			enemy.flip_h = false
	else:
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
			health -= 50
			$take_damage.start()
			damage = false
			print("enemy health =", health)
			if health <= 0:
				self.queue_free()


func _on_take_damage_timeout():
	damage = true
	
func health_update():
	var healthbar = $Health
	healthbar.value = health
