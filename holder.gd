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
		if Input.is_action_just_pressed("ui_accept") and not is_clamping:
			is_clamping = true
			animation_player.stop()
			animation_player.play("holder_clamp")
			await animation_player.animation_finished
			animation_player.play_backwards("holder_clamp")
			await get_tree().create_timer(3).timeout
			animation_player.play("idle")
			is_clamping = false
			if Globals.score == 10 :
				pass
	if player_inrange == false:
		label_3d.visible = false



func _on_holder_area_body_entered(body: Node3D) -> void:
	if body == player:
		player_inrange = true

func _on_holder_area_body_exited(body: Node3D) -> void:
	if body == player :
		player_inrange = false
