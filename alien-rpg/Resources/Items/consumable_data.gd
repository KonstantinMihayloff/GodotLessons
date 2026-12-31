extends ItemData
class_name ConsumableData

@export var effects: Array[ItemEffect] = []

func use(target: Node) -> bool:
	if effects.is_empty():
		return false

	var success := false

	for effect in effects:
		if effect == null:
			continue

		if effect.apply(target):
			success = true

	return success
