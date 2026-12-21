extends Node3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var player_inrange :bool = false
@onready var label_3d: Label3D = $Label3D
@onready var player: CharacterBody3D = $"../Player"
@onready var is_clamping : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.play("idle")




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_inrange == true :
		label_3d.visible = true
		if Input.is_action_just_pressed("e") and not is_clamping and Globals.player_has_spice:
			
			Globals.player_has_spice = false
			is_clamping = true
			animation_player.stop()
			animation_player.play("holder_clamp")
			await animation_player.animation_finished
			get_parent().spawn_da_spice()
			animation_player.play_backwards("holder_clamp")
			await get_tree().create_timer(3).timeout
			animation_player.play("idle")
			is_clamping = false
			if Globals.score == 10 :
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
				get_tree().change_scene_to_file("res://game_over.tscn")
	if player_inrange == false:
		label_3d.visible = false



func _on_holder_area_body_entered(body: Node3D) -> void:
	if body == player:
		player_inrange = true
		Globals.player_in_range_holder = true

func _on_holder_area_body_exited(body: Node3D) -> void:
	if body == player :
		player_inrange = false
		Globals.player_in_range_holder = false
