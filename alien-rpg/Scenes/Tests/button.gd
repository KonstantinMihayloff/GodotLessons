extends Node

@export var door: Node3D

func _ready() -> void:
	door.open_door()


func _on_door_opened() -> void:
	print("Porte ouverte")
