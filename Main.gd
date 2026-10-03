extends Control

var score := 0

func _ready() -> void:
	$TapButton.pressed.connect(_on_tap)

func _on_tap() -> void:
	score += 1
	$Score.text = "Score: %d" % score
