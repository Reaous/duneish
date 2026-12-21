extends Node3D
@onready var player: CharacterBody3D = $Player
@onready var spikes: MeshInstance3D = $"Harkonen base/spikes"
@onready var spikematerial :StandardMaterial3D
@onready var marker_3d_1: Marker3D = $"Harkonen base/Area3D/Marker3D_1"
@onready var marker_3d_2: Marker3D = $"Harkonen base/Area3D/Marker3D_2"
@onready var glas: MeshInstance3D = $"Harkonen base/glas"
@onready var glassmaterial :StandardMaterial3D
const SPICE = preload("uid://oxeytlyjhcto")
@onready var button: Button = $Button
@onready var label_2: Label = $Label2
@onready var camera = player.get_node("camera_pivot/player_camera")
@onready var speed_high : bool = false
@onready var timer_label: Label = $timer_label
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spikematerial = spikes.get_active_material(0)
	glassmaterial = glas.get_active_material(0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Globals.score >= 3 and not speed_high:
		speed_high = true
		button.disabled = false
		label_2.visible= true
		await get_tree().create_timer(2).timeout
		label_2.visible= false
		
	if button.disabled == false:
		if Input.is_action_just_pressed("q"):
			button.disabled = true
			Globals.speed = 20
			var tween = create_tween()
			tween.set_ease(Tween.EASE_IN_OUT)
			tween.set_trans(Tween.TRANS_ELASTIC)
			tween.tween_property(camera ,"fov",100, 1)

			
	
	spikematerial.uv1_offset.x += delta*0.1
	glassmaterial.uv1_offset.x += delta*0.03
	
	if Globals.player_has_spice == true :
		pass
	
	var timer = int(ceil(timer.time_left))
	timer_label.text = str(timer)

func spawn_da_spice():
		var statis_blcoks = SPICE.instantiate()
		add_child(statis_blcoks)
		var rx = randf_range(marker_3d_1.global_position.x,marker_3d_2.global_position.x)
		var ry = randf_range(marker_3d_1.global_position.y,marker_3d_2.global_position.y)
		var rz = randf_range(marker_3d_1.global_position.z,marker_3d_2.global_position.z)
		statis_blcoks.global_position = Vector3(rx,ry,rz)


func _on_timer_timeout() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().change_scene_to_file("res://game_over.tscn")
