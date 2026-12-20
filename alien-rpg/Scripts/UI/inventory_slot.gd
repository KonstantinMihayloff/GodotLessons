extends PanelContainer
class_name InventorySlot

signal slot_selected(slot: InventorySlot)

@onready var item_icon: TextureRect = $Content/ItemIcon
@onready var quantity_label: Label = $Content/QuantityLabel
var item_stack: ItemStack

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_slot() -> void:
	if item_stack == null:
		item_icon.texture = null
		return
		
	# Icon
	item_icon.texture = item_stack.item_data.icon
	
	# Quantity
	if item_stack.quantity > 1:
		quantity_label.text = str(item_stack.quantity)
	else:
		quantity_label.text = ""
	
func set_item_stack(stack: ItemStack) -> void:
	item_stack = stack
	update_slot()
	
func _gui_input(event: InputEvent):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			slot_selected.emit(self)
			
	
