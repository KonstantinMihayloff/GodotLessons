extends PanelContainer
class_name InventorySlot

signal slot_selected(slot: InventorySlot)

@onready var item_icon: TextureRect = $Content/ItemIcon
@onready var quantity_label: Label = $Content/QuantityLabel
var item_stack: ItemStack
var is_selected: bool = false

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

func set_selected(value: bool) -> void:
	is_selected = value
	update_selection_visual()
	
func update_selection_visual() -> void:
	var style := StyleBoxFlat.new()

	if is_selected:
		style.bg_color = Color(0.1, 0.3, 0.4, 0.9)
		style.border_color = Color(0.2, 0.9, 1.0)
	else:
		style.bg_color = Color(0.1, 0.1, 0.1, 0.8)
		style.border_color = Color(0.3, 0.3, 0.3)

	style.set_border_width_all(2)
	style.set_corner_radius_all(5)

	add_theme_stylebox_override("panel", style)
