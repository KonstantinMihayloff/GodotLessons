extends Interactable

func interact() -> bool:
	print("Tu as ramassé un cristal extraterrestre !")
	queue_free()
	return true
