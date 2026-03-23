extends CharacterBody2D

@export var move_speed : float = 100
@export var accelerating : float = 50
@export var braking : float = 20
@export var gravity : float = 500
@export var jump_force : float = 200

@export var health : int = 3

var move_input: float

@onready var sprite: Sprite2D = $Sprite
@onready var animation: AnimationPlayer = $AnimationPlayer

func _physics_process(delta: float) -> void:
	if not is_on_floor(): #gravity
		velocity.y += gravity * delta
	#get input
	move_input = Input.get_axis("move_left", "move_right")
	#movement
	if move_input != 0:
		velocity.x = lerp(velocity.x, move_input * move_speed, accelerating * delta)
	else:
		velocity.x = lerp(velocity.x, 0.0 * move_speed, braking * delta)
	#jumoing
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = -jump_force
	
	move_and_slide()
	
func _process(delta: float) -> void:
	if velocity.x != 0:
		sprite.flip_h = velocity.x > 0
		
		manage_animation()
		
func manage_animation ():
	if not is_on_floor():
		animation.play("jump")
	elif move_input != 0:
		animation.play("move")
	else:
		animation.play("idle")
	
func take_damage(amount: int):
	health -= amount
	
	if health <= 0:
		call_deferred("game_over")
		#wait until game is over a frame later so no more bugs or reloading the entire scene
func game_over ():
	get_tree().change_scene_to_file("res://Scenes/level_1.tscn")

func increase_score (amount : int):
	Playerstats.score += amount
	print(Playerstats.score)
