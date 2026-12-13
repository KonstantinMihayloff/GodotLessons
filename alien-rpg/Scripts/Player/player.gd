extends CharacterBody3D

@export var SPEED = 5.0
@export var JUMP_VELOCITY = 4.5
@export var SPRINT = 1.5
@export var camera: Camera3D
var computedSpeed = 0.0

@onready var health_component: HealthComponent = $HealthComponent
@onready var interaction_ray: RayCast3D = $InteractionRay
var current_interactable: Interactable = null

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("test_damage"):
		health_component.take_damage(10)
		print(health_component.current_health)

	if event.is_action_pressed("interact"):
		if current_interactable != null:
			current_interactable.interact()
		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("move_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	# Handle sprint.
	computedSpeed = SPEED
	if Input.is_action_pressed("sprint") and is_on_floor():
		computedSpeed = SPEED * SPRINT
		computedSpeed = SPEED * SPRINT
		
	# CAMERA AND MOVEMENT
	
	# Get the input direction and handle the 
	# movement/deceleration.
	# As good practice, you should replace UI 
	# actions with custom gameplay actions.
	var input_dir := Input.get_vector(
		"move_left", "move_right", 
		"move_forward", "move_backward")
	
	# Get camera directions
	var camera_right = camera.global_basis.x
	var camera_forward = -camera.global_basis.z
	
	# Suppress vertical value
	camera_right.y = 0.0
	camera_forward.y = 0.0

	camera_right = camera_right.normalized()
	camera_forward = camera_forward.normalized()
	
	var direction: Vector3 = (camera_right * input_dir.x + camera_forward * -input_dir.y)
	
	if direction:
		velocity.x = direction.x * computedSpeed
		velocity.z = direction.z * computedSpeed
	else:
		velocity.x = move_toward(velocity.x, 0, computedSpeed)
		velocity.z = move_toward(velocity.z, 0, computedSpeed)
		
	move_and_slide()
	
	# RAY CAST INTERACTION
	update_interactable()
		
func update_interactable() -> void:
	var new_interactable: Interactable = null

	if interaction_ray.is_colliding():
		var collider = interaction_ray.get_collider()
		var interactable: Node3D = null
		if collider != null:
			interactable = collider.get_parent()
		else:
			return

		if interactable.is_in_group("Interactable"):
			new_interactable = interactable

	if new_interactable != current_interactable:
		current_interactable = new_interactable

		if current_interactable != null:
			print("Objet sélectionné : ", current_interactable.name)
		else:
			print("Aucun objet sélectionné")

func _on_interaction_zone_body_entered(body: Node3D) -> void:
	print("Player has entered")

func _on_interaction_zone_body_exited(body: Node3D) -> void:
	print("Player has left")

func _on_health_component_died() -> void:
	print("Player is dead! Game Over!")
	
func _on_interaction_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("Interactable"):
		print("Objet à proximité : ", body.name)
		
func _on_interaction_area_body_exited(body: Node3D) -> void:
	if body.is_in_group("Interactable"):
		print("Objet hors de portée : ", body.name)
