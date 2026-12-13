extends Node3D

signal opened

func open_door() -> void:
	print("La porte s'ouvre !")
	opened.emit()
