extends Node

class_name GameState

const MONTHS = [
    ["January", 31],
    ["February", 28],
    ["March", 31],
    ["April", 30],
    ["May", 31],
    ["June", 30],
    ["July", 31],
    ["August", 31],
    ["September", 30],
    ["October", 31],
    ["November", 30],
    ["December", 31],
]

var points: int = 0
var money: int = 0
var items := {} # set-like using dictionary keys
var month_index: int = 11 # start in December
var events = {} # events[month][day] = {"type": "story", "payload": ...}
var weather = {} # weather[month][day] = "Sunny"

func _ready():
    randomize()
    generate_events()
    generate_weather()

func has_item(item: String) -> bool:
    return items.has(item)

func add_item(item: String) -> void:
    items[item] = true

func display_status() -> String:
    var month_name = MONTHS[month_index][0]
    var item_list = items.keys()
    return "%s | Points: %d | Money: %d | Items: %s" % [month_name, points, money, item_list]

func generate_events() -> void:
    var rewards = [
        {"text":"You found a shiny coin!", "reward": {"kind":"money","value":10}},
        {"text":"You discovered a point token!", "reward": {"kind":"points","value":5}},
        {"text":"You met a friendly guide!", "reward": {"kind":"item","value":"See Mondays"}},
        {"text":"You found a mysterious charm!", "reward": {"kind":"item","value":"Odd Bonus"}},
    ]

    events.clear()
    for m_idx in MONTHS.size():
        var days = MONTHS[m_idx][1]
        events[m_idx] = {}
        for day in range(1, days + 1):
            var event_type = ["story", "store", "bad"].pick_random()
            if event_type == "story":
                var pick = rewards.pick_random()
                events[m_idx][day] = {"type":"story", "payload": [pick["text"], pick["reward"]]}
            elif event_type == "store":
                events[m_idx][day] = {"type":"store", "payload": null}
            else:
                var penalties = ["lose_points","lose_money","go_back_month"]
                if m_idx == 11 and penalties.has("go_back_month"):
                    penalties.erase("go_back_month")
                var penalty = penalties.pick_random()
                events[m_idx][day] = {"type":"bad", "payload": penalty}

func generate_weather() -> void:
    # Delegates to scripts/weather.gd
    var weather_script = preload("res://scripts/weather.gd")
    weather = weather_script.generate_weather_for_year()

func trigger_event(day: int) -> Dictionary:
    var month_idx = month_index
    if not events.has(month_idx) or not events[month_idx].has(day):
        return {"type":"none"}

    var ev = events[month_idx][day]
    return ev
