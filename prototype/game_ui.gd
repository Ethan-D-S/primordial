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
	GameManager.ability_unlocked.connect(_on_ability_unlocked)
	visible = false
	for type in labels:
		labels[type].text = str(GameManager.gm[type])
	for ability_id in ability_buttons:
		ability_buttons[ability_id].pressed.connect(_on_ability_button_pressed.bind(ability_id))
	_refresh_ability_buttons()

func _on_gm_changed(type: String, quantity: int) -> void:
	if labels.has(type):
		labels[type].text = str(quantity)
	_refresh_ability_buttons()

func _on_ability_button_pressed(ability_id: String) -> void:
	GameManager.try_unlock_ability(ability_id)
	_refresh_ability_buttons()

func _on_ability_unlocked(_ability_id: String) -> void:
	_refresh_ability_buttons()

func _refresh_ability_buttons() -> void:
	for ability_id in ability_buttons:
		var ability: Dictionary = GameManager.abilities[ability_id]
		var button: Button = ability_buttons[ability_id]
		var cost_label: Label = ability_cost_labels[ability_id]
		var unlocked: bool = ability["unlocked"]
		var cost_type: String = ability["cost_type"]
		var cost: int = ability["cost"]
		var has_enough_gm: bool = GameManager.gm.get(cost_type, 0) >= cost

		button.disabled = unlocked or not has_enough_gm
		cost_label.text = "Unlocked" if unlocked else "cost: %d" % cost


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

## menu summon
func _unhandled_input(event):
	if event.is_action_pressed("toggle_menu"):
		visible = not visible
		# true when visible, tree will pause
		get_tree().paused = visible
		
