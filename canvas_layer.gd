extends CanvasLayer

func _process(_delta: float) -> void:
	$Label.text = "Score: " + str(ScoreManager.score)
