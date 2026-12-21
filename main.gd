extends Node3D
@onready var player: CharacterBody3D = $Player
@onready var spikes: MeshInstance3D = $"Harkonen base/spikes"
@onready var spikematerial :StandardMaterial3D
@onready var marker_3d_1: Marker3D = $"Harkonen base/Area3D/Marker3D_1"
@onready var marker_3d_2: Marker3D = $"Harkonen base/Area3D/Marker3D_2"
@onready var glas: MeshInstance3D = $"Harkonen base/glas"
@onready var glassmaterial :StandardMaterial3D
const SPICE = preload("uid://oxeytlyjhcto")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spikematerial = spikes.get_active_material(0)
	glassmaterial = glas.get_active_material(0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	spikematerial.uv1_offset.x += delta*0.1
	glassmaterial.uv1_offset.x += delta*0.03
	
	if Input.is_action_just_pressed("e"):
		var statis_blcoks = SPICE.instantiate()
		add_child(statis_blcoks)
		var rx = randf_range(marker_3d_1.global_position.x,marker_3d_2.global_position.x)
		var ry = randf_range(marker_3d_1.global_position.y,marker_3d_2.global_position.y)
		var rz = randf_range(marker_3d_1.global_position.z,marker_3d_2.global_position.z)
		statis_blcoks.global_position = Vector3(rx,ry,rz)

	if Globals.player_has_spice == true :
		print("test works yay globals works hooray ayayyayayay")
