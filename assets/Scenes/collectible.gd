extends Node3D
@onready var _hurt_box_3d: Hurtbox3D = %Hurtbox3D
@export var impact_vfx: PackedScene = null


func _ready() -> void:
	_hurt_box_3d.took_hit.connect(func _on_hurt_box_took_hit(_hit_box: Hitbox3D) -> void:
		var impact: Node3D = impact_vfx.instantiate()
		impact.transform = transform
		add_sibling(impact)
		global.score+=2
		%AudioStreamPlayer3D.play()
		await get_tree().create_timer(0.14).timeout
		queue_free()
		)
