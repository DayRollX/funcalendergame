extends Node

var WEATHER_EFFECTS = {
    "Sunny": {"points":5, "money":5, "message":"☀️ It's a sunny day! You feel energized (+5 points, +5 coins)."},
    "Rainy": {"points":0, "money":0, "message":"☔ Rainy day — nothing special happens by default."},
    "Cloudy": {"points":0, "money":0, "message":"☁️ Cloudy day — calm and steady."},
    "Snowy": {"points":2, "money":0, "message":"❄️ Snowy day — chilly but inspiring (+2 points)."},
}

func apply_weather_effect(state: Node, weather: String) -> Dictionary:
    if not weather:
        return {}
    var effect = WEATHER_EFFECTS.get(weather, null)
    if effect == null:
        return {}
    var points = int(effect.get("points", 0))
    var money = int(effect.get("money", 0))
    if points != 0:
        state.points += points
    if money != 0:
        state.money += money
    var message = effect.get("message", null)
    if message:
        print(message)
    return {"points": points, "money": money}
