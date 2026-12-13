extends Area3D

func _on_body_entered(body: Node3D) -> void:
	print("Un objet est entré dans la zone : ", body.name)

func _on_body_exited(body: Node3D) -> void:
	print("Un objet a quitté la zone : ", body.name)
