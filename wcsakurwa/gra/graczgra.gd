extends CharacterBody2D
var speed= 50
@onready var graczani = $graczanim

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	var szyb= Input.is_action_pressed("predkosc_szybciej")
	var woln= Input.is_action_pressed("predkosc_wolniej")
	velocity = input_direction * speed
	if szyb== true:
		velocity = input_direction * speed
		speed= 200
	elif woln== true:
		velocity = input_direction * speed
		speed= 15
	else:
		speed= 50
	'''
	if speed<51:
		graczani.play("bieg_przod")
	elif speed>49:
		graczani.play("powol_przod")
	else:
		graczani.play("idz_przod")
	'''
	if input_direction:
		graczani.play("idz_przod")
	else:
		graczani.play("default")

func _physics_process(delta):
	get_input()
	move_and_slide()
