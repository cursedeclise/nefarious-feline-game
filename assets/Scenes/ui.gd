extends Control
@onready var healthbar=%TextureProgressBar
@onready var time=%Label
@onready var score=%Label2


func _process(delta: float) -> void:
	healthbar.value=global.health
	score.text=str(global.score)
	if global.finished:
		%Label3.text="End of demo \n Thank you for playing!"
