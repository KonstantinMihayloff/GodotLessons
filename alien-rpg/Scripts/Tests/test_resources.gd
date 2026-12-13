
extends Node

func _ready() -> void:
	var crystal: ItemData = load(
		"res://resources/items/alien_crystal.tres"
	)

	print("Valeur avant modification : ", crystal.value)

	crystal.value = 250

	print("Valeur après modification : ", crystal.value)

	var error := ResourceSaver.save(
		crystal,
		"user://test_crystal.tres"
	)

	if error == OK:
		print("Sauvegarde réussie")
	else:
		print("Erreur : ", error)

	var loaded_crystal: ItemData = load(
		"user://test_crystal.tres"
	)

	print("Valeur après rechargement : ", loaded_crystal.value)
