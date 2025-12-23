extends Node2D

@onready var game_state := get_node("/root/GameState")

func _ready():
    # Basic placeholder: print current status and first month's days
    print("Calendar ready — month:", game_state.MONTHS[game_state.month_index][0])
    var days = game_state.MONTHS[game_state.month_index][1]
    print("Days in month:", days)
    # For now create a simple text-based interaction in Godot console
    # Later we will instantiate button nodes for each day

func select_day(day: int) -> void:
    var result = preload("res://scripts/events.gd").trigger_event(game_state, day)
    # Move backward a month after selecting
    game_state.month_index -= 1
    print(game_state.display_status())
