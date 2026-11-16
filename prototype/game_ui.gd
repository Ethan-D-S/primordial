extends Control

@onready var labels := {
	"wanderer": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/GMrow/blueGM/Label,
	"algae": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/GMrow/greenGM/Label,
	"spitter": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/GMrow/redGM/Label,
}

@onready var ability_buttons := {
	"dash": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/AbilitiesRow/Dash/Button,
	"regen": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/AbilitiesRow/Regen/Button,
	"enzyme": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/AbilitiesRow/Enzyme/Button,
}

@onready var ability_cost_labels := {
	"dash": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/AbilitiesRow/Dash/Label,
	"regen": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/AbilitiesRow/Regen/Label,
	"enzyme": $CenterContainer/MenuBackground/MarginContainer/VBoxContainer/AbilitiesRow/Enzyme/Label,
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.gm_changed.connect(_on_gm_changed)
	visible = false
	for type in labels:
		labels[type].text = str(GameManager.gm[type])

func _on_gm_changed(type: String, quantity: int) -> void:
	if labels.has(type):
		labels[type].text = str(quantity)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

## menu summon
func _unhandled_input(event):
	if event.is_action_pressed("toggle_menu"):
		visible = not visible
		# true when visible, tree will pause
		get_tree().paused = visible
		
