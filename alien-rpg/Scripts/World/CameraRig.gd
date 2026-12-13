
extends Node3D

@export var target: Node3D
@export var follow_speed: float = 5.0
@onready var obstacle_ray: RayCast3D = $ObstacleRay

@export_range(0.0, 1.0) var obstacle_opacity: float = 0.5
@export var fade_duration: float = 0.3
var current_obstacle: Node3D = null
var obstacle_tween: Tween

var original_materials: Dictionary = {}

func _ready() -> void:
	obstacle_ray.add_exception(target)

func _physics_process(_delta: float) -> void:
	if target == null or obstacle_ray == null:
		return

	obstacle_ray.global_position = $Camera3D.global_position

	obstacle_ray.target_position = obstacle_ray.to_local(
		target.global_position
	)

	obstacle_ray.force_raycast_update()
	
	manageObstacles()

func manageObstacles():
	var new_obstacle: Node3D = null

	if obstacle_ray.is_colliding():
		var collider := obstacle_ray.get_collider()

		if collider is StaticBody3D:
			new_obstacle = collider.get_parent() as Node3D
	
	if new_obstacle != null:
		if not new_obstacle.is_in_group("Obstacles"):
			return
	
	if new_obstacle != current_obstacle:
		if current_obstacle != null:
			restore_obstacle(current_obstacle)

		current_obstacle = new_obstacle

	if current_obstacle != null:
		fade_obstacle(current_obstacle)
	

func _process(delta: float) -> void:
	if target == null:
		return

	global_position = global_position.lerp(
		target.global_position,
		1.0 - exp(-follow_speed * delta)
	)
	
# This function gets the meshes from an obstacle
# After that it overrides its alpha transparency
func fade_obstacle(obstacle: Node3D) -> void:
	var meshes: Array[MeshInstance3D] = []
	find_meshes(obstacle, meshes)
	
	if obstacle_tween and obstacle_tween.is_running():
		obstacle_tween.kill()
		
	obstacle_tween = create_tween()
	
	for mesh in meshes:
		
		if not original_materials.has(mesh):
			original_materials[mesh] = mesh.get_active_material(0)

		#var original = original_materials[mesh]
		var original := mesh.get_active_material(0)
		
		if original is BaseMaterial3D:
			var faded := original.duplicate() as BaseMaterial3D
			faded.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			
			mesh.material_override = faded
			
			obstacle_tween.parallel().tween_property(
				faded,
				"albedo_color:a",
				obstacle_opacity,
				fade_duration
			)

# This is a recursive function that finds the mesh 
# inside a node
func find_meshes(node: Node, result: Array[MeshInstance3D]) -> void:
	if node == null:
		push_warning("find_meshes() a reçu un Node null")
		return

	if node is MeshInstance3D:
		result.append(node)

	for child in node.get_children():
		find_meshes(child, result)

# This function gets the mesh from an obstacle
# and sets its transparency to TRANSPARENCY_DISABLED
func restore_obstacle(obstacle: Node3D) -> void:
	if obstacle == null:
		return
		
	if obstacle_tween and obstacle_tween.is_running():
		obstacle_tween.kill()
		
	obstacle_tween = create_tween()

	var meshes: Array[MeshInstance3D] = []
	find_meshes(obstacle, meshes)
	
	var original_alpha: float = 1.0
	
	for mesh in meshes:
		if not original_materials.has(mesh):
			continue
		var original = original_materials[mesh]
		var faded := mesh.material_override as BaseMaterial3D
		
		if faded == null:
			continue
			
		if original is BaseMaterial3D:
			original_alpha = original.albedo_color.a

		obstacle_tween.parallel().tween_property(
			faded,
			"albedo_color:a",
			original_alpha,
			fade_duration
		)
		
		obstacle_tween.tween_callback(
			func():
				mesh.material_override = original
		)
