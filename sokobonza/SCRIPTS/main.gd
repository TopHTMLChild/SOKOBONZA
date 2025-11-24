extends Node2D

var enemy = preload("res://SCENES/enemy.tscn")
var sokoso = preload("res://SCENES/sokosi.tscn")
var generator = preload("res://SCENES/generator.tscn")



@onready var spawn_timer = $"spawn points/Timer"

@onready var spawn_1 = $"spawn points/spawn_1".global_position
@onready var spawn_2 = $"spawn points/spawn_2".global_position
@onready var spawn_3 = $"spawn points/spawn_3".global_position
@onready var spawn_4 = $"spawn points/spawn_4".global_position
@onready var spawn_5 = $"spawn points/spawn_5".global_position
@onready var spawn_6 = $"spawn points/spawn_6".global_position
@onready var spawn_7 = $"spawn points/spawn_7".global_position
@onready var spawn_8 = $"spawn points/spawn_8".global_position
@onready var spawn_9 = $"spawn points/spawn_9".global_position
@onready var spawn_10 = $"spawn points/spawn_10".global_position
@onready var spawn_11 = $"spawn points/spawn_11".global_position
@onready var spawn_12 = $"spawn points/spawn_12".global_position
@onready var spawn_13 = $"spawn points/spawn_13".global_position

var spawn_points: Array[Vector2]

func _ready() -> void:
	spawn_timer.start()
	spawn_points = [spawn_1,spawn_2,spawn_3,spawn_4,spawn_5,spawn_6,spawn_7,spawn_8,spawn_9,spawn_10,spawn_11,spawn_12,spawn_13]

@onready var credit_counter = $Label/Label

func _process(_delta: float) -> void:
	credit_counter.text = str(GlobalVariables.credits)
	
func _unhandled_key_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("test"):
		GlobalVariables.credits +=1
	

		#var new_enemy = enemy.instantiate()
		#new_enemy.position = $"spawn points/spawn_1".global_position
		#get_tree().current_scene.add_child(new_enemy)


func _on_timer_timeout() -> void:
	
	if GlobalVariables.enemy_slain <= 5:
		spawn_points.shuffle()
		var new_enemy = enemy.instantiate()
		new_enemy.position = spawn_points[0]
		get_tree().current_scene.add_child(new_enemy)
		spawn_timer.start()
	else:
		print("victory?! @_@;")

@onready var turret_deploy_point= $turret_deploy_poiint2

func _on_turret_dispenser_area_entered(area: Area2D) -> void:
	if area.is_in_group("bum_up") and GlobalVariables.credits >= GlobalVariables.turret_price:
		GlobalVariables.credits -= GlobalVariables.turret_price
		var new_turret = sokoso.instantiate()
		new_turret.position= turret_deploy_point.global_position
		get_tree().current_scene.call_deferred("add_child", new_turret)
@onready var generator_deploy_point= $generator_deploy_poiint

func _on_generator_dispenser_area_entered(area: Area2D) -> void:
	if area.is_in_group("bum_up") and GlobalVariables.credits >= GlobalVariables.generator_price:
		GlobalVariables.credits -= GlobalVariables.generator_price
		var new_generator = generator.instantiate()
		new_generator.position= generator_deploy_point.global_position
		get_tree().current_scene.call_deferred("add_child", new_generator)
