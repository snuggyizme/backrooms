@icon("res://addons/at-icons/control/chess_king.svg")

## Controls and creates popups (e.g. item tooltips, block functionalities)
class_name PopupMaster extends Control

signal popupButtonPressed(tag: int)

const POPUP_SCENE: PackedScene = preload("res://scenes/popup.tscn")
const DARK_PANEL_STYLEBOX: StyleBoxFlat = preload("res://resources/rowDark.tres")

var items: Dictionary[int, Node]

func _ready() -> void:
	Refs.popupMaster = self

func create(
	title: String,
	def: Array[PopupRow],
	pos: Vector2,
) -> Array[int]:
	print("{PopupMaster}: Called create()")
	
	var popup: PanelContainer = POPUP_SCENE.instantiate()
	var rowAddPoint: VBoxContainer = popup.get_child(0)
	var titleLabel: Label = popup.get_node("VBoxContainer/Title")
	
	titleLabel.text = title
	
	var tags: Array[int]
	
	for i: int in range(def.size()):
		var rowDef: PopupRow = def[i]
		var row: PanelContainer = rowDef.getScene().instantiate()
		var tag: int = randi()
			
		if rowDef.dark:
			print("{PopupMaster}: Set panel to dark")
			row.add_theme_stylebox_override("panel", DARK_PANEL_STYLEBOX)
			print("{PopupMaster}: After setting, panel stylebox = ", row.get_theme_stylebox("panel"))
		
		# Type specific init
		if rowDef is TextPopupRow:
			var label: Label = row.get_node("Label")
			label.text = rowDef.text
			items[tag] = label
		elif rowDef is ButtonPopupRow:
			var button: Button = row.get_node("Button")
			button.text = rowDef.buttonText
			button.pressed.connect(popupButtonPressed.emit.bind(tag))
			items[tag] = button
		
		rowAddPoint.add_child(row)
		tags.append(tag)
	
	print("{PopupMaster}: Adding popup to scene")
	add_child(popup)
	
	var fitPos: Vector2 = findFittingPos(pos, popup.size)
	popup.global_position = fitPos
	
	return tags

func findFittingPos(pos: Vector2, popupSize: Vector2) -> Vector2:
	var viewportRect: Rect2 = get_viewport_rect()
	
	var candidates: Array[Vector2] = [
		pos - popupSize,                # NW
		pos + Vector2(-popupSize.x, 0), # SW
		pos + Vector2(0, -popupSize.y), # NE
		pos,                            # SE
	]
	candidates.reverse()
	
	for candidate: Vector2 in candidates:
		var popupRect := Rect2(candidate, popupSize)
		if viewportRect.encloses(popupRect):
			return candidate
	
	return Vector2(
		clampf(pos.x, viewportRect.position.x, viewportRect.end.x - popupSize.x),
		clampf(pos.y, viewportRect.position.y, viewportRect.end.y - popupSize.y)
	)

func updateLabel(labelTag: int, text: String) -> void:
	var label: Label = getItem(labelTag) as Label
	label.text = text

func getItem(tag: int) -> Node:
	if not items.has(tag):
		return null
	
	var item: Node = items[tag]
	
	if item == null:
		items.erase(tag)
		return null
	
	if not is_instance_valid(item):
		items.erase(tag)
		return null
	
	return item
