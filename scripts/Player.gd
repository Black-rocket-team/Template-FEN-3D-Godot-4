# code is stole https://kidscancode.org/godot_recipes/4.x/g101/3d
extends CharacterBody3D
<<<<<<< HEAD

=======
# ===============Properties====================
>>>>>>> 8ccce45 (update)
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var speed = 4.0  # movement speed
var jump_speed = 6.0  # determines jump height
var mouse_sensitivity = 0.002  # turning speed
var max_health: int = 100
var current_health: int = max_health
@onready var ray = $Camera3D/RayCast3D

@onready var audio_player = $AudioStreamPlayer3D if has_node("AudioStreamPlayer3D") else null
@onready var no_interact_sound = $NoInteractSound if has_node("NoInteractSound") else null
<<<<<<< HEAD

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

=======
# ====================================
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED # Capture the mouse for fps

# ===============Player move=============
>>>>>>> 8ccce45 (update)
func get_input():
	var input = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var movement_dir = transform.basis * Vector3(input.x, 0, input.y)
	velocity.x = movement_dir.x * speed
	velocity.z = movement_dir.z * speed
<<<<<<< HEAD

func _unhandled_input(event):
	if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		$Camera3D.rotate_x(-event.relative.y * mouse_sensitivity)
		$Camera3D.rotation.x = clampf($Camera3D.rotation.x, -deg_to_rad(70), deg_to_rad(70))
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_speed
	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

# physics 
func _physics_process(delta):
	velocity.y += -gravity * delta
	get_input()
	move_and_slide()
	fall()
	if Input.is_action_just_pressed("interact"):
		print ("Interact")
		if ray.is_colliding():
			var obj = ray.get_collider()
			print("Interacting with:", obj.name)
			if obj.has_method("interact"):
				obj.interact()
			elif obj.get_parent().has_method("interact"):
				print("фв")
				obj.get_parent().interact()
			else:
				print("nothing to interact")

#health system
func take_damage(amount: int) -> void:
	current_health -= amount
	if current_health < 0:
		current_health = 0
		check_health_status()
=======
# ======================
func _unhandled_input(event):
	if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed: #If MouseButton pressed in window game Mouse button left
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED) #Capture mouse
	#==================Rotate the mouse=====================
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED: #If Mouse captured in game
		rotate_y(-event.relative.x * mouse_sensitivity)# rotate the mouse Axis X
		$Camera3D.rotate_x(-event.relative.y * mouse_sensitivity) #rotate the mouse Axis Y
		$Camera3D.rotation.x = clampf($Camera3D.rotation.x, -deg_to_rad(70), deg_to_rad(70)) #Restrict full X rotation
	if Input.is_action_just_pressed("jump") and is_on_floor(): #if jumping and on floor then
		velocity.y = jump_speed # jump + speed jumping
	if Input.is_action_just_pressed("ui_cancel"): #if pressed esc then
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE # Visible the mouse

#================physics===============
func _physics_process(delta): #Constantly lets these parameters do their job
	velocity.y += -gravity * delta #Activating Grace
	get_input() #to keep moving
	move_and_slide()
	fall() #if player falling
	prInteract() # to keep press E
	
func prInteract(): #It help we can use a items (pick them up, activate them as you want)
	if Input.is_action_just_pressed("interact"): #if pressed E then
		print ("Interact") #log to print (Optional)
		if ray.is_colliding(): #if ray colliding with Area3D then
			var obj = ray.get_collider() # get collider
			print("Interacting with:", obj.name) #log to print (Optional)
			if obj.has_method("interact"): # if ob has a func interact(): then
				obj.interact() # Send it to perform its function
				# Use func interact(): ALREADY IN THE ITEM AND THERE TO ACT AS A WEAPON, ETC
			elif obj.get_parent().has_method("interact"): #But elif check has at the item a interact()
				obj.get_parent().interact() # Returns the parent node of the object
			else:
				print("nothing to interact") #log to print (Optional)
>>>>>>> 8ccce45 (update)

func heal(amount: int) -> void:
	current_health += amount
	if current_health > max_health:
		current_health = max_health

<<<<<<< HEAD
func check_health_status() -> void:
	if current_health == 0:
		die()


func die() -> void:
	print("Character has died")
	var ragdoll = RigidBody3D.new()
	ragdoll.transform = global_transform
	ragdoll.mass = 1
	ragdoll.gravity_scale = 1
	var capsule_shape = CapsuleShape3D.new()
	var collision = CollisionShape3D.new()
	collision.shape = capsule_shape
	ragdoll.add_child(collision)
	if $Collision/Mesh:
		ragdoll.add_child($Collision/Mesh.duplicate())
	if $Camera3D:
		var cam = $Camera3D
		cam.get_parent().remove_child(cam)
		ragdoll.add_child(cam)
		cam.transform = cam.transform
	get_parent().add_child(ragdoll)
	queue_free()

	await get_tree().create_timer(5.0).timeout
	get_tree().reload_current_scene()

# fall death
func fall():
	if self.global_position.y < -200:
		current_health = 0
		print("You fall! You die")
		die()
=======
#================Die functions================
func die() -> void:
	print("Player a died")#log to print (Optional)
	await get_tree().create_timer(5.0).timeout #waiting 5 sec
	get_tree().reload_current_scene() #reload scene(or level)

func check_health_status() -> void: #We check a current health
	if current_health == 0: #if heath in 0
		die() #Player died gg

func take_damage(amount: int) -> void: #if we take damage
	current_health -= amount
	if current_health < 0:
		current_health = 0
		check_health_status()

# fall death
func fall():
	if self.global_position.y < -200: # if we go on -200
		current_health = 0 # Set current health = 0
		print("You fall!") #log to print (Optional)
#=============================================
>>>>>>> 8ccce45 (update)
