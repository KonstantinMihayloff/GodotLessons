
extends Node

signal inventory_changed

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

	if item_data.max_stack <= 0:
		push_warning("max_stack doit être supérieur à zéro")
		return

	var remaining: int = quantity

	# Étape 1 : remplir les piles existantes
	for stack in inventory:
		if stack.item_data != item_data:
			continue

		var available: int = item_data.max_stack - stack.quantity

		if available <= 0:
			continue

		var amount_to_add: int = mini(available, remaining)

		if stack.add_quantity(amount_to_add):
			remaining -= amount_to_add

		if remaining == 0:
			print("Ajout de ", quantity, " x ", item_data.item_name)
			inventory_changed.emit()
			print_inventory()
			return

	# Étape 2 : créer de nouvelles piles pour le surplus
	while remaining > 0:
		var new_stack := ItemStack.new()
		new_stack.item_data = item_data

		var amount_to_add: int = mini(item_data.max_stack, remaining)
		new_stack.quantity = amount_to_add

		inventory.append(new_stack)

		remaining -= amount_to_add

	print("Ajout de ", quantity, " x ", item_data.item_name)
	inventory_changed.emit()
	print_inventory()
	
func print_inventory() -> void:
	print("========== INVENTAIRE ==========")

	if inventory.is_empty():
		print("Inventaire vide")
		return

	for i in range(inventory.size()):
		var stack: ItemStack = inventory[i]

		print(
			"[", i, "] ",
			stack.item_data.item_name,
			" : ",
			stack.quantity,
			"/",
			stack.item_data.max_stack
		)

	print("================================")

func remove_item(item_data: ItemData, amount: int = 1) -> bool:
	if amount <= 0:
		return false

	for stack in inventory:
		if stack.item_data == item_data:
			if stack.quantity < amount:
				return false

			stack.quantity -= amount

			if stack.quantity <= 0:
				inventory.erase(stack)

			inventory_changed.emit()
			return true

	return false
