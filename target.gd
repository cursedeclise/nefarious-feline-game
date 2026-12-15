extends Area3D

@onready var _hurt_box_3d=%hurtbox3d
@onready var anim=%AnimationPlayer


func _ready() -> void:
	_hurt_box_3d.took_hit.connect(func _on_hurt_box_took_hit(_hit_box: Hitbox3D) -> void:
		if not global.targetsactive:
			anim.stop()
			anim.play("unflip")
			global.targetsactive=true
		else:
			anim.stop()
			anim.play("flip")
			global.targetsactive=false
	)
	
