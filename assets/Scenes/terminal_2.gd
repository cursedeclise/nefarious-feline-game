extends Node3D


@onready var _hurt_box_3d: Hurtbox3D = %Hurtbox3D
@export var impact_vfx: PackedScene = null


func _ready() -> void:
	_hurt_box_3d.took_hit.connect(func _on_hurt_box_took_hit(_hit_box: Hitbox3D) -> void:
		var impact: Node3D = impact_vfx.instantiate()
		impact.transform = transform
		add_sibling(impact)
		if global.tutorialtext==0:
			global.tutorialtext=1
		
)
