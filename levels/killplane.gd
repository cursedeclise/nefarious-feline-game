extends Area3D



func _on_body_entered(body: Node3D) -> void:
	if body.name=="Player3d":
		body.damageaudio.play()
		body.die()
	else:
		body.queue_free()
