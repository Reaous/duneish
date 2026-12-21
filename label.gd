extends Label
@onready var label: Label = $"."


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var score_str = str(Globals.score)
	label.text = score_str + " out of 10"
