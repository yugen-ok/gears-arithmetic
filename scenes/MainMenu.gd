extends Control

# YOK signature seat: bottom-right of the window, inset by half the diameter.
# Wide: 52px at 26px (-78/-78/-26/-26). Narrow (<=700px): 44px at 22px.
const YOK_NARROW_MAX_WIDTH := 700.0


func _ready() -> void:
	get_window().size_changed.connect(_apply_yok_coin_seat)
	_apply_yok_coin_seat()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_SIZE_CHANGED:
		_apply_yok_coin_seat()


func _apply_yok_coin_seat() -> void:
	if not is_inside_tree():
		return
	var coin := get_node_or_null("YokCoin") as TextureButton
	if coin == null:
		return
	var width := _window_width()
	if width <= 0.0:
		return
	if width <= YOK_NARROW_MAX_WIDTH:
		_seat_yok_coin(coin, 44.0, 22.0)
	else:
		_seat_yok_coin(coin, 52.0, 26.0)


func _window_width() -> float:
	var window_size := get_window().size
	if window_size.x > 0:
		return float(window_size.x)
	var display_size := DisplayServer.window_get_size()
	if display_size.x > 0:
		return float(display_size.x)
	return size.x


func _seat_yok_coin(coin: TextureButton, diameter: float, inset: float) -> void:
	coin.custom_minimum_size = Vector2(diameter, diameter)
	coin.offset_left = -(diameter + inset)
	coin.offset_top = -(diameter + inset)
	coin.offset_right = -inset
	coin.offset_bottom = -inset


func _on_dot_mode_pressed() -> void:
	ManagerGame.json_path_current = "res://reso/gear_input.json"
	ManagerGame.current_game_mode = ManagerGame.GAME_MODE.DOTS
	
	Sfx.play_sound('Click')
	
	get_tree().change_scene_to_file("res://scenes/Main.tscn")


func _on_shoot_mode_pressed() -> void:
	ManagerGame.json_path_current = "res://reso/gear_input_shooting.json"
	ManagerGame.current_game_mode = ManagerGame.GAME_MODE.SHOOTING
	
	Sfx.play_sound('Click')
	
	get_tree().change_scene_to_file("res://scenes/Main.tscn")


func _on_yok_coin_pressed() -> void:
	# Same signature as the other Yugen games: the coin lives on the
	# title screen and opens the itch catalogue in a new tab / browser.
	OS.shell_open("https://yugen-ok.itch.io")
