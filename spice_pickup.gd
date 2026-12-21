extends Node3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var player_inrange :bool = false
@onready var label_3d: Label3D = $Label3D
@onready var player: CharacterBody3D = $"../Player"

signal picked_up

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.play("idle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_inrange == true:
		label_3d.visible= true
		if Input.is_action_just_pressed("e") and not Globals.player_has_spice:
			picked_up.emit()
			animation_player.play("pick_up")
			Globals.score +=1
			Globals.player_has_spice = true
			await animation_player.animation_finished
			queue_free()
	else:
		label_3d.visible = false
	
		
	

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body == player:
		player_inrange = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body == player :
		player_inrange = false
