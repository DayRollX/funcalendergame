extends Node

func trigger_event(state: Node, day: int) -> Dictionary:
    print("\n===== EVENT TRIGGERED =====")
    var month_idx = state.month_index
    var weather = null
    if state.weather.has(month_idx) and state.weather[month_idx].has(day):
        weather = state.weather[month_idx][day]
        var emoji = preload("res://scripts/weather.gd").get_weather_emoji(weather)
        var desc = preload("res://scripts/weather.gd").get_weather_description(weather)
        print("%s Weather: %s" % [emoji, desc])
        # Apply base weather effects
        preload("res://scripts/weather_effects.gd").apply_weather_effect(state, weather)

        # Item-based effects
        if weather == "Rainy" and state.has_item("Umbrella"):
            state.money += 10
            print("☔ Umbrella triggered! You gained 10 coins!")
        if weather == "Sunny" and state.has_item("Sunny Orb"):
            state.points += 5
            print("☀️ Sunny Orb triggered! You gained 5 points!")

    if not state.events.has(month_idx) or not state.events[month_idx].has(day):
        print("Nothing happens today.")
        return {"type":"none"}

    var ev = state.events[month_idx][day]
    var event_type = ev["type"]
    var payload = ev["payload"]

    if event_type == "story":
        return story_event(state, payload)
    elif event_type == "store":
        return store_event(state)
    else:
        return bad_event(state, payload)

func story_event(state: Node, payload) -> Dictionary:
    var text = payload[0]
    var reward = payload[1]
    print("\n📖 STORY EVENT: %s" % text)
    var kind = reward["kind"]
    var value = reward["value"]
    if kind == "money":
        state.money += value
        print("💰 You received +%d money!" % value)
    elif kind == "points":
        state.points += value
        print("⭐ You received +%d points!" % value)
    elif kind == "item":
        state.add_item(value)
        print("🎒 You gained item: %s" % value)
    return {"type":"story", "payload":payload}

func store_event(state: Node) -> Dictionary:
    # For Godot UI we will return store items and let UI handle selection
    var store_items = {
        "1": {"name":"+10 Points","price":15},
        "2": {"name":"See Mondays","price":20},
        "3": {"name":"Odd Bonus","price":25},
        "4": {"name":"Umbrella","price":30},
        "5": {"name":"Sunny Orb","price":35},
        "6": {"name":"Rain Stick","price":40},
    }
    print("\n🛒 STORE EVENT — Presenting store (UI should handle purchases).")
    return {"type":"store", "store_items": store_items}

func bad_event(state: Node, penalty: String) -> Dictionary:
    print("\n⚠️ BAD EVENT!")
    if penalty == "lose_points":
        var loss = randi() % 11 + 5
        loss = min(loss, state.points)
        print("An unfortunate mishap! You lost %d points." % loss)
        state.points -= loss
    elif penalty == "lose_money":
        var loss = randi() % 11 + 5
        loss = min(loss, state.money)
        print("You dropped your wallet and lost %d money." % loss)
        state.money -= loss
    elif penalty == "go_back_month":
        print("A time portal! You got sent back a month!")
        state.month_index += 1
        if state.month_index > 11:
            state.month_index = 11
    return {"type":"bad", "penalty":penalty}
