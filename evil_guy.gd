extends Node3D

@onready var anim: AnimationPlayer = find_child("AnimationPlayer", true, false)
# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	anim.play("up_001")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
