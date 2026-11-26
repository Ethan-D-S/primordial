extends Node

signal gm_changed(type: String, amount: int)
signal ability_unlocked(ability_id: String)
signal grow_requested

# persistent player state variables
var player_mass: float = 1.0
var player_energy: int = 2
var player_stored_energy: int = 0

var gm := {
	# green
	"algae": 20,
	# blue
	"wanderer": 20,
	# red
	"spitter": 20,
}

var abilities := {
	"dash": {"unlocked": false, "cost_type": "wanderer", "cost": 5},
	"regen": {"unlocked": false, "cost_type": "algae", "cost": 10},
	"enzyme": {"unlocked": false, "cost_type": "spitter", "cost": 5},
}

var grow_cost := 5
var grow_cost_mult := 1.5
# temp: which GM type is used for grow?
var grow_cost_type := "algae"



func add_gm(type: String, quantity: int) -> void:
	gm[type] += quantity
	print("GM type: %s added in quantity %s" % [type, quantity])
	gm_changed.emit(type, gm[type])

func try_spend(type: String, quantity: int) -> bool:
	# false if not enough of gm type
	if gm[type] < quantity: return false
	# true otherwise, reduce quantity
	gm[type] -= quantity
	gm_changed.emit(type, gm[type])
	return true;
	
func try_unlock_ability(id: String) -> bool:
	var ability = abilities.get(id)
	# check if ability exists or is locked
	if ability == null or ability.unlocked:
		return false

	var cost_type: String = ability.get("cost_type", "")
	var cost: int = ability.get("cost", -1)
	if cost < 0 or not gm.has(cost_type):
		return false

	# Spend first so an unsuccessful purchase never unlocks the ability.
	if not try_spend(cost_type, cost):
		return false

	abilities[id]["unlocked"] = true
	ability_unlocked.emit(id)
	return true

func try_grow() -> bool:
	if not try_spend(grow_cost_type, grow_cost):
		return false
	grow_cost = int(ceil(grow_cost * grow_cost_mult))
	grow_requested.emit()
	return true


# biome
var current_biome: String = "tide_pool"
# levels dictionary
const LEVELS = {
	"tide_pool": "res://levels/TidePool.tscn",
}

# change scene function
func go_to_biome(biome_key: String) -> void:
	#add error handling
	current_biome = biome_key
	get_tree().change_scene_to_file(LEVELS[biome_key])

func player_dies(player: CharacterBody2D) -> void:
	# load game over screen?
	go_to_biome(current_biome) 
