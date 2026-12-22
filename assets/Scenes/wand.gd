extends Marker3D
@export var projectile_scene: PackedScene = null
@export var projectile_scene_2: PackedScene = null
@onready var _timer2: Timer = %Timer2
@onready var _timer: Timer = %Timer
@export var recoil=1.0
var kickbackPos=0.0
var velocity=0
var acceleration=0
@export var aim_compensation=7
@export_range(0,30,1) var fire_rate:=1.0:

	set(new_fire_rate):
		fire_rate=new_fire_rate
		if _timer == null:
			return
		_timer.wait_time=(1.0/fire_rate)
	get:
		return fire_rate
		
@export_range(5.0, 100.0, 0.5) var projectile_speed := 12.0
@export_range(2.0, 80.0, 0.5) var max_range := 12.0
@export_range(0.0, 90.0, 0.5, "radians_as_degrees") var bullet_spread := PI / 10.0

func _ready() -> void:
	fire_rate=global.fireRate
	

func _physics_process(_delta: float) -> void:
	if _timer.is_stopped():
		acceleration=0
		velocity=0
		position.z=-0.974
	#else:
		#acceleration=1
	velocity-=acceleration*_delta
	position.z+=velocity*_delta
	


	if Input.is_action_pressed("shoot") and _timer.is_stopped():
		shoot()
		velocity=9*recoil
		acceleration=75*recoil
	#elif Input.is_action_pressed("bigshoot") and _timer2.is_stopped():
		#bigshoot()
	

func shoot() -> void:
	var projectile: Projectile3D = projectile_scene.instantiate()
	# Add the projectile as a sibling of the player so it is not affected by the wand or the player's transform.
	owner.add_sibling(projectile)
	projectile.global_transform=global_transform
	var spreadangle:=randf_range(-1*(bullet_spread/2.0), bullet_spread/2.0)
	projectile.rotate_object_local(Vector3(1,0,0),0.0174533*-aim_compensation)
	projectile.rotate_y(spreadangle)
	
	projectile.maxrange=max_range
	projectile.speed=projectile_speed
	projectile.can_hit=0b010
	_timer.start()

#func bigshoot() -> void:
	#var projectile: Projectile3D = projectile_scene_2.instantiate()
	## Add the projectile as a sibling of the player so it is not affected by the wand or the player's transform.
	#owner.add_sibling(projectile)
	#projectile.stationary=true
	#projectile.global_transform=global_transform
	#projectile.speed=0.0
	#projectile.maxrange=3.0
	#projectile.can_hit=0b110
	#_timer2.start()
