class_name PT extends Node

static func r(dark: bool = false) -> PopupRow:
	var row := PopupRow.new()
	row.dark = true
	return row

static func t(base: PopupRow, text: String) -> TextPopupRow:
	var row := TextPopupRow.new()
	row.dark = base.dark
	row.text = text
	return row

static func b(base: PopupRow, buttonText: String) -> ButtonPopupRow:
	var row := ButtonPopupRow.new()
	row.dark = base.dark
	row.buttonText = buttonText
	return row
