extends Node3D
@onready var rigid_body_3d: RigidBody3D = $RigidBody3D
##SO MUCH VARABIALES AAAAAAAA
@onready var x
@onready var y
@onready var z 

@onready var xt
@onready var yt
@onready var zt

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	x =randf_range(-2,2)
	y =randf_range(-2,2)
	z =randf_range(-2,2)
	
	xt =randf_range(-0.2,0.2)
	yt =randf_range(-0.2,0.2)
	zt =randf_range(-0.2,0.2)
	
	rigid_body_3d.apply_central_impulse(Vector3(x,y,z))
	rigid_body_3d.apply_torque_impulse(Vector3(x,y,z)*0.1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
