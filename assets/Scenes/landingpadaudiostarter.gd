extends Area3D

func _ready():
	%windaudio.play()


func _on_body_entered(body: Node3D) -> void:
	if body.name=="Player3d":
		%windaudio.stop()
		body.audio.play()
		%CollisionShape3D.queue_free()
