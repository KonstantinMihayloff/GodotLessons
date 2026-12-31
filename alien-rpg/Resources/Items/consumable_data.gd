extends ItemData
class_name ConsumableData

@export var health_restore: int = 0

func use() -> bool:
	if health_restore <= 0:
		return false

	print("Objet consommé : ", item_name)
	print("Santé restaurée : ", health_restore)

	return true
