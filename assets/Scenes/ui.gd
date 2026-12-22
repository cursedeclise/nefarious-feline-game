extends Control
@onready var healthbar=%TextureProgressBar
@onready var time=%Label
@onready var score=%Label2


func _process(delta: float) -> void:
	healthbar.value=global.health
	score.text=str(global.score)
	if global.finished:
		%Label3.text="End of demo \n Thank you for playing!"
		%ColorRect.color="454545ff"
	elif global.tutorialtext==0:
		%Label3.text=""
		%ColorRect.color="00000000"
	elif global.tutorialtext==1:
		%ColorRect.color="454545ff"
		%Label3.text="Alright, got the training program working. Since you've never piloted before, thought it'd be a good idea. \n (right click to advance the tutorial text.)"
	elif global.tutorialtext==2:
		%Label3.text="Movement controls are pretty simple, just WASD. You can also jump with SPACE."
	elif global.tutorialtext==3:
		%Label3.text="This IS just a simulation, so the animations can be a bit janky. sorry about that."
	elif global.tutorialtext==4:
		%Label3.text="You can move the camera with your mouse, and LEFT CLICK to shoot your current weapon. \n The training simulation only has one gun, but if you had a second one, you could SCROLL to switch."
	elif global.tutorialtext==5:
		%Label3.text="Those gray and green things are Battery Packs. They give you SCORE, and more SCORE means more winnings. Taking out enemies gives you SCORE, too."
	elif global.tutorialtext==6:
		%Label3.text="That should be everything. Just get to the other terminal at the end of the course, and you'll be ready to get in the real game!"
	elif global.tutorialtext==7:
		%Label3.text="(note for mr. young: eventually this will get a dialogue portrait. i haven't drawn it yet.)"
