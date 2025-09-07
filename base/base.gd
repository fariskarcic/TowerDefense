extends Node3D

@onready var label_3d: Label3D = $Label3D
@export var max_health: int = 5
var current_health: int:
	set(health_in):
		current_health = health_in
		label_3d.text = str(current_health) + "/" + str(max_health)
		label_3d.modulate = Color.RED.lerp(Color.WHITE, float(current_health)/float(max_health))
		#if current_health <=  floor(max_health / 4):
			#label_3d.modulate = Color.RED
		#elif current_health <= max_health / 2:
			#label_3d.modulate = Color.ORANGE
		#else:
			#label_3d.modulate = Color.WHITE
			
		if current_health < 1:
			queue_free()
			get_tree().reload_current_scene()
	get:
		return current_health

func _ready() -> void:
	current_health = max_health

func take_damage() -> void:
	current_health -= 1
