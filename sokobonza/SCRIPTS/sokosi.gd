extends CharacterBody2D

@onready var muzzle = $Marker2D
@onready var timer = $Timer

@onready var price = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if power_on > 0:
		var tween = create_tween()
		tween.tween_property($Sprite2D, "modulate", Color(0.733, 0.502, 0.0, 1.0), .3)
		await tween.finished
	else:
		var tween = create_tween()
		tween.tween_property($Sprite2D, "modulate", Color(0.554, 0.553, 0.549, 1.0), .3)
		await tween.finished

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("bum_up") and not raycast_up.is_colliding():
		position.y -= GlobalVariables.cell
	if area.is_in_group("bum_down") and not raycast_down.is_colliding():
		position.y += GlobalVariables.cell
	if area.is_in_group("bum_right") and not raycast_right.is_colliding():
		position.x += GlobalVariables.cell
	if area.is_in_group("bum_left") and not raycast_left.is_colliding():
		position.x -= GlobalVariables.cell

	if area.is_in_group("generator"):
		power_on +=1



var power_on = 0
var projecitle = preload("res://SCENES/projectile.tscn")



func _on_timer_timeout() -> void:
	if power_on > 0:

		
		var new_projecile = projecitle.instantiate()
		new_projecile.position = muzzle.global_position
		get_tree().current_scene.add_child(new_projecile)
	
	timer.start()
	

@onready var raycast_down = $collision_sensors/raycast_down
@onready var raycast_up =  $collision_sensors/raycast_up
@onready var raycast_right = $collision_sensors/raycast_right
@onready var raycast_left = $collision_sensors/raycast_left


func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.is_in_group("generator"):
		power_on -= 1
