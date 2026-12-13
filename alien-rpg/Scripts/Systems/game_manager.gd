
extends Node

var player_credits: int = 0
var current_level: String = ""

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
