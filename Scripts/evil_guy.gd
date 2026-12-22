extends CharacterBody3D
signal done
@onready var anim: AnimationPlayer = find_child("AnimationPlayer", true, false)
@onready var _hurt_box_3d: Hurtbox3D = %Hurtbox3D
@export var impact_vfx: PackedScene = null
@onready var _Audio_stream_player: AudioStreamPlayer3D = %AudioStreamPlayer3D
var dying=false

func _physics_process(_delta: float) -> void:
	if not anim.is_playing() and not dying:
		anim.play("up_001")
		await get_tree().create_timer(1.0).timeout
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _ready() -> void:
	_hurt_box_3d.took_hit.connect(func _on_hurt_box_took_hit(_hit_box: Hitbox3D) -> void:
		if _hurt_box_3d.health>0:
			_hurt_box_3d.health-=Hitbox3D.DAMAGE
			anim.stop()
			anim.play("ouch")
			%pingaudio.play()
			global.score+=1
		else:
			dying=true
			_hurt_box_3d.collision_layer=0b000
			_hurt_box_3d.collision_mask=0b000
			anim.stop()
			_Audio_stream_player.play()
			anim.play("oughmybones")
			%pingaudio.play()
			await get_tree().create_timer(0.7).timeout
			var impact: Node3D = impact_vfx.instantiate()
			impact.transform = transform
			impact.scale_object_local(Vector3(1.6,1.6,1.6))
			add_sibling(impact)
			global.score+=3
			queue_free()
	)
	
func _on_area_3d_area_entered(area: Area3D) -> void:
	done.emit()





	
	
