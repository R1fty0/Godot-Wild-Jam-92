extends Node
class_name HealthBarUIUpdater

@export var progress_bar: ProgressBar
@export var health_component: HealthComponent

func _ready() -> void:
	if progress_bar:
		progress_bar.max_value = health_component.starting_health
	if health_component:
		health_component.took_damage.connect(_update_health_bar)

func _update_health_bar() -> void:
	progress_bar.value = health_component.current_health
