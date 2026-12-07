extends CharacterBody3D
signal done
@onready var anim: AnimationPlayer = find_child("AnimationPlayer", true, false)
@onready var _hurt_box_3d: Hurtbox3D = %Hurtbox3D


# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	anim.play("up_001")
	await get_tree().create_timer(1.0).timeout
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _ready() -> void:
	_hurt_box_3d.took_hit.connect(func _on_hurt_box_took_hit(_hit_box: Hitbox3D) -> void:
		if _hurt_box_3d.health<=0:
			queue_free()
		else:
			_hurt_box_3d.health-=Hitbox3D.DAMAGE
			anim.stop()
			anim.play("ouch")
		
	)
	

func _on_area_3d_area_entered(area: Area3D) -> void:
	done.emit()





	
	
	
func ready() -> void:
	pass
	
	
func death() -> void:
	if _hurt_box_3d.health == 0:
		set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
		hide()
	
	
	
