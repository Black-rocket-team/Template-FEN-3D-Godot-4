extends CharacterBody3D

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var speed = 4.0  # movement speed
var jump_speed = 6.0  # determines jump height
var mouse_sensitivity = 0.002  # turning speed
var max_health: int = 100
var current_health: int = max_health

func _physics_process(delta): #Constantly lets these parameters do their job
	velocity.y += -gravity * delta #Activating Grace
