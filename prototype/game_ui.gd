extends Control

@onready var labels := {
	"wanderer": $TextureRect/MarginContainer/VBoxContainer/GMRow/blueGM/Label,
	"algae": $TextureRect/MarginContainer/VBoxContainer/GMRow/greenGM/Label,
	"spitter": $TextureRect/MarginContainer/VBoxContainer/GMRow/redGM/Label,
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.gm_changed.connect(_on_gm_changed)
	for type in labels:
		labels[type].text = str(GameManager.gm[type])

func _on_gm_changed(type: String, quantity: int) -> void:
	if labels.has(type):
		labels[type].text = str(quantity)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _unhandled_input(event):
	if event.is_action_pressed("toggle_menu"):
		visible = not visible
		
