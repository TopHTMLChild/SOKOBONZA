extends CharacterBody2D


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("bum_up") and not raycast_up.is_colliding():
		position.y -= GlobalVariables.cell
	if area.is_in_group("bum_down") and not raycast_down.is_colliding():
		position.y += GlobalVariables.cell
	if area.is_in_group("bum_right") and not raycast_right.is_colliding():
		position.x += GlobalVariables.cell
	if area.is_in_group("bum_left") and not raycast_left.is_colliding():
		position.x -= GlobalVariables.cell

@export var price = 10

@onready var raycast_down = $collision_sensors/raycast_down
@onready var raycast_up =  $collision_sensors/raycast_up
@onready var raycast_right = $collision_sensors/raycast_right
@onready var raycast_left = $collision_sensors/raycast_left
