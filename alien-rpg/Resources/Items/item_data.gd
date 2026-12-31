extends Resource
class_name ItemData

enum ItemType {
	RESOURCE,
	CONSUMABLE,
	EQUIPMENT,
	QUEST
}

@export var item_name: String
@export_multiline var description: String
@export var icon: Texture2D
@export var max_stack: int = 1
@export var value: int = 0
@export var item_type: ItemType = ItemType.RESOURCE

func use(target: Node) -> bool:
	return false
