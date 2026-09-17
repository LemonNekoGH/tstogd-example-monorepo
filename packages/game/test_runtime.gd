extends SceneTree

const Main = preload("res://scripts/Main.gd")

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	var main: Main = Main.new()
	var result: float = main.answer()
	main.free()

	if result != 42:
		push_error("Expected shared package result 42, got %s" % result)
		quit(1)
		return

	print("Shared package runtime result: %s" % result)
	quit()
