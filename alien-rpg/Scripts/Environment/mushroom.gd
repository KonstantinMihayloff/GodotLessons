extends Interactable

@export var item_data: ItemData
@export var quantity: int = 1


func interact() -> bool:
	if item_data == null:
		push_warning("Aucune ItemData assignée au champignon")
		return false

	GameManager.add_item(item_data, quantity)

	queue_free()
	return true
