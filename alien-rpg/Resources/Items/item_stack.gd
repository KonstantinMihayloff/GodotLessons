extends Resource
class_name ItemStack

@export var item_data: ItemData
@export var quantity: int = 1

func add_quantity(amount: int) -> bool:
	if amount <= 0:
		return false
		
	if not can_add(amount):
		return false
		
	quantity += amount
	return true

func remove_quantity(amount: int) -> void:
	quantity = max(0, quantity - amount)
	
func is_empty() -> bool:
	return quantity == 0
	
func can_add(amount: int) -> bool:
	return quantity + amount <= item_data.max_stack
	
