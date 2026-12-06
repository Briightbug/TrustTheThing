extends Node2D
class_name Stopwatch

var time = 0.0
var stopped = false

var result_screen : Result
var hud : HUD

func _process(delta: float) -> void:
	stopped = false
	if stopped:
		stop()
	time += delta

func stop():
	result_screen = get_tree().get_first_node_in_group("result_screen")
	hud = get_tree().get_first_node_in_group("hud")
	
	stopped = true
	result_screen.final_time_time.text = hud.stopwatch_label.text
	return hud.stopwatch_label.text

func time_to_string() -> String:
	# Turn the time var into a string for UI display
	var millisecond = fmod(time, 1) * 1000
	var second = fmod(time, 60)
	var minute = time / 60
	# Formatting time to look like 00:00:000
	var format_string = "%02d : %02d : %02d"
	var actual_string = format_string % [minute, second, millisecond]
	return actual_string
