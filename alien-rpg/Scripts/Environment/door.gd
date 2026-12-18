extends Interactable

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var is_open: bool = false

func interact() -> bool:
	if animation_player.is_playing():
		return false
		
	if is_open:
		animation_player.play("close")
	else:
		animation_player.play("open")
		
	is_open = not is_open

	return true
	
func set_door_collision(enabled: bool) -> void:
	# Récupérer les CollisionShape3D descendants
	var collision_shapes := find_children(
		"*",
		"CollisionShape3D",
		true,
		false
	)

	# Parcourir les collisions
	for collision in collision_shapes:
		# Vérifier leur groupe
		if collision.is_in_group("door_collision"):
		# Modifier leur propriété disabled
			collision.disabled = not enabled
			
func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == "open":
		set_door_collision(false)
	elif anim_name == "close":
		set_door_collision(true)
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.animation_finished.connect(_on_animation_finished)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
