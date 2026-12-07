extends Node3D
signal done
@onready var anim: AnimationPlayer = find_child("AnimationPlayer", true, false)
@onready var health = 0

#@onready var _hurt_box_3d: HurtBox3D = %HurtBox3D

# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	anim.play("up_001")
	await get_tree().create_timer(1.0).timeout
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _ready() -> void:
	pass
	
	


func _on_area_3d_area_entered(area: Area3D) -> void:
	done.emit()




func _on_hurtbox_3d_took_hit(hit_box: Hitbox3D) -> void:
	print("test")
	
	
	
func ready() -> void:
	pass
	
	
func death() -> void:
	if health == 0:
		set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
		hide()
	
	
	
