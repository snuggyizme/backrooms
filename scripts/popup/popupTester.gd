class_name PopupTester extends Node2D

var tags: Array[int]

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		event = event as InputEventMouseButton
		if event.button_index == MOUSE_BUTTON_RIGHT:
			createPopup()

func createPopup() -> void:
	print("{PopupTester}: Create test popup")
	var pos: Vector2 = get_global_mouse_position()

	var isValid: bool = Refs.isValid(Refs.popupMaster)
	print("{PopupTester}: PopupMaster apparent validity: ", isValid)
	
	if isValid:
		tags = Refs.popupMaster.create(
			"Test Popup",
			[
				PT.t(PT.r(), "Say hi"),
				PT.t(PT.r(true), "I'm dark"),
				PT.b(PT.r(), "Press me"),
				PT.r(),
				PT.r(true),
				PT.b(PT.r(true), "Dark button")
			],
			pos
		)
