extends Control

const INVENTORY_SLOT = preload("res://scenes/UI/inventory_slot.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(20):
		var slot: Control = INVENTORY_SLOT.instantiate()
		slot.slot_selected.connect(_on_slot_selected)
		$MainContainer/ItemGrid.add_child(slot)
	
	GameManager.inventory_changed.connect(refresh_inventory)
	refresh_inventory()
		
func refresh_inventory() -> void:
	var item_grid = $MainContainer/ItemGrid

	for i in range(item_grid.get_child_count()):
		var slot = item_grid.get_child(i)

		if i < GameManager.inventory.size():
			slot.set_item_stack(GameManager.inventory[i])
		else:
			slot.set_item_stack(null)
			
func _on_slot_selected(slot: InventorySlot) -> void:
	if slot.item_stack != null:
		print(slot.item_stack.item_data.item_name)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		visible = not visible
		# Pause game if inventory is visible
		get_tree().paused = visible
		
