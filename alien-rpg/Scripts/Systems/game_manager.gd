
extends Node

var player_credits: int = 0
var current_level: String = ""
var inventory: Array[ItemStack] = []

func add_credits(amount: int) -> void:
	if amount <= 0:
		return

	player_credits += amount
	print("Crédits : ", player_credits)

func spend_credits(amount: int) -> bool:
	if amount <= 0 or amount > player_credits:
		return false

	player_credits -= amount
	return true
	
func add_item(item_data: ItemData, quantity: int) -> void:
	if item_data == null or quantity <= 0:
		return

	for stack in inventory:
		if stack.item_data == item_data:
			if stack.can_add(quantity):
				stack.add_quantity(quantity)
				print(item_data.item_name, " : ", stack.quantity)
				return

	var new_stack := ItemStack.new()
	new_stack.item_data = item_data
	new_stack.quantity = quantity

	inventory.append(new_stack)

	print(item_data.item_name, " : ", new_stack.quantity)
