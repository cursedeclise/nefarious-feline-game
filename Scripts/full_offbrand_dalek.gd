extends Node3D

@onready var anim: AnimationPlayer = find_child("AnimationPlayer", true, false)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


#func _on_timer_2_timeout() -> void:
	#anim.play("up.001")
