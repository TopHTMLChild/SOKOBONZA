extends CharacterBody2D

@onready var move_timer = $Timer
@onready var raycast = $RayCast2D

func _ready() -> void:
	move_timer.start()

func _process(_delta: float) -> void:
	if hp <=0:
		GlobalVariables.enemy_slain +=1
		GlobalVariables.credits +=5
		call_deferred("queue_free")


func _on_timer_timeout() -> void:
	if not raycast.is_colliding():
		position.y -= GlobalVariables.cell
	if raycast.is_colliding():
		print("boop")
	move_timer.start()

@export var hp = 5
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("bum_down"):
		position.y += GlobalVariables.cell
		move_timer.start()
	if area.is_in_group("projectile"):
		hp-=1
		print("hit")
