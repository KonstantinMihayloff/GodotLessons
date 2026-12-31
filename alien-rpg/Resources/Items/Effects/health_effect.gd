extends ItemEffect
class_name HealthEffect

@export var health_restore: int = 25

func apply(target: Node) -> bool:
	var health_component = target.get_node_or_null("HealthComponent")

	if health_component == null:
		return false

	if health_component.current_health >= health_component.max_health:
		return false

	health_component.heal(health_restore)

	return true
