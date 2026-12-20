extends Control

@onready var item_icon: TextureRect = $ItemDetails/DetailsContainer/ItemIcon
@onready var item_name: Label = $ItemDetails/DetailsContainer/ItemName
@onready var item_description: Label = $ItemDetails/DetailsContainer/ItemDescription
@onready var item_quantity: Label = $ItemDetails/DetailsContainer/ItemQuantity
@onready var item_value: Label = $ItemDetails/DetailsContainer/ItemValue
@onready var remove_button: Button = $ItemDetails/DetailsContainer/RemoveButton

const INVENTORY_SLOT = preload("res://scenes/UI/inventory_slot.tscn")
var selected_slot: InventorySlot = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(20):
		var slot: Control = INVENTORY_SLOT.instantiate()
		slot.slot_selected.connect(_on_slot_selected)
		$MainContainer/ItemGrid.add_child(slot)
	
	GameManager.inventory_changed.connect(refresh_inventory)
	remove_button.pressed.connect(_on_remove_button_pressed)
	refresh_inventory()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("toggle_inventory"):
		visible = not visible
		# Pause game if inventory is visible
		get_tree().paused = visible

func refresh_inventory() -> void:
	var item_grid = $MainContainer/ItemGrid

	for i in range(item_grid.get_child_count()):
		var slot = item_grid.get_child(i)

		if i < GameManager.inventory.size():
			slot.set_item_stack(GameManager.inventory[i])
		else:
			slot.set_item_stack(null)
			
func _on_slot_selected(slot: InventorySlot) -> void:
	if slot.item_stack == null:
		return
	
	if selected_slot != null:
		selected_slot.set_selected(false)

	selected_slot = slot
	selected_slot.set_selected(true)
	
	var item_stack: ItemStack = slot.item_stack
	var item_data: ItemData = item_stack.item_data

	item_icon.texture = item_data.icon
	item_name.text = item_data.item_name
	item_description.text = item_data.description
	item_quantity.text = "Quantité : " + str(item_stack.quantity)
	item_value.text = "Valeur : " + str(item_data.value) + " crédits"
	
func _on_remove_button_pressed() -> void:
	if selected_slot == null:
		return

	var item_stack: ItemStack = selected_slot.item_stack

	if item_stack == null:
		return

	GameManager.remove_item(item_stack.item_data, 1)
