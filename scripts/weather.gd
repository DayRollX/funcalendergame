extends Node

const WEATHER_TYPES = {
    "Sunny": "☀️",
    "Cloudy": "☁️",
    "Rainy": "🌧️",
    "Snowy": "❄️",
    "Windy": "💨",
    "Foggy": "🌫️",
    "Thunderstorm": "⛈️",
    "Extreme Weather": "🌪️",
}

const SEASONAL_WEATHER = {
    "Winter": {"Snowy": 0.35, "Cloudy":0.25, "Sunny":0.15, "Windy":0.15, "Foggy":0.05, "Rainy":0.03, "Thunderstorm":0.01, "Extreme Weather":0.01},
    "Spring": {"Rainy":0.30, "Cloudy":0.25, "Sunny":0.20, "Windy":0.15, "Foggy":0.05, "Snowy":0.03, "Thunderstorm":0.01, "Extreme Weather":0.01},
    "Summer": {"Sunny":0.40, "Cloudy":0.20, "Rainy":0.15, "Thunderstorm":0.12, "Windy":0.08, "Foggy":0.03, "Snowy":0.01, "Extreme Weather":0.01},
    "Autumn": {"Cloudy":0.25, "Rainy":0.25, "Windy":0.20, "Sunny":0.15, "Foggy":0.08, "Thunderstorm":0.04, "Snowy":0.02, "Extreme Weather":0.01},
}

func get_season(month_index: int) -> String:
    if month_index in [11,0,1]:
        return "Winter"
    elif month_index in [2,3,4]:
        return "Spring"
    elif month_index in [5,6,7]:
        return "Summer"
    else:
        return "Autumn"

func generate_weather_for_year() -> Dictionary:
    var months = preload("res://autoload/GameState.gd").MONTHS
    var weather_map = {}
    for month_idx in months.size():
        var days = months[month_idx][1]
        var season = get_season(month_idx)
        var weather_chances = SEASONAL_WEATHER[season]
        weather_map[month_idx] = {}
        for day in range(1, days + 1):
            var keys = weather_chances.keys()
            var weights = []
            for k in keys:
                weights.append(weather_chances[k])
            # naive weighted pick
            var choice = _weighted_choice(keys, weights)
            weather_map[month_idx][day] = choice
    return weather_map

func _weighted_choice(keys: Array, weights: Array) -> String:
    var total = 0.0
    for w in weights:
        total += float(w)
    var r = randf() * total
    for i in range(weights.size()):
        r -= float(weights[i])
        if r <= 0:
            return keys[i]
    return keys[-1]

func get_weather_emoji(weather_type: String) -> String:
    return WEATHER_TYPES.get(weather_type, "🌍")

func get_weather_description(weather_type: String) -> String:
    var descriptions = {
        "Sunny": "It's a beautiful sunny day!",
        "Cloudy": "The sky is overcast with clouds.",
        "Rainy": "It's raining outside.",
        "Snowy": "It's snowing heavily!",
        "Windy": "The wind is blowing strongly.",
        "Foggy": "Everything is shrouded in fog.",
        "Thunderstorm": "A violent thunderstorm is raging!",
        "Extreme Weather": "Extreme weather conditions are occurring!",
    }
    return descriptions.get(weather_type, "The weather is unpredictable.")
