extends CharacterBody3D
@onready var animator=%AnimationPlayer
@onready var skeleton=%Skeleton3D
@onready var _hurt_box_3d=%Hurtbox3D
@onready var audio=%AudioStreamPlayer3D
@onready var pingaudio=%pingaudio
@onready var damageaudio=%damageaudio
const SPEED = 10.5
const JUMP_VELOCITY = 9.8
var moveblock=true
var randomness=0
var playedlanding=false

func die():
	#get_tree().change_scene_to_file("death")
	get_tree().reload_current_scene()
	global.score=0
	global.health=10
	
func _physics_process(delta: float) -> void:
	_update_camera(delta)
	moveblock=false
	# Add the gravity.
	if is_on_floor() or is_on_wall():
			global.canjump=true
	if is_on_wall_only():
		velocity+=global.gravity*delta
	else:
		velocity += global.gravity * delta
	
	if (is_on_floor() or is_on_wall() == false) and global.canjump and $coyotetimer.is_stopped():
		$coyotetimer.start()
	# Handle jump.
	
	if Input.is_action_just_pressed("ui_accept") and global.canjump:
		if is_on_wall_only():
			velocity+=get_wall_normal()*Vector3(200, 0, 200)*delta
			#velocity.x=get_wall_normal().x*-2*delta
			#velocity.z=get_wall_normal().z*-2*delta
			velocity.y = 0.97*JUMP_VELOCITY
			$walljumpcooltimer.start()
		else:
			velocity.y = JUMP_VELOCITY	
		animator.stop()
		animator.play("Jump")
		#%jumpaudio.play()
		global.canjump=false
		playedlanding=false
	
	if Input.is_action_just_pressed("interact") and global.tutorialtext>=1:
		global.tutorialtext+=1
		pingaudio.play()
		if global.tutorialtext>7:
			global.tutorialtext=0
	
	if global.canjump:
		if not playedlanding:
			animator.play("landing")
			playedlanding=true
		elif not animator.is_playing():
			randomness=randi_range(0,1000)
			if is_on_floor() and not Input.is_action_pressed("moveF") or Input.is_action_pressed("moveB"):
				animator.stop()
			
			if Input.is_action_pressed("moveF") and is_on_floor() or Input.is_action_pressed("moveB"):
				animator.play("run2")
			elif randomness==0:
				animator.play("IdleAnim1")
			else:
				animator.play("idleanim3")
			
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if $walljumpcooltimer.is_stopped():
		var input_dir := Input.get_vector("moveL", "moveR", "moveF", "moveB")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _input(event):
	if event.is_action_pressed("exit"):
		get_tree().quit()

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_hurt_box_3d.took_hit.connect(func _on_hurt_box_took_hit(_hit_box: Hitbox3D) -> void:
		if _hurt_box_3d.health>0:
			_hurt_box_3d.health-=Hitbox3D.DAMAGE
			global.health=_hurt_box_3d.health
			%damageaudio.play()
		else:
			_hurt_box_3d.collision_layer=0b000
			_hurt_box_3d.collision_mask=0b000
			die()
		)
var _mouse_input : bool = false
var _mouse_rotation : Vector3
var _rotation_input : float
var _tilt_input : float
var _player_rotation : Vector3
var _camera_rotation : Vector3


func _unhandled_input(event):
	_mouse_input = event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	if _mouse_input :
		_rotation_input = -event.relative.x * MOUSE_SENSITIVITY
		_tilt_input = -event.relative.y * MOUSE_SENSITIVITY

@export var TILT_LOWER_LIMIT := deg_to_rad(-90.0)
@export var TILT_UPPER_LIMIT := deg_to_rad(30.0)
@export var CAMERA_CONTROLLER : Camera3D
@export var MOUSE_SENSITIVITY : float = 0.5 




func _update_camera(delta):
	
	_mouse_rotation.x += _tilt_input * delta
	_mouse_rotation.x = clamp(_mouse_rotation.x, TILT_LOWER_LIMIT, TILT_UPPER_LIMIT)
	_mouse_rotation.y += _rotation_input * delta
	
	_player_rotation = Vector3(0.0,_mouse_rotation.y,0.0)
	_camera_rotation = Vector3(_mouse_rotation.x,0.0,0.0)
	
	CAMERA_CONTROLLER.transform.basis = Basis.from_euler(_camera_rotation)
	skeleton.set_bone_pose_rotation(8,Basis.from_euler(Vector3(-1*_camera_rotation.x,0.0,PI/2)))
	skeleton.set_bone_pose_rotation(3,Basis.from_euler(Vector3(-1*(_camera_rotation.x+0.2),0.0,0.0)))
	CAMERA_CONTROLLER.rotation.z = 0.0
	
	global_transform.basis = Basis.from_euler(_player_rotation)
	
	_rotation_input = 0.0
	_tilt_input = 0.0


func _on_coyotetimer_timeout() -> void:
	global.canjump=false
