extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.add_credits(500)
	GameManager.add_credits(250)
	GameManager.spend_credits(300)
	print(GameManager.player_credits)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
