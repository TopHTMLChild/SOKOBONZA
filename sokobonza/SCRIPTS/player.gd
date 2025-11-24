extends CharacterBody2D

var input_down : String = "ui_down" 
var input_up : String = "ui_up"
var input_right : String = "ui_right"
var input_left : String = "ui_left"


func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed(input_down):
		if raycast_down.is_colliding():
			bumper_down.disabled = false
		if not raycast_down.is_colliding():
			position.y += GlobalVariables.cell
	
	if Input.is_action_just_pressed(input_up):
		if raycast_up.is_colliding():
			bumper_up.disabled = false
		if not raycast_up.is_colliding():
			position.y -= GlobalVariables.cell
	
	if Input.is_action_just_pressed(input_right):
		if raycast_right.is_colliding():
			bumper_right.disabled = false
		if not raycast_right.is_colliding():
			position.x += GlobalVariables.cell
	
	if Input.is_action_just_pressed(input_left):
		if raycast_left.is_colliding():
			bumper_left.disabled = false
		if not raycast_left.is_colliding():
			position.x -= GlobalVariables.cell
	
	if Input.is_action_just_released(input_down):
		bumper_down.disabled = true
	if Input.is_action_just_released(input_up):
		bumper_up.disabled = true
	if Input.is_action_just_released(input_right):
		bumper_right.disabled = true
	if Input.is_action_just_released(input_left):
		bumper_left.disabled = true

@onready var bumper_down = $bumpers/bumper_down/CollisionShape2D
@onready var bumper_up = $bumpers/bumper_up/CollisionShape2D
@onready var bumper_right = $bumpers/bumper_right/CollisionShape2D
@onready var bumper_left = $bumpers/bumper_left/CollisionShape2D

@onready var raycast_down = $collision_sensors/raycast_down
@onready var raycast_up =  $collision_sensors/raycast_up
@onready var raycast_right = $collision_sensors/raycast_right
@onready var raycast_left = $collision_sensors/raycast_left
